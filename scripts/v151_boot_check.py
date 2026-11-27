#!/usr/bin/env python3
"""v151 boot check: run the deob chunk (captured byte-exact) with the VM
entry deferred, v14.9-style, to produce clean boot evidence:

  BOOT-OK  = vm finished ok=true, entry returns the program entry function
  program phase then runs bounded (Roblox-API errors are expected in CLI and
  reported separately; they occur AFTER boot)

The deob chunk text is OUR captured artifact (not the original sample) --
surgery on it is legitimate and matches the v14.9 methodology.

Usage: python3 scripts/v151_boot_check.py <stem> [seconds]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v151", "runs")
EVID = os.path.join(REPO, "work", "v151", "run_evidence")
OUTD = os.path.join(REPO, "work", "v151", "deob_out")
BIN = os.path.join(REPO, "bin", "luau")

HARNESS = r"""-- v151 boot harness: deferred VM entry on the captured deob chunk
-- Roblox datatype shims first (lib table evaluates Rect.new etc. at build)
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
-- defer the entry. Two tail shapes:
--   Family A:  return setmetatable(T,{}):ly(...);      -> ent(T, vmbuf)
--   Family B:  return setmetatable(T,{}):rH()(...);    -> ent(T) (no buffer;
--              VM data is built inside the sample), second call = program
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
local tailshape = "A"
if deferred == DEOBSRC then
    tailshape = "B"
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*(%w+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    print("BOOT-DEFER-FAIL: tail pattern not matched")
    return
end
print("TAILSHAPE " .. tailshape)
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
print("VMT-OK entry=" .. tostring(entname) .. " type=" .. type(vmt[entname]))
local ent = vmt[entname]
if type(ent) ~= "function" then
    print("ENTRY-NOT-FN")
    return
end
local r1 = table.pack(pcall(ent, vmt))
print("VM-FINISHED(noargs) ok=" .. tostring(r1[1]) .. " ret_type=" .. type(r1[2])
      .. (r1[1] and "" or (" err=" .. tostring(r1[2]))))
-- VM data contract: the decompressor calls the chunk with ONE buffer arg
-- (captured byte-exact from the quiet run). Replay it: ent(vmt, vmbuf).
local HEXS = %HEX%
if HEXS ~= "" then
    local function hex2str(h)
        local t = {}
        for j = 1, #h, 2 do
            t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
        end
        return table.concat(t)
    end
    local vmbuf = buffer.fromstring(hex2str(HEXS))
    print("VMBUF len=" .. buffer.len(vmbuf))
    local r2 = table.pack(pcall(ent, vmt, vmbuf))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
else
    -- Family B: no external buffer; entry(self) boots + returns program entry
    if r1[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
end
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 120
    chunk_path = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    if not os.path.exists(chunk_path):
        print("NO DEOB CHUNK for", stem)
        return 1
    # find the captured VM data buffer hex (prefer the first q/arg)
    hexf = None
    for q in (1, 2, 3, 4):
        cand = os.path.join(RUNS, f"{stem}_vmbuf_{q}_1.hex")
        if os.path.exists(cand):
            hexf = cand
            break
    if hexf is None:
        import glob
        cands = sorted(glob.glob(os.path.join(RUNS, f"{stem}_vmbuf_*.hex")))
        if cands:
            hexf = cands[0]
    hexs = ""
    if hexf is not None:
        hexs = open(hexf).read().strip()
    raw = open(chunk_path, "rb").read()
    runs = re.findall(rb"\](=*)\]", raw)
    m = max((len(r) for r in runs), default=0)
    eq = b"=" * (m + 1)
    lit = (b"[" + eq + b"[\n" + raw + b"\n]" + eq + b"]").decode(
        "utf8", "surrogateescape")
    harness = HARNESS.replace("%DEOB%", lit).replace("%HEX%", repr(hexs))
    hp = os.path.join(RUNS, f"boot_{stem}.luau")
    with open(hp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(harness)
    try:
        p = subprocess.run([BIN, "--codegen", hp], capture_output=True, timeout=secs)
        out = p.stdout; rc = p.returncode; timed_out = False
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""; rc = -1; timed_out = True
    t = out.decode("utf8", "surrogateescape")
    os.makedirs(EVID, exist_ok=True)
    ev = os.path.join(EVID, f"{stem}_vm_run.txt")
    with open(ev, "w", encoding="utf8") as f:
        f.write(f"v15.1 boot check: {stem}\nrun_seconds={secs} rc={rc} timed_out={timed_out}\n\n")
        f.write(t)
    boot_ok = "BOOT-OK: entry call completed (vm finished)" in t
    vmt_ok = "VMT-OK" in t
    vmfin = [l for l in t.splitlines() if l.startswith("VM-FINISHED")]
    print(f"{stem}: rc={rc} timed_out={timed_out} vmt_ok={vmt_ok} "
          f"BOOT={'PASS' if boot_ok else 'FAIL'}")
    for l in t.splitlines()[:8]:
        print("  " + l[:150])
    if not vmfin:
        print("  (no VM-FINISHED line)")
    print("evidence:", ev)
    return 0 if boot_ok else 2


if __name__ == "__main__":
    sys.exit(main())
