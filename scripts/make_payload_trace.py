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
              print("\0SV " .. __nm .. " " .. tostring(__kk) .. " " .. string.format("%.17g", __vv))
              __cnt += 1
              if __cnt > 300000 then break end
            end
          end
          print("\0SND " .. __nm .. " " .. __cnt)
        else
          print("\0SND " .. __nm .. " notable")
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
        if __rv ~= nil then print("\0RG " .. __ri .. " " .. type(__rv) .. " " .. __s2(__rv)) end
      end
      error("__TRACEEND")
    end
'''


def main():
    tag = sys.argv[1]
    maxsteps = sys.argv[2] if len(sys.argv) > 2 else '200000'
    deser = os.path.join(REPO, f'results/deser_{tag}/chunk_deser.luau')
    src = open(deser, encoding='latin1').read()
    outdir = os.path.join(REPO, f'results/ptrace_{tag}')
    os.makedirs(outdir, exist_ok=True)

    # env access proxy: log every global read through the VM env
    cm = 'local c=T();'
    ci = src.find(cm)
    if ci >= 0:
        proxy = ('local c=T();'
                 'local __RAWE=c;'
                 'c=setmetatable({},{__index=function(_t,_k) print("\\0EG " .. tostring(_k)) return __RAWE[_k] end,'
                 '__newindex=function(_t,_k,_v) __RAWE[_k]=_v end})')
        src = src[:ci] + proxy + src[ci + len(cm):]

    marker = 'while true do local B=N[T];'
    i = src.find(marker)
    if i < 0:
        sys.exit('VM loop marker not found')
    instr = ('while true do __PC=(__PC or 0)+1;' + DUMP_INLINE +
             'local B=N[T];'
             '__PLOG[__PC]={T,B,U[T],Q[T],X[T]};')
    src2 = src[:i] + instr + src[i + len(marker):]

    task_stub = r'''
-- Roblox task-library stub (trace-local): never blocks, records calls.
__TASKCALLS = {}
task = setmetatable({}, {
  __index = function(_t, k)
    return function(...)
      __TASKCALLS[#__TASKCALLS + 1] = tostring(k)
      local a, b = select(1, ...)
      if k == "wait" or k == "defer" or k == "delay" then return 0 end
      if type(a) == "function" then
        local c = coroutine.create(a)
        coroutine.resume(c, select(2, ...))
        return c
      end
      return nil
    end
  end,
})
'''
    head = (f'--!nocheck\n__MAXPC = {maxsteps}\n__PLOG = {{}}\n__PC = 0\n' + task_stub)
    j = src2.find('local __M = setmetatable')
    src2 = head + src2[:j] + src2[j:]

    tail_marker = 'print("\\0PHASE deser-start")'
    k = src2.find(tail_marker)
    assert k >= 0
    tail = r'''print("\0PHASE deser-start")
local __P = __M:o9()
print("\0PHASE deser-done payload=" .. type(__P))
local __r1 = table.pack(pcall(__P, buffer.create(0)))
print("\0PHASE stage1 ok=" .. tostring(__r1[1]) .. " n=" .. __r1.n .. " r1type=" .. type(__r1[2]))
local __VM = __r1[2]
if type(__VM) ~= "function" then
  print("\0PHASE stage1-not-fn")
else
  local __ok, __err = pcall(__VM, buffer.create(0))
  print("\0PHASE payload-done ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 120))
end
print("\0PSTEPS " .. tostring(__PC))
local __n = 0
for ii = 1, (__PC or 0) do
  local row = __PLOG[ii]
  if row then
    __n += 1
    print("\0PT " .. ii .. " " .. row[1] .. " " .. row[2] .. " " .. row[3] .. " " .. row[4] .. " " .. row[5])
  end
end
print("\0PTN " .. __n)
print("\0DONE")
'''
    src2 = src2[:k] + tail

    outp = os.path.join(outdir, 'runner_noluau.luau')
    open(outp, 'w', encoding='latin1').write(src2)
    # compose with roblox env prelude
    envp = os.path.join(REPO, 'scripts/roblox_env.luau')
    env = open(envp, encoding='latin1').read()
    full = os.path.join(outdir, 'runner.luau')
    open(full, 'w', encoding='latin1').write(env + src2)
    print('->', full, 'maxsteps', maxsteps)


if __name__ == '__main__':
    main()
