#!/usr/bin/env python3
"""cap1da2_v11_patch.py -- fast Q-pool capture for the s==94 (L8) program.

Patches the v10 instrumented chunk: at L8 dispatch step 1000 (deserialization
long done, Q fully populated), dumps the Q table (pairs: key/type/value,
strings as hex) plus the exact keys the executed op-28 slots read, then
exits via CAPTURE-DONE.  Run lasts seconds (FAST-DECODE compliant).
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v10/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v10/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v11"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

# op-28 executed slots read Q[_[J]] at slots 253/430/433/558; keys resolved
# at runtime from _[253] etc.
OLD = "if __C8%2000000==0 then "
NEW = (
    "if __C8==1000 then "
    "local function __qd()local __acc={}local __n4=0;"
    "for k3,v3 in pairs(Q) do __n4=__n4+1;"
    "__acc[__n4]=tostring(k3);__n4=__n4+1;"
    "__acc[__n4]=type(v3);__n4=__n4+1;"
    "__acc[__n4]=type(v3)=='string' and __HEXSTR(v3) or tostring(v3);"
    "if __n4>=3000 then print(table.concat(__acc,','))__acc={}__n4=0 end;"
    "end;"
    "if __n4>0 then print(table.concat(__acc,','))end;"
    "end;"
    "print('\\x01QDUMP\\x01');__qd();print('\\x01QEND\\x01');"
    "print('\\x01QKEYS\\x01'..tostring(_[253])..','..tostring(_[430])..',"
    "'..tostring(_[433])..','..tostring(_[558]));"
    "print('\\x01QSEL\\x01'..tostring(Q[_[253]])..','..tostring(Q[_[430]]).."
    "','..tostring(Q[_[433]])..','..tostring(Q[_[558]]));"
    "print('\\x01CAPTURE-DONE-Q\\x01');error('CAPTURE-DONE-Q');end;"
    "if __C8%2000000==0 then "
)
assert OLD in chunk, "marker not found"
chunk = chunk.replace(OLD, NEW, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1", newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
