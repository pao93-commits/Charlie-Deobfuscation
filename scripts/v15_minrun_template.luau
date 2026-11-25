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
local ok, err = pcall(function()
    -- minimal Roblox-global shims: v15.0 machine tables read Vector2.new /
    -- Vector3.new / vector.create / typeof at construction time; plain Luau
    -- has none of them. The engine sim phase provides the full surface.
    -- Unknown-global reads are logged (ENVPROBE) so every executor global
    -- the machine probes surfaces in one run.
    local env = setmetatable({
        loadstring = wrappedLS,
        Vector2 = { new = function(x, y) return { X = x, Y = y } end },
        Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
        vector = { create = function(x, y, z) return { X = x, Y = y, Z = z } end },
        typeof = function(v) return realTYPE(v) end,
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
