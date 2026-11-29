#!/usr/bin/env python3
"""v151 quiet runner generator (Family A: loadstring-carrying samples).

QUIET by design (LESSONS.md Rule 1 - FAST-DECODE):
  * the obfuscated sample source is embedded BYTE-IDENTICAL in a long-bracket
    string -- no marker injection, no textual modification of any payload;
  * capture happens ONLY by wrapping the global `loadstring` / `load` before
    the sample chunk is loaded, so the sample's `[115]=loadstring` reference
    picks up the wrapper transparently;
  * the wrapper dumps any string arg with a small prefix and forwards to the
    real loadstring -- return values untouched;
  * runs are bounded (FAST-DECODE RULE): anything slower than ~100s for the
    decode phase is treated as an anti-tamper failure signal.

Usage:
  python3 scripts/v151_make_quiet_runner.py <sample.lua> <out.luau>
"""
import os
import re
import sys


def long_bracket(src: bytes) -> bytes:
    import sys as _sys, os as _os
    _sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
    from longbracket import embed as _embed
    return _embed(src)


PRELUDE = r"""-- v151 quiet runner: byte-identical sample + global loadstring/load wrap
-- env shims: Roblox datatypes only (decoded VM chunks construct constants);
-- NO source modification, NO marker injection, NO deferred entry rewrite.
-- NOTE: Luau CLI globals are readonly -> wrap via writable getfenv(1) env.
local QIDX = 0
local real_ls = loadstring
local real_load = load
local function qwrap(real, tag)
    return function(src, chunkname, ...)
        if type(src) == "string" and #src > 64 then
            QIDX = QIDX + 1
            print("\x01QDUMP\x01" .. tag .. "\x01" .. QIDX .. "\x01" .. #src)
            print(src)
            print("\x01QEND\x01")
            -- report how this chunk is later called (args), then forward
            local res = table.pack(real(src, chunkname, ...))
            if type(res[1]) == "function" then
                local f = res[1]
                return function(...)
                    local n = select("#", ...)
                    local kinds = {}
                    for i = 1, math.min(n, 6) do
                        local v = select(i, ...)
                        local k = type(v)
                        if k == "table" then
                            local cnt = 0
                            for _ in pairs(v) do cnt = cnt + 1 end
                            k = k .. "(" .. cnt .. ")"
                        end
                        kinds[i] = k
                    end
                    print("\x01QCALL\x01" .. QIDX .. "\x01n=" .. n
                          .. "\x01" .. table.concat(kinds, ","))
                    -- dump buffer/string args byte-exact via hex (binary-safe)
                    -- QBUF = buffer args (replayed as buffer); QSB = long
                    -- string args (replayed as string) -- v14.6 VM chunks
                    -- take their program data as a plain string vararg
                    for i = 1, n do
                        local v = select(i, ...)
                        local isbuf = type(v) == "buffer"
                        local isstr = (not isbuf) and type(v) == "string"
                            and #v > 256
                        if isbuf and buffer.len(v) > 0 or isstr then
                            local s2 = isbuf and buffer.tostring(v) or v
                            local MARK = isbuf and "QBUF" or "QSB"
                            local HEXC = "0123456789abcdef"
                            local parts = table.create(math.ceil(#s2 / 4096))
                            local acc = {}
                            local na = 0
                            for j = 1, #s2 do
                                local b2 = string.byte(s2, j)
                                na = na + 1
                                acc[na] = string.sub(HEXC,
                                    math.floor(b2 / 16) + 1,
                                    math.floor(b2 / 16) + 1)
                                    .. string.sub(HEXC, b2 % 16 + 1, b2 % 16 + 1)
                                if na >= 4096 then
                                    parts[#parts + 1] = table.concat(acc)
                                    acc = {}
                                    na = 0
                                end
                            end
                            if na > 0 then
                                parts[#parts + 1] = table.concat(acc)
                            end
                            print("\x01" .. MARK .. "\x01" .. QIDX .. "\x01" .. i
                                  .. "\x01" .. #s2)
                            print(table.concat(parts))
                            print("\x01" .. MARK .. "END\x01")
                        end
                    end
                    return f(...)
                end
            end
            return table.unpack(res, 1, res.n)
        end
        return real(src, chunkname, ...)
    end
end
loadstring = qwrap(real_ls, "ls")
load = qwrap(real_load, "ld")
-- minimal Roblox datatype shims: constructor stores args on a tagged table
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
local S0 = getfenv(1)   -- writable script env; loaded chunks inherit it
S0.loadstring = qwrap(real_ls, "ls")
S0.load = qwrap(real_load, "ld")
-- executor env fidelity: getgenv() returns the shared global env (some
-- loaders store script_hash there); harmless for samples that never call it
S0.getgenv = function() return S0 end
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo",
                     "Instance", "DateTime", "Font", "Ray", "PhysicalProperties",
                     "Faces", "Axes", "CatalogSearchParams", "FloatCurveKey",
                     "Secret", "NumberRange", "Path2DControlPoint",
                     "SharedTable", "RaycastParams", "OverlapParams",
                     "TweenInfo", "DockWidgetPluginGuiInfo"}) do
    -- never override real Luau builtins (Random etc.); shim only missing types
    if S0[nm] == nil then
        -- type table: any member access yields a constructor (Rect.new, ...)
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. tostring(k))
            end,
        })
    end
end
-- optional minimal task shim (opt-in via V15X_TASK_SHIM=1; LESSONS rule 24:
-- task shims can trigger storms in some v15.x VMs -- FAST-DECODE gates use)
if %TASKSHIM% then
    S0.task = { cancel = function() end }
end
-- optional neutralization for DEAD remote dependencies (V15X_GAME_SHIM=1):
-- UNIVG universal object for game/script/workspace/require (boot_check pattern)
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

-- optional env-probe: log every missing global the chunk reads (V15X_ENVPROBE=1)
if %ENVPROBE% then
    -- Luau CLI globals are readonly: getfenv(1) already HAS a sandbox
    -- metatable. REPLACING it breaks builtin resolution (pcall -> nil).
    -- CHAIN it: log missing names, then defer to the original __index.
    local _t, _p, _gm = type, print, getmetatable(S0)
    local seen = {}
    setmetatable(S0, { __index = function(t, k)
        local v = nil
        if _gm and _gm.__index then
            if _t(_gm.__index) == "function" then v = _gm.__index(t, k)
            else v = _gm.__index[k] end
        end
        if v == nil and _t(k) == "string" and not seen[k] then
            seen[k] = true
            _p("\x01ENVMISS\x01" .. k)
        end
        return v
    end })
end
local SAMPLE = %SAMPLE%
local f = real_ls(SAMPLE)
if not f then
    print("OUTER-LOADFAIL")
    return
end
local ok, err = pcall(f, ...)
print("OUTER-DONE ok=" .. tostring(ok) .. (ok and "" or (" err=" .. tostring(err))))
"""


def main():
    sample_path, out_path = sys.argv[1], sys.argv[2]
    raw = open(sample_path, "rb").read()
    lit = long_bracket(raw).decode("utf8", errors="surrogateescape")
    taskshim = "true" if os.environ.get("V15X_TASK_SHIM") == "1" else "false"
    envprobe = "true" if os.environ.get("V15X_ENVPROBE") == "1" else "false"
    gameshim = "true" if os.environ.get("V15X_GAME_SHIM") == "1" else "false"
    os.makedirs(os.path.dirname(os.path.abspath(out_path)) or ".",
                exist_ok=True)
    runner = (PRELUDE.replace("%SAMPLE%", lit)
              .replace("%TASKSHIM%", taskshim)
              .replace("%GAMESHIM%", gameshim)
              .replace("%ENVPROBE%", envprobe))
    with open(out_path, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(runner)
    print(f"WROTE {out_path} ({len(runner)} bytes, sample {len(raw)}B byte-identical)")


if __name__ == "__main__":
    main()
