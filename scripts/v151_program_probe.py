#!/usr/bin/env python3
"""v151 program-phase probe: after boot (deferred entry), shim the `task`
library minimally and call the returned program entry. Captures the real
program's stdout (prints) + any further error, bounded <=60s.

Quiet env: no VM wrapping, no auto-stubs, sample source byte-identical.
"""
import os
import re

import os as _os, sys as _sys
_sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
from longbracket import bracket_level
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v151", "runs")
OUTD = os.path.join(REPO, "work", "v151", "deob_out")
BIN = os.path.join(REPO, "bin", "luau")

HARNESS = r"""-- v151 program-phase probe (quiet env + minimal task shims)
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
-- minimal task shims: run callbacks inline (CLI has no scheduler)
local taskcalls = {}
if S0.task == nil then
    S0.task = setmetatable({}, {
        __index = function(tt, k)
            local name = tostring(k)
            if name == "wait" or name == "defer" or name == "delay"
                or name == "spawn" then
                return function(f, ...)
                    if type(f) == "function" then
                        taskcalls[#taskcalls + 1] = name
                        return f(...)
                    end
                    taskcalls[#taskcalls + 1] = name .. "(nofn)"
                    return nil
                end
            elseif name == "cancel" then
                return function(t)
                    taskcalls[#taskcalls + 1] = "cancel"
                    return nil
                end
            end
            return nil
        end,
    })
end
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
    print("BOOT-DEFER-FAIL")
    return
end
local real_ls = loadstring
local f = real_ls(deferred, "deob_deferred")
local r0 = table.pack(pcall(f))
if not r0[1] or type(r0[2]) ~= "table" then
    print("VMT-FAIL " .. tostring(r0[2]))
    return
end
local vmt = r0[2]
local entname = rawget(vmt, "__entry")
if entname == nil then
    local mt = getmetatable(vmt)
    if type(mt) == "table" then
        entname = rawget(mt, "__entry")
    end
end
local ent = vmt[entname]
local r1 = table.pack(pcall(ent, vmt))
print("VM-FINISHED ok=" .. tostring(r1[1]) .. " ret_type=" .. type(r1[2])
      .. (r1[1] and "" or (" err=" .. tostring(r1[2]))))
if not (r1[1] and type(r1[2]) == "function") then
    return
end
print("PROGRAM-PHASE-START")
local r2 = table.pack(pcall(r1[2]))
print("PROGRAM-FINISHED ok=" .. tostring(r2[1])
      .. " ret_type=" .. type(r2[2])
      .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
print("TASKCALLS " .. table.concat(taskcalls, ","))
print("PROBE-DONE")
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
    hp = os.path.join(RUNS, f"prog_{stem}.luau")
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
        if any(l.startswith(x) for x in ("VM-FINISHED", "PROGRAM-", "TASKCALLS",
                                         "PROBE-DONE", "VMT-FAIL",
                                         "BOOT-DEFER")):
            print("  " + l[:150])
    rp = os.path.join(RUNS, f"{stem}_progrun.txt")
    with open(rp, "w", encoding="utf8") as f:
        f.write(t)
    return 0 if "PROBE-DONE" in t else 2


if __name__ == "__main__":
    sys.exit(main())
