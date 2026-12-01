#!/usr/bin/env python3
"""cap1da2_v14_patch.py -- behavioral probes for the Q helper functions.

At the steady point, probes the Q functions the program calls
(Q[7], Q[22], Q[31], Q[66] = main-cycle buffer ops; plus a battery of the
boot-phase Q keys) with controlled test buffers and prints the results,
identifying read/write semantics and widths.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v10/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v10/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v14"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLD = "if __C8==302000000 or __C8==1002000000 then "
NEW = r"""
if __C8==302000000 then
print('\x01PROBE\x01');
local function hx(b)
  local a={}for i=0,math.min(buffer.len(b),24)-1 do
  a[#a+1]=string.format('%02x',buffer.readu8(b,i))end
  return table.concat(a)
end
local function mkbuf()
  local b=buffer.create(16)
  for i=0,15 do buffer.writeu8(b,i,(i*7+11)%256) end
  return b
end
local KEYS={7,22,31,66,20,36,37,97,99,13,39,113,43,21,94,59,28,16,23,72,34,85,15,93,90,76,73,127}
for _,k in ipairs(KEYS) do
  local fn=Q[k]
  if type(fn)~='function' then
    print('\x01PR\x01'..k..','..type(fn));continue
  end
  -- probe 1: (buf, 0)
  local b=mkbuf()
  local ok,r1,r2=pcall(fn,b,0)
  print('\x01PR\x01'..k..',2arg,'..tostring(ok)..','..tostring(r1)..','..tostring(r2)..',buf='..hx(b))
  -- probe 2: (buf, 0, 171)
  b=mkbuf()
  ok,r1,r2=pcall(fn,b,0,171)
  print('\x01PR3\x01'..k..','..tostring(ok)..','..tostring(r1)..','..tostring(r2)..',buf='..hx(b))
  -- probe 3: (buf, 4)
  b=mkbuf()
  ok,r1,r2=pcall(fn,b,4)
  print('\x01PR4\x01'..k..','..tostring(ok)..','..tostring(r1)..','..tostring(r2)..',buf='..hx(b))
end
print('\x01PROBEEND\x01');
end;
if __C8==302000000 or __C8==1002000000 then """
assert OLD in chunk, "steady marker"
chunk = chunk.replace(OLD, NEW, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1", newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
