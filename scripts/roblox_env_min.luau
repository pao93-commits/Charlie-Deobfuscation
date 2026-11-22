-- roblox_env_min.luau -- bare-minimum datatype stubs: just Rect/Color3/task/
-- Drawing, without executor/service globals. Env mode for loaders whose
-- anti-tamper probes reject executor-shaped environments.

if not Rect then
    Rect = { new = function(...) return { __rect = true, ... } end }
end
if not Color3 then
    Color3 = {
        new = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
        fromRGB = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
    }
end
if not Drawing then
    getfenv().Drawing = { new = function(kind)
        return { __kind = kind, Visible = false, Remove = function(self) self.__removed = true end,
            Position = nil, Size = nil, Color = nil, Thickness = 1, Filled = false, Text = nil }
    end, Fonts = {} }
end
if not task then
    -- faithful Roblox task model: spawn/defer resume the coroutine ONCE (it
    -- suspends at its first yield), wait yields when yieldable, cancel closes
    -- the thread. A no-op cancel or non-yielding wait desyncs loader watchdog
    -- coroutines and hangs the main thread in an unobservable spin.
    local function start(f, ...)
        local args = table.pack(...)
        local co = coroutine.create(function() f(table.unpack(args, 1, args.n)) end)
        coroutine.resume(co)
        return co
    end
    task = {
        spawn = function(f, ...) return start(f, ...) end,
        defer = function(f, ...) return start(f, ...) end,
        delay = function(_, f, ...) return start(f, ...) end,
        wait = function()
            if coroutine.isyieldable() then coroutine.yield() end
            return 0
        end,
        cancel = function(co)
            if type(co) == "thread" then pcall(coroutine.close, co) end
        end,
    }
end
