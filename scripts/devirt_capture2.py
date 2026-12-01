#!/usr/bin/env python3
"""devirt_capture2.py -- capture the VM-built constant pool of every program
closure in a chain-VM deob chunk, using a fully permissive environment.

The stock vtx_devirt.py capture used a minimal shim (nil for unknown fields);
the VM aborted during boot on a decoded key ("Kick") before any program
closure was called, so ctxdump was always 0.

This capture installs:
  * localized builtins (tostring/type/pairs/rawget/setmetatable/...) so the
    env __index can never shadow them,
  * a permissive shim: every index returns a shim, every call returns a shim,
    every global resolves through the env metatable,
  * a compact CELL dump: for each closure call, every key of the ctx table is
    serialized as a Lua value expression, so the rewrite can inline the
    resolved constant pool.

Usage: devirt_capture2.py <chunk.lua> <outdir> [seconds]
Output: <outdir>/<stem>_cells.txt
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin')
sys.path.insert(0, os.path.join(REPO, 'scripts'))

import vtx_devirt as V  # noqa: E402

DUMPER = r'''
local TOSTR, TTYPE, TPAIRS, TRAWGET, TFMT, TSUB, TSETMT, TRAWSET =
    tostring, type, pairs, rawget, string.format, string.sub,
    setmetatable, rawset

local function identity_of(v)
    if TTYPE(v) ~= "function" and TTYPE(v) ~= "table" then return nil end
    local env = getfenv(0)
    if TTYPE(env) ~= "table" then return nil end
    local okenv = pcall(function() return TPAIRS(env) end)
    if not okenv then return nil end
    for name, g in TPAIRS(env) do
        if g == v then return name end
        if TTYPE(g) == "table" then
            for k2, v2 in TPAIRS(g) do
                if v2 == v then return name .. "." .. TOSTR(k2) end
            end
        end
    end
    return nil
end

local function ser(v, depth)
    local t = TTYPE(v)
    if t == "nil" then return "nil" end
    if t == "boolean" then return v and "true" or "false" end
    if t == "number" then return TFMT("%.17g", v) end
    if t == "string" then
        local s = v
        if #s > 300 then s = TSUB(s, 1, 300) .. "...(" .. #v .. ")" end
        local q = TFMT("%q", s)
        return q
    end
    if t == "function" then
        local id = identity_of(v)
        return id and ("FN<" .. id .. ">") or "FN<anon>"
    end
    if t == "table" then
        local id = identity_of(v)
        if id then return "TAB<" .. id .. ">" end
        if depth > 2 then return "TAB{...}" end
        local parts = {}
        local cnt = 0
        for k, vv in TPAIRS(v) do
            cnt = cnt + 1
            if cnt > 60 then parts[#parts + 1] = "..." break end
            parts[#parts + 1] = "[" .. ser(k, depth + 1) .. "]=" .. ser(vv, depth + 1)
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "UD"
end

local function safe(v)
    local ok, s = pcall(TOSTR, v)
    if ok and TTYPE(s) == "string" then return s end
    return "<obj>"
end

local __DUMPED = {}
local __OUT = {}
function __DUMP(tag, ...)
    if __DUMPED[tag] then return end
    __DUMPED[tag] = true
    local n = select("#", ...)
    for i = 1, n do
        local v = select(i, ...)
        if TTYPE(v) == "table" then
            for k, vv in TPAIRS(v) do
                local ok, s = pcall(ser, vv, 0)
                __OUT[#__OUT + 1] = "CELL tag=" .. safe(tag) .. " k=" .. safe(k) .. " v=" .. (ok and s or ("<ser-err:" .. safe(s) .. ">"))
            end
        else
            local ok, s = pcall(ser, v, 0)
            __OUT[#__OUT + 1] = "CELL tag=" .. safe(tag) .. " k=@arg v=" .. (ok and s or ("<ser-err:" .. safe(s) .. ">"))
        end
    end
end
function __DUMPFLUSH()
    for _, line in ipairs(__OUT) do print(line) end
    print("CTXDUMPS-DONE " .. #__OUT)
end
'''

SHIMS = r'''
local TOSTR, TTYPE, TPAIRS, TRAWGET, TFMT, TSUB, TSETMT, TRAWSET =
    tostring, type, pairs, rawget, string.format, string.sub,
    setmetatable, rawset
local ipairs, select, pcall, next, error, assert, unpack, rawequal =
    ipairs, select, pcall, next, error, assert, unpack, rawequal
local table, string, math, bit32, coroutine, os, debug, utf8 =
    table, string, math, bit32, coroutine, os, debug, utf8
local getfenv, setfenv, loadstring, load, require, typeof, warn, print =
    getfenv, setfenv, loadstring, load, require, typeof, warn, print

local __SHIMMT = {}
local function newshim(nm)
    return TSETMT({__nm = nm}, __SHIMMT)
end
__SHIMMT.__index = function(s, k)
    local nm = TRAWGET(s, "__nm") or "?"
    if k == "Kick" or k == "kick" then return function() end end
    return newshim(nm .. "." .. TOSTR(k))
end
__SHIMMT.__newindex = function(s, k, v) TRAWSET(s, k, v) end
__SHIMMT.__tostring = function(s) return "shim:" .. (TRAWGET(s, "__nm") or "?") end
__SHIMMT.__call = function(s, ...)
    return newshim((TRAWGET(s, "__nm") or "?") .. "()")
end
__SHIMMT.__concat = function(a, b) return TOSTR(a) .. TOSTR(b) end
__SHIMMT.__eq = function(a, b) return false end
__SHIMMT.__lt = function(a, b) return false end
__SHIMMT.__le = function(a, b) return true end
__SHIMMT.__len = function(s) return 0 end
__SHIMMT.__unm = function(a) return 0 end

local function shimctor(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t.__nm = name
        for i = 1, n do t[i] = select(i, ...) end
        return TSETMT(t, __SHIMMT)
    end
end

local S0 = getfenv(1)
local __GMET = {
    __index = function(t, k)
        if k == "getgenv" then return function() return S0 end end
        return newshim("G:" .. TOSTR(k))
    end,
}
pcall(TSETMT, S0, __GMET)

for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo"}) do
    if S0[nm] == nil then
        S0[nm] = TSETMT({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. TOSTR(k))
            end,
        })
    end
end
if S0.task == nil then
    S0.task = {
        wait = function(t) return 0 end,
        spawn = function(f, ...) return f(...) end,
        defer = function(f, ...) return f(...) end,
        delay = function(d, f, ...) return f(...) end,
        cancel = function(t) return end,
    }
end
if S0.game == nil then
    local GAME
    GAME = TSETMT({}, {
        __index = function(t, k)
            if k == "GetService" then
                return function(self, svc)
                    return shimctor("service:" .. TOSTR(svc))(self)
                end
            end
            return newshim("game." .. TOSTR(k))
        end,
    })
    S0.game = GAME
end
if S0.Instance == nil then
    S0.Instance = TSETMT({}, {
        __index = function(t, k)
            if k == "new" then
                return function(cls, parent)
                    return shimctor("Instance:" .. TOSTR(cls))(cls, parent)
                end
            end
            return newshim("Instance." .. TOSTR(k))
        end,
    })
end

-- rawset the core env objects so `pairs(getfenv(0))` copies and rawget()
-- probes see them (the metatable alone is invisible to both).
local __PLAYERS = TSETMT({
    LocalPlayer = TSETMT({
        Name = "Runner", UserId = 1234567, DisplayName = "runner",
        AccountAge = 365, Kick = function() end,
    }, __SHIMMT),
    GetPlayers = function() return {} end,
}, __SHIMMT)
local __GAME = TSETMT({
    GetService = function(self, svc)
        if TOSTR(svc) == "Players" then return __PLAYERS end
        return shimctor("service:" .. TOSTR(svc))(self)
    end,
    Players = __PLAYERS,
    HttpGet = function() return "" end,
    HttpGetAsync = function() return "" end,
    IsLoaded = function() return true end,
}, __SHIMMT)
local __INST = TSETMT({
    new = function(cls, parent) return shimctor("Instance:" .. TOSTR(cls))(cls, parent) end,
}, __SHIMMT)
pcall(TRAWSET, S0, "Players", __PLAYERS)
pcall(TRAWSET, S0, "game", __GAME)
pcall(TRAWSET, S0, "Instance", __INST)
pcall(TRAWSET, S0, "workspace", newshim("workspace"))
pcall(TRAWSET, S0, "script", newshim("script"))
pcall(TRAWSET, S0, "getgenv", function() return S0 end)
pcall(TRAWSET, S0, "getrawmetatable", function() return nil end)
pcall(TRAWSET, S0, "setreadonly", function() end)
pcall(TRAWSET, S0, "gethui", function() return nil end)
pcall(TRAWSET, S0, "hookmetamethod", function() return function() end end)
pcall(TRAWSET, S0, "newcclosure", function(f) return f end)
pcall(TRAWSET, S0, "checkcaller", function() return false end)
pcall(TRAWSET, S0, "getnamecallmethod", function() return "" end)
pcall(TRAWSET, S0, "typeof", function(v) return TTYPE(v) end)

local __REALGSUB = string.gsub
local function __GSUB(a, b, c, ...)
    if TTYPE(c) == "table" then
        print("GSUBBAD", TOSTR(a), TOSTR(b), TOSTR(c))
        return __REALGSUB(a, b, function(...) return select(1, ...) end, ...)
    end
    return __REALGSUB(a, b, c, ...)
end
local __STRING = {}
for k, v in TPAIRS(string) do __STRING[k] = v end
pcall(TRAWSET, S0, "string", __STRING)
local __REALGSUB = string.gsub
__STRING.gsub = function(a, b, c, ...)
    if TTYPE(c) == "table" or TTYPE(a) == "table" or TTYPE(b) == "table" then
        print("GSUBBAD", TTYPE(a), TTYPE(b), TTYPE(c), TOSTR(a), TOSTR(b), TOSTR(c))
    end
    return __REALGSUB(a, b, c, ...)
end
'''


def build_runner2(chunk_text, closures):
    lines = [SHIMS, DUMPER]
    wrapdefs = []
    for i, cl in enumerate(closures, 1):
        lines.append(f"local __PROG{i}raw = " + cl)
        lines.append(
            f"local __PROG{i} = function(...)\n"
            f"  pcall(__DUMP, {i}, ...)\n"
            f"  return __PROG{i}raw(...)\nend")
        wrapdefs.append(f"__PROG{i}")
    lines.append("local __PROGTAB = {" + ", ".join(wrapdefs) + "}")
    return "\n".join(lines), "__PROGTAB"


def main():
    chunk = sys.argv[1]
    outdir = sys.argv[2]
    seconds = float(sys.argv[3]) if len(sys.argv) > 3 else 90.0
    os.makedirs(outdir, exist_ok=True)
    stem = os.path.basename(chunk).split('_deob_chunk')[0].split('.lua')[0]
    text = open(chunk, 'r', encoding='latin-1').read()
    parsed = V.parse_chunk(text)
    args = [a.encode('latin-1') for a in parsed['args']]
    ci, ki = V.find_closures(args)
    if ci is None:
        print('NO CLOSURES TABLE')
        return 2
    clos = V.split_closures(args[ci].decode('latin-1'))
    head, tabname = build_runner2(text, clos)
    runner_path = os.path.join(outdir, f'{stem}_cap2_runner.lua')
    newargs = []
    for i, a in enumerate(args):
        if i == ci:
            newargs.append(tabname)
        elif a.strip() == b"string.gsub":
            newargs.append("__GSUB")
        elif a.strip() == b"string":
            newargs.append("__STRING")
        else:
            newargs.append(a.strip().decode("latin-1"))
    src = "local __TOSTR, __TTYPE = tostring, type\n" + head + "\nlocal __RUNOK, __RUNERR = pcall(function(...)\n" \
        + parsed['vm_body'] + ")(" + ", ".join(newargs) + ")(...);\n" \
        + "end)\n__DUMPFLUSH()\n" \
        + 'print(string.format("RUN-STOP ok=%s err=%s", __TOSTR(__RUNOK), __TOSTR(__RUNERR)))\n'
    open(runner_path, 'w', encoding='latin-1').write(src)
    r = subprocess.run([os.path.join(BIN, 'luau-ast'), runner_path],
                       capture_output=True, timeout=110)
    if not (r.returncode == 0 and r.stdout.startswith(b'{"root"')):
        print('SYNTAX FAIL:', (r.stderr or r.stdout[:300]).decode('latin-1')[:500])
        return 2
    try:
        r = subprocess.run([os.path.join(BIN, 'luau'), runner_path],
                           capture_output=True, timeout=seconds)
        out = r.stdout.decode('latin-1', 'replace') + '\n--stderr--\n' + r.stderr.decode('latin-1', 'replace')
    except subprocess.TimeoutExpired as e:
        out = (e.stdout or b'').decode('latin-1', 'replace') + '\n--TIMEOUT--\n'
    open(os.path.join(outdir, f'{stem}_cells.txt'), 'w', encoding='latin-1').write(out)
    print(f'CELLS: {out.count("CELL tag=")}  closures={len(clos)}')
    print('\n'.join([l for l in out.splitlines() if 'RUN-STOP' in l or 'CTXDUMPS-DONE' in l][:4]))
    return 0


if __name__ == '__main__':
    sys.exit(main())
