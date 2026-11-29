#!/usr/bin/env python3
"""v151_inner_probe.py -- native-speed probe for a nested v15 machine.

Builds a harness that runs the inner chunk DIRECTLY (not nested) with the
captured bytecode buffer vararg, under a shim env. Every `while true do`
loop head is patched with a probe that prints the fetched state/opcode every
2^24 steps: if the values advance, the machine is really computing (decode);
if they are stuck, it is a tamper spin.

Usage: v151_inner_probe.py <inner.lua> <pbuf.bin> <out.luau>
Run with: bin/luau --codegen <out.luau>
"""
import re
import sys

TEMPLATE_HEAD = """--!nocheck
-- v15.1 inner-machine probe (native speed, PC trace)
local __PR = { n = 0, step = 4194304 }
__PR.f = function(v)
    __PR.n = 0
    -- pad to 4KB so the block-buffered stdout flushes (same trick as the
    -- engine's \\0HB heartbeat)
    print(string.format("\\0PC\\0 t=%.1f v=%s", os.clock(), tostring(v):sub(1, 60))
        .. string.rep(" ", 4000))
end
local __INNER = __INNER_LIT__
local __PBHEX = __PBHEX_LIT__
local function fromhex(h)
    local b = buffer.create(#h // 2)
    for i = 1, #h, 2 do
        buffer.writeu8(b, (i - 1) // 2, tonumber(h:sub(i, i + 1), 16))
    end
    return b
end
local realTYPE = type
local function fakeInstance(class, parent)
    local inst = { ClassName = class, Name = class, Parent = parent }
    return setmetatable(inst, {
        __index = function(_, k)
            if k == "ClassName" or k == "Name" or k == "Parent" then
                return rawget(inst, k)
            end
            return function(_, _)
                return fakeInstance(tostring(k))
            end
        end,
        __newindex = function() end,
    })
end
local __GENV = {}
local rstate = 12345
local function rnext()
    rstate = (rstate * 1103515245 + 12345) % 2147483648
    return rstate / 2147483648
end
local __CFNS = {}
for _, lib in ipairs({ string, table, math, buffer, coroutine, bit32, os }) do
    for _, v in pairs(lib) do
        if realTYPE(v) == "function" then __CFNS[v] = true end
    end
end
local realTOSTRING = tostring
local env = setmetatable({
    tostring = function(v)
        if realTYPE(v) == "function" and __CFNS[v] then
            return "function: builtin"
        end
        return realTOSTRING(v)
    end,
    Vector2 = { new = function(x, y) return { X = x, Y = y } end },
    Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    vector = { create = function(x, y, z) return { X = x, Y = y, Z = z } end },
    typeof = function(v) return realTYPE(v) end,
    Instance = { new = function(class, parent) return fakeInstance(class, parent) end },
    UDim = { new = function(a, b) return { Scale = a, Offset = b } end },
    UDim2 = { new = function(a, b, c, d) return { X = a, Y = b, Z = c, W = d } end },
    Color3 = { new = function(r, g, b) return { R = r, G = g, B = b } end },
    CFrame = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    Enum = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return { Name = "EnumItem" } end }) end }),
    TweenInfo = { new = function(t) return { Time = t } end },
    NumberRange = { new = function(a, b) return { Min = a, Max = b } end },
    ColorSequence = { new = function() return {} end },
    Path2DControlPoint = { new = function(a) return { Position = a } end },
    getgenv = function() return __GENV or {} end,
    Random = {
        new = function(seed)
            rstate = (tonumber(seed) or 12345) % 2147483648
            return {
                NextNumber = function(_, a, b)
                    local v = rnext()
                    if a and b then return a + v * (b - a) end
                    return v
                end,
                NextInteger = function(_, a, b)
                    return a and math.floor(a + rnext() * (b - a + 1)) or math.floor(rnext() * 2 ^ 31)
                end,
            }
        end,
    },
    identifyexecutor = function() return "Wave", "1.0.0" end,
    game = { GetService = function(_, s) return fakeInstance(s) end },
    Rect = { new = function(a, b, c, d) return { Min = a, Max = b } end },
    Region3 = { new = function(a, b) return { CFrame = a } end },
    Ray = { new = function(a, b) return { Origin = a, Direction = b } end },
    NumberSequence = { new = function(a) return {} end },
    NumberSequenceKeypoint = { new = function(a, b, c) return { Time = a, Value = b } end },
    Font = { new = function(a) return { Name = tostring(a) } end },
    Faces = { new = function(...) return { Front = true, Top = true } end },
    Vector2int16 = { new = function(x, y) return { X = x, Y = y } end },
    task = {
        cancel = function() end,
        defer = function(f, ...) return coroutine.create(f) end,
        spawn = function(f, ...) return coroutine.create(f) end,
        delay = function(_, f, ...) return coroutine.create(f) end,
        wait = function() return 0.03 end,
    },
}, {
    __index = function(_, k)
        local v = _G[k]
        if v ~= nil then return v end
        print("\\0ENVPROBE\\0" .. tostring(k) .. string.rep(" ", 4000))
        -- universal fallback proxy: lets construction-time datatype probes
        -- pass (PC-trace experiment only; NOT semantic truth)
        local proxy
        proxy = setmetatable({ __proxyname = tostring(k) }, {
            __index = function() return proxy end,
            __call = function() return proxy end,
            __tostring = function() return tostring(k) end,
            __add = function() return proxy end,
            __sub = function() return proxy end,
            __mul = function() return proxy end,
            __div = function() return proxy end,
            __unm = function() return proxy end,
        })
        return proxy
    end,
})
-- executor closure-fingerprint globals (mirror envlog.luau: every function
-- the env hands out must answer as a native C closure; machine-local Lua
-- functions stay Lua closures)
local __CF = {}
for _, lib in ipairs({ env, string, table, math, buffer, coroutine, bit32, os, task, _G }) do
    for _, v in pairs(lib) do
        if realTYPE(v) == "function" then __CF[v] = true end
    end
end
local function isC(f)
    if realTYPE(f) ~= "function" then return false end
    if __CF[f] then return true end
    -- builtins report source "[C]" (envlog's isC fallback)
    local ok, s = pcall(debug.info, f, "s")
    return ok and s == "[C]"
end
env.iscclosure = function(f)
    local ok, r = pcall(isC, f)
    return ok and r or false
end
env.islclosure = function(f)
    local ok, r = pcall(function() return realTYPE(f) == "function" and not isC(f) end)
    return ok and r or false
end
env.isexecutorclosure = function(f) return false end
env.newcclosure = function(f) __CF[f] = true; return f end
env.getexecutorname = function() return "Wave", "1.0.0" end
env.request = function() return { Success = true, StatusCode = 200, Body = "{}" } end
for _, f in ipairs({ env.iscclosure, env.islclosure, env.isexecutorclosure, env.newcclosure,
                    env.getexecutorname, env.request }) do
    __CF[f] = true
end
local chunk = assert(loadstring(__INNER, "=inner"))
setfenv(chunk, env)
env.__PR = __PR     -- the chunk's env is `env`: expose the probe table or the
                    -- loop probes resolve to the fallback proxy (silent)
print("\\0BEGIN\\0" .. string.rep(" ", 4000))
local t0 = os.clock()
local ok, ret = pcall(chunk, fromhex(__PBHEX))
print(string.format("\\0MID\\0 ok=%s t=%.1f ret=%s", tostring(ok), os.clock() - t0, realTYPE(ret)) .. string.rep(" ", 4000))
if ok and realTYPE(ret) == "function" then
    -- call the machine's returned function (the payload entry)
    local t1 = os.clock()
    local ok2, ret2 = pcall(ret)
    print(string.format("\\0END\\0 ok=%s t=%.1f ret2=%s err=%s", tostring(ok2), os.clock() - t1,
        realTYPE(ret2), tostring(ret2):sub(1, 300)) .. string.rep(" ", 4000))
else
    print(string.format("\\0END\\0 ok=%s t=%.1f err=%s", tostring(ok), os.clock() - t0, tostring(ret):sub(1, 300)) .. string.rep(" ", 4000))
end
"""


def main():
    inner_path, pbuf_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
    src = open(inner_path, encoding="latin1").read()
    pbuf = open(pbuf_path, "rb").read()

    # long-bracket level not present in the source
    runs = [len(m.group(0)) - 1 for m in re.finditer(r"\[=*\[|\]=*\]", src)]
    level = (max(runs) + 1) if runs else 0
    src_lit = "[" + "=" * level + "[" + src + "]" + "=" * level + "]"

    # patch EVERY loop head with a probe carrying the loop id -- identifies
    # which loop is hot, whatever its shape (while true / while cond / repeat)
    patched = src
    heads = []
    idx = 0

    def rid(m):
        nonlocal idx
        idx += 1
        heads.append(idx)
        return "while true do __PR.f(%d);" % idx

    patched = re.sub(r"while true do", rid, patched)

    def rw(m):
        nonlocal idx
        idx += 1
        heads.append(("while", idx))
        return "while %s do __PR.f(%d);" % (m.group(1), idx)

    patched = re.sub(r"while ((?!true\b)[^;{}]{1,120}?) do", rw, patched)

    def rr(m):
        nonlocal idx
        idx += 1
        heads.append(("repeat", idx))
        return "repeat __PR.f(%d);" % idx

    patched = re.sub(r"\brepeat\b(?! *__PR)", rr, patched)

    hex_lit = '"' + pbuf.hex() + '"'
    out = TEMPLATE_HEAD.replace("__INNER_LIT__", src_lit).replace("__PBHEX_LIT__", hex_lit)
    with open(out_path, "w", encoding="latin1", newline="\n") as f:
        f.write(out)
    print("patched %d loop heads: %s" % (len(heads), heads))
    print("wrote", out_path, len(out), "bytes")


if __name__ == "__main__":
    main()
