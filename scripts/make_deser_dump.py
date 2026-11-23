#!/usr/bin/env python3
"""make_deser_dump.py -- build a deserializer-only dump harness for a v15.1
single-file VM chunk.

Takes `return setmetatable({...}[, arg2]):ENTRY()(...)` and emits a chunk that:
  1. builds the SAME machine table (verbatim source),
  2. wraps selected function fields (closure factories, N9, table slots) with
     argument/return loggers -- machine handlers and stdlib slots pass through
     untouched,
  3. runs ONLY the deserializer (__M:ENTRY(), payload never called),
  4. deep-dumps the machine table + call log + buffer state as \\0D records.

Usage: python3 scripts/make_deser_dump.py <sample.lua> <tag>
Output: results/deser_<tag>/chunk_deser.luau
"""
import json, os, re, subprocess, sys

AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
REPO = '/home/z/my-project/Charlie-Deobfuscation'

# named fields to treat as machine handlers: never wrapped
HANDLER_NAMES = None  # filled from --handlers JSON if given
WRAP_LOG = 'auto'     # auto = log factory slots + N9 + table slots; silent wrap others


def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb


def main():
    argv = sys.argv[1:]
    sample = argv[0]
    tag = argv[1]
    argbuf_path = None
    entry_override = None
    i = 2
    while i < len(argv):
        if argv[i] == '--argbuf':
            argbuf_path = argv[i + 1]
            i += 2
        elif argv[i] == '--entry':
            entry_override = argv[i + 1]
            i += 2
        else:
            i += 1
    src = open(sample, encoding='latin1').read()
    outdir = os.path.join(REPO, f'results/deser_{tag}')
    os.makedirs(outdir, exist_ok=True)

    tmp = f'/tmp/_deser_{tag}.luau'
    open(tmp, 'w', encoding='latin1').write(src)
    p = subprocess.run([AST_BIN, tmp], capture_output=True, timeout=300)
    if p.returncode != 0:
        sys.exit('luau-ast failed: ' + p.stderr.decode()[:400])
    root = json.loads(p.stdout.decode())['root']

    offs = [0]
    for line in src.split('\n'):
        offs.append(offs[-1] + len(line) + 1)

    def txt(loc):
        la, ca, lb, cb = loc_span(loc)
        return src[offs[la] + ca:offs[lb] + cb]

    st = root['body'][0]
    call = st['list'][0]
    # walk down to setmetatable call: chain of AstExprCall / AstExprIndexName
    node = call
    smcall = None
    entry = None
    for _ in range(10):
        if node.get('type') == 'AstExprCall':
            f = node.get('func')
            if f is not None and f.get('type') == 'AstExprIndexName':
                # possible :ENTRY() node (method call on setmetatable result)
                iname = f.get('index') or f.get('name')
                if iname and not entry:
                    entry = iname
            for a in node.get('args', []):
                if a['type'] == 'AstExprTable' and smcall is None:
                    smcall = node
                    tbl = a
                    break
            if smcall is not None:
                break
            node = f
        elif node.get('type') in ('AstExprIndexName', 'AstExprIndexString'):
            node = node.get('expr')
        else:
            break
    if smcall is None:
        sys.exit('setmetatable call not found')

    tbl_src = txt(tbl['location'])
    # second arg: setmetatable args beyond the first table
    sm_args = smcall.get('args', [])
    arg2_src = txt(sm_args[1]['location']) if len(sm_args) > 1 else '{}'

    handler_names = set()

    # find function-valued named fields & the 12 main-loop handlers by
    # scanning the table source for  name=function(...)  patterns
    named_funcs = set(re.findall(r'([A-Za-z_][A-Za-z0-9_]*)=function', tbl_src))
    # main-loop handler set: those referenced as q:NAME in the entry body
    entry_body = None
    main_handlers = set()
    for m in re.finditer(r'([A-Za-z_][A-Za-z0-9_]*)=function\(q(?:,|\.\.\.)', tbl_src):
        pass
    # The main loop is the entry method; its body references handlers q:X9 etc.
    em = re.search(r'\b' + re.escape(entry or '') + r'=function', tbl_src)
    if em:
        # extract entry body by brace-free approach: take the rest of tbl_src
        # from the entry def and find q:([A-Za-z0-9_]+) refs
        rest = tbl_src[em.start():]
        refs = set(re.findall(r'q:([A-Za-z_][A-Za-z0-9_]*)', rest))
        # limit to first 4000 chars to avoid picking handler-internal refs of
        # the NEXT fields -- entry body is small
        rest = tbl_src[em.start():em.start() + 2200]
        refs = set(re.findall(r'q:([A-Za-z_][A-Za-z0-9_]*)', rest))
        main_handlers = refs | {entry}
    handler_names = main_handlers

    # log ONLY the string-decode factory N9 (called once per constant);
    # everything else that is not a main-loop handler gets a silent wrap.
    wrap_log_names = set()
    for nf in named_funcs:
        if nf in handler_names:
            continue  # never wrap the machine
        if nf == 'N9' or re.match(r'^N[0-9]?$', nf):
            wrap_log_names.add(nf)

    factory_slots = [k for k, v in slots_from(tbl_src).items() if v.startswith('function')]
    table_slots = []
    for k, v in slots_from(tbl_src).items():
        if v.startswith('table.') or v == 'rawset' or v == 'rawget':
            table_slots.append(int(k))

    if argbuf_path:
        blob = open(argbuf_path, 'rb').read()
        hexs = blob.hex()
        rows = [hexs[j:j + 4000] for j in range(0, len(hexs), 4000)]
        callargs = '__BLOB'
        blob_rows = rows
    else:
        callargs = ''
        blob_rows = None

    buf = []
    A = buf.append
    A(f'--!nocheck\n-- deserializer-only dump harness for {tag} (entry :{entry})')
    # banner comment line from the sample (only if it really is a comment)
    banner = src.split('\n')[0]
    if banner.lstrip().startswith('--'):
        A(banner)
    A(f'local __M = setmetatable({tbl_src},{arg2_src})')
    if blob_rows is not None:
        A('local __BH = {')
        for r in blob_rows:
            A('  %r,' % r)
        A('}')
        A('local __BLOB = buffer.create(0)')
        A('do')
        A('  local __hex = table.concat(__BH)')
        A('  local __n = #__hex / 2')
        A('  __BLOB = buffer.create(__n)')
        A('  local __p = 0')
        A('  for __i = 1, #__hex, 2 do')
        A('    buffer.writeu8(__BLOB, __p, tonumber(string.sub(__hex, __i, __i + 1), 16))')
        A('    __p += 1')
        A('  end')
        A('end')

    A(r'''
local __LOG = {}
local __TID = setmetatable({}, {__mode="k"})
local __NEXT = 0
local function __tid(v)
  local i = __TID[v]
  if not i then __NEXT += 1 i = __NEXT __TID[v] = i end
  return i
end
local function __sv(v)
  local t = type(v)
  if t == "number" then
    if v ~= v or v == math.huge or v == -math.huge then return string.format("%q", v) end
    if math.floor(v) == v and math.abs(v) < 2^53 then return string.format("%d", v) end
    return string.format("%.17g", v)
  elseif t == "string" then return "s" .. #v .. ":" .. string.format("%q", v:sub(1, 200))
  elseif t == "boolean" then return "b" .. tostring(v)
  elseif t == "nil" then return "n"
  elseif t == "buffer" then return "buf" .. buffer.len(v)
  elseif t == "table" then return "t" .. __tid(v)
  elseif t == "function" then return "f" .. __tid(v)
  else return t end
end
local __DONOTWRAP = {}
local __KEPT = {}
local function __wrap(key, fn, log)
  return function(...)
    local n = select("#", ...)
    if log then
      for i = 1, n do
        local a = select(i, ...)
        local ta = type(a)
        if ta == "table" or ta == "buffer" then
          local id = __tid(a)
          if not __KEPT[id] then __KEPT[id] = a end
        end
      end
      local parts = table.create(n + 3)
      parts[1] = "C" parts[2] = tostring(key) parts[3] = tostring(n)
      for i = 1, n do parts[3 + i] = __sv((select(i, ...))) end
      __LOG[#__LOG + 1] = table.concat(parts, " ")
    end
    local r = table.pack(fn(...))
    if log then
      for i = 1, r.n do
        local a = r[i]
        local ta = type(a)
        if ta == "table" or ta == "buffer" then
          local id = __tid(a)
          if not __KEPT[id] then __KEPT[id] = a end
        end
      end
      local parts = table.create(r.n + 3)
      parts[1] = "R" parts[2] = tostring(key) parts[3] = tostring(r.n)
      for i = 1, r.n do parts[3 + i] = __sv(r[i]) end
      __LOG[#__LOG + 1] = table.concat(parts, " ")
      -- wrap function returns with a call logger: captures the machine's
      -- internal invocations of factory-produced closures (payload calling
      -- convention ground truth)
      for i = 1, r.n do
        if type(r[i]) == "function" then
          local __orig = r[i]
          r[i] = function(...)
            local n2 = select("#", ...)
            local p2 = table.create(n2 + 4)
            p2[1] = "FR" p2[2] = tostring(key) p2[3] = tostring(i) p2[4] = tostring(n2)
            for j = 1, n2 do p2[4 + j] = __sv((select(j, ...))) end
            __LOG[#__LOG + 1] = table.concat(p2, " ")
            local rr = table.pack(__orig(...))
            local p3 = table.create(rr.n + 3)
            p3[1] = "FX" p3[2] = tostring(key) p3[3] = tostring(i) p3[4] = tostring(rr.n)
            for j = 1, rr.n do p3[4 + j] = __sv(rr[j]) end
            __LOG[#__LOG + 1] = table.concat(p3, " ")
            return table.unpack(rr, 1, rr.n)
          end
        end
      end
    end
    return table.unpack(r, 1, r.n)
  end
end''')

    A(f'local __WRAPSLOT = {{{",".join(str(k) for k in sorted(factory_slots))}}}')
    A(f'local __TABLESLOT = {{{",".join(str(k) for k in sorted(table_slots))}}}')
    A(f'local __WRAPNAMED = {{{",".join(repr(n).replace(chr(39), chr(34)) for n in sorted(wrap_log_names))}}}')
    A(r'''
for _, k in ipairs(__WRAPSLOT) do
  local v = rawget(__M, k)
  if type(v) == "function" then __M[k] = __wrap("slot" .. k, v, true) end
end
for _, k in ipairs(__TABLESLOT) do
  local v = rawget(__M, k)
  if type(v) == "function" then __M[k] = __wrap("tslot" .. k, v, true) end
end
for _, k in ipairs(__WRAPNAMED) do
  local v = rawget(__M, k)
  if type(v) == "function" then __M[k] = __wrap(k, v, true) end
end
-- silent pass-through wrap for stdlib slots (keeps identity stable, no logs)
for k, v in pairs(__M) do
  if type(k) == "number" and type(v) == "function" and not __WRAPSLOT[k] and not __TABLESLOT[k] then
    __M[k] = __wrap(k, v, false)
  end
end

print("\0PHASE deser-start")
local __P = __M:'''+ str(entry_override or entry) + r'''(''' + callargs + r''')
print("\0PHASE deser-done payload=" .. type(__P))

-- deep dump of the machine table
local __SEEN = {}
local __N
local function __dumpv(tid, key, v)
  local t = type(v)
  if t == "table" then
    if __SEEN[v] then
      print("\0DK " .. tid .. " " .. key .. " t" .. __SEEN[v])
      return
    end
    __NEXT += 1
    local myid = __NEXT
    __SEEN[v] = myid
    print("\0DK " .. tid .. " " .. key .. " t" .. myid)
    __N += 1
    if __N > 20000 then return end
    local nn = 0
    for k2, v2 in pairs(v) do
      nn += 1
      if nn > 40000 then print("\0DK t" .. myid .. " ...TRUNC") break end
      __dumpv("t" .. myid, __sv(k2), v2)
    end
  elseif t == "buffer" then
    local L = buffer.len(v)
    print("\0DK " .. tid .. " " .. key .. " buf" .. L)
    local hex = {}
    local step = 256
    for off = 0, L - 1, step do
      local chunk = {}
      local hi = math.min(off + step, L) - 1
      for i = off, hi do chunk[#chunk + 1] = string.format("%02x", buffer.readu8(v, i)) end
      print("\0DB " .. tid .. " " .. key .. " " .. off .. " " .. table.concat(chunk))
    end
  elseif t == "function" then
    print("\0DK " .. tid .. " " .. key .. " f" .. __tid(v))
  else
    print("\0DK " .. tid .. " " .. key .. " " .. __sv(v))
  end
end

__N = 0
__NEXT += 1
__SEEN[__M] = __NEXT
print("\0ROOT t" .. __NEXT)
for k, v in pairs(__M) do
  __dumpv("t" .. __SEEN[__M], __sv(k), v)
end
-- dump all tables/buffers that flowed through logged calls (final state)
-- bounded: wall-clock bail + table-count cap so dumps stay small
local __keptn = 0
local __t0d = os.clock()
for id2, v2 in pairs(__KEPT) do
  __keptn += 1
  if __keptn > 6000 then print("\0KEPTCAP") break end
  if os.clock() - __t0d > 20 then print("\0KEPTTIME") break end
  if not __SEEN[v2] then
    __dumpv("t0", "kept" .. id2, v2)
  end
end
print("\0KEPTN " .. __keptn)
-- dump payload closure identity + its env snapshot types
print("\0PAYLOAD " .. type(__P))
print("\0NLOG " .. #__LOG)
local __lgcap = math.min(#__LOG, 200000)
for i = 1, __lgcap do
  print("\0LG " .. __LOG[i])
end
print("\0DONE")
''')

    outp = os.path.join(outdir, 'chunk_deser.luau')
    open(outp, 'w', encoding='latin1').write('\n'.join(buf))
    meta = {'entry': entry, 'handler_names': sorted(handler_names),
            'wrap_log_slots': factory_slots, 'table_slots': table_slots,
            'wrap_log_named': sorted(wrap_log_names)}
    json.dump(meta, open(os.path.join(outdir, 'meta.json'), 'w'), indent=1)
    print(json.dumps(meta, indent=1))
    print('->', outp)


def slots_from(tbl_src):
    """Rough (key, value-head) map of numeric slots via regex on the table source."""
    out = {}
    for m in re.finditer(r'\[(\d+)\]=([^,]{1,120})', tbl_src):
        out[m.group(1)] = m.group(2)
    return out


if __name__ == '__main__':
    main()
