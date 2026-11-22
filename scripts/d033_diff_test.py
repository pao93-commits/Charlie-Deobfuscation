#!/usr/bin/env python3
"""d033_diff_test.py -- differential behavior test for the defactorize pass.

Loads ORIGINAL and DEFACTORIZED variants of the d033 deliverable under the
same stub env, drives every RenderStepped callback registered by the program
multiple times, and compares the outputs byte-for-byte.  Identical output
proves the factory collapse preserved runtime semantics.
"""
import subprocess
import sys

BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau'
V = '/home/z/my-project/Charlie-Deobfuscation/scripts/verify_final.py'

ENV = open('/home/z/my-project/scripts/roblox_env.luau', encoding='utf-8').read()
import re as _re
m = _re.search(r"-- export the datatype surface.*?G\.workspace = workspace\nend", ENV, _re.S)
if m:
    ENV = ENV[: m.start()] + (
        "return {\n"
        "    Enum = Enum, Random = Random, Vector3 = Vector3, Vector2 = Vector2,\n"
        "    CFrame = CFrame, UDim = UDim, UDim2 = UDim2, Instance = Instance,\n"
        "    Path2DControlPoint = Path2DControlPoint, game = game, workspace = workspace,\n"
        "}\n"
    ) + ENV[m.end():]
ENV = ENV.replace("return {\n", "local __surface = {\n", 1)
ENV += """
for __k, __v in pairs(__surface) do
    getfenv()[__k] = __v
end
"""

STUB = r"""
if not Color3 then
    Color3 = {
        new = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
        fromRGB = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
        fromHSV = function(h, s, v) return { __c3 = true, h = h, s = s, v = v } end,
    }
end
if not Drawing then
    getfenv().Drawing = { new = function(kind)
        return { __kind = kind, Visible = false, Remove = function(self) self.__removed = true end,
            Position = nil, Size = nil, Color = nil, Thickness = 1, Filled = false, Text = nil,
            PointA = nil, PointB = nil, PointC = nil, From = nil, To = nil, ZIndex = 1 }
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
getfenv().getgenv = function() return {} end
getfenv().tick = function() return 0 end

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
__lp.Team = Instance.new("Team")
__ps.LocalPlayer = __lp
__ps.GetPlayers = function(_)
    local other = Instance.new("Player")
    other.Name = "OtherGuy"
    other.Team = __lp.Team
    local hum = Instance.new("Humanoid")
    hum.Health = 100
    hum.MaxHealth = 100
    local hrp = Instance.new("Part")
    hrp.Position = Vector3.new(5, 2, 5)
    local head = Instance.new("Part")
    local char = Instance.new("Model")
    char.Name = "OtherChar"
    hum.Parent = char
    hrp.Parent = char
    head.Parent = char
    other.Character = char
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    local clan = Instance.new("IntValue")
    clan.Name = "Clan"
    clan.Value = 42
    local skill = Instance.new("StringValue")
    skill.Name = "CurrentSkill"
    skill.Value = "fire"
    clan.Parent = stats
    skill.Parent = stats
    stats.Parent = other
    return { __lp, other }
end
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
__cam.WorldToViewportPoint = function(_, wp)
    return Vector2.new(960 + wp.X, 540 + wp.Y), true, wp.Z
end
__ws.CurrentCamera = __cam
getfenv().game = setmetatable({}, {
    __index = function(_, k)
        if k == "GetService" then return function(_, n) return __getService(n) end end
        if k == "ClassName" then return "DataModel" end
        return nil
    end,
})
getfenv().workspace = __ws

local __out = {}
local __print = print
print = function(...)
    local a = {}
    for i = 1, select("#", ...) do a[i] = tostring(select(i, ...)) end
    __out[#__out + 1] = table.concat(a, " ")
end
local __fn = loadstring([===[
@@BODY@@
]===])
local __ok, __err = pcall(__fn)
__print("LOAD ok=" .. tostring(__ok) .. " err=" .. tostring(__err))
for __i, __cb in ipairs(__rsSig.__callbacks) do
    for __r = 1, 3 do
        local __cok, __cerr = pcall(__cb)
        __print("cb" .. __i .. " r" .. __r .. " ok=" .. tostring(__cok)
            .. " err=" .. tostring(__cerr))
    end
end
print = __print
__print(table.concat(__out, "\n"))
"""


def build(path):
    body = open(path, encoding='utf-8').read().replace(']===]', ']==]==]')
    return ENV + STUB.replace('@@BODY@@', body)


def run(path):
    stub = build(path)
    open('/tmp/_d033_diff.luau', 'w', encoding='utf-8').write(stub)
    r = subprocess.run([BIN, '/tmp/_d033_diff.luau'], capture_output=True,
                       text=True, timeout=60)
    return r.stdout.strip() + ('|STDERR:' + r.stderr.strip() if r.stderr.strip() else '')


a = run(sys.argv[1])
b = run(sys.argv[2])


def norm(out):
    """Normalize the LOAD return-value slot: the original ends with the
    program-map return table (loader artifact); the defactorized file must
    return nothing.  Everything else must match byte-for-byte."""
    lines = out.split('\n')
    fixed = []
    for ln in lines:
        if ln.startswith('LOAD ok='):
            ok = ln.split('err=')[0]
            fixed.append(ok + 'err=<normalized>')
        else:
            fixed.append(ln)
    return '\n'.join(fixed)


na, nb = norm(a), norm(b)
if na == nb:
    print('BEHAVIOR IDENTICAL (modulo loader-artifact return value)')
    print(nb[:900])
    if 'err=<normalized>' not in nb or 'LOAD ok=true' not in nb:
        print('!! load did not succeed')
        sys.exit(1)
    sys.exit(0)
print('BEHAVIOR DIFFERS')
print('--- original ---')
print(a[:1500])
print('--- defactorized ---')
print(b[:1500])
sys.exit(1)
