#!/usr/bin/env python3
"""v152_4_canon_env_test.py -- run the v152_4 sample's VM under the CANONICAL
gate environment (roblox_env + verify_final stub additions), the exact env
that passes the v152_3 per-build flow, and capture the failure point."""
import subprocess
import re

BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau'
SAMPLE = '/home/z/my-project/Charlie-Deobfuscation/samples/v15_0/sample_v150_dispatch.lua'
ROBLOX_ENV = '/home/z/my-project/scripts/roblox_env.luau'

env = open(ROBLOX_ENV, encoding='utf-8').read()
m = re.search(r"-- export the datatype surface.*?G\.workspace = workspace\nend", env, re.S)
if m:
    env = env[: m.start()] + (
        "return {\n"
        "    Enum = Enum, Random = Random, Vector3 = Vector3, Vector2 = Vector2,\n"
        "    CFrame = CFrame, UDim = UDim, UDim2 = UDim2, Instance = Instance,\n"
        "    Path2DControlPoint = Path2DControlPoint, game = game, workspace = workspace,\n"
        "}\n"
    ) + env[m.end():]
env = env.replace("return {\n", "local __surface = {\n", 1)
env += """
for __k, __v in pairs(__surface) do
    getfenv()[__k] = __v
end
"""

STUB = r"""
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
    local function tstub()
        return function(f, ...)
            local args = { ... }
            coroutine.wrap(function() f(table.unpack(args)) end)()
        end
    end
    task = { spawn = tstub(), defer = tstub(),
        delay = function(d, f, ...) tstub()(f, ...) end,
        wait = function() return 0 end, cancel = function() end }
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

local __out = {}
local __print = print
print = function(...)
    local a = {}
    for i = 1, select("#", ...) do a[i] = tostring(select(i, ...)) end
    __out[#__out + 1] = table.concat(a, " ")
end
local __fn = loadstring([===[
__PAYLOAD_BODY__
]===])
local __ok, __err = pcall(__fn)
print = __print
__print("RUN ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 120) .. " out=" .. table.concat(__out, " | "):sub(1, 150))
"""


sample = open(SAMPLE, encoding='utf-8', errors='replace').read()
# loadstring keeps the chunk's own vararg context (the VM's :mT(...) main
# call needs it); wrapping in a plain function would break '...'
esc = sample.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n').replace('\r', '\\r')
inner = ('local __f = loadstring("' + esc + '")\n'
         'local __ok, __err = pcall(__f)\n'
         'print("RESULT ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 160))\n')
stub_full = env + STUB.replace('__PAYLOAD_BODY__', '__ESC_SAMPLE__')
stub_full = stub_full.replace('__ESC_SAMPLE__', inner)
open('/tmp/v150_dispatch_canon.luau', 'w', encoding='utf-8', errors='replace').write(stub_full)
try:
    r = subprocess.run([BIN, '/tmp/v150_dispatch_canon.luau'], capture_output=True,
                       text=True, timeout=120)
    print('exit:', r.returncode)
    print('stdout tail:', r.stdout[-400:])
    print('stderr tail:', r.stderr[-300:])
except subprocess.TimeoutExpired:
    print('TIMEOUT after 120s (VM still running -- flow may be productive)')
