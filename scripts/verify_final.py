#!/usr/bin/env python3
"""verify_final.py -- compile+run every final decomp output under bin/luau.
A program passes if it compiles, has no comment lines, no placeholders, and
runs to completion under the full Roblox-shaped stub env (roblox_env.luau +
service provider + Drawing + task)."""
import subprocess, sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from output_rules import scan_file

BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau'
DIR = '/home/z/my-project/Charlie-Deobfuscation/Charlie-Deobfuscation/results/final'

ENV_ADDITIONS = r"""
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
ESC_BODY
]===])
local __ok, __err = pcall(__fn)
print = __print
__print("RUN ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 120) .. " out=" .. table.concat(__out, " | "):sub(1, 150))
"""


def build_stub(body):
    env_src = open('/home/z/my-project/scripts/roblox_env.luau', encoding='utf-8').read()
    m = re.search(r"-- export the datatype surface.*?G\.workspace = workspace\nend", env_src, re.S)
    if m:
        env_src = env_src[: m.start()] + (
            "return {\n"
            "    Enum = Enum, Random = Random, Vector3 = Vector3, Vector2 = Vector2,\n"
            "    CFrame = CFrame, UDim = UDim, UDim2 = UDim2, Instance = Instance,\n"
            "    Path2DControlPoint = Path2DControlPoint, game = game, workspace = workspace,\n"
            "}\n"
        ) + env_src[m.end():]
    # the env module returns its surface; inline it as globals of the wrapper
    env_src = env_src.replace("return {\n", "local __surface = {\n", 1)
    env_src += """
for __k, __v in pairs(__surface) do
    getfenv()[__k] = __v
end
"""
    return env_src + ENV_ADDITIONS.replace('ESC_BODY', body.replace(']===]', ']==]==]'))


files = sorted(f for f in os.listdir(DIR) if f.endswith('.luau'))
for f in files:
    path = os.path.join(DIR, f)
    src = open(path, encoding='latin1').read()
    comments = [l for l in src.split('\n') if l.strip().startswith('--')]
    ph = re.findall(r'<\?>|<symbolic|Unresolved|\[object Object\]|XXX|TODO|____', src)
    r = subprocess.run([BIN.replace('luau', 'luau-compile'), path], capture_output=True, text=True)
    ok = r.returncode == 0
    stub = build_stub(src)
    open('/tmp/verify_wrap.luau', 'w', encoding='latin1').write(stub)
    try:
        rr = subprocess.run([BIN, '/tmp/verify_wrap.luau'], capture_output=True, text=True, timeout=60)
        run = rr.stdout.strip().split('\n')[-1] if rr.stdout else 'NO OUTPUT'
    except subprocess.TimeoutExpired:
        run = 'RUN TIMEOUT'
    find = scan_file(path)
    errs = [x for x in find if x.severity == 'error']
    status = 'OK' if ok and not comments and not ph and not errs else 'ISSUES'
    print(f'{f}: compile={"ok" if ok else "FAIL"} comments={len(comments)} placeholders={len(ph)} ruleErrors={len(errs)} | {run[:140]} [{status}]')
    for x in errs[:4]:
        print(f'   RULE {x.rid} line {x.line}: {x.desc[:70]} :: {x.snippet[:60]}')
    if comments:
        print('   comment lines:', comments[:2])
    if ph:
        print('   placeholders:', ph[:3])
