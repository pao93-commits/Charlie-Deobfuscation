#!/usr/bin/env python3
"""luaq_make_runner2.py -- SHA-256 harness generator for the Luaq v2.8.1 sample.

Session-1 recon proved the module aborts in the kit factory's hash-backend
probing: no `crypt.hash` / `crypt.hmac.hash` / `EncodingService` in the env.
This generator embeds a pure-Luau SHA-256 (work/luaq/gen/sha256.luau, verified
against FIPS 180-4 vectors incl. the kit's own 4 vectors) as `crypt.hash`
returning raw 32-byte digests, which is the exact interface the kit verifies
(pcall(crypt.hash, input, 'sha256'|'SHA256') -> 32-byte string == vector).

Run: python3 scripts/luaq_make_runner2.py
     bin/luau work/luaq/gen/runner2.luau
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
SAMPLE = (ROOT / 'upload' / 'luaq_sample.txt').read_text(encoding='utf-8', errors='replace')
SHA = (ROOT / 'work' / 'luaq' / 'gen' / 'sha256.luau').read_text(encoding='utf-8')
OUT = ROOT / 'work' / 'luaq' / 'gen' / 'runner2.luau'

assert '[====[' not in SAMPLE and ']====]' not in SAMPLE

HARNESS = '''-- luaq SHA-256 harness (generated: luaq_make_runner2.py)
-- pure-Luau SHA-256 exposed as crypt.hash -> the kit's backend probing passes.
local READ_LIMIT = 6000
local reads, reads_n = {}, 0
local svc_calls = {}
local task_calls, cloneref_calls, crypt_calls = 0, 0, 0
local watch_yield = 0

local realG = getfenv()

local function mk_service(name)
    return setmetatable({__svc = name}, {
        __index = function(t, k)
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

-- pure-Luau SHA-256 (verified against FIPS vectors) ------------------------
local __sha = (function()
@@SHA256@@
end)()

local function sha256_hex(s) return __sha.tohex(__sha.sha256(s)) end

local crypt_tbl = {
    hash = function(data, algo)
        crypt_calls = crypt_calls + 1
        if crypt_calls <= 12 then
            print(string.format("crypt.hash(#%d=%d, algo=%s)", crypt_calls, #data, tostring(algo)))
        end
        return __sha.sha256(data)
    end,
    hmac = setmetatable({}, {
        __index = function(t, k)
            svc_calls[#svc_calls + 1] = "crypt.hmac." .. tostring(k)
            return nil
        end,
    }),
}

local Enum_stub = setmetatable({}, {
    __index = function(t, k)
        svc_calls[#svc_calls + 1] = "Enum." .. tostring(k)
        return setmetatable({}, {__index = function(tt, kk)
            svc_calls[#svc_calls + 1] = "Enum." .. tostring(k) .. "." .. tostring(kk)
            return nil
        end})
    end,
})

local env = setmetatable({
    game = game_stub,
    task = task_stub,
    cloneref = cloneref_stub,
    crypt = crypt_tbl,
    Enum = Enum_stub,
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
local dt = os.clock() - t0
print("=== module call:", tostring(ok), "res1:", tostring(r1), "type:", type(r1), "elapsed:", dt)
print("=== env reads:", reads_n, "task.wait:", task_calls, "cloneref:", cloneref_calls, "crypt.hash calls:", crypt_calls)
print("=== global reads (first " .. math.min(reads_n, READ_LIMIT) .. "):")
for i = 1, #reads do print("READ " .. i .. " " .. reads[i]) end
print("=== service/member probes (first 100):")
for i = 1, math.min(#svc_calls, 100) do print("SVC " .. i .. " " .. svc_calls[i]) end
print("=== total service probes:", #svc_calls)
'''

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text(
    HARNESS.replace('@@SAMPLE@@', SAMPLE).replace('@@SHA256@@', SHA).replace('READ_LIMIT_PLACEHOLDER', '6000'),
    encoding='utf-8')
print(f'wrote {OUT} ({OUT.stat().st_size} bytes)')
