#!/usr/bin/env python3
"""cap1da2_v4_patch.py -- build cap1da2_v4: the deep instrumented chunk with
per-loop iteration caps on every top-level `while` loop (each cap names its
loop id and prints a short traceback), so a shim-state hang dies in seconds
with the exact hang-loop identity instead of eating the timeout.

The runner is unchanged apart from the sethook block removal (debug.sethook
is nil in bin/luau).
"""
import os
import re

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC_DIR = REPO + "/work/zain20m/runs/cap1da2_deep"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v4"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC_DIR + "/instrumented_chunk.luau",
             encoding="latin-1").read()

# 1) cap every `while X do` (X = true or a name) not already instrumented.
pat = re.compile(r"while (true|[A-Za-z]) do")
seen = {}
out = []
pos = 0
lid = 0
for m in pat.finditer(chunk):
    text = m.group(0)
    if "__CAP" in chunk[max(0, m.end() - 200):m.end()]:
        continue  # already capped (OUTERCAP sites)
    lid += 1
    cap = (" __C%d=(__C%d or 0)+1;if __C%d>8000000 then "
           "print('\\x01CAP\\x01L%d i='..__C%d);"
           "error('LOOPCAP L%d') end; " % (lid, lid, lid, lid, lid, lid))
    out.append(chunk[pos:m.end()])
    out.append(cap)
    pos = m.end()
out.append(chunk[pos:])
newchunk = "".join(out)
print(f"capped {lid} while-loops")

# 2) strip the debug.sethook block from the runner (nil in bin/luau)
runner = open(SRC_DIR + "/runner.luau", encoding="latin-1").read()
runner = runner.replace("debug.sethook(__hook, \"\", 1)\n", "")
runner = runner.replace("debug.sethook()\n", "")

open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(newchunk)

# 3) splice the new chunk into the runner (it is embedded in [======[ @@CHUNK@@ ]======])
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + newchunk + "\n" + runner[end:]
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
