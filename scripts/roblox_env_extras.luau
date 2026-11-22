-- roblox_env_extras.luau -- executor/service stubs mirrored from the
-- verify_final.py gate ENV_ADDITIONS (env part only, no print/loadstring
-- wrapper). Loaded AFTER roblox_env.luau by capture/run harnesses so the
-- loader sees the SAME canonical environment the gate uses.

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
    -- faithful Roblox task model (see roblox_env_min.luau)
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
__GENV = {}
getfenv().getgenv = function() return __GENV end
getfenv().getrenv = getfenv
getfenv().identifyexecutor = function() return "Wave" end
getfenv().islclosure = function() return true end
getfenv().iscclosure = function() return true end
getfenv().tick = function() return 0 end
getfenv().shared = {}
getfenv().hookfunction = function(_, g) return g end
getfenv().setclipboard = function() end
getfenv().writefile = function() end
getfenv().readfile = function() return "" end
getfenv().isfile = function() return false end
local __sigNames = { "AncestryChanged", "ChildAdded", "ChildRemoved",
    "DescendantAdded", "DescendantRemoving", "Changed", "Destroying", "Removed" }
local __svc = {}
local function __getService(name)
    if __svc[name] ~= nil then return __svc[name] end
    local s = Instance.new(name)
    s.Name = name
    __svc[name] = s
    return s
end
local __ps = __getService("Players")
local __lp = Instance.new("Player")
__lp.Name = "LocalGuy"
__ps.LocalPlayer = __lp
__ps.GetPlayers = function(_) return { __lp } end
local __rs = __getService("RunService")
local __rsSig = { __callbacks = {} }
__rsSig.Connect = function(_, fn)
    __rsSig.__callbacks[#__rsSig.__callbacks + 1] = fn
    return { Disconnect = function() end }
end
__rs.RenderStepped = __rsSig
local __ws = __getService("Workspace")
local __cam = Instance.new("Camera")
__cam.Name = "CurrentCamera"
__cam.ViewportSize = Vector2.new(1920, 1080)
__ws.CurrentCamera = __cam
getfenv().game = setmetatable({}, {
    __index = function(_, k)
        if k == "GetService" then return function(_, n) return __getService(n) end end
        if k == "ClassName" then return "DataModel" end
        if k == "HttpGet" or k == "HttpGetAsync" then
            return function(_, url)
                return "return nil"
            end
        end
        if k == "GetObjectsAsync" or k == "GetObjects" then
            return function(_, _url)
                return {}
            end
        end
        if k == "PostAsync" then
            return function(_, _url, _data)
                return ""
            end
        end
        for _, sn in ipairs(__sigNames) do
            if k == sn then
                return { Connect = function() return { Disconnect = function() end } end,
                    Wait = function() end, Disconnect = function() end }
            end
        end
        return nil
    end,
    __tostring = function() return "game" end,
})
getfenv().workspace = __ws
getfenv().Workspace = __ws
getfenv().Players = __ps
getfenv().RunService = __rs
getfenv().LocalPlayer = __lp
