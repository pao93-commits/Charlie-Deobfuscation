#!/usr/bin/env python3
"""cap7_v1_patch.py -- script7 nested-VM boot probe runner.

Takes the proven 1da2 v10 capture runner and swaps CHUNK/HEX to script7
(deob chunk 238338B + VM data buffer 1348584B).  All 1da2-specific chunk
instrumentation disappears with the chunk swap; the runner-level shims,
__MISS capture and ser() dumps stay.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v10/runner.luau"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
HEX = "/tmp/script7_vmbuf.hex"
OUTDIR = REPO + "/work/zain20m/runs/cap7_v1"
os.makedirs(OUTDIR, exist_ok=True)

runner = open(RUNSRC, encoding="latin-1").read()
chunk = open(CHUNK, encoding="latin-1").read().strip("\n")
hexdata = open(HEX).read().strip()

# replace the CHUNK embed
i = runner.index("[======[")
j = runner.index("]======]", i)
runner = runner[:i] + "[======[\n" + chunk + "\n" + runner[j:]

# replace the HEX embed (the next [======[ after the first close)
i2 = runner.index("[======[", j)
j2 = runner.index("]======]", i2)
runner = runner[:i2] + "[======[\n" + hexdata + "\n" + runner[j2:]

open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
