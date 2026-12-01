#!/usr/bin/env python3
"""cap7_v5_patch.py -- script7 mode-112 dense-window capture, reachable window.

The v3 design (fixed window + one dump + stop) is reliable (multiple runs
reached 7-28M steps); the v4 checkpoint variant diverged at boot.  This
patch keeps the v3 architecture with:
  * CORRECT hook signature (p, D, o, s, b, A, t, u) -- v3 had a 9-param
    mismatch that shifted the recorded fields
  * window [1M..3M) of mode-112 steps (all observed runs reach >=7M)
  * steady dumps of j/o/s/b/A/t/u + the register file i at 3.1M
  * stop at 3.2M via S7-CAPTURE-DONE (~1.5s run, FAST-DECODE compliant)
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNSRC = REPO + "/work/zain20m/runs/cap7_v1/runner.luau"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
OUTDIR = REPO + "/work/zain20m/runs/cap7_v5"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(CHUNK, encoding="latin-1").read()

READ = "local D=j[p];"
rpos = chunk.index(READ, 74745)
chunk = chunk[:rpos] + READ + "__S7W(p,D,j,o,s,b,A,t,u,i);" + \
    chunk[rpos + len(READ):]

CEN = [
    (57908, "local D=o[p];", 184, "p"),
    (147402, "local D=s[V];", 192, "V"),
    (229497, "local H=j[r];", 56, "r"),
]
for pos, read, mode, ip in sorted(CEN, reverse=True):
    rpos = chunk.index(read, pos)
    inj = read + "__S7C(%d,%s,%s);" % (mode, ip, read.split("=")[1].rstrip(";"))
    chunk = chunk[:rpos] + inj + chunk[rpos + len(read):]

OLD = "while p do if e<=110 then"
chunk = chunk.replace(OLD, OLD + " __S7C(0,e,e);", 1)

runner = open(RUNSRC, encoding="latin-1").read()
HOOKS = """
__W7 = {}
__S7T = 0
__W0, __W1 = 1000000, 3000000
__S7W = function(p, D, j, o, s, b, A, t, u, i)
    __S7T = __S7T + 1
    if __S7T == __W0 then
        local okx, errx = pcall(function()
            return type(o), type(s), type(b), type(A), type(t), type(u)
        end)
        print("\x01S7TYPES\x01 " .. tostring(okx) .. " " .. tostring(errx))
        local okt, rt = pcall(function()
            return type(o) .. "," .. type(s) .. "," .. type(b) .. ","
                .. type(A) .. "," .. type(t) .. "," .. type(u)
        end)
        if okt then print("\x01S7TY\x01" .. rt) end
    end
    if __S7T >= __W0 and __S7T < __W1 then
        __W7[#__W7 + 1] = p
        __W7[#__W7 + 1] = D
    end
    if __S7T == __W1 + 50000 then
        local function __ad7(nm, arr)
            local ks = {}
            local n3 = 0
            for k2, v2 in pairs(arr) do
                ks[n3 + 1] = tostring(k2)
                ks[n3 + 2] = type(v2)
                ks[n3 + 3] = type(v2) == "string" and "hex" or tostring(v2)
                n3 = n3 + 3
                if n3 >= 2400 then
                    print("\\x01W7P\\x01" .. nm .. " " .. n3)
                    print(table.concat(ks, ","))
                    ks = {}
                    n3 = 0
                end
            end
            print("\\x01W7P\\x01" .. nm .. " " .. n3)
            if n3 > 0 then print(table.concat(ks, ",")) end
            print("\\x01W7E\\x01" .. nm)
        end
        __ad7("j", j)
        __ad7("o", o)
        __ad7("s", s)
        __ad7("b", b)
        __ad7("A", A)
        __ad7("t", t)
        __ad7("u", u)
        __ad7("i", i)
        print("\\x01W7N\\x01" .. #__W7)
        local acc = {}
        local na = 0
        for x = 1, #__W7 do
            na = na + 1
            acc[na] = tostring(__W7[x])
            if na >= 2000 then
                print(table.concat(acc, ","))
                acc = {}
                na = 0
            end
        end
        if na > 0 then print(table.concat(acc, ",")) end
        print("\\x01W7END\\x01")
        print("\\x01S7DONE\\x01")
        error("S7-CAPTURE-DONE")
    end
    if __S7T % 2000000 == 0 then
        print("\\x01S7C\\x01" .. __S7T)
    end
end
"""
marker = "__DQ = {}"
assert marker in runner
runner = runner.replace(marker, HOOKS + "\n" + marker, 1)

i = runner.index("[======[")
j = runner.index("]======]", i)
runner = runner[:i] + "[======[\n" + chunk + "\n" + runner[j:]

open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
