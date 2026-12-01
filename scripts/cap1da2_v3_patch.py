#!/usr/bin/env python3
"""cap1da2_v3_patch.py -- build cap1da2_v3 runner from cap1da2_deep runner.

Adds a debug.sethook instruction-count cap around the CHAIN call
(pcall(ret, buf)) so a hang dies with a full traceback instead of eating
the whole timeout window. Also prints the last __DF fetch quads before the
cap fires (the dispatch state at hang time).
"""
import os
import sys

SRC = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
       "cap1da2_deep/runner.luau")
OUTDIR = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
          "cap1da2_v3")

OLD = """if type(ret) == "function" then
    local ok2, ret2 = pcall(ret, buf)
    print("\\x01NESTED\\x01chain-ok=" .. tostring(ok2) .. " ret2=" .. typeof(ret2)
          .. " msg=" .. tostring(ret2):sub(1, 160))"""

NEW = """if type(ret) == "function" then
    local __HC = 0
    local __HARMED = false
    local function __hook()
        __HC = __HC + 1
        if __HC % 20000000 == 0 then
            print("\\x01HC\\x01" .. __HC)
        end
        if __HC > 400000000 then
            __HARMED = true
            error("HANGCAP:" .. __HC)
        end
    end
    debug.sethook(__hook, "", 1)
    local ok2, ret2 = pcall(ret, buf)
    debug.sethook()
    if __HARMED then
        print("\\x01NESTED\\x01HANGCAP fired at HC=" .. __HC)
        print("\\x01TB\\x01" .. tostring(debug.traceback("hang site", 2)))
        -- last 12 fetch quads before the hang
        local n = #__DF
        local tail = {}
        for i = math.max(1, n - 60), n do
            tail[#tail + 1] = tostring(__DF[i])
        end
        print("\\x01DFTAIL\\x01" .. table.concat(tail, ","))
        local m = #__DQ
        local dqtail = {}
        for i = math.max(1, m - 60), m do
            dqtail[#dqtail + 1] = tostring(__DQ[i])
        end
        print("\\x01DQTAIL\\x01" .. table.concat(dqtail, ","))
    end
    print("\\x01NESTED\\x01chain-ok=" .. tostring(ok2) .. " ret2=" .. typeof(ret2)
          .. " msg=" .. tostring(ret2):sub(1, 160))"""

os.makedirs(OUTDIR, exist_ok=True)
txt = open(SRC, encoding="latin-1").read()
assert OLD in txt, "pcall region not found"
new = txt.replace(OLD, NEW, 1)
outp = os.path.join(OUTDIR, "runner.luau")
open(outp, "w", encoding="latin-1", newline="\n").write(new)
print(f"wrote {outp} ({len(new)} bytes)")
