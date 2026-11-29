#!/usr/bin/env python3
"""v152_capture.py -- Track B step 2: dump the DESERIALIZED program structures
(closure-maker args) of a v15.x VM chunk by hooking the makers at runtime.

The deserializer inside the VM chunk decodes the program buffer into per-proto
arrays (opcodes, operands, constants) and passes them to the closure makers.
We (a) find every function that contains a dispatch `while true` (the
interpreter closures) plus their maker ancestors via the luau-ast JSON,
(b) insert `__DUMP(...)` calls at those functions' body starts, (c) run the
standard QUIET boot harness (buffer replay, no VM wraps -- fast-decode rule),
and (d) collect the `__DUMP` JSON lines into <outdir>/<stem>_dump.jsonl.

Usage: python3 scripts/v152_capture.py <stem> [seconds]
  work dirs: work/v152 (samples + runs), outdir = work/trackb/v152
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import longbracket as LB  # noqa: E402
import v151_boot_check as BOOT  # noqa: E402

WORK = os.path.join(REPO, 'work', 'v152')
OUT = os.path.join(REPO, 'work', 'trackb', 'v152')
ASTBIN = os.path.join(REPO, 'bin', 'luau-ast')
LUAU = os.path.join(REPO, 'bin', 'luau')

AST_PATH = '/tmp/_v152_ast.json'  # legacy fixed path (kept for callers)

DUMPER = r"""
-- __DUMP: maker-arg serializer (Track B). Table ops + print only: the
-- fast-decode rule forbids VM-method wrapping or global stubbing.
__DUMP_N = 0
__DUMP_SEEN = {}
local function __escstr(s)
    local out = {}
    for i = 1, #s do
        local b = string.byte(s, i)
        if b == 34 then
            out[#out+1] = '\\"'
        elseif b == 92 then
            out[#out+1] = '\\\\'
        elseif b >= 32 and b <= 126 then
            out[#out+1] = string.sub(s, i, i)
        else
            out[#out+1] = string.format("\\u%04x", b)
        end
    end
    return table.concat(out)
end
local __ser
local function __serbuf(b)
    local n = buffer.len(b)
    local acc = {}
    for i = 0, n - 1 do
        acc[#acc+1] = string.format("%02x", buffer.readu8(b, i))
    end
    return string.format('{"t":"buf","n":%d,"hex":"%s"}', n, table.concat(acc))
end
__ser = function(v, depth)
    local tv = typeof(v)
    if tv == "number" then
        if v == math.floor(v) and math.abs(v) < 2^53 and v < 2^53 and v > -2^53 then
            return string.format("%d", v)
        end
        return string.format("%.17g", v)
    elseif tv == "string" then
        return '{"t":"str","v":"' .. __escstr(v) .. '"}'
    elseif tv == "boolean" then
        return v and '{"t":"bool","v":true}' or '{"t":"bool","v":false}'
    elseif tv == "buffer" then
        return __serbuf(v)
    elseif tv == "table" then
        if depth >= 4 then
            return '{"t":"deep"}'
        end
        local id = __DUMP_SEEN[v]
        if id then
            return string.format('{"t":"ref","id":%d}', id)
        end
        __DUMP_N = __DUMP_N + 1
        __DUMP_SEEN[v] = __DUMP_N
        local arr = {}
        local n = rawlen and rawlen(v) or #v
        local cap = 300000
        if n > cap then n = cap end
        for i = 1, n do
            arr[#arr+1] = __ser(v[i], depth + 1)
        end
        local kv = {}
        local kc = 0
        for k, vv in pairs(v) do
            if kc >= 3000 then
                kv[#kv+1] = '{"t":"trunc"}'
                break
            end
            local kt = type(k)
            if kt == "number" then
                if k % 1 ~= 0 or k < 1 or k > n then
                    kc = kc + 1
                    kv[#kv+1] = '"[' .. string.format("%.17g", k) .. ']":' .. __ser(vv, depth + 1)
                end
            else
                kc = kc + 1
                kv[#kv+1] = '"' .. __escstr(tostring(k)) .. '":' .. __ser(vv, depth + 1)
            end
        end
        local mt = getmetatable(v)
        local mts = mt and ('"mt":' .. __ser(mt, depth + 1)) or '"mt":null'
        if #arr == 0 then
            return string.format('{"t":"tbl","id":%d,%s,"kv":{%s}}', __DUMP_N, mts, table.concat(kv, ","))
        end
        return string.format('{"t":"tbl","id":%d,%s,"arr":[%s],"kv":{%s}}',
            __DUMP_N, mts, table.concat(arr, ","), table.concat(kv, ","))
    elseif tv == "function" then
        return '{"t":"fn"}'
    elseif tv == "nil" then
        return "null"
    else
        return '{"t":"' .. tv .. '"}'
    end
end
function __DUMP(tag, ...)
    __DUMP_N = 0
    __DUMP_SEEN = {}
    local acc = {}
    local nx = select('#', ...)
    for i = 1, math.min(nx, 30) do
        acc[#acc+1] = __ser((select(i, ...)), 0)
    end
    print("__DUMP " .. tag .. " [" .. table.concat(acc, ",") .. "]")
end
function __S(tag, a, b, c, d, e)
    print("__S " .. tag .. " " .. tostring(a) .. " " .. tostring(b) .. " "
          .. tostring(c) .. " " .. tostring(d) .. " " .. tostring(e))
end
"""


def col(loc):
    a, b = loc.split(' - ')
    return int(a.split(',')[1]), int(b.split(',')[1])


def load_ast(chunk):
    # per-chunk cache: the legacy fixed path returned a STALE AST for any
    # chunk other than the one that populated it (bit the family-B round)
    cache = '/tmp/_v152_ast_%s.json' % re.sub(r'[^A-Za-z0-9_.]', '_',
                                              os.path.basename(str(chunk)))
    if os.path.exists(cache):
        with open(cache, 'rb') as f:
            return json.loads(f.read().decode('utf-8', 'surrogateescape'))
    r = subprocess.run([ASTBIN, chunk], capture_output=True)
    if r.returncode != 0:
        sys.exit('luau-ast failed: ' + r.stderr.decode()[:400])
    with open(cache, 'wb') as f:
        f.write(r.stdout)
    # the AST echoes raw string-constant bytes (LESSONS 32): decode with
    # surrogateescape instead of the default strict UTF-8
    return json.loads(r.stdout.decode('utf-8', 'surrogateescape'))


def find_hook_fns(root):
    hits = []
    stack = []

    def rec(n):
        if isinstance(n, dict):
            stack.append(n)
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('type') == 'AstExprConstantBool' and \
                    n.get('condition', {}).get('value') is True:
                hits.append(list(stack))
            for v in n.values():
                rec(v)
            stack.pop()
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    out = {}
    for st in hits:
        fns = [a for a in st if a.get('type') == 'AstExprFunction']
        # hook innermost (interpreter) + up to 3 ancestors: v15.x makers are
        # multi-level chains and the ARRAYS live in the OUTERMOST function
        take = set()
        for f in fns[-3:]:
            take.add(id(f))
        if fns:
            take.add(id(fns[0]))
        for f in fns:
            if id(f) in take:
                s, e = col(f['location'])
                args = [a.get('name') or '_' for a in (f.get('args') or [])]
                if f.get('vararg'):
                    args.append('...')
                out[(s, e)] = args
    return sorted(out.items())


def find_interp_loops(root, src):
    """The dispatch `while true do <pc-read>` bodies: return
    [(while_start, while_end, body_start, head_text)] for loops whose first
    body statement is a pc read."""
    hits = []

    def rec(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('type') == 'AstExprConstantBool' and \
                    n.get('condition', {}).get('value') is True:
                hits.append(n)
            for v in n.values():
                rec(v)
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    out = []
    for w in hits:
        blk = w.get('body')
        body = blk.get('body') if isinstance(blk, dict) else None
        if not body:
            continue
        b0 = body[0]
        s, e = col(b0['location'])
        head = src[s:s + 24]
        if re.match(r'(?:local )?\w+(?:,\w+)?=\w\[\w\];', head):
            ws, we = col(w['location'])
            out.append((ws, we, s, head))
    return out


def patch_chunk(src, hooks, interp_loops):
    """Insert __DUMP calls at maker body starts (desc offsets) + STEP probes
    at dispatch-loop body starts + FULL dumps after each dispatch loop.
    All offsets descend so earlier inserts stay valid."""
    edits = []
    for i, ((s, e), args) in enumerate(sorted(hooks, reverse=True)):
        hdr = re.compile(r'function\s*\(([^)]*)\)', re.S)
        m = hdr.match(src, s)
        if not m:
            continue
        body_at = m.end()
        tag = 'M%d' % i
        argnames = [a for a in args if a != '...']
        call = '__DUMP("%s"%s);' % (tag, ''.join(',' + a for a in argnames))
        edits.append((body_at, call, tag, s, e))
    for k, (ws, we, bs, head) in enumerate(interp_loops):
        # STEP/FULL hooks only for the MAIN interpreter chain (h/w + m/D/Q
        # free vars). Other loops use different array names -- their dumps
        # would error on nil upvalues.
        if not re.match(r'local DI=h\[w\];', head):
            continue
        pcvar = re.match(r'(?:local )?\w+=(\w)\[(\w+)\];', head)
        arr, pc = pcvar.group(1), pcvar.group(2)
        headlen = pcvar.end()
        step = ('__S("S",%s,%s[%s],%s[%s],m[%s],Q[%s]);'
                % (pc, arr, pc, arr, pc, pc, pc))
        edits.append((bs + headlen, step, 'S%d' % k, ws, we))
        # FULL dump after the loop (scope still alive)
        full = ('__DUMP("FULL%d",%s,m,D,Q,J,E,W,u,X,f,TI);'
                % (k, arr))
        edits.append((we, full, 'F%d' % k, ws, we))
    buf = src
    for body_at, call, tag, s, e in sorted(edits, reverse=True):
        buf = buf[:body_at] + call + buf[body_at:]
    return buf, edits


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = load_ast(chunk)
    hooks = find_hook_fns(root)
    print("hook fns:", len(hooks))
    loops = find_interp_loops(root, src)
    print("dispatch loops:", len(loops))
    patched, edits = patch_chunk(src, hooks, loops)
    print("inserts:", len(edits))
    ppath = os.path.join(OUT, stem + '_hooked.lua')
    with open(ppath, 'wb') as f:
        f.write(patched.encode('latin-1'))
    # syntax check the patched chunk
    r = subprocess.run([os.path.join(REPO, 'bin', 'luau-ast'), ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' + r.stderr.decode()[:300])
    print("patched chunk parses OK")
    # build the runner
    hexs = ''
    if os.path.exists(hexfile):
        hexs = open(hexfile).read().strip()
    harness = BOOT.HARNESS
    harness = harness.replace('%GAMESHIM%', 'false')
    harness = harness.replace('%UNKGLOBALS%', '{}')
    harness = harness.replace('%DEOB%', LB.embed(patched.encode('latin-1')).decode('latin-1'))
    harness = harness.replace('%HEX%', repr(hexs))
    harness = harness.replace('%STRHEXS%', "''")
    harness = harness.replace('%ENTRYOVERRIDE%', "''")
    if '%STRHEXS_EARLY%' in harness:
        harness = harness.replace('%STRHEXS_EARLY%', "''")
    # inject the dumper right before the DEOBSRC local
    harness = harness.replace('local DEOBSRC = ', DUMPER + '\nlocal DEOBSRC = ', 1)
    # Track B: makers fire lazily while the PROGRAM runs -- after the entry
    # call returns the program function, call it so the maker dumps fire
    prog_run = ('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r3 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r3[1])
                  .. (r3[1] and (" n=" .. tostring(r3.n)) or (" err=" .. tostring(r3[2]))))
        end
    end
elseif STRHEXS ~= "" then''')
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then''', prog_run, 1)
    rpath = os.path.join(OUT, stem + '_runner.luau')
    with open(rpath, 'w') as f:
        f.write(harness)
    print("runner:", rpath, "hex:", len(hexs) // 2, "bytes")
    # run
    try:
        r = subprocess.run([LUAU, rpath], capture_output=True, timeout=secs)
    except subprocess.TimeoutExpired as e:
        out = (e.stdout or b'').decode('latin-1', 'replace')
        print("TIMEOUT after %ds (%d dump lines before kill)" % (secs, out.count('__DUMP ')))
    else:
        out = r.stdout.decode('latin-1', 'replace')
        print("rc:", r.returncode)
    # collect dumps
    dumps = []
    steps = []
    for line in out.splitlines():
        if line.startswith('__DUMP '):
            rest = line[7:]
            tag, _, js = rest.partition(' ')
            dumps.append((tag, js))
        elif line.startswith('__S '):
            steps.append(line)
        elif line.startswith(('VMBUF', 'VM-FINISHED', 'BOOT-OK', 'VMT-', 'TAILSHAPE',
                              'PROG-RUN', 'ENTRY-OVERRIDE', 'BOOT-DEFER-FAIL', 'BOOT-LOADFAIL')):
            print("  run:", line[:120])
    jpath = os.path.join(OUT, stem + '_dump.jsonl')
    with open(jpath, 'w') as f:
        for tag, js in dumps:
            f.write(tag + '\t' + js + '\n')
    spath = os.path.join(OUT, stem + '_steps.txt')
    with open(spath, 'w') as f:
        f.write('\n'.join(steps) + '\n')
    print("dump lines:", len(dumps), "steps:", len(steps), "->", jpath)


if __name__ == '__main__':
    main()
