#!/usr/bin/env python3
"""v151 entry-scan: for decoy-variant chunks whose declared tail entry does
not exist as a table field, try every function-valued field as the VM entry
(bounded, sequential, quiet env). Prints which field boots cleanest.

Usage: python3 scripts/v151_entry_scan.py <stem> [seconds]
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
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"),
                    "deob_out")
BIN = os.path.join(REPO, "bin", "luau")

HARNESS = r"""-- v151 entry scan (quiet env + universal shims)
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
local DEOBSRC = %DEOB%
local UNIV
UNIV = setmetatable({}, {
    __index = function() return UNIV end,
    __call = function() return UNIV end,
    __tostring = function() return "univ" end,
    __add = function() return UNIV end,
    __sub = function() return UNIV end,
    __mul = function() return UNIV end,
    __div = function() return UNIV end,
    __mod = function() return UNIV end,
    __concat = function() return UNIV end,
    __len = function() return 0 end,
})
for _, w2 in ipairs(%UNKGLOBALS%) do
    if S0[w2] == nil then
        S0[w2] = setmetatable({}, {
            __index = function() return UNIV end,
            __call = function() return UNIV end,
            __tostring = function() return w2 end,
        })
    end
end
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
if deferred == DEOBSRC then
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    print("BOOT-DEFER-FAIL")
    return
end
local real_ls = loadstring
local f = real_ls(deferred, "deob_deferred")
local r0 = table.pack(pcall(f))
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) ~= "table" then
    print("VMT-NOT-TABLE " .. type(vmt))
    return
end
print("VMT-OK fields=" .. (function()
    local n2 = 0
    for _ in pairs(vmt) do n2 = n2 + 1 end
    return n2
end)())
-- try every function-valued field as entry (one line per result)
for k2, v2 in pairs(vmt) do
    if type(v2) == "function" then
        local rr = table.pack(pcall(v2, vmt))
        print("TRY " .. tostring(k2) .. " ok=" .. tostring(rr[1])
              .. " ret=" .. type(rr[2])
              .. (rr[1] and "" or (" err=" .. tostring(rr[2]))))
    end
end
print("SCAN-DONE")
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 60
    chunk_path = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    if not os.path.exists(chunk_path):
        print("NO DEOB CHUNK for", stem)
        return 1
    raw = open(chunk_path, "rb").read()
    chunk_text = raw.decode("utf8", "surrogateescape")
    REAL_LIBS = {"bit32", "buffer", "string", "table", "math", "os",
                 "coroutine", "task", "pcall", "xpcall", "error", "assert",
                 "rawget", "rawset", "setmetatable", "getmetatable", "ipairs",
                 "next", "pairs", "select", "tonumber", "tostring", "type",
                 "typeof", "unpack", "vector", "utf8", "Enum", "game",
                 "print", "warn", "loadstring", "load", "setfenv",
                 "getfenv", "NumberRange", "Random"}
    toks = set()
    for _slot, base in re.findall(r"\[(\d+)\]=([A-Za-z_][A-Za-z0-9_]*)",
                                  chunk_text):
        if base not in REAL_LIBS:
            toks.add(base)
    toks = sorted(toks)
    eq = b"=" * bracket_level(raw)
    lit = (b"[" + eq + b"[\n" + raw + b"\n]" + eq + b"]").decode(
        "utf8", "surrogateescape")
    harness = (HARNESS.replace("%DEOB%", lit)
               .replace("%UNKGLOBALS%",
                        "{" + ", ".join("'" + t + "'" for t in toks) + "}"))
    hp = os.path.join(RUNS, f"scan_{stem}.luau")
    with open(hp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(harness)
    try:
        p = subprocess.run([BIN, "--codegen", hp], capture_output=True,
                           timeout=secs)
        out = p.stdout; rc = p.returncode; timed_out = False
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""; rc = -1; timed_out = True
    t = out.decode("utf8", "surrogateescape")
    print(f"{stem}: rc={rc} timed_out={timed_out}")
    for l in t.splitlines():
        if l.startswith(("VMT-", "TRY ", "SCAN-DONE", "BOOT-DEFER")):
            print("  " + l[:140])
    return 0


if __name__ == "__main__":
    sys.exit(main())
