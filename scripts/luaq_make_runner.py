#!/usr/bin/env python3
"""luaq_make_runner.py -- first-run recon harness generator for the Luaq
v2.8.1 sample.

Generates work/luaq/gen/runner.luau:
  - embeds the sample source at long-bracket level 4 (sample uses [[ and [=[)
  - runs it under a custom environment that ADDS executor-style globals
    (game/task/cloneref stubs, all logging) but never wraps core libs
    (sandbox fidelity rule from DESIGN.md)
  - every global read through the env is logged (name + type), giving a
    complete environment-probe trace of the payload
  - pcall wrapper reports the failure point (the kit's next env requirement)

Usage: python3 luaq_make_runner.py [LIMIT_READS]
Run:   bin/luau work/luaq/gen/runner.luau
"""
import pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SAMPLE = (ROOT / 'upload' / 'luaq_sample.txt').read_text(encoding='utf-8', errors='replace')
OUT = ROOT / 'work' / 'luaq' / 'gen' / 'runner.luau'
LIMIT = sys.argv[1] if len(sys.argv) > 1 else '4000'

# safety: verify bracket level 4 not present in sample
assert '[====[' not in SAMPLE and ']====]' not in SAMPLE

HARNESS = '''-- luaq first-run harness (generated: luaq_make_runner.py)
local READ_LIMIT = @LIMIT@
local reads, reads_n = {}, 0
local svc_calls = {}
local task_calls = 0
local cloneref_calls = 0

local realG = getfenv()

-- auto-vivifying service stub: every requested service name is logged
local function mk_service(name)
    return setmetatable({__svc = name}, {
        __index = function(t, k)
            -- log member probe
            svc_calls[#svc_calls + 1] = name .. "." .. tostring(k)
            return nil
        end,
    })
end

local game_stub = setmetatable({__svc = "game"}, {
    __index = function(t, k)
        if k == "GetService" then
            return function(self, sname)
                svc_calls[#svc_calls + 1] = "GetService:" .. tostring(sname)
                return mk_service(tostring(sname))
            end
        end
        svc_calls[#svc_calls + 1] = "game." .. tostring(k)
        return nil
    end,
})

local task_stub = setmetatable({}, {
    __index = function(t, k)
        if k == "wait" then
            return function(...)
                task_calls = task_calls + 1
                return 0.03, 0
            end
        end
        if k == "spawn" or k == "defer" or k == "delay" then
            return function(f, ...) return f(...) end
        end
        if k == "cancel" or k == "synchronize" or k == "desynchronize" then
            return function() end
        end
        svc_calls[#svc_calls + 1] = "task." .. tostring(k)
        return nil
    end,
})

local cloneref_stub = function(x)
    cloneref_calls = cloneref_calls + 1
    return x
end

local env = setmetatable({
    game = game_stub,
    task = task_stub,
    cloneref = cloneref_stub,
}, {
    __index = function(t, k)
        local v = realG[k]
        reads_n = reads_n + 1
        if reads_n <= READ_LIMIT then
            reads[#reads + 1] = tostring(k) .. " : " .. type(v)
        end
        return v
    end,
})

local src = [=====[
@@SAMPLE@@
]=====]

local t0 = os.clock()
local fn, err = loadstring(src, "=(luaq sample)")
if not fn then
    print("LOAD FAILED:", tostring(err))
    return
end
setfenv(fn, env)
local ok, r1, r2, r3 = pcall(fn)
print("=== module call:", tostring(ok), "res1:", tostring(r1), "type:", type(r1))
local dt = os.clock() - t0
print("=== elapsed:", dt, "s; env reads:", reads_n, "task.wait calls:", task_calls,
      "cloneref calls:", cloneref_calls)
print("=== global reads (first " .. math.min(reads_n, READ_LIMIT) .. "):")
for i = 1, #reads do print("READ " .. i .. " " .. reads[i]) end
print("=== service/member probes (first 200):")
for i = 1, math.min(#svc_calls, 200) do print("SVC " .. i .. " " .. svc_calls[i]) end
print("=== total service/member probes:", #svc_calls)
'''

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text(HARNESS.replace('@@SAMPLE@@', SAMPLE).replace('@LIMIT@', str(LIMIT)), encoding='utf-8')
print(f'wrote {OUT} ({OUT.stat().st_size} bytes)')
