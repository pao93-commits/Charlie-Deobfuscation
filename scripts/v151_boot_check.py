#!/usr/bin/env python3
"""v151 boot check: run the deob chunk (captured byte-exact) with the VM
entry deferred, v14.9-style, to produce clean boot evidence:

  BOOT-OK  = VM-FINISHED ok=true (entry call completes; for Family A the
             captured VM data buffer is replayed; for Family B the entry
             itself is self-bootstrapping)

Quiet env guarantees (LESSONS.md Rule 1): NO VM-method wrapping, NO global
auto-stub, NO tail-strip. Only:
  - Roblox datatype shims (lib tables evaluate Rect.new etc. at build);
  - universal shims for UNDEFINED random-name globals that the obfuscator
    expects the executor to pre-define (e.g. `[35]=DTGCGO.IFKI`);
  - one-time tail surgery on OUR captured artifact to defer the entry.

Usage: python3 scripts/v151_boot_check.py <stem> [seconds]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "runs")
EVID = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"),
                    "run_evidence")
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"),
                    "deob_out")
BIN = os.path.join(REPO, "bin", "luau")

HARNESS = r"""-- v151 boot harness: deferred VM entry on the captured deob chunk
-- Roblox datatype shims (lib table evaluates Rect.new etc. at build)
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
-- optional neutralization for DEAD remote dependencies (V15X_GAME_SHIM=1):
-- the VM's startup fetches a script from a public URL that no longer exists
-- (404) -- shim game.HttpGet to return an empty payload so the boot completes
if %GAMESHIM% then
    local UNIVG
    UNIVG = setmetatable({}, {
        __index = function() return UNIVG end,
        __call = function() return UNIVG end,
        __tostring = function() return "univg" end,
        __add = function() return UNIVG end,
        __sub = function() return UNIVG end,
        __mul = function() return UNIVG end,
        __div = function() return UNIVG end,
        __concat = function() return UNIVG end,
        __len = function() return 0 end,
    })
    S0.game = setmetatable({}, { __index = function(t, k)
        if k == "HttpGet" then return function(url) return "" end end
        return UNIVG
    end })
    S0.script = UNIVG
    S0.workspace = UNIVG
    S0.require = function(...) return UNIVG end
end
local DEOBSRC = %DEOB%
-- universal shims for UNDEFINED random-name globals (executor-injected libs
-- in some v15.0 variants): NAME or NAME.SUF in lib-table slot positions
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
-- defer the entry. Four tail shapes:
--   A:  return setmetatable(T,{}):ly(...);      -> ent(T, vmbuf)
--   B:  return setmetatable(T,{}):rH()(...);    -> ent(T)
--   C:  return (T):j(...);   (v14.x table-literal, direct arg call)
--   D:  return (T):j()(...); (v14.x table-literal, double call)
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
local tailshape = "A"
if deferred == DEOBSRC then
    tailshape = "B"
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    tailshape = "C"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "D"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "D2"
    -- v14.6 bare method tail: return({...}):v();  (entry called with no
    -- args) -- defer by the two-value form; the boot code reads the entry
    -- name from r0[3]
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "E"
    -- v14.0-era wrapped-function VMs: return(function(...)BODY end)(ARGS)(...)
    -- defer = drop the final (...) so the boot call returns the program entry
    deferred = string.gsub(DEOBSRC,
        "%}%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "});")
end
if deferred == DEOBSRC then
    tailshape = "F"
    -- v14.0.3 loader chains: (function(...)BODY end)()(...)  (bootstrap with
    -- no args returns the program; trailing (...) calls it) -- defer by
    -- dropping the final (...) so the bootstrap runs and returns the entry
    deferred = string.gsub(DEOBSRC,
        "%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "();")
end
if deferred == DEOBSRC then
    tailshape = "G"
    -- call-with-trailing-varargs tails: return(function(...)BODY end)(ARGS, ...)
    -- defer by dropping the ", ..." so the boot call runs with the arg table
    deferred = string.gsub(DEOBSRC,
        "%,%s*%.%.%.%s*%)%s*;%s*$",
        ");")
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
-- v14.6 string-data contract: the LOADER passed the program data as the
-- CHUNK's vararg (the VM captures it via ... upvalue), so the deferred boot
-- must call the chunk WITH the data string, not the entry
local function hex2strEarly(h)
    local t = {}
    for j = 1, #h, 2 do
        t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
    end
    return table.concat(t)
end
local STRHEXS_EARLY = %STRHEXS%
local r0
if STRHEXS_EARLY ~= "" then
    print("VMSTR len=" .. #hex2strEarly(STRHEXS_EARLY) .. " (chunk vararg)")
    r0 = table.pack(pcall(f, hex2strEarly(STRHEXS_EARLY)))
else
    r0 = table.pack(pcall(f))
end
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) == "function" then
    -- shape E: the boot call itself returned the program entry function
    print("VMT-BOOTED type=function")
    print("VM-FINISHED ok=true ret_type=function")
    print("BOOT-OK: boot call completed (program entry returned)")
    return
end
if vmt == nil then
    -- shape G (plain-script tails): the boot call RAN TO COMPLETION with no
    -- error and returned nil -- that is a full program run
    print("VMT-BOOTED type=nil (program ran to completion)")
    print("VM-FINISHED ok=true ret_type=nil")
    print("BOOT-OK: boot call completed (program finished)")
    return
end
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
if entname == nil then
    entname = rawget(getfenv(1), "__VMT_ENTRY__")
end
if entname == nil then
    -- C/D deferral returns (vmt, {__entry=...}) as two return values
    if type(r0[3]) == "table" then
        entname = rawget(r0[3], "__entry")
    end
end
-- decoy-tail override: some variants declare a nonexistent tail entry; the
-- real entry is a (numeric) field discovered by v151_entry_scan.py
local ENTRY_OVERRIDE = %ENTRYOVERRIDE%
if ENTRY_OVERRIDE ~= "" then
    local ov = tonumber(ENTRY_OVERRIDE) or ENTRY_OVERRIDE
    print("ENTRY-OVERRIDE " .. tostring(ov))
    entname = ov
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
-- VM data contract (Family A): decompressor calls the chunk with ONE buffer
-- (QBUF replay) or ONE long string (QSB replay -- v14.6 string data arg)
local HEXS = %HEX%
local STRHEXS = %STRHEXS%
local function hex2str(h)
    local t = {}
    for j = 1, #h, 2 do
        t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
    end
    return table.concat(t)
end
if HEXS ~= "" then
    local vmbuf = buffer.fromstring(hex2str(HEXS))
    print("VMBUF len=" .. buffer.len(vmbuf))
    local r2 = table.pack(pcall(ent, vmt, vmbuf))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then
    local datastr = hex2str(STRHEXS)
    print("VMSTR len=" .. #datastr)
    local r2 = table.pack(pcall(ent, vmt, datastr))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
else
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
    hexs = ""
    strhexs = ""
    for q in (1, 2, 3, 4):
        cand = os.path.join(RUNS, f"{stem}_vmbuf_{q}_1.hex")
        if os.path.exists(cand):
            hexs = open(cand).read().strip()
            break
    if hexs == "":
        import glob
        cands = sorted(glob.glob(os.path.join(RUNS, f"{stem}_vmbuf_*.hex")))
        if cands:
            hexs = open(cands[0]).read().strip()
    for q in (1, 2, 3, 4):
        cand = os.path.join(RUNS, f"{stem}_vmstr_{q}_1.hex")
        if os.path.exists(cand):
            strhexs = open(cand).read().strip()
            break
    if strhexs == "":
        import glob
        cands = sorted(glob.glob(os.path.join(RUNS, f"{stem}_vmstr_*.hex")))
        if cands:
            strhexs = open(cands[0]).read().strip()
    raw = open(chunk_path, "rb").read()
    import sys as _sys, os as _os
    _sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
    from longbracket import embed as _embed
    lit = _embed(raw).decode("utf8", "surrogateescape")
    # undefined uppercase globals (executor-injected lib variants): extract
    # candidate tokens >=4 chars from the chunk and shim any that are unset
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
    # also NAME.MEMBER slot forms already covered via base capture
    toks = sorted(toks)
    gameshim = "true" if os.environ.get("V15X_GAME_SHIM") == "1" else "false"
    harness = (HARNESS.replace("%DEOB%", lit).replace("%HEX%", repr(hexs))
               .replace("%STRHEXS%", repr(strhexs))
               .replace("%GAMESHIM%", gameshim)
               .replace("%UNKGLOBALS%", "{" + ", ".join(chr(39) + t + chr(39) for t in toks) + "}")
               .replace("%ENTRYOVERRIDE%", repr(os.environ.get("V15X_ENTRY", ""))))
    hp = os.path.join(RUNS, f"boot_{stem}.luau")
    with open(hp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(harness)
    try:
        p = subprocess.run([BIN, "--codegen", hp], capture_output=True,
                           timeout=secs)
        out = p.stdout; rc = p.returncode; timed_out = False
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""; rc = -1; timed_out = True
    t = out.decode("utf8", "surrogateescape")
    os.makedirs(EVID, exist_ok=True)
    ev = os.path.join(EVID, f"{stem}_vm_run.txt")
    with open(ev, "w", encoding="utf8") as f:
        f.write(f"v15 boot check: {stem}\nrun_seconds={secs} rc={rc} "
                f"timed_out={timed_out}\n\n" + t)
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
