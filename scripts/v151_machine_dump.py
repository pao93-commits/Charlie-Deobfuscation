#!/usr/bin/env python3
"""v151_machine_dump.py -- build a harness that runs the nested v15.1 inner
chunk, intercepts the machine table right before :ly, dumps everything
reachable from it as JSON (the decoded VM state: handler closures + arrays),
then calls the returned payload function so the machine's own behaviour is
visible too.

Usage: v151_machine_dump.py <inner.lua> <pbuf.bin> <out.luau>
Run:   bin/luau --codegen <out.luau>  ->  \0MDUMP\0 JSON chunks on stdout
"""
import re
import sys

HARNESS = """--!nocheck
-- v15.1 machine-table dump harness
local realTYPE = type
local __H = __PBHEX_LIT__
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
        __SEEN[v] = __NCHUNK * 100000 + #__OUT  -- approximate stable id
        __OUT[#__OUT + 1] = '{'
        local n = 0
        for k, vv in pairs(v) do
            n += 1
            if n > 4000000 then break end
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
            __OUT[#__OUT - 1] = ''  -- drop trailing comma (safe: last was ',')
        end
        __OUT[#__OUT + 1] = '}'
        flush(false)
    elseif tv == "buffer" then
        __OUT[#__OUT + 1] = '{"$buffer":' .. tostring(buffer.len(v)) .. '}'
    elseif tv == "function" then
        __OUT[#__OUT + 1] = '{"$function":1}'
    elseif tv == "userdata" then
        __OUT[#__OUT + 1] = '{"$userdata":1}'
    elseif tv == "thread" then
        __OUT[#__OUT + 1] = '{"$thread":1}'
    else
        __OUT[#__OUT + 1] = '{"$' .. tv .. '":1}'
    end
end
env.__DUMPM = function(mt, ret)
    print("\\0MBEGIN\\0")
    print(string.rep(" ", 4000))
    dump({ machine = mt, ret = ret }, 0)
    flush(true)
    print("\\0MEND\\0")
    print(string.rep(" ", 4000))
end

local chunk = assert(loadstring(__INNER_LIT__, "=inner"))
setfenv(chunk, env)
print("\\0BEGIN\\0")
local t0 = os.clock()
local ok, ret = pcall(chunk, (function()
    local b = buffer.create(#__H // 2)
    for i = 1, #__H, 2 do buffer.writeu8(b, (i - 1) // 2, tonumber(__H:sub(i, i + 1), 16)) end
    return b
end)())
print(string.format("\\0MID\\0 ok=%s t=%.1f ret=%s", tostring(ok), os.clock() - t0, realTYPE(ret)) .. string.rep(" ", 4000))
print(string.format("\\0END\\0 ret=%s", realTYPE(ret)) .. string.rep(" ", 4000))
"""


def main():
    inner, pbuf, out = sys.argv[1], sys.argv[2], sys.argv[3]
    src = open(inner, encoding="latin1").read()
    pb = open(pbuf, "rb").read()

    # intercept the machine table: `return setmetatable({...},{}):ly(...);`
    head = "return setmetatable("
    assert src.startswith(head), "chunk does not start with return setmetatable("
    assert src.count("):ly(") == 1
    tail_old = "):ly(...);"
    tail_new = ");__R=__M:ly(...);__DUMPM(__M,__R);return __R;"
    p = "local __M = setmetatable(" + src[len(head):]
    p = "local __R=nil;" + p
    assert p.count(tail_old) == 1
    p = p.replace(tail_old, tail_new)
    print("patched machine-table intercept (dump after :ly)")

    runs = [len(m.group(0)) - 1 for m in re.finditer(r"\[=*\[|\]=*\]", p)]
    level = (max(runs) + 1) if runs else 0
    lit = "[" + "=" * level + "[" + p + "]" + "=" * level + "]"
    harness = HARNESS.replace("__INNER_LIT__", lit).replace("__PBHEX_LIT__", '"' + pb.hex() + '"')
    open(out, "w", encoding="latin1", newline="\n").write(harness)
    print("wrote", out, len(harness))


if __name__ == "__main__":
    main()
