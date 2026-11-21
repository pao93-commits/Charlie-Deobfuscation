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
env.game = setmetatable({}, { __index = function(t, k) if k == "HttpGet" then return function(url) return "return nil" end end return setmetatable({}, { __index = function() return function() return nil end end }) end })
env.workspace = env.game
env.script = { Name = "Script" }
env.Instance = { new = function(cn) return setmetatable({}, {}) end }
env.SCRIPT_KEY = nil
env.task = { wait = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end }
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
