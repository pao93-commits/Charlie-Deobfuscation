#!/usr/bin/env python3
"""cap7_v2_patch.py -- script7 mode-census instrumented runner.

Injects a lightweight step counter (__S7C) into every dispatch loop of the
script7 deob chunk (8 mode loops + the outer table-driven loop).  The census
identifies which interpreter loops actually execute and how hot they are,
so the deep-window capture can target the right one.  Counter prints force
stdout flushes so progress is visible despite block buffering.
"""
import os
import re

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNSRC = REPO + "/work/zain20m/runs/cap7_v1/runner.luau"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
OUTDIR = REPO + "/work/zain20m/runs/cap7_v2"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(CHUNK, encoding="latin-1").read()

# mode-loop census hooks (loop id, ip var, dispatch var)
HOOKS = [
    (57908, "local D=o[p];", 184, "p"),
    (74745, "local D=j[p];", 112, "p"),
    (147402, "local D=s[V];", 192, "V"),
    (156718, "local D=J[V];", 184, "V"),
    (165429, "local p=s[V];", 147, "V"),
    (174848, "local H=s[V];", 135, "V"),
    (182003, "local H=s[V];", 43, "V"),
    (229497, "local H=j[r];", 56, "r"),
]
for pos, read, mode, ip in sorted(HOOKS, reverse=True):
    rpos = chunk.index(read, pos)          # the read follows the loop head
    assert rpos - pos < 60, "read too far from loop head at %d" % pos
    inj = read + "__S7C(%d,%s,%s);" % (mode, ip, read.split("=")[1].rstrip(";"))
    chunk = chunk[:rpos] + inj + chunk[rpos + len(read):]

# outer table-driven loop census (e = outer opcode)
OLD = "while p do if e<=110 then"
assert OLD in chunk
chunk = chunk.replace(OLD, OLD + " __S7C(0,e,e);", 1)

# runner: __S7C census implementation
runner = open(RUNSRC, encoding="latin-1").read()
CENSUS = """
__S7T = 0
__S7MODE = {}
__S7NEXT = 2000000
__S7CAP = 80000000
__S7C = function(mode, ip, dv)
    __S7T = __S7T + 1
    __S7MODE[mode] = (__S7MODE[mode] or 0) + 1
    if __S7T >= __S7NEXT then
        __S7NEXT = __S7NEXT + 2000000
        local parts = {}
        for k, v in pairs(__S7MODE) do
            parts[#parts + 1] = tostring(k) .. ":" .. tostring(v)
        end
        print("\\x01S7C\\x01" .. tostring(__S7T) .. " modes " ..
              table.concat(parts, " "))
    end
    if __S7T > __S7CAP then
        print("\\x01S7CAP\\x01")
        error("S7-CAPTURE-DONE")
    end
end
"""
marker = "__DQ = {}"
assert marker in runner
runner = runner.replace(marker, CENSUS + "\n" + marker, 1)

# re-embed the chunk
i = runner.index("[======[")
j = runner.index("]======]", i)
runner = runner[:i] + "[======[\n" + chunk + "\n" + runner[j:]

open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
