#!/usr/bin/env python3
"""cap7_v4_patch.py -- checkpointed dense capture for the script7 mode-112 loop.

The mode-112 program's run length varies (7M-28M steps) with shim-state
divergence, so fixed windows are unreliable.  This patch:
  * at 2M steps: dumps the operand arrays (j/o/s/b/A/t/u) + the register
    file i (capped) -- their post-decode steady state
  * records every step's quad from 2M onward; every 2M steps prints the
    completed 2M-step checkpoint (~2.5MB each); the LAST COMPLETE
    CHECKPOINT before the program errors = the analysis window
  * keeps the census hooks for the other loops
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNSRC = REPO + "/work/zain20m/runs/cap7_v1/runner.luau"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
OUTDIR = REPO + "/work/zain20m/runs/cap7_v4"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(CHUNK, encoding="latin-1").read()

READ = "local D=j[p];"
rpos = chunk.index(READ, 74745)
chunk = chunk[:rpos] + READ + "__S7W(p,D,o,s,b,A,t,u);" + \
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
__S7NEXT = 500000
__CKPT = 0
local function __ad7(nm, arr)
    local ks = {}
    local n3 = 0
    for k2, v2 in pairs(arr) do
        n3 = n3 + 1
        ks[n3] = tostring(k2)
        ks[n3 + 1] = type(v2)
        ks[n3 + 2] = type(v2) == "string" and "hex" or tostring(v2)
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
__S7W = function(p, D, o, s, b, A, t, u)
    __S7T = __S7T + 1
    if __S7T == 1 then
        print("\\x01S7WFIRST\\x01 p=" .. tostring(p) .. " D=" .. tostring(D))
    end
    if __S7T >= __S7NEXT then
        -- print the completed checkpoint [prev, cur)
        print("\\x01W7N\\x01" .. __S7T .. " " .. #__W7)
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
        __W7 = {}
        __CKPT = __CKPT + 1
        print("\\x01W7CK\x01" .. __CKPT)
        __ad7("j", j)
        __ad7("o", o)
        __ad7("s", s)
        __ad7("b", b)
        __ad7("A", A)
        __ad7("t", t)
        __ad7("u", u)
        __S7NEXT = __S7NEXT + 500000
        if __S7T >= 20000000 then
            print("\\x01S7DONE\\x01")
            error("S7-CAPTURE-DONE")
        end
    end
    __W7[#__W7 + 1] = p
    __W7[#__W7 + 1] = D
    __W7[#__W7 + 1] = o[p]
    __W7[#__W7 + 1] = s[p]
    __W7[#__W7 + 1] = b[p]
    __W7[#__W7 + 1] = A[p]
    __W7[#__W7 + 1] = t[p]
    __W7[#__W7 + 1] = u[p]
end
"""
marker = "__DQ = {}"
assert marker in runner
runner = runner.replace(marker, HOOKS + "\n" + marker, 1)

i = runner.index("[======[")
j = runner.index("]======]", i)
runner = runner[:i] + "[======[\n" + chunk + "\n" + runner[j:]
runner = runner.replace(
    'local ok, ret = pcall(fn, buf)',
    'local ok, ret = xpcall(fn, debug.traceback, buf)')
runner = runner.replace(
    'print("\\x01NESTED\\x01boot-ok=" .. tostring(ok) .. " ret=" .. typeof(ret))',
    'print("\\x01NESTED\\x01boot-ok=" .. tostring(ok) .. " ret=" .. typeof(ret))\n'
    'if not ok then print("\\x01TB\\x01" .. tostring(ret)) end')

open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
