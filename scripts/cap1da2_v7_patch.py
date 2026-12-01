#!/usr/bin/env python3
"""cap1da2_v7_patch.py -- steady-state array dump build.

At L8-dispatch step 500M and step 3000M, dump the FULL main-proto arrays
(u,o,x,_,a,F,O) plus the constants pool A and string pool T -- the settled
self-decode state of the whole 8886-slot program. Later dumps vs earlier
ones identify slots still mutating (decode passes) vs settled program code.
All other caps unchanged.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v6/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v6/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v7"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLDL8 = (" __C8=(__C8 or 0)+1;if __C8>4000000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);error('LOOPCAP L8') end;"
         "if __C8%2000000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end; ")
NEWL8 = (" __C8=(__C8 or 0)+1;if __C8>6000000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);error('LOOPCAP L8') end;"
         "if __C8%2000000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end;"
         "if __C8==500000000 or __C8==3000000000 then "
         "local function __ad(nm,arr)__PD2[#__PD2+1]='ARR.'..nm;"
         "__PD2[#__PD2+1]=#arr;for i=1,#arr do "
         "__PD2[#__PD2+1]=tostring(arr[i])end;end;"
         "__PD2={'DUMPSTEP='..__C8};"
         "__ad('u',u)__ad('o',o)__ad('x',x)__ad('_',_)"
         "__ad('a',a)__ad('F',F)__ad('O',O);"
         "if type(A)=='table' then __PD2[#__PD2+1]='ACOUNT';"
         "__PD2[#__PD2+1]=#A;for i2=1,#A do local cv=A[i2];"
         "__PD2[#__PD2+1]=type(cv);__PD2[#__PD2+1]=type(cv)=='string' "
         "and __HEXSTR(cv) or tostring(cv);end;end;"
         "if type(T)=='table' then __PD2[#__PD2+1]='TCOUNT';"
         "__PD2[#__PD2+1]=#T;for i2=1,#T do local cv=T[i2];"
         "__PD2[#__PD2+1]=type(cv);__PD2[#__PD2+1]=type(cv)=='string' "
         "and __HEXSTR(cv) or tostring(cv);end;end;"
         "print('\\x01DUMP\\x01'..#__PD2);"
         "local __acc={}local __na=0;"
         "for __i=1,#__PD2 do __na=__na+1;__acc[__na]=__PD2[__i];"
         "if __na>=2000 then print(table.concat(__acc,','))__acc={}__na=0 end;"
         "end;if __na>0 then print(table.concat(__acc,','))end;"
         "print('\\x01DUMPEND\\x01');end; ")
assert OLDL8 in chunk
newchunk = chunk.replace(OLDL8, NEWL8, 1)

# __HEXSTR must exist in the runner scope; the runner defines it for PD dumps.
runner = open(RUNSRC, encoding="latin-1").read()
assert "__HEXSTR" in runner
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + newchunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(newchunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
