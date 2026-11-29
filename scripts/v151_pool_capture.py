#!/usr/bin/env python3
"""v151 Family B pool capture: boot the inline-VM sample with the deferred
entry (VM-FINISHED ok=true) while logging every buffer creation; after boot,
dump every large buffer (>100KB = the decoded bytecode pools) byte-exact hex.

Quiet env: NO VM-method wrapping, NO auto-stubs, NO source modification.
Bounded: boot completes <1s (FAST-DECODE RULE).

Usage: python3 scripts/v151_pool_capture.py <stem> [seconds]
"""
import os
import re

import os as _os, sys as _sys
_sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
from longbracket import bracket_level
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "runs")
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "deob_out")
BIN = os.path.join(REPO, "bin", "luau")

HARNESS = r"""-- v151 pool capture: deferred entry + buffer registry (quiet env)
local SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, SHIMMT)
    end
end
local S0 = getfenv(1)
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo"}) do
    if S0[nm] == nil then
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. tostring(k))
            end,
        })
    end
end
-- buffer registry: keep every created buffer, dump the big ones after boot
local realbuffer = buffer   -- capture REAL library BEFORE wrapping
local real_bcreate = realbuffer.create
local real_bfromstr = realbuffer.fromstring
local BREG = {}
local function reg(b)
    if b ~= nil then
        BREG[#BREG + 1] = b
    end
    return b
end
S0.buffer = setmetatable({}, {
    __index = function(tt, k)
        local name = tostring(k)
        if name == "create" then
            return function(a, b2)
                return reg(real_bcreate(a, b2))
            end
        elseif name == "fromstring" then
            return function(s2)
                return reg(real_bfromstr(s2))
            end
        end
        return realbuffer[k]
    end,
})
local DEOBSRC = %DEOB%
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
if deferred == DEOBSRC then
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    print("BOOT-DEFER-FAIL: tail pattern not matched")
    return
end
local real_ls = loadstring
local f = real_ls(deferred, "deob_deferred")
if type(f) ~= "function" then
    print("BOOT-LOADFAIL: " .. tostring(f))
    return
end
local r0 = table.pack(pcall(f))
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) ~= "table" then
    print("VMT-NOT-TABLE type=" .. type(vmt))
    return
end
local entname = rawget(vmt, "__entry")
if entname == nil then
    local mt = getmetatable(vmt)
    if type(mt) == "table" then
        entname = rawget(mt, "__entry")
    end
end
local ent = vmt[entname]
print("VMT-OK entry=" .. tostring(entname) .. " type=" .. type(ent)
      .. " buffers=" .. #BREG)
local r1 = table.pack(pcall(ent, vmt))
print("VM-FINISHED ok=" .. tostring(r1[1]) .. " ret_type=" .. type(r1[2])
      .. (r1[1] and "" or (" err=" .. tostring(r1[2]))))
if not r1[1] then
    return
end
print("BOOT-OK: entry call completed (vm finished)")
print("POOL-SIZES " .. #BREG)
local HEXC = "0123456789abcdef"
for i, b in ipairs(BREG) do
    local ln = buffer.len(b)
    if ln >= 100000 then
        local s2 = buffer.tostring(b)
        local parts = table.create(math.ceil(#s2 / 4096))
        local acc = {}
        local na = 0
        for j = 1, #s2 do
            local v = string.byte(s2, j)
            na = na + 1
            acc[na] = string.sub(HEXC, math.floor(v / 16) + 1,
                math.floor(v / 16) + 1)
                .. string.sub(HEXC, v % 16 + 1, v % 16 + 1)
            if na >= 4096 then
                parts[#parts + 1] = table.concat(acc)
                acc = {}
                na = 0
            end
        end
        if na > 0 then
            parts[#parts + 1] = table.concat(acc)
        end
        print("\x01POOL\x01" .. i .. "\x01" .. ln)
        print(table.concat(parts))
        print("\x01POOLEND\x01")
    end
end
print("POOL-DONE")
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 60
    chunk_path = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    if not os.path.exists(chunk_path):
        print("NO DEOB CHUNK for", stem)
        return 1
    raw = open(chunk_path, "rb").read()
    eq = b"=" * bracket_level(raw)
    lit = (b"[" + eq + b"[\n" + raw + b"\n]" + eq + b"]").decode(
        "utf8", "surrogateescape")
    harness = HARNESS.replace("%DEOB%", lit)
    hp = os.path.join(RUNS, f"pool_{stem}.luau")
    with open(hp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(harness)
    try:
        p = subprocess.run([BIN, "--codegen", hp], capture_output=True,
                           timeout=secs)
        out = p.stdout; rc = p.returncode; timed_out = False
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""; rc = -1; timed_out = True
    t = out.decode("utf8", "surrogateescape")
    ok = "BOOT-OK: entry call completed (vm finished)" in t
    print(f"{stem}: rc={rc} timed_out={timed_out} BOOT={'PASS' if ok else 'FAIL'}")
    for tag in ("VMT-OK", "VM-FINISHED", "POOL-SIZES", "POOL-DONE"):
        ln = [l for l in t.splitlines() if l.startswith(tag)]
        if ln:
            print("  " + ln[-1][:120])
    pools = re.findall(r"\x01POOL\x01(\d+)\x01(\d+)\n([0-9a-f]+)\n", t)
    for i, ln, hx in pools:
        oklen = len(hx) == int(ln) * 2
        pp = os.path.join(RUNS, f"{stem}_pool_{i}_{ln}.hex")
        with open(pp, "w") as f:
            f.write(hx)
        print(f"  POOL#{i} len={ln} hex_ok={oklen} -> {pp}")
    return 0 if ok else 2


if __name__ == "__main__":
    sys.exit(main())
