#!/usr/bin/env python3
"""cap1da2_v8_patch.py -- corrected instrumentation for the s==94 dispatch:
  * tracer prints the REAL opcode z=_[J] plus all four operand values
  * dumps the FULL opcode array `_` at fixed steps (300M and 2500M)
  * also dumps u/o/x again (activation identity check)
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v7/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v7/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v8"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLDTR = ("if __C8%2000000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end;")
NEWDUMP = ("if __C8==300000000 or __C8==2500000000 then "
           "local function __ad(nm,arr)__PD2[#__PD2+1]='ARR.'..nm;"
           "__PD2[#__PD2+1]=#arr;for i=1,#arr do "
           "__PD2[#__PD2+1]=tostring(arr[i])end;end;"
           "__PD2={'DUMPSTEP='..__C8};"
           "__ad('z',_)__ad('u',u)__ad('o',o)__ad('x',x);"
           "print('\\x01DUMP\\x01'..#__PD2);"
           "local __acc={}local __na=0;"
           "for __i=1,#__PD2 do __na=__na+1;__acc[__na]=__PD2[__i];"
           "if __na>=2000 then print(table.concat(__acc,','))__acc={}__na=0 end;"
           "end;if __na>0 then print(table.concat(__acc,','))end;"
           "print('\\x01DUMPEND\\x01');end; ")
NEWTR = ("if __C8%2000000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='.._[J]..' u='..u[J]"
         "..' o='..o[J]..' x='..x[J]);end;" + NEWDUMP)
assert OLDTR in chunk, "v7 tracer not found"
newchunk = chunk.replace(OLDTR, NEWTR, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + newchunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(newchunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
