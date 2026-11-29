#!/usr/bin/env python3
"""v151_boottrace.py -- trace the bootstrap state machine of a DIRECT v15.1
sample (self-bootstrapping machine, no nested loadstring).

Patches:
  1. the sample's phase state machine head: prints the phase value
  2. machine-table intercept + pcall-wrapped bootstrap: on error/finish, dumps
     the machine table (post-mortem)

Usage: v151_boottrace.py <sample.lua> <out.luau>
Run:   bin/luau --codegen <out.luau>
"""
import re
import sys

HARNESS = """--!nocheck
-- v15.1 direct-sample bootstrap phase tracer
local realTYPE = type
local __PR = { n = 0 }
do
    local __FIRE = 0
    __PR.f = function(v)
        __FIRE = __FIRE + 1
        if __FIRE % 200000 ~= 0 then return end
        print(string.format("\\0PH\\0 v=%s t=%.1f", tostring(v):sub(1, 20), os.clock()) .. string.rep(" ", 4000))
    end
end
__PR.__PC = pcall
local function fakeInstance(class, parent)
    local inst = { ClassName = class, Name = class, Parent = parent }
    return setmetatable(inst, {
        __index = function(_, k)
            if k == "ClassName" or k == "Name" or k == "Parent" then return rawget(inst, k) end
            return function(_, _) return fakeInstance(tostring(k)) end
        end,
        __newindex = function() end,
    })
end
local __GENV = {}
local env = setmetatable({
    Vector2 = { new = function(x, y) return { X = x, Y = y } end },
    Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    Color3 = { new = function(r, g, b) return { R = r, G = g, B = b } end },
    CFrame = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    UDim = { new = function(a, b) return { Scale = a, Offset = b } end },
    UDim2 = { new = function(a, b, c, d) return { X = a, Y = b, Z = c, W = d } end },
    Rect = { new = function(a, b, c, d) return { Min = a, Max = b } end },
    Instance = { new = function(class, parent) return fakeInstance(class, parent) end },
    Random = { new = function(seed) return { NextNumber = function() return 0.5 end, NextInteger = function(_, a) return a or 1 end } end },
    TweenInfo = { new = function(t) return { Time = t } end },
    Enum = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return { Name = "EnumItem" } end }) end }),
    typeof = function(v) return realTYPE(v) end,
    game = { GetService = function(_, s) return fakeInstance(s) end },
    task = { cancel = function() end, defer = function(f, ...) return coroutine.create(f) end, spawn = function(f, ...) return coroutine.create(f) end, delay = function(_, f, ...) return coroutine.create(f) end, wait = function() return 0.03 end },
    identifyexecutor = function() return "Wave", "1.0.0" end,
    getgenv = function() return __GENV or {} end,
    iscclosure = function(f) return realTYPE(f) == "function" and (f == tostring or f == print) end,
    islclosure = function(f) return realTYPE(f) == "function" and not (f == tostring or f == print) end,
    isexecutorclosure = function(f) return false end,
    newcclosure = function(f) return f end,
    getexecutorname = function() return "Wave", "1.0.0" end,
    request = function() return { Success = true, StatusCode = 200, Body = "{}" } end,
}, {
    __index = function(_, k)
        local v = _G[k]
        if v ~= nil then return v end
        print("\\0ENVPROBE\\0" .. tostring(k))
        local proxy
        proxy = setmetatable({ __proxyname = tostring(k) }, {
            __index = function() return proxy end,
            __call = function() return proxy end,
            __tostring = function() return tostring(k) end,
        })
        return proxy
    end,
})

-- JSON dump of everything reachable from the machine table
local __SEEN = {}
local __OUT = {}
local __NCHUNK = 0
local function flush(force)
    local s = table.concat(__OUT)
    if #s >= 60000 or force then
        __NCHUNK += 1
        print("\\0MDUMP\\0 " .. tostring(__NCHUNK) .. "\\n" .. s)
        print(string.rep(" ", 4000))
        __OUT = {}
    end
end
local function esc(s)
    return (s:gsub('[%z\\1-\\31\\\\"\\127-\\255]', function(c)
        return string.format("\\\\u%04x", string.byte(c))
    end))
end
local function num(v)
    if v ~= v then return '"nan"' end
    if v == math.huge then return '"inf"' end
    if v == -math.huge then return '"-inf"' end
    local i = math.floor(v)
    if i == v and math.abs(v) < 2 ^ 53 then return tostring(i) end
    return string.format("%.17g", v)
end
local function dump(v, depth)
    depth = depth or 0
    local tv = realTYPE(v)
    if tv == "number" then
        __OUT[#__OUT + 1] = num(v)
    elseif tv == "boolean" then
        __OUT[#__OUT + 1] = tostring(v)
    elseif tv == "string" then
        __OUT[#__OUT + 1] = '"' .. esc(v) .. '"'
    elseif tv == "table" then
        if __SEEN[v] then
            __OUT[#__OUT + 1] = '{"$ref":' .. tostring(__SEEN[v]) .. '}'
            return
        end
        if depth > 24 then
            __OUT[#__OUT + 1] = '{"$deep":1}'
            return
        end
        __SEEN[v] = __NCHUNK * 100000 + #__OUT
        __OUT[#__OUT + 1] = '{'
        local n = 0
        for k, vv in pairs(v) do
            n += 1
            if n > 2000000 then break end
            local tk = realTYPE(k)
            if tk == "string" then
                __OUT[#__OUT + 1] = '"' .. esc(k) .. '":'
            elseif tk == "number" then
                __OUT[#__OUT + 1] = '["' .. num(k) .. '"]:'
            else
                __OUT[#__OUT + 1] = '["' .. tk .. '"]:'
            end
            dump(vv, depth + 1)
            __OUT[#__OUT + 1] = ','
            flush(false)
        end
        if n == 0 then
            __OUT[#__OUT + 1] = '"$empty"'
        else
            __OUT[#__OUT - 1] = ''
        end
        __OUT[#__OUT + 1] = '}'
        flush(false)
    elseif tv == "buffer" then
        __OUT[#__OUT + 1] = '{"$buffer":' .. tostring(buffer.len(v)) .. '}'
    elseif tv == "function" then
        __OUT[#__OUT + 1] = '{"$function":1}'
    else
        __OUT[#__OUT + 1] = '{"$' .. tv .. '":1}'
    end
end
env.__DUMPM = function(mt, ret, ok, err)
    print("\\0MBEGIN\\0")
    print(string.rep(" ", 4000))
    dump({ machine = mt, ret = ret, ok = ok, err = tostring(err):sub(1, 300) }, 0)
    flush(true)
    print("\\0MEND\\0")
    print(string.rep(" ", 4000))
end
env.__PR = __PR

local chunk = assert(loadstring(__SAMPLE_LIT__, "=sample"))
setfenv(chunk, env)
print("\\0BEGIN\\0" .. string.rep(" ", 4000))
local t0 = os.clock()
local ok, ret = pcall(chunk)
print(string.format("\\0END\\0 ok=%s t=%.1f err=%s", tostring(ok), os.clock() - t0, tostring(ret):sub(1, 200)) .. string.rep(" ", 4000))
"""


def main():
    sample, out = sys.argv[1], sys.argv[2]
    src = open(sample, encoding="latin1").read()

    # 1. phase-state probe: `while true do if X<=17 then` (bootstrap decoder)
    head_old = "while true do if X<=17 then"
    if src.count(head_old) == 1:
        src = src.replace(head_old, "while true do __PR.f(X);if X<=17 then", 1)
        print("phase-state probe: inserted")
    else:
        m = re.search(r"while true do if (\w+)<=", src)
        assert m, "no phase machine found"
        v = m.group(1)
        src = src.replace(m.group(0), "while true do __PR.f(%s);if %s<=" % (v, v), 1)
        print("phase-state probe: generic head (%s)" % v)

    # 2. machine-table intercept + pcall-wrapped bootstrap
    m = re.search(r"return setmetatable\(", src)
    assert m, "no setmetatable bootstrap"
    tail_m = re.search(r"\},\{\}\):(\w+)\(\)\(\.\.\.\);\Z", src) or \
        re.search(r"\),\{\}\):(\w+)\(\)\(\.\.\.\);\Z", src)
    assert tail_m, "bootstrap tail not found"
    entry = tail_m.group(1)
    # include the machine table's closing brace; the `,{}` metatable argument
    # was part of the tail match, so re-add it
    p = "local __M = setmetatable(" + src[m.end():tail_m.start() + 1] + ",{})"
    p += (";local __OK,__R=__PC(__M.%s,__M,...);__DUMPM(__M,__R,__OK,__R);"
          "if __OK then return __R else error(__R) end;" % entry)
    print("intercept: entry %s wrapped in pcall + post-mortem dump" % entry)

    runs = [len(mm.group(0)) - 1 for mm in re.finditer(r"\[=*\[|\]=*\]", p)]
    level = (max(runs) + 1) if runs else 0
    lit = "[" + "=" * level + "[" + p + "]" + "=" * level + "]"
    harness = HARNESS.replace("__SAMPLE_LIT__", lit)
    open(out, "w", encoding="latin1", newline="\n").write(harness)
    print("wrote", out, len(harness))


if __name__ == "__main__":
    main()
