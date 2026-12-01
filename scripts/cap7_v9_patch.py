#!/usr/bin/env python3
"""cap7_v9_patch.py -- H-pool probe for the script7 mode-112 program.

The mode-112 loop's calls (ops 40/85) get their callees via op 68
(i[o[p]] = H[b[p]]).  This patch dumps H's pairs and behaviorally probes
the H entries the program actually loads, with test buffers, to identify
read/write semantics and widths.  Same probe battery as cap1da2_v14.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNSRC = REPO + "/work/zain20m/runs/cap7_v1/runner.luau"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
OUTDIR = REPO + "/work/zain20m/runs/cap7_v9"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(CHUNK, encoding="latin-1").read()

READ = "local D=j[p];"
rpos = chunk.index(READ, 74745)
chunk = chunk[:rpos] + READ + "__S7H(p,D,j,o,s,b,A,t,u,i,H);" + \
    chunk[rpos + len(READ):]

runner = open(RUNSRC, encoding="latin-1").read()
HOOKS = r"""
__HKEYS = {}
__HT = 0
__HDONE = false
__S7H = function(p, D, j, o, s, b, A, t, u, i, H)
    __HT = __HT + 1
    if not __HDONE then
        __HDONE = true
        local function __ad7(nm, arr)
            local ks = {}
            local n3 = 0
            for k2, v2 in pairs(arr) do
                ks[n3 + 1] = tostring(k2)
                ks[n3 + 2] = type(v2)
                ks[n3 + 3] = type(v2) == "string" and "hex" or tostring(v2)
                n3 = n3 + 3
                if n3 >= 7200 then
                    print("\x01HP\x01" .. nm .. " " .. n3)
                    print(table.concat(ks, ","))
                    ks = {}
                    n3 = 0
                end
            end
            print("\x01HP\x01" .. nm .. " " .. n3)
            if n3 > 0 then print(table.concat(ks, ",")) end
            print("\x01HE\x01" .. nm)
        end
        __ad7("H", H)
        -- behavioral probes for the function entries
        local function hx(bb)
            local a = {}
            for x = 0, math.min(buffer.len(bb), 24) - 1 do
                a[#a + 1] = string.format("%02x", buffer.readu8(bb, x))
            end
            return table.concat(a)
        end
        local function mkbuf()
            local bb = buffer.create(16)
            for x = 0, 15 do
                buffer.writeu8(bb, x, (x * 7 + 11) % 256)
            end
            return bb
        end
        for k, v in pairs(H) do
            if type(v) == "function" and tostring(k) == "115" then
                local b0 = mkbuf()
                local ok1, r1, r2 = pcall(v, b0, 0)
                print("\x01HPF\x01" .. tostring(k) .. ",2arg," ..
                      tostring(ok1) .. "," .. tostring(r1) .. "," ..
                      tostring(r2) .. ",buf=" .. hx(b0))
                local b3 = mkbuf()
                local ok3, s3, s4 = pcall(v, b3, 0, 171)
                print("\x01HP3\x01" .. tostring(k) .. "," ..
                      tostring(ok3) .. "," .. tostring(s3) .. "," ..
                      tostring(s4) .. ",buf=" .. hx(b3))
                local b4 = mkbuf()
                local ok4, s5, s6 = pcall(v, b4, 4)
                print("\x01HP4\x01" .. tostring(k) .. "," ..
                      tostring(ok4) .. "," .. tostring(s5) .. "," ..
                      tostring(s6) .. ",buf=" .. hx(b4))
            end
        end
        print("\x01HPROBEEND\x01")
    end
    if __HT == 400000 then
        print("\x01S7DONE\x01")
        error("S7-CAPTURE-DONE")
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
