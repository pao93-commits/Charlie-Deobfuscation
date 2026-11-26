-- v15_minrun.luau -- minimal native-speed runner for v15.0 samples.
-- No envlog engine: native buffer/string/table ops (C speed). loadstring is
-- wrapped to capture (a) the deobfuscated VM payload source and (b) the
-- bytecode-buffer vararg the machine passes into the payload; then the
-- payload still runs natively so the sample executes as far as plain Luau
-- allows (it stops at executor-global probes -- the engine sim phase covers
-- those).
-- bin/luau's _G is readonly, so the sample chunk and every nested load run in
-- a writable env that inherits the real globals.

local realLS = loadstring
local realBYTE = string.byte
local realFMT = string.format
local realCONCAT = table.concat
local realTYPE = type

local function hexstr(s)
    local t = table.create(#s)
    for i = 1, #s do
        t[i] = realFMT("%02x", realBYTE(s, i))
    end
    return realCONCAT(t)
end

local __LSN = 0
local function wrappedLS(src, name)
    if realTYPE(src) == "string" and #src >= 1024 then
        __LSN += 1
        print(string.format("\0LOADSTRING\0n=%d len=%d name=%s", __LSN, #src, tostring(name)))
        print("\0LSRC" .. __LSN .. "\0" .. hexstr(src))
    end
    local f, err = realLS(src, name)
    if f then
        return function(...)
            local n = select("#", ...)
            print("\0PAYLOAD-CALL\0n=" .. n)
            for i = 1, n do
                local v = select(i, ...)
                local tv = realTYPE(v)
                if tv == "buffer" then
                    local len = buffer.len(v)
                    print("\0PAYLOAD-BUF\0i=" .. i .. " len=" .. len)
                    print("\0PBUF" .. i .. "\0" .. hexstr(buffer.tostring(v)))
                else
                    print("\0PAYLOAD-ARG\0i=" .. i .. " type=" .. tv .. " val=" .. tostring(v):sub(1, 80))
                end
            end
            return f(...)
        end, err
    end
    return f, err
end

print("\0MINRUN-BEGIN\0")
local __GENV = {}
local ok, err = pcall(function()
    -- minimal Roblox-global shims: v15.0 machine tables read Vector2.new /
    -- Vector3.new / vector.create / typeof / Instance.new / Random /
    -- identifyexecutor at construction time; plain Luau has none of them.
    -- The engine sim phase provides the full surface. Unknown-global reads
    -- are logged (ENVPROBE) so every executor global the machine probes
    -- surfaces in one run.
    local realTYPE = type
    local function fakeInstance(class, parent)
        local inst = { ClassName = class, Name = class, Parent = parent }
        setmetatable(inst, {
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
        return inst
    end
    local rstate = 12345
    local function rnext()
        rstate = (rstate * 1103515245 + 12345) % 2147483648
        return rstate / 2147483648
    end
    -- executor parity for the checkFunction fingerprint: executors render
    -- C closures as "function: builtin" (plain Luau CLI renders addresses).
    -- Library-member functions are C; machine-local Lua functions keep
    -- their identity rendering.
    local __CFNS = {}
    for _, lib in ipairs({ string, table, math, buffer, coroutine, bit32, os }) do
        for _, v in pairs(lib) do
            if realTYPE(v) == "function" then __CFNS[v] = true end
        end
    end
    local realTOSTRING = tostring
    local env = setmetatable({
        loadstring = wrappedLS,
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
        Rect = { new = function(a, b, c, d) return { Min = a, Max = b } end },
    Region3 = { new = function(a, b) return { CFrame = a } end },
    Ray = { new = function(a, b) return { Origin = a, Direction = b } end },
    Faces = { new = function(...) return { Front = true, Top = true } end },
    iscclosure = function(f) return type(f) == "function" and (f == tostring or f == print) end,
    islclosure = function(f) return type(f) == "function" and not (f == tostring or f == print) end,
    isexecutorclosure = function(f) return false end,
    newcclosure = function(f) return f end,
    getexecutorname = function() return "Wave", "1.0.0" end,
    identifyexecutor = function() return "Wave", "1.0.0" end,
        game = { GetService = function(_, s) return fakeInstance(s) end },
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
            print("\0ENVPROBE\0" .. tostring(k))
            return nil
        end,
    })
    local chunk = assert(realLS(SAMPLE_SRC, "=sample"))
    setfenv(chunk, env)
    return chunk()
end)
print("\0MINRUN-END\0 ok=" .. tostring(ok) .. " err=" .. tostring(err):sub(1, 400))
print("MINRUN-DONE")
