#!/usr/bin/env python3
"""cap1da2_v12_patch.py -- steady-state Q-pool capture for the s==94 program.

At the existing steady dump point (L8 step 302M) ALSO dumps the full Q table
(pairs: key/type/value, strings hex) so op-28 style Q-pool loads become
concrete constants for the lift.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v10/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v10/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v12"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLD = "if __C8==302000000 or __C8==1002000000 then "
NEW = (
    "if __C8==302000000 then "
    "local function __qd2()local __acc={}local __n4=0;"
    "for k3,v3 in pairs(Q) do __n4=__n4+1;"
    "__acc[__n4]=tostring(k3);__n4=__n4+1;"
    "__acc[__n4]=type(v3);__n4=__n4+1;"
    "__acc[__n4]=type(v3)=='string' and __HEXSTR(v3) or tostring(v3);"
    "if __n4>=3000 then print('\\x01QR\\x01'..table.concat(__acc,','))"
    "__acc={}__n4=0 end;end;"
    "if __n4>0 then print('\\x01QR\\x01'..table.concat(__acc,','))end;"
    "end;"
    "print('\\x01QFULL\\x01');__qd2();print('\\x01QFULLEND\\x01');end;"
    "if __C8==302000000 or __C8==1002000000 then "
)
assert OLD in chunk, "steady marker not found"
chunk = chunk.replace(OLD, NEW, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1", newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
