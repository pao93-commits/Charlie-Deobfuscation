#!/usr/bin/env python3
"""cap1da2_v5_patch.py -- v4 chunk with the L8 (familyA interpreter dispatch)
loop upgraded to a progress tracer: every 200k dispatch steps print
(i, J, z=u[J], o[J], x[J], _[J]) so we can tell program progress from a
shim-state spin. Cap raised to 120M steps; all other loop caps unchanged.
"""
import re

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v4/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v4/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v5"
import os
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

L8CAP = (" __C8=(__C8 or 0)+1;if __C8>8000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);"
         "error('LOOPCAP L8') end; ")
assert L8CAP in chunk
NEWL8 = (" __C8=(__C8 or 0)+1;if __C8>120000000 then "
         "print('\\x01CAP\\x01L8 i='..__C8);error('LOOPCAP L8') end;"
         "if __C8%200000==0 then "
         "print('\\x01L8\\x01'..__C8..' J='..J..' z='..u[J]..' o='..o[J]"
         "..' x='..x[J]..' _='.._[J]);end; ")
newchunk = chunk.replace(L8CAP, NEWL8, 1)
print("L8 tracer installed:", NEWL8.strip()[:60], "...")

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + newchunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(newchunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
