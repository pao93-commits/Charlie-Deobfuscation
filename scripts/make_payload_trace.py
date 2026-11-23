#!/usr/bin/env python3
"""make_payload_trace.py -- build a payload-VM trace harness for 5e5dcf.

Instruments the payload VM loop (while true do local B=N[T]) with a step
counter + pc/op trace and a step-limit abort that dumps the mutated streams
INLINE (the loop body can see N,Q,P,U,X,o as upvalues), then catches the
abort at top level and prints the trace rows.

Usage: python3 scripts/make_payload_trace.py <tag> [maxsteps]
Output: results/ptrace_<tag>/runner.luau
"""
import os, sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'

DUMP_INLINE = r'''
    if __PC > __MAXPC or __REGDUMP then
      local __names = {"N","Q","P","U","X","o","b","S"}
      for __ni = 1, #__names do
        local __nm = __names[__ni]
        local __tb = ({N=N,Q=Q,P=P,U=U,X=X,o=o,b=b,S=S})[__nm]
        if type(__tb) == "table" then
          local __cnt = 0
          for __kk, __vv in pairs(__tb) do
            if type(__vv) == "number" then
              print("\\0SV " .. __nm .. " " .. tostring(__kk) .. " " .. string.format("%.17g", __vv))
              __cnt += 1
              if __cnt > 300000 then break end
            end
          end
          print("\\0SND " .. __nm .. " " .. __cnt)
        else
          print("\\0SND " .. __nm .. " notable")
        end
      end
      local function __s2(v)
        local t = type(v)
        if t == "number" then return string.format("%.17g", v)
        elseif t == "string" then return string.format("%q", v:sub(1, 80))
        elseif t == "table" then return "tbl#" .. tostring(v):sub(1, 12)
        elseif t == "function" then return "fn#" .. tostring(v):sub(1, 12)
        elseif t == "buffer" then return "buf" .. buffer.len(v)
        else return t end
      end
      for __ri = 1, 420 do
        local __rv = s[__ri]
        if __rv ~= nil then print("\\0RG " .. __ri .. " " .. type(__rv) .. " " .. __s2(__rv)) end
      end
      error("__TRACEEND")
    end
'''


def main():
    tag = sys.argv[1]
    maxsteps = sys.argv[2] if len(sys.argv) > 2 else '200000'
    # entry: --entry NAME, else machine_<tag>/meta.json entry_candidates[0]
    entry = None
    av = sys.argv[3:]
    if '--entry' in av:
        entry = av[av.index('--entry') + 1]
    if not entry:
        import json as _json
        mp = os.path.join(REPO, f'results/machine_{tag}/meta.json')
        if os.path.exists(mp):
            entry = _json.load(open(mp)).get('entry_candidates', [None])[0]
    if not entry:
        sys.exit('no entry found')
    deser = os.path.join(REPO, f'results/deser_{tag}/chunk_deser.luau')
    src = open(deser, encoding='latin1').read()
    outdir = os.path.join(REPO, f'results/ptrace_{tag}')
    os.makedirs(outdir, exist_ok=True)


    # env access proxy: log every global read through the VM env
    cm = 'local c=T();'
    BS = chr(92)

    ci = src.find(cm)
    if ci >= 0:
        proxy = ('local c=T(); '
                 'local __RAWE=c; '
                 'c=setmetatable({},{__index=function(_t,_k) '
                 'local __v0 = __RAWE[_k] '
                 'if type(__v0) == "function" then '
                 'return function(...) '
                 'local __r0 = table.pack(__v0(...)) '
                 'local __pp = {} '
                 'for __i0 = 1, select("#", ...) do __pp[#__pp+1] = tostring((select(__i0, ...))):sub(1, 48) end '
                 'print("' + BS + '0EC " .. tostring(_k) .. "(" .. table.concat(__pp, ",") .. ") -> " .. tostring(__r0[1]):sub(1, 72)) '
                 'return table.unpack(__r0, 1, __r0.n) '
                 'end '
                 'end '
                 'print("' + BS + '0EG " .. tostring(_k)) '
                 'return __v0 end, '
                 '__newindex=function(_t,_k,_v) __RAWE[_k]=_v end})')
        src = src[:ci] + proxy + src[ci + len(cm):]

    # guard the three stream-morph loops against runaway counts
    for tag_, needle, cntv in (
        ('82', 'else V,J=X[T],Q[T]+1;for Z=1,U[T],1 do', 'U[T]'),
        ('83', 'for Z=1,X[T],1 do V=t(E(V,(D(V,13))),536870911);V=E(V,(k(V,13)));V=t(E(V,(D(V,14))),536870911);Q[J]=E(Q[J],(t(k(V,0),127)));U[J]=E(U[J],(t(k(V,7),127)));X[J]=E(X[J],(t(k(V,14),127)));N[J]=E(N[J],(t(k(V,21),127)));J=J+1;end;N[T]=94;end;end;else V,J=X[T],Q[T]+1;',
         None),
        ('15', 'else V,J=(E(U[T],(t(E(y,(t(k(y,29),7))),536870911)))),Q[T]+1;for Z=1,X[T],1 do', 'X[T]'),
    ):
        if tag_ == '82':
            i82 = src.find('else V,J=X[T],Q[T]+1;for Z=1,U[T],1 do')
            if i82 >= 0:
                guard = ('if U[T]>200000 then error("__BIG82 pc="..T.." c="..U[T].." s="..Q[T].." sd="..X[T]) end;')
                src = src[:i82] + 'else ' + guard + 'V,J=X[T],Q[T]+1;for Z=1,U[T],1 do' + src[i82 + len('else V,J=X[T],Q[T]+1;for Z=1,U[T],1 do'):]
        elif tag_ == '83':
            i83 = src.find('else if B==83 then V,J=(E(U[T],(t(E(W,(t(k(W,29),7))),536870911)))),Q[T]+1;for Z=1,X[T],1 do')
            if i83 >= 0:
                anchor = 'V,J=(E(U[T],(t(E(W,(t(k(W,29),7))),536870911)))),Q[T]+1;for Z=1,X[T],1 do'
                guard = ('if X[T]>200000 then error("__BIG83 pc="..T.." c="..X[T].." s="..Q[T].." sd="..U[T]) end;')
                src = src[:i83] + 'else if B==83 then ' + guard + anchor + src[i83 + len('else if B==83 then ' + anchor):]
        elif tag_ == '15':
            i15 = src.find('else V,J=(E(U[T],(t(E(y,(t(k(y,29),7))),536870911)))),Q[T]+1;for Z=1,X[T],1 do')
            if i15 >= 0:
                anchor = 'V,J=(E(U[T],(t(E(y,(t(k(y,29),7))),536870911)))),Q[T]+1;for Z=1,X[T],1 do'
                guard = ('if X[T]>200000 then error("__BIG15 pc="..T.." c="..X[T].." s="..Q[T].." sd="..U[T]) end;')
                src = src[:i15] + 'else ' + guard + anchor + src[i15 + len('else ' + anchor):]

    marker = 'while true do local B=N[T];'
    i = src.find(marker)
    if i < 0:
        marker = None  # generic mode: guards on all loops only
    if marker:
        instr = ('while true do __PC=(__PC or 0)+1;' + DUMP_INLINE +
                 'local B=N[T];'
                 '__PLOG[__PC]={T,B,U[T],Q[T],X[T]};')
        src2 = src[:i] + instr + src[i + len(marker):]
    else:
        src2 = src

    task_stub = r'''
-- Roblox task-library stub (trace-local): never blocks, records calls.
__TASKCALLS = {}
task = setmetatable({}, {
  __index = function(_t, k)
    return function(...)
      __TASKCALLS[#__TASKCALLS + 1] = tostring(k)
      print("\\0TK " .. tostring(k) .. " n" .. select("#", ...))
      -- log-only: never execute spawned bodies (they may loop forever
      -- inside one VM step); wait/defer/delay return 0.
      if k == "wait" or k == "defer" or k == "delay" then return 0 end
      return nil
    end
  end,
})
'''
    # instrument every remaining (factory/nested) while-true loop with a
    # shared iteration guard -- the first loop to blow the budget errors out
    # with its loop id, pinpointing the runaway closure.  The mode-dispatch
    # loops (A==215/206/130) get full pc/op trace logging.
    import re as _re
    main_pos = src2.find('while true do __PC=')
    mode_loops = {}
    for name, sig in (('215', 'while true do local i=Q[T];'),
                      ('206', None), ('130', None)):
        j = src2.find(sig) if sig else -1
        if j >= 0:
            mode_loops[j] = name
    _parts = []
    _idx = 0
    _lid = 0
    for _m in _re.finditer(r'while true do', src2):
        _parts.append(src2[_idx:_m.end()])
        if _m.start() == main_pos:
            pass  # main VM loop already instrumented
        elif _m.start() in mode_loops:
            nm = mode_loops[_m.start()]
            _parts.append(
                f' __NPC=(__NPC or 0)+1;'
                f'if __NPC<=__MAXNTRACE then __NPLOG[__NPC]={{T,Q[T],U[T],X[T]}} end;'
                f'if __NPC>__MAXNTRACE then error("__NTRACE {nm} done") end;')
        else:
            _lid += 1
            _parts.append(
                f' __NPC=(__NPC or 0)+1;if __NPC>50000000 then error("__NLOOP {_lid}") end;')
        _idx = _m.end()
    _parts.append(src2[_idx:])
    src2 = ''.join(_parts)

    head = (f'--!nocheck\n__MAXPC = {maxsteps}\n__MAXNTRACE = 1500000\n__NPLOG = {{}}\n__PLOG = {{}}\n__PC = 0\n' + task_stub)
    j = src2.find('local __M = setmetatable')
    src2 = head + src2[:j] + src2[j:]

    tail_marker = 'print("\\0PHASE deser-start")'
    k = src2.find(tail_marker)
    assert k >= 0
    tail = r'''print("\\0PHASE deser-start")
local __P = __M:''' + str(entry) + '''()
print("\\0PHASE deser-done payload=" .. type(__P))
local __r1 = table.pack(pcall(__P, buffer.create(0)))
print("\\0PHASE stage1 ok=" .. tostring(__r1[1]) .. " n=" .. __r1.n .. " err=" .. tostring(__r1[2]):sub(1, 200))
local __VM = __r1[2]
if type(__VM) ~= "function" then
  print("\\0PHASE stage1-not-fn")
else
  local __ok, __err = pcall(__VM, buffer.create(0))
  print("\\0PHASE payload-done ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 120))
end
print("\\0PSTEPS " .. tostring(__PC))
local __n = 0
for ii = 1, (__PC or 0) do
  local row = __PLOG[ii]
  if row then
    __n += 1
    print("\\0PT " .. ii .. " " .. row[1] .. " " .. row[2] .. " " .. row[3] .. " " .. row[4] .. " " .. row[5])
  end
end
print("\\0PTN " .. __n)
local __nn = 0
for ii = 1, __MAXNTRACE + 1 do
  local row = __NPLOG[ii]
  if row then
    __nn += 1
    print("\\0NT " .. ii .. " " .. row[1] .. " " .. row[2] .. " " .. row[3] .. " " .. row[4])
  end
end
print("\\0NTN " .. __nn)
print("\\0DONE")
'''
    src2 = src2[:k] + tail

    outp = os.path.join(outdir, 'runner_noluau.luau')
    open(outp, 'w', encoding='latin1').write(src2)
    # compose with roblox env prelude
    envp = os.path.join(REPO, 'scripts/roblox_env.luau')
    env = open(envp, encoding='latin1').read()
    extrap = os.path.join(REPO, 'scripts/roblox_env_extras.luau')
    env += open(extrap, encoding='latin1').read()
    full = os.path.join(outdir, 'runner.luau')
    open(full, 'w', encoding='latin1').write(env + src2)
    print('->', full, 'maxsteps', maxsteps)


if __name__ == '__main__':
    main()
