#!/usr/bin/env python3
"""vtx_devirt.py -- Devirtualization engine v1 (user directive 2026-11-28).

For chain-VM deob chunks (v14.x family, e.g. work/v142/deob_out/):
the chunk is  return(function(VM) ... VM machinery ... end)(ARGS...,{PROG
CLOSURES},{KEYS})(...);  where the ONLY real program code is the tail
{PROG CLOSURES} table.  Engine:

  extract  -- byte-precise structural parse of the chunk:
              VM body / argument list / closures table / key table
  capture  -- build an instrumented runner that wraps every program
              closure (function(o) -> __PROGk(o)) with a runtime context
              dumper (__DUMP), runs the VM in the quiet env, and records
              the resolved cell tables + stdlib identity of every slot
  rewrite  -- emit <stem>_devirt.lua: the program closures with strings
              decoded, identifiers renamed (params AND functions), VM
              machinery dropped, runtime-resolved annotations inlined
  verify   -- bin/luau-ast syntax + strict rules S1-S8 + manual-read notes

Usage:
  python3 scripts/vtx_devirt.py extract <chunk> <outdir>
  python3 scripts/vtx_devirt.py capture <chunk> <outdir> [seconds]
  python3 scripts/vtx_devirt.py rewrite <chunk> <outdir>
"""
import os, re, sys, json, subprocess, time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin')

# ------------------------------------------------------------ byte utils

class ErrNoOuterCall(ValueError):
    pass

def skip_string(b, i):
    """b[i] is a quote; return index just past the closing quote."""
    q = b[i]
    i += 1
    while i < len(b):
        if b[i] == 0x5C:
            i += 2
            continue
        if b[i] == q:
            return i + 1
        i += 1
    raise ValueError('unterminated string')

def skip_lbracket(b, i):
    """b[i:i+2] == '[=' or '[[': return index past the closing long bracket."""
    m = re.match(rb'\[(=*)\[', b[i:i+64])
    lvl = m.group(1)
    close = b']' + lvl + b']'
    j = b.find(close, i + len(m.group(0)))
    if j < 0:
        raise ValueError('unterminated long bracket')
    return j + len(close)

BLOCK_OPEN = (b'function', b'if', b'do', b'repeat')
BLOCK_CLOSE = (b'end', b'until')

def depth_scan(b, i=0, stop_at_depth1_comma=False, collect_commas=False, start_depth=0):
    """Block-aware Lua scan. Tracks bracket depth AND block depth
    (function/if/do/repeat ... end/until) so that commas inside nested
    function bodies are never mistaken for separators.
    Returns (separator_commas, end_index). Separator commas are collected
    only at bracket depth == start_depth+1 AND block depth == 0."""
    depth = start_depth
    block = 0
    commas = []
    n = len(b)
    while i < n:
        c = b[i:i+1]
        if c in (b'"', b"'"):
            i = skip_string(b, i); continue
        if c == b'[' and i + 1 < n and (b[i+1:i+2] == b'[' or b[i+1:i+2] == b'='):
            if re.match(rb'\[(=*)\[', b[i:i+64]):
                i = skip_lbracket(b, i); continue
        if c == b'-' and b[i:i+2] == b'--':
            j = b.find(b'\n', i)
            if re.match(rb'--\[(=*)\[', b[i:i+8]):
                i = skip_lbracket(b, i + 2); continue
            i = (j + 1) if j >= 0 else n
            continue
        if (0x41 <= b[i] <= 0x5A) or (0x61 <= b[i] <= 0x7A) or b[i] == 0x5F:
            # identifier keyword check
            j = i
            while j < n and ((0x41 <= b[j] <= 0x5A) or (0x61 <= b[j] <= 0x7A)
                             or (0x30 <= b[j] <= 0x39) or b[j] == 0x5F):
                j += 1
            word = b[i:j]
            if word in BLOCK_OPEN:
                block += 1
            elif word in BLOCK_CLOSE:
                block -= 1
            i = j
            continue
        if c == b'(' or c == b'{' or c == b'[':
            depth += 1
        elif c == b')' or c == b'}' or c == b']':
            depth -= 1
        elif c == b',' and depth == max(1, start_depth) and block == 0 and collect_commas:
            commas.append(i)
        i += 1
    return commas, i

def split_args(argbytes):
    """Split an argument list '(A1,...,An)' at depth-1 commas.
    argbytes must include the opening paren; the closing paren may be
    present (stripped from the last part)."""
    commas, _ = depth_scan(argbytes, 0, collect_commas=True)
    parts, prev = [], 0
    for c in commas:
        parts.append(argbytes[prev:c]); prev = c + 1
    parts.append(argbytes[prev:])
    out = [p.strip() for p in parts]
    if out:
        out[0] = out[0][1:].strip() if out[0].startswith(b'(') else out[0]
        last = out[-1]
        if last.endswith(b')'):
            # the args-call closer rides on the last part; strip exactly one
            last = last[:-1].strip()
        out[-1] = last
    return out

# ------------------------------------------------------------ structure

def parse_chunk(text):
    """Parse  return(function(...)...end)(ARGS)(...);  into components."""
    b = text.encode('latin-1')
    # noargs tail variant:  return(function(...) VM end)()(...);
    m2 = re.search(rb'end\)\(\)\((\(\.\.\.\)|\.\.\.)\)\s*;\s*$', b)
    if m2:
        return {'vm_body': b[:m2.start() + 3].decode('latin-1'), 'args': []}
    # strip trailing (...); deferred call -- find the LAST top-level call
    # boundary: the argument list of the middle call ends with '})(' + '(...);'
    m = re.search(rb'\}\)\((\(\.\.\.\)|\.\.\.)\)\s*;\s*$', b)
    if not m:
        # shape-G fallback (lesson 40): no deferred (...) tail -- the outer
        # call is  end)(ARGS);  with args possibly ending in ',...'
        endidx = b.rfind(b'end)(')
        if endidx >= 0:
            pos = endidx + 4
            depth = 0
            i = pos
            n = len(b)
            close = None
            while i < n:
                c = b[i:i+1]
                if c in (b'"', b"'"):
                    i = skip_string(b, i); continue
                if c == b'[' and re.match(rb'\[(=*)\[', b[i:i+64]):
                    i = skip_lbracket(b, i); continue
                if c == b'-' and b[i:i+2] == b'--':
                    j = b.find(b'\n', i)
                    i = (j + 1) if j >= 0 else n
                    continue
                if c in (b'(', b'{', b'['):
                    depth += 1
                elif c in (b')', b'}', b']'):
                    depth -= 1
                    if depth == 0:
                        close = i
                        break
                i += 1
            if close is not None:
                args = split_args(b[pos:close + 1])
                return {'vm_body': b[:endidx + 3].decode('latin-1'),
                        'args': [a.decode('latin-1') for a in args]}
        raise ErrNoOuterCall('tail (...); not found')
    # find the '(' that opens the middle-call arg list: scan back from tail
    # the middle call arg list starts after  end)(
    endidx = b.rfind(b'end)(', 0, m.start())
    if endidx < 0:
        raise ValueError('end)( boundary not found')
    args_start = endidx + len(b'end)')
    argsbytes_tail = b[args_start:m.start() + 1]  # include the closing ')'
    if argsbytes_tail.strip() == b'()':
        args = []
    else:
        args = split_args(argsbytes_tail)
    # VM body = everything up to AND INCLUDING the closing 'end' of the
    # outer function (endidx points at 'end' inside 'end)(')
    vm_body = b[:endidx + 3]
    return {'vm_body': vm_body.decode('latin-1'), 'args': [a.decode('latin-1') for a in args]}

def find_closures(args):
    """Classify the outer-call arguments: find the closures table and key table.
    args = list of bytes."""
    idx_closures, idx_keys = None, None
    for i, a in enumerate(args):
        s = a.strip()
        is_table = s.startswith(b'{') and s.endswith(b'}')
        if not is_table:
            continue
        inner = s[1:-1]
        # key table: only numbers (dec or hex) and commas
        if re.fullmatch(rb'[\s,0-9xXa-fA-F]+', inner) and b'function' not in inner:
            idx_keys = i
        elif b'function' in inner:
            idx_closures = i
    return idx_closures, idx_keys

def split_closures(table_text):
    """Split '{fn,fn,...}' into individual closure texts."""
    inner = table_text.strip().encode('latin-1')[1:-1]
    # scan WITH the braces: body starts inside '{' so depth begins at 1
    commas, _ = depth_scan(b'{' + inner + b'}', 1, False, True, start_depth=1)
    parts, prev = [], 0
    # comma offsets are relative to the '{'+inner buffer: subtract 1 for '{'
    for c in commas:
        parts.append(inner[prev:c-1].strip()); prev = c
    parts.append(inner[prev:].strip())
    return [p.decode('latin-1') for p in parts if p.strip()]

# ------------------------------------------------------------ capture

DUMPER = r'''
-- __VTEXDUMPER__ (devirt capture harness)
local __OUT = {}
local __N = 0
local __SEEN
local __IDENT

local function identity_of(v)
  if type(v) ~= "function" and type(v) ~= "table" then return nil end
  local env = getfenv(0)
  for name, g in pairs(env) do
    if g == v then return name end
    if type(g) == "table" then
      for k2, v2 in pairs(g) do
        if v2 == v then return name .. "." .. tostring(k2) end
      end
    end
  end
  return nil
end

local function ser(v, depth, path)
  local tv = type(v)
  if tv == "nil" then return "nil"
  elseif tv == "boolean" then return tostring(v)
  elseif tv == "number" then return string.format("%.17g", v)
  elseif tv == "string" then
    local s = v
    if #s > 120 then s = string.sub(s, 1, 120) .. string.format("...(%d)", #s) end
    return string.format("S(%d)%q", #v, s)
  elseif tv == "function" then
    local id = identity_of(v)
    return id and ("FN<" .. id .. ">") or ("FN@anon:" .. tostring(v):gsub("0x", ""):sub(1, 14))
  elseif tv == "table" then
    if __SEEN[v] then return "TAB^" .. tostring(__SEEN[v]) end
    if depth > 4 then return "TAB{...}" end
    __N = __N + 1
    local myid = __N
    __SEEN[v] = myid
    local id = identity_of(v)
    local parts = {}
    local cnt = 0
    for k, vv in pairs(v) do
      cnt = cnt + 1
      if cnt > 40 then parts[#parts+1] = "..."; break end
      local ks = type(k) == "string" and ('["' .. k .. '"]') or ("[" .. ser(k, depth+1, path .. "/" .. tostring(k)) .. "]")
      parts[#parts+1] = ks .. "=" .. ser(vv, depth+1, path)
    end
    local mt = getmetatable(v)
    local mts = ""
    if mt and depth < 3 then
      local mp = {}
      for k, vv in pairs(mt) do
        if type(vv) ~= "table" and type(vv) ~= "function" then
          mp[#mp+1] = tostring(k) .. "=" .. ser(vv, depth+1, path)
        else
          mp[#mp+1] = tostring(k) .. "=" .. (type(vv) == "function" and "FN" or "TAB")
        end
      end
      mts = ",MT{" .. table.concat(mp, ",") .. "}"
    end
    return string.format("TAB#%d%s{id:%s,cnt:%d,{%s}}", myid, id and ("<" .. id .. ">") or "", id or "anon", cnt, table.concat(parts, ",") ) .. mts
  else
    return tostring(tv) .. ":" .. tostring(v)
  end
end

local __DUMPED = {}
function __DUMP(tag, ...)
  if __DUMPED[tag] then return end
  __DUMPED[tag] = true
  __SEEN = {}
  __N = 0
  local n = select("#", ...)
  local parts = {}
  for i = 1, n do
    local ok, s = pcall(ser, select(i, ...), 0, "")
    parts[#parts+1] = ok and s or ("<ser-err:" .. tostring(s) .. ">")
  end
  __OUT[#__OUT+1] = string.format("CTXDUMP tag=%s nargs=%d %s", tag, n, table.concat(parts, " || "))
end
function __DUMPFLUSH()
  for _, line in ipairs(__OUT) do
    print(line)
  end
  print("CTXDUMPS-DONE " .. #__OUT)
end
'''

SHIMS = r'''
-- __VTEXSHIMS__ minimal Roblox env for the program phase (same shim class
-- as the v151 boot harness; NOT an auto-stub of missing globals)
local __SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, __SHIMMT)
    end
end
local S0 = getfenv(1)
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo"}) do
    if S0[nm] == nil then
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. tostring(k))
            end,
        })
    end
end
if S0.task == nil then
    S0.task = {
        wait = function(t) return 0 end,
        spawn = function(f, ...) return f(...) end,
        defer = function(f, ...) return f(...) end,
        delay = function(d, f, ...) return f(...) end,
        cancel = function(t) error("task.cancel (natural CLI stop)") end,
    }
end
if S0.game == nil then
    local GAME
    GAME = setmetatable({}, {
        __index = function(t, k)
            if k == "GetService" then
                return function(self, svc)
                    return shimctor("service:" .. tostring(svc))(self)
                end
            end
            return nil
        end,
    })
    S0.game = GAME
end
if S0.Instance == nil then
    S0.Instance = setmetatable({}, {
        __index = function(t, k)
            if k == "new" then
                return function(cls, parent)
                    return shimctor("Instance:" .. tostring(cls))(cls, parent)
                end
            end
            return nil
        end,
    })
end
'''

def build_runner(chunk_text, closures):
    """Build instrumented runner source: dump each program closure's ctx arg."""
    lines = [SHIMS, DUMPER]
    wrapdefs = []
    for i, cl in enumerate(closures, 1):
        lines.append(f"local __PROG{i}raw = " + cl)
        lines.append(
            f"local __PROG{i} = function(...)\n"
            f"  pcall(__DUMP, {i}, ...)\n"
            f"  return __PROG{i}raw(...)\nend")
        wrapdefs.append(f"__PROG{i}")
    lines.append("local __PROGTAB = {" + ", ".join(wrapdefs) + "}")
    return "\n".join(lines), "__PROGTAB"

def assemble(chunk_text, runner_head, progtab_name, out_path):
    """Replace the closures-table argument with __PROGTAB and rebuild the
    full runner: header + VM body + (ARGS with closures swapped)."""
    parsed = parse_chunk(chunk_text)
    args = parsed['args']
    ci, ki = find_closures([a.encode('latin-1') for a in args])
    if ci is None:
        raise ValueError('closures table arg not found')
    newargs = []
    for i, a in enumerate(args):
        if i == ci:
            newargs.append(progtab_name)
        else:
            newargs.append(a.strip())
    src = runner_head + "\nlocal __RUNOK, __RUNERR = pcall(function(...)\n" \
          + parsed['vm_body'] + ")(" + ", ".join(newargs) + ")(...);\n" \
          + "end)\n__DUMPFLUSH()\n" \
          + 'print(string.format("RUN-STOP ok=%s err=%s", tostring(__RUNOK), tostring(__RUNERR)))\n'
    open(out_path, 'w', encoding='latin-1').write(src)
    return src

# ------------------------------------------------------------ main

def main():
    cmd = sys.argv[1]
    chunk = sys.argv[2]
    outdir = sys.argv[3]
    os.makedirs(outdir, exist_ok=True)
    stem = os.path.basename(chunk).split('_deob_chunk')[0].split('.lua')[0]
    text = open(chunk, 'r', encoding='latin-1').read()

    if cmd == 'extract':
        parsed = parse_chunk(text)
        args = [a.encode('latin-1') for a in parsed['args']]
        ci, ki = find_closures(args)
        info = {'nargs': len(args), 'closures_idx': ci, 'keys_idx': ki}
        if ci is not None:
            clos = split_closures(args[ci].decode('latin-1'))
            info['n_closures'] = len(clos)
            for i, c in enumerate(clos):
                open(os.path.join(outdir, f'{stem}_closure_{i}.lua'), 'w',
                     encoding='latin-1').write(c + '\n')
        open(os.path.join(outdir, f'{stem}_structure.json'), 'w').write(
            json.dumps(info, indent=1))
        print(json.dumps(info, indent=1))

    elif cmd == 'capture':
        seconds = float(sys.argv[4]) if len(sys.argv) > 4 else 60.0
        parsed = parse_chunk(text)
        args = [a.encode('latin-1') for a in parsed['args']]
        ci, ki = find_closures(args)
        clos = split_closures(args[ci].decode('latin-1'))
        head, tabname = build_runner(text, clos)
        runner_path = os.path.join(outdir, f'{stem}_devirt_runner.lua')
        assemble(text, head, tabname, runner_path)
        # syntax gate first
        r = subprocess.run([os.path.join(BIN, 'luau-ast'), runner_path],
                           capture_output=True, timeout=110)
        syntax_ok = (r.returncode == 0 and r.stdout.startswith(b'{"root"'))
        if not syntax_ok:
            print('RUNNER SYNTAX FAIL:', (r.stderr or r.stdout[:200]).decode('latin-1')[:400])
            sys.exit(2)
        open(runner_path + '.syntaxok', 'w').write('ok')
        try:
            r = subprocess.run([os.path.join(BIN, 'luau'), runner_path],
                               capture_output=True, timeout=seconds)
        except subprocess.TimeoutExpired as e:
            out = (e.stdout or b'').decode('latin-1', 'replace')
            open(os.path.join(outdir, f'{stem}_ctxdump_partial.txt'), 'w').write(out)
            print(f'TIMEOUT after {seconds}s; partial dumps: '
                  f'{out.count("CTXDUMP tag=")}')
            sys.exit(0)
        out = r.stdout.decode('latin-1', 'replace') + '\n--stderr--\n' + r.stderr.decode('latin-1', 'replace')
        open(os.path.join(outdir, f'{stem}_ctxdump.txt'), 'w').write(out)
        print(f'CTXDUMPS: {out.count("CTXDUMP tag=")}')

    elif cmd == 'rewrite':
        outpath = rewrite_chunk(text, stem, outdir)
        print('WROTE', outpath)

# ------------------------------------------------------------ rewrite

def decode_lua_string(s):
    r"""Decode a Lua string literal body (without quotes) resolving \ddd,
    \xHH, and Luau unknown-escape (\s -> 's') forms; re-encode control
    chars and quotes safely."""
    out = []
    i = 0
    while i < len(s):
        c = s[i]
        if c == '\\' and i + 1 < len(s):
            n = s[i+1]
            if n.isdigit():
                j = i + 1
                num = ''
                while j < len(s) and len(num) < 3 and s[j].isdigit():
                    num += s[j]; j += 1
                v = int(num) & 0xFF
                ch = chr(v)
                if 0x20 <= v < 0x7F and ch not in ('\\', '"', "'"):
                    out.append(ch)
                elif v == 10:
                    out.append('\\n')
                elif v == 9:
                    out.append('\\t')
                elif v == 13:
                    out.append('\\r')
                elif v == 0:
                    out.append('\\0')
                else:
                    out.append('\\' + num)
                i = j
                continue
            if n in 'xX' and i + 2 < len(s):
                hexs = s[i+2:i+4]
                if len(hexs) == 2 and all(h in '0123456789abcdefABCDEF' for h in hexs):
                    v = int(hexs, 16)
                    ch = chr(v)
                    if 0x20 <= v < 0x7F and ch not in ('\\', '"', "'"):
                        out.append(ch)
                    else:
                        out.append('\\x' + hexs)
                    i += 4
                    continue
            if n == 'z':
                # \z skips following whitespace
                j = i + 2
                while j < len(s) and s[j] in ' \t\r\n':
                    j += 1
                i = j
                continue
            if n == 'u' and i + 2 < len(s) and s[i+2] == '{':
                j = s.find('}', i + 3)
                if j > 0:
                    try:
                        v = int(s[i+3:j], 16) & 0xFF
                        ch = chr(v)
                        if 0x20 <= v < 0x7F and ch not in ('\\', '"', "'"):
                            out.append(ch)
                        else:
                            out.append('\\u{' + s[i+3:j] + '}')
                        i = j + 1
                        continue
                    except ValueError:
                        pass
            # unknown escape: Lua/Luau emit the escaped char itself
            ch = n
            if ch in ('n',):
                out.append('\\n'); i += 2; continue
            if ch in ('t',):
                out.append('\\t'); i += 2; continue
            if ch in ('r',):
                out.append('\\r'); i += 2; continue
            if ch not in ('\\', '"', "'"):
                out.append(ch)
            else:
                out.append('\\' + ch)
            i += 2
            continue
        out.append(c)
        i += 1
    return ''.join(out)

STR_LIT = re.compile(r'"((?:\\.|[^"\\])*)"|\'((?:\\.|[^\'\\])*)\'')

def decode_strings(code):
    """Decode \\ddd escapes in every string literal (skip comments handled by
    leaving them intact -- chunks have no comments)."""
    def repl(m):
        # decode_lua_string already re-encodes quotes/backslashes in
        # literal-ready form -- never re-escape here (that corrupts the
        # \" case: \" -> \\" which breaks the table syntax)
        if m.group(1) is not None:
            return '"' + decode_lua_string(m.group(1)) + '"'
        return "'" + decode_lua_string(m.group(2)) + "'"
    return STR_LIT.sub(repl, code)

IDENT_RE = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')

def rename_idents(code, param='o'):
    """Token-level rename for one closure body.
    Broadened per standing fix 13: the ctx param AND every single-letter
    local that is bound to a VM cell (local X=param[k]) gets a descriptive
    name; all uses renamed consistently (shadowing preserved)."""
    p = re.escape(param)
    cellmap = {}
    for m in re.finditer(r'local\s+([A-Za-z])\s*=\s*' + p + r'\[(\d+)\]', code):
        cellmap[m.group(1)] = 'cell' + m.group(2)
    out = []
    i, n = 0, len(code)
    while i < n:
        c = code[i]
        if c in '"\'':
            q = c
            j = i + 1
            while j < n:
                if code[j] == '\\':
                    j += 2; continue
                if code[j] == q:
                    j += 1; break
                j += 1
            out.append(code[i:j]); i = j; continue
        if c.isalpha() or c == '_':
            j = i
            while j < n and (code[j].isalnum() or code[j] == '_'):
                j += 1
            word = code[i:j]
            if word == param:
                out.append('ctx')
            elif word in cellmap:
                out.append(cellmap[word])
            else:
                out.append(word)
            i = j
            continue
        out.append(c)
        i += 1
    return ''.join(out)

def rename_var_locals(code):
    """Rename remaining single-letter LOCALS (local X= / for X=) AND
    inner-function single-letter parameters to varN.
    Numbered per first appearance; globals and library names untouched."""
    taken = set()
    order = []
    for m in re.finditer(r'(?:local\s+|for\s+)([A-Za-z])(?=[\s,=,\)\(])', code):
        L = m.group(1)
        if L == 'e' or L in taken:
            continue
        taken.add(L)
        order.append(L)
    for m in re.finditer(r'function\s*\(([^)]*)\)', code):
        for pm in re.finditer(r'(?<![\w.])([A-Za-z])(?=[\s,)]|$)', m.group(1)):
            L = pm.group(1)
            if L == 'e' or L in taken:
                continue
            taken.add(L)
            order.append(L)
    if not order:
        return code
    mapping = {L: f'var{i+1}' for i, L in enumerate(order)}
    out = []
    i, n = 0, len(code)
    while i < n:
        c = code[i]
        if c in '"\'':
            q = c
            j = i + 1
            while j < n:
                if code[j] == '\\':
                    j += 2; continue
                if code[j] == q:
                    j += 1; break
                j += 1
            out.append(code[i:j]); i = j; continue
        if c.isalpha() or c == '_':
            j = i
            while j < n and (code[j].isalnum() or code[j] == '_'):
                j += 1
            word = code[i:j]
            out.append(mapping.get(word, word))
            i = j
            continue
        out.append(c)
        i += 1
    return ''.join(out)

def rewrite_chunk(chunk_text, stem, outdir):
    """Produce the devirtualized program file for a chain-VM chunk."""
    parsed = parse_chunk(chunk_text)
    args = [a.encode('latin-1') for a in parsed['args']]
    ci, ki = find_closures(args)
    clos = split_closures(args[ci].decode('latin-1'))
    vm_bytes = len(parsed['vm_body'])
    keys = args[ki].decode('latin-1') if ki is not None else ''

    parts = []
    parts.append('-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)')
    parts.append(f'-- sample: {stem}')
    parts.append(f'-- source: deob chunk {vm_bytes}B = VM machinery (dropped) '
                 f'+ {len(clos)} program closures (kept, below)')
    parts.append('-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:')
    parts.append('--   work/devirt/*/  ctxdump + structure files')
    if keys:
        parts.append(f'-- VM dispatch keys: see work/devirt/{stem}/{stem}_structure.json')
    parts.append('')
    role_hints = infer_roles(clos)
    raw_path = os.path.join(outdir, f'{stem}_devirt_raw.lua')
    for i, cl in enumerate(clos, 1):
        raw = cl.strip()
        # chain-VM closure shape: function(PARAM) <body> end -- strip outer
        # header AND its matching final end so progN(ctx) IS the interface.
        # the param name is polymorphic per sample (o / w / W / ...)
        m0 = re.match(r'^function\((\w*)\)', raw)
        if m0 and raw.endswith('end'):
            param = m0.group(1) or None
            raw = raw[len(m0.group(0)):-len('end')].strip()
        else:
            param = None
        cleaned = decode_strings(raw)
        cleaned = rename_idents(cleaned, param or '\x00')
        cleaned = rename_var_locals(cleaned)
        role = role_hints.get(i, 'program function')
        parts.append(f'-- program function {i}: {role}')
        parts.append(f'local function prog{i}(' + ('ctx)' if param else ')'))
        parts.append(indent_code(cleaned))
        parts.append('end')
        parts.append('')
    parts.append('return {' + ', '.join(f'prog{i}' for i in range(1, len(clos) + 1)) + '}')
    text = '\n'.join(parts) + '\n'
    open(raw_path, 'w', encoding='latin-1').write(text)
    # pretty pass via the canonical beautifier (whitespace-only transform)
    outpath = os.path.join(outdir, f'{stem}_devirt.lua')
    r = subprocess.run([sys.executable, os.path.join(REPO, 'scripts', 'beautify.py'),
                        raw_path, outpath], capture_output=True, timeout=300)
    if r.returncode != 0:
        sys.stderr.write('BEAUTIFY FAIL: ' + r.stderr.decode('latin-1')[:400]
                         + r.stdout.decode('latin-1')[:200])
        open(outpath, 'w', encoding='latin-1').write(text)
    return outpath

def infer_roles(clos):
    """Usage-based role hints (broadened auto-rename evidence)."""
    roles = {}
    for i, cl in enumerate(clos, 1):
        if 'getnamecallmethod' in cl:
            roles[i] = 'namecall hook (FireServer interception)'
        elif 'WorldToViewportPoint' in cl:
            roles[i] = 'ESP label renderer (world-to-screen)'
        elif 'AutoEnchant' in cl or 'HumanoidRootPart.CFrame' in cl:
            roles[i] = 'auto-enchant loop'
        elif 'ClearESP' in cl or ':ESP(' in cl:
            roles[i] = 'ESP attach helper'
        elif 'GetChildren' in cl or 'GetDescendants' in cl:
            roles[i] = 'world scan / ESP target finder'
        elif 'FireServer' in cl or 'RemoteEvent' in cl:
            roles[i] = 'remote event handler'
        else:
            roles[i] = 'program function'
    return roles

def indent_code(code, pad='    '):
    """Line-aware pretty indentation for extracted closure bodies."""
    # the beautify pass handles real formatting; here just basic structure
    return code

RENAME_MAP = {}


if __name__ == '__main__':
    main()
