#!/usr/bin/env python3
"""verify_final.py -- compile+run every final decomp output under bin/luau.
A program 'passes' if it parses; runtime behavior is compared where meaningful."""
import subprocess, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import verify_rules

BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau'
DIR = '/home/z/my-project/Charlie-Deobfuscation/results/final'
files = sorted(f for f in os.listdir(DIR) if f.endswith('.luau'))
for f in files:
    path = os.path.join(DIR, f)
    src = open(path, encoding='latin1').read()
    # 1. comment scan (user forbids comment lines)
    comments = [l for l in src.split('\n') if l.strip().startswith('--')]
    # 2. full regex rule engine (placeholders, VM artifacts, parser tricks,
    #    structure balance, encoding)
    rfail, rwarn = verify_rules.verify_text(src)
    ph = rfail
    # 3. compile check via luau-compile
    r = subprocess.run([BIN.replace('luau', 'luau-compile'), path], capture_output=True, text=True)
    ok = r.returncode == 0
    # 4. run check with a stub env (the deobf scripts reference Roblox stuff loosely)
    stub = '''
local out = {}
local fn = loadstring([===[
ESC_BODY
]===])
local env = {}
env.print = function(...) local a = {} for i = 1, select("#", ...) do a[i] = tostring(select(i, ...)) end out[#out+1] = table.concat(a, " ") end
env.warn = env.print
env.assert = assert
env.error = error
env.pcall = pcall
env.xpcall = xpcall
env.setmetatable = setmetatable
env.getmetatable = getmetatable
env.rawget = rawget
env.rawset = rawset
env.type = type
env.tostring = tostring
env.tonumber = tonumber
env.typeof = typeof
env.select = select
env.unpack = unpack
env.next = next
env.pairs = pairs
env.ipairs = ipairs
env.bit32 = bit32
env.table = table
env.string = string
env.math = math
env.os = os
env.buffer = buffer
env.vector = vector
env.coroutine = coroutine
env.loadstring = loadstring
env.setfenv = setfenv
env.getfenv = getfenv
env.getgenv = function() return {} end
env.getrenv = function() return env end
local function mkinstance(cn, parent)
    local inst
    local sigs = {}
    local function mkconn() return { Disconnect = function() end, Connected = true } end
    inst = setmetatable({ Name = cn, ClassName = cn }, {
        __index = function(t, k)
            if k == "AncestryChanged" or k == "DescendantRemoving" or k == "ChildAdded" or k == "ChildRemoved" then
                sigs[k] = sigs[k] or { Connect = function(_, f) return mkconn() end }
                return sigs[k]
            end
            if k == "SetControlPoints" then return function(_, pts) rawset(t, "_pts", pts) end end
            if k == "GetControlPoints" then return function() return rawget(t, "_pts") or {} end end
            if k == "GetLength" then return function() return 0 end end
            if k == "GetPositionOnCurve" or k == "GetPositionOnCurveArcLength" then return function(_, u) return vector.create(0, 0, 0) end end
            if k == "GetTangentOnCurve" or k == "GetTangentOnCurveArcLength" then return function(_, u) return vector.create(1, 0, 0) end end
            if k == "GetChildren" then return function() return {} end end
            if k == "WaitForChild" then return function(_, n) return mkinstance(n) end end
            if k == "Destroy" then return function() end end
            if k == "IsA" then return function(_, c) return c == cn end end
            return nil
        end,
    })
    if parent ~= nil and type(parent) == "table" then inst.Parent = parent end
    return inst
end
env.Instance = { new = mkinstance }
env.UDim2 = { new = function(a, b, c, d) return { X = a, OffsetX = b, Y = c, OffsetY = d } end, fromScale = function(a, b) return env.UDim2.new(a, 0, b, 0) end, fromOffset = function(a, b) return env.UDim2.new(0, a, 0, b) end }
env.UDim = { new = function(a, b) return { Scale = a, Offset = b } end }
env.Path2DControlPoint = { new = function(a, b, c) return { Left = a, Position = b, Right = c } end }
env.Vector2 = { new = function(x, y) return { X = x, Y = y, Unit = { X = x, Y = y }, Magnitude = math.sqrt((x or 0) ^ 2 + (y or 0) ^ 2) } end }
env.Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z, Unit = { X = x, Y = y, Z = z }, Magnitude = math.sqrt((x or 0) ^ 2 + (y or 0) ^ 2 + (z or 0) ^ 2) } end }
env.Color3 = { new = function(r, g, b) return { R = r or 0, G = g or 0, B = b or 0 } end, fromRGB = function(r, g, b) return env.Color3.new((r or 0) / 255, (g or 0) / 255, (b or 0) / 255) end }
env.Enum = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return { Name = "EnumItem", Value = 0 } end }) end })
local services = {}
local function mksvc(svc)
    return setmetatable({ ClassName = svc, Name = svc }, {
        __index = function(_, k2)
            if k2 == "HttpGet" then return function(url) return "return nil" end end
            if k2 == "AncestryChanged" or k2 == "DescendantRemoving" or k2 == "ChildAdded" then
                return { Connect = function(_, f) return { Disconnect = function() end } end }
            end
            return nil
        end,
    })
end
env.game = setmetatable({}, { __index = function(t, k)
    if k == "HttpGet" then return function(url) return "return nil" end end
    if k == "GetService" then
        return function(_, svc)
            services[svc] = services[svc] or mksvc(svc)
            return services[svc]
        end
    end
    if k == "AncestryChanged" or k == "DescendantRemoving" or k == "ChildAdded" then
        return { Connect = function(_, f) return { Disconnect = function() end } end }
    end
    if k == "ClassName" then return "DataModel" end
    return nil
end })
env.workspace = env.game
env.script = { Name = "Script", ClassName = "Script" }
env.SCRIPT_KEY = nil
env.task = { wait = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, delay = function(d, f, ...) if type(f) == "function" then return f(...) end end, cancel = function() end }
env.islclosure = function() return true end
env.iscclosure = function() return true end
env.identifyexecutor = function() return "Wave" end
env.tick = function() return 0 end
env.shared = {}
setfenv(fn, env)
local ok, err = pcall(fn)
print("RUN ok=" .. tostring(ok) .. " err=" .. tostring(err):sub(1, 120) .. " out=" .. table.concat(out, " | "):sub(1, 150))
'''.replace('ESC_BODY', src.replace(']===]', ']==]==]'))
    open('/tmp/verify_wrap.luau', 'w', encoding='latin1').write(stub)
    rr = subprocess.run([BIN, '/tmp/verify_wrap.luau'], capture_output=True, text=True, timeout=30)
    run = rr.stdout.strip().split('\n')[-1] if rr.stdout else 'NO OUTPUT'
    status = 'OK' if ok and not comments and not ph else 'ISSUES'
    print(f'{f}: compile={"ok" if ok else "FAIL"} comments={len(comments)} rule-fails={len(ph)} rule-warns={len(rwarn)} | {run[:140]} [{status}]')
    for rid, d in ph:
        print(f'   FAIL {rid}: {d[:170]}')
    for rid, d in rwarn:
        print(f'   warn {rid}: {d[:170]}')
