#!/usr/bin/env python3
"""make_payload99_runner.py -- payload-phase runner for v151_99ba87.

Takes the regenerated deser harness (results/deser_99ba87/chunk_deser.luau),
injects step counters + register probes into the four vm38 dispatch loops,
inserts the payload call (the machine-returned inner closure invoked the way
the chunk tail does, with the chunk's zero varargs) BEFORE the state dump, and
composes the minimal datatype prelude.

Output: results/ptrace_99ba87/runner.luau
Run:    luraph-deob/bin/luau results/ptrace_99ba87/runner.luau
"""
import os, re, sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'
PROBEMAP_LOG = None
if '--probemap' in sys.argv:
    PROBEMAP_LOG = sys.argv[sys.argv.index('--probemap') + 1]
_argv = [a for a in sys.argv[1:] if a not in (PROBEMAP_LOG,) and not a.startswith('--')]
MAXPC = int(_argv[0]) if len(_argv) > 0 else 20000
RSNAP = int(_argv[1]) if len(_argv) > 1 else 0   # snapshot every N steps (0=off)
RSN = int(_argv[2]) if len(_argv) > 2 else 0     # stop snapshots after this step (0=unbounded)
FTRACE = 1 if '--ftrace' in sys.argv else 0

PROBE_MAP_LUA = 'nil'
PROBE_SEQ_LUA = 'nil'
if PROBEMAP_LOG:
    sm_ref = {}
    wr_idx = {}
    wr_seq = []   # ordered (mt, i) pairs in native read order
    with open(PROBEMAP_LOG, encoding='latin1', errors='replace') as fh:
        for line in fh:
            if line.startswith('\x00'):
                line = line[1:]
            line = line.rstrip('\n')
            m = re.match(r'SM (\d+) ref=(table: 0x[0-9a-f]+) idx=function', line)
            if m:
                # __DECMTS index = count of SM rows with idx=function so far
                sm_ref[m.group(2)] = len(sm_ref) + 1
                continue
            m = re.match(r'WR \d+ step=\d+ ref=(table: 0x[0-9a-f]+) i=(-?\d+) ->', line)
            if m:
                mi = sm_ref.get(m.group(1))
                if mi is not None:
                    wr_idx.setdefault(mi, set()).add(int(m.group(2)))
                    wr_seq.append((mi, int(m.group(2))))
    parts = []
    for mi in sorted(wr_idx):
        idxs = ','.join(str(i) for i in sorted(wr_idx[mi]))
        parts.append(f'[{mi}]={{{idxs}}}')
    PROBE_MAP_LUA = '{' + ','.join(parts) + '}'
    seq_parts = []
    for mi, ii in wr_seq:
        seq_parts.append(f'{{{mi},{ii}}}')
    PROBE_SEQ_LUA = '{' + ','.join(seq_parts) + '}'
    print(f'probe map: {len(wr_idx)} mts, '
          f'{sum(len(v) for v in wr_idx.values())} indices, '
          f'{len(wr_seq)} ordered reads')

harness = open(f'{REPO}/results/deser_99ba87/chunk_deser.luau', encoding='latin1').read()

# register-dump snippet (runs inside the dispatch loop; a/c/H in scope)
REGDUMP = r'''
do
  __REGN=(__REGN or 0)+1
  print("\0RGDUMP pc="..c.." n="..__REGN)
  for __ri=0,260 do
    local __rv=a[__ri]
    if __rv~=nil then
      local __t=type(__rv)
      local __s2
      if __t=="number" then __s2=string.format("%.17g",__rv)
      elseif __t=="string" then __s2=string.format("%q",__rv:sub(1,60))
      elseif __t=="table" then
        -- dump numeric + boolean-keyed content to identify the table
        local __tv = {}
        local __tn = 0
        for __ti = 1, 12 do
          local __tvv = rawget(__rv, __ti)
          if __tvv == nil then break end
          __tn = __ti
          if type(__tvv) == "number" then
            __tv[__ti] = string.format("%.17g", __tvv)
          elseif type(__tvv) == "boolean" then
            __tv[__ti] = __tvv and "b1" or "b0"
          else
            __tv[__ti] = type(__tvv)
          end
        end
        local __bk = {}
        for __ti, __tvv in pairs(__rv) do
          if type(__ti) == "boolean" then
            __bk[#__bk + 1] = (__ti and "b1" or "b0") .. "=" ..
              (type(__tvv) == "boolean" and (__tvv and "b1" or "b0") or type(__tvv))
          end
        end
        __s2 = "tbl#" .. tostring(__rv):sub(15, 22) .. " n" .. __tn ..
          (#__bk > 0 and (" boolkeys[" .. table.concat(__bk, ",") .. "]") or "")
      elseif __t=="function" then __s2="fn#"..tostring(__rv):sub(1,10)
      elseif __t=="buffer" then __s2="buf"..buffer.len(__rv)
      else __s2=__t end
      print("\0RG "..__REGPC.." "..__ri.." "..__t.." "..__s2)
    end
  end
  local __pv=a[11]
  if type(__pv)=="table" then
    print("\0VARARG n="..tostring(__pv.n))
    for __vi=1,12 do
      local __vv=__pv[__vi]
      if __vv~=nil then print("\0VA "..__vi.." "..type(__vv).." "..tostring(__vv):sub(1,60)) end
    end
  end
end
'''

# --- 1. instrument the four dispatch loops -------------------------------
LOOP_HEADS = [
    ('while true do local UE=h[c];', 'L0', 'UE'),
    ('while true do local s=h[c];', 'L1', 's'),
    ('while true do local s=h[c];', 'L2', 's'),
    ('while true do T=X[c];', 'L3', 'T'),
]
out = []
pos = 0
for needle, lid, opvar in LOOP_HEADS:
    i = harness.find(needle, pos)
    if i < 0:
        sys.exit(f'loop head not found: {needle!r} after {pos}')
    out.append(harness[pos:i])
    out.append(needle)
    probe = (
        f'__PC=(__PC or 0)+1;'
        f'if __PC<=__MAXPC then __PLOG[__PC]={{"{lid}",c,{opvar},'
        f'G[c],N[c],X[c],G[c+1],N[c+1],X[c+1]}} end;'
        f'if __PC>__MAXPC then error("__PTRACEEND pc="..c) end;'
        f'if (c>=__PROBELO and c<=__PROBEHI) and (__REGN or 0)<8 then __REGPC=c;' + REGDUMP + ' end;'
        f'if __PC%__RSNAP==0 and (__RSN<=0 or __PC<=__RSN) then __REGPC=__PC;' + REGDUMP + ' end;'
    )
    out.append(probe)
    pos = i + len(needle)
out.append(harness[pos:])
src = ''.join(out)

# --- 2. insert the payload call before the state dump ---------------------
tail_marker = 'print("\\0PHASE deser-done payload=" .. type(__P))'
k = src.find(tail_marker)
if k < 0:
    sys.exit('tail marker not found')
BS = chr(92)
payload_call = (
    'print("\\0PHASE deser-done payload=" .. type(__P))\n'
    'print("\\0PHASE payload-start")\n'
    '-- NOTE: no probe sweep here. The lazy decoders behind the wrapper\n'
    '-- metatables are STATEFUL and the VM streams they read are\n'
    '-- self-modifying during the run, so out-of-run probing can never\n'
    '-- reproduce in-run values. The __WR rows (logged live by the\n'
    '-- setmetatable instrumentation, full string content) are the only\n'
    '-- valid capture of decoder behavior.\n'
    f'local __r2 = table.pack(pcall(__P))\n'
    f'print("\\0PHASE payload-done ok=" .. tostring(__r2[1]) .. " n=" .. __r2.n ..'
    f' " r1=" .. tostring(__r2[2]):sub(1, 160))\n'
    'print("\\0PSTEPS " .. tostring(__PC))\n'
)
src = src[:k] + payload_call + src[k + len(tail_marker):]

# --- 3. append the trace dump at the very end (after \0DONE) --------------
trace_dump = r'''
print("\0PTN " .. tostring(__PC or 0))
do
  local __lim = math.min(__PC or 0, __MAXPC)
  for __ti = 1, __lim do
    local __row = __PLOG[__ti]
    if __row then
      print("\0PT " .. __ti .. " " .. __row[1] .. " " .. tostring(__row[2]) .. " " .. tostring(__row[3])
        .. " " .. tostring(__row[4]) .. " " .. tostring(__row[5]) .. " " .. tostring(__row[6])
        .. " " .. tostring(__row[7]) .. " " .. tostring(__row[8]) .. " " .. tostring(__row[9]))
    end
  end
end
'''
src = src + trace_dump

# --- 4. head: globals + counters + minimal datatype prelude ---------------
dt = open(f'{REPO}/luraph-deob/runtime/datatypes.luau').read()
task_stub = r'''
-- log-only task stub: the payload may call task.cancel/defer/spawn; never
-- blocks, records the call, returns benign values.
__TASKCALLS = {}
task = setmetatable({}, {
  __index = function(_t, k)
    return function(...)
      __TASKCALLS[#__TASKCALLS + 1] = tostring(k)
      print("\0TK " .. tostring(k) .. " n" .. select("#", ...))
      if k == "wait" or k == "defer" or k == "delay" then return 0 end
      return nil
    end
  end,
})
Instance = setmetatable({}, { __index = function() return function() return nil end end })
game = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return function() return nil end end }) end })

-- generic wrapper capture: the payload VM builds {0=ref}-style alias tables
-- with lazy-decoder metatables via the global setmetatable (machine slot 78).
-- Wrap it transparently: record every (table, mt) pair, and log every
-- decoder __index invocation (wrapper ref | index | result class).
__SMCALLS = {}
__WRAPLOG = {}
__FTRACE = {FTRACE}
__FWN = 0
__WRAPPED = setmetatable({}, {__mode='k'})  -- weak keys
local __pack = table.pack
local __unpack = table.unpack
do
  -- identity-trace coroutine.wrap/create results (payload-held functions)
  -- the library table itself is read-only, so rebind the GLOBAL to a
  -- forwarding table with the two traced constructors overridden
  local __real_coro = coroutine
  local __rcw = __real_coro.wrap
  local __rcc = __real_coro.create
  local __coro2 = setmetatable({}, { __index = __real_coro })
  __coro2.wrap = function(f)
    local __co = __rcw(f)
    __FWN = __FWN + 1
    local __id = __FWN
    if __FTRACE then print("\0FW2 coro-w#" .. __id) end
    return function(...)
      if __FTRACE then print("\0FC2 coro-w#" .. __id .. " n=" .. select("#", ...)) end
      return __co(...)
    end
  end
  __coro2.create = function(f)
    local __co = __rcc(f)
    __FWN = __FWN + 1
    local __id = __FWN
    if __FTRACE then print("\0FW2 coro-c#" .. __id) end
    return __co
  end
  coroutine = __coro2
  local __rls = loadstring
  loadstring = function(s, chunk)
    local __f = __rls(s, chunk)
    -- log only; wrapping the returned closure would break setfenv/env identity
    if type(__f) == "function" and __FTRACE then
      __FWN = __FWN + 1
      print("\0FW2 ls#" .. __FWN .. " len=" .. tostring(#s))
    end
    return __f
  end
end
do
  local __real_sm = setmetatable
  local __seen_mt = setmetatable({}, { __mode = "k" })
  setmetatable = function(t, mt)
    local r = __real_sm(t, mt)
    local n = #__SMCALLS + 1
    if n <= 400 then
      __SMCALLS[n] = { t, mt }
      local __ref = nil
      if type(t) == "table" then __ref = rawget(t, 0) end
      local __ids = "?"
      if type(mt) == "table" then __ids = type(mt.__index) end
      print("\0SM " .. n .. " ref=" .. tostring(__ref) .. " idx=" .. __ids
        .. " tkeys=" .. tostring(type(t) == "table" and rawget(t, "n") or "-"))
    end
    if type(t) == "table" and __FTRACE then
      -- machine-table dump: log every function-valued slot with its address
      local __num = 0
      for _k, _v in pairs(t) do
        if type(_k) == "number" then __num = __num + 1 end
      end
      if __num >= 50 then
        for _k, _v in pairs(t) do
          if type(_v) == "function" then
            print("\0USLOT " .. tostring(_k) .. " addr=" .. tostring(_v))
          end
        end
        -- hook slot 38 (__VM): every call = one VM instance launch (root or
        -- per-proto factory creation). Log the 16 args (the proto's streams!)
        -- and the returned middle closure's address. Full raw stream dumps
        -- feed the offline simulator.
        local __o38 = rawget(t, 38)
        if type(__o38) == "function" then
          rawset(t, 38, function(...)
            __VMCALLN = (__VMCALLN or 0) + 1
            local __calln = __VMCALLN
            local __n = select("#", ...)
            local __parts = {}
            for __ai = 1, __n do
              local __av = select(__ai, ...)
              local __at = type(__av)
              if __at == "number" then
                __parts[__ai] = string.format("%.17g", __av)
              elseif __at == "table" then
                __parts[__ai] = "tbl#" .. tostring(__av):sub(10, 22)
              else
                __parts[__ai] = __at
              end
            end
            print("\0VMCALL n=" .. __n .. " args=" .. table.concat(__parts, " | "))
            -- full dumps
            for __ai = 1, __n do
              local __av = select(__ai, ...)
              if type(__av) == "table" then
                local __iswrap = (rawget(__av, 0) ~= nil and type(rawget(__av, 0)) == "table")
                local __keys = {}
                local __maxi = 0
                for _k2, _v2 in pairs(__av) do
                  if type(_k2) == "number" then
                    __keys[#__keys + 1] = _k2
                    if _k2 > __maxi then __maxi = _k2 end
                  end
                end
                if __iswrap then
                  local __ref = rawget(__av, 0)
                  print("\0VMDUMP c" .. __calln .. " a" .. __ai .. " WRAP ref=" .. tostring(__ref):sub(10, 22) .. " nkeys=" .. #__keys)
                  local __bk = {}
                  local __bkmax = 0
                  for _k2, _v2 in pairs(__ref) do
                    if type(_k2) == "number" then
                      __bk[#__bk + 1] = _k2
                      if _k2 > __bkmax then __bkmax = _k2 end
                    end
                  end
                  local __vals = {}
                  for __ei = 1, math.min(__bkmax, 260000) do
                    local __ev = __ref[__ei]
                    if __ev == nil then
                      __vals[__ei] = "?"
                    elseif type(__ev) == "number" then
                      __vals[__ei] = string.format("%.17g", __ev)
                    else
                      __vals[__ei] = type(__ev)
                    end
                  end
                  print("\0VMDUMP c" .. __calln .. " a" .. __ai .. " REF len=" .. __bkmax .. " vals=" .. table.concat(__vals, ","))
                else
                  local __vals = {}
                  for __ei = 1, math.min(__maxi, 260000) do
                    local __ev = rawget(__av, __ei)
                    if __ev == nil then
                      __vals[__ei] = "?"
                    elseif type(__ev) == "number" then
                      __vals[__ei] = string.format("%.17g", __ev)
                    else
                      __vals[__ei] = type(__ev)
                    end
                  end
                  print("\0VMDUMP c" .. __calln .. " a" .. __ai .. " TBL len=" .. __maxi .. " nkeys=" .. #__keys .. " vals=" .. table.concat(__vals, ","))
                end
              elseif type(__av) == "buffer" then
                local __bl = buffer.len(__av)
                local __h2 = {}
                for __bi = 0, math.min(__bl, 63) - 1 do
                  local __bv = buffer.readu8(__av, __bi)
                  __h2[#__h2 + 1] = string.format("%02x", __bv)
                end
                print("\0VMDUMP c" .. __calln .. " a" .. __ai .. " BUF len=" .. __bl .. " id=" .. tostring(__av):sub(10, 22) .. " head=" .. table.concat(__h2, ""))
              end
            end
            local __r = __pack(__o38(...))
            if type(__r[1]) == "function" then
              print("\0VMRET c" .. __calln .. " addr=" .. tostring(__r[1]))
            end
            return __unpack(__r, 1, __r.n)
          end)
          print("\0VMHOOK ok")
        end
      end
    end
    if type(mt) == "table" and type(mt.__index) == "function" and not __seen_mt[mt] then
      __seen_mt[mt] = true
      local __orig = mt.__index
      __DECMTS = __DECMTS or {}
      __DECMTS[#__DECMTS + 1] = { t, __orig, mt }
      mt.__index = function(w, i)
        local rv = __orig(w, i)
        local m = #__WRAPLOG + 1
        if m <= 4000 then
          local __ts
          if type(rv) == "number" then __ts = string.format("%.17g", rv)
          elseif type(rv) == "string" then
            -- hex-encode: single-line-safe (strings may contain newlines/quotes)
            local __h = (rv:sub(1, 20000)):gsub('.', function(ch)
              return string.format("%02x", ch:byte())
            end)
            __ts = "s:" .. tostring(#rv) .. ":h:" .. __h
          elseif type(rv) == "boolean" then
            __ts = rv and "b:1" or "b:0"
          elseif type(rv) == "table" then
            -- dump numeric entries (upvalue descriptor arrays etc.)
            local __tv = {}
            local __tn = 0
            for __ti = 1, 300 do
              local __tvv = rawget(rv, __ti)
              if __tvv == nil then break end
              if type(__tvv) == "number" then
                __tn = __ti
                __tv[__ti] = string.format("%.17g", __tvv)
              else
                __tv[__ti] = type(__tvv)
              end
            end
            __ts = "t:" .. __tn .. ":h:" .. table.concat(__tv, ",")
          else __ts = type(rv) end
          __WRAPLOG[m] = { tostring(rawget(w, 0)), tostring(i), __ts }
          print("\0WR " .. m .. " step=" .. tostring(__PC) .. " ref=" .. tostring(rawget(w, 0))
            .. " i=" .. tostring(i) .. " -> " .. __ts)
        end
        if __FTRACE and type(rv) == "function" then
          local __ref = tostring(rawget(w, 0))
          local __idx = tostring(i)
          local __of = rv
          rv = function(...)
            print("\0FC dec[" .. __ref .. "][" .. __idx .. "] n=" .. select("#", ...)
              .. " factory=" .. tostring(__of))
            local __r = __pack(__of(...))
            -- NOTE: never wrap the RETURN value (the materialized payload
            -- closure): op75 setfenv's it to the VM env, and a wrapper layer
            -- would swallow that, breaking the nested VM's environment.
            if type(__r[1]) == "function" then
              __FWN = __FWN + 1
              print("\0FW2 matc#" .. __FWN .. " from dec[" .. __ref .. "][" .. __idx .. "] addr=" .. tostring(__r[1]))
            end
            return __unpack(__r, 1, __r.n)
          end
          __WRAPPED[rv] = true
        end
        return rv
      end
    end
    return r
  end
end
'''
head = (
    '--!nocheck\n'
    f'__MAXPC = {MAXPC}\n'
    '__PLOG = {}\n'
    '__PC = 0\n'
    '__REGN = 0\n'
    '__PROBELO = 13085\n'
    '__PROBEHI = 13115\n'
    f'__RSNAP = {RSNAP}\n'
    f'__RSN = {RSN}\n'
    'local __DT = (function()\n' + dt + '\nend)()\n'
    'Vector2 = __DT.Vector2\n'
    'Vector3 = __DT.Vector3\n'
    'Color3 = __DT.Color3\n'
    'UDim = __DT.UDim\n'
    'UDim2 = __DT.UDim2\n'
    'Rect = __DT.Rect\n'
    'typeof = __DT.typeOf\n'
    + task_stub.replace('{FTRACE}', '1' if FTRACE else '0')
)
src = head + src

outdir = f'{REPO}/results/ptrace_99ba87'
os.makedirs(outdir, exist_ok=True)
outp = f'{outdir}/runner.luau'
open(outp, 'w', encoding='latin1').write(src)
print('->', outp, 'maxsteps', MAXPC, 'size', len(src))
