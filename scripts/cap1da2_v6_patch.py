#!/usr/bin/env python3
"""cap1da2_v6_patch.py -- long-window execution build:
* L8 (familyA dispatch) cap raised to 4G steps, tracer every 2M steps
* nested-VM FETCHCAP raised 60000 -> 5,000,000 (NF progress every 1M)
* all other loop caps kept (they guard true hangs)
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v5/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v5/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v6"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLDL8 = (" __C8=(__C8 or 0)+1;if __C8>120000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);error('LOOPCAP L8') end;"
         "if __C8%200000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end; ")
NEWL8 = (" __C8=(__C8 or 0)+1;if __C8>4000000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);error('LOOPCAP L8') end;"
         "if __C8%2000000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end; ")
assert OLDL8 in chunk
chunk = chunk.replace(OLDL8, NEWL8, 1)

OLDFC = "__NF>60000 then print('\\x01NBUF\\x01'..buffer.len(N[5]))"
NEWFC = ("__NF>5000000 then "
         "if __NF%1000000>=0 and __NF==5000000 then "
         "print('\\x01NF\\x01'..__NF) end;"
         "print('\\x01NBUF\\x01'..buffer.len(N[5]))")
assert OLDFC in chunk
chunk = chunk.replace(OLDFC, NEWFC, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
