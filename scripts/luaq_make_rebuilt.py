#!/usr/bin/env python3
"""luaq_make_rebuilt.py -- rebuild the Luaq module from its 19 exact source
slices (work/luaq/parts/) with optionally-beautified H and kit factory, so the
VM internals become instrumentable in readable form.

Flags:
  --pretty           use pretty/H.luau + pretty/kitfactory.luau (token-equal)
  --wrap-kit N,N..   wrap kit return positions N in call loggers
  --wrap-all         wrap every kit function position (1..59)
  --no-exec          boot the module but do NOT call the exported payload fn
  --fullhex          log string args/results as full hex (cap 700000 chars)
  --kitlog-limit N   kit log entry cap (default 200000)
  OUT                output path (default work/luaq/gen/rebuilt.luau)

Kit-call log lines are printed to stdout prefixed "K:" for redirection.

Usage: python3 scripts/luaq_make_rebuilt.py [--pretty] [--wrap-all] [--no-exec] [OUT]
       bin/luau work/luaq/gen/rebuilt.luau > work/luaq/dump/run.txt
"""
import pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
PARTS = ROOT / 'work' / 'luaq' / 'parts'
SHA = (ROOT / 'work' / 'luaq' / 'gen' / 'sha256.luau').read_text(encoding='utf-8')

args = sys.argv[1:]
pretty = '--pretty' in args
wrap_all = '--wrap-all' in args
no_exec = '--no-exec' in args
fullhex = '--fullhex' in args
wrap = []
if '--wrap-kit' in args:
    wrap = [int(x) for x in args[args.index('--wrap-kit') + 1].split(',') if x.strip()]
kitlog_limit = 200000
if '--kitlog-limit' in args:
    kitlog_limit = int(args[args.index('--kitlog-limit') + 1])
if wrap_all:
    wrap = list(range(1, 60))
pos_args = [a for a in args if not a.startswith('--')]
OUT = pathlib.Path(pos_args[-1]) if pos_args else ROOT / 'work' / 'luaq' / 'gen' / 'rebuilt.luau'

import json
manifest = json.loads((PARTS / 'manifest.json').read_text())


def load(part, use_pretty=False):
    if use_pretty and part['file'] in ('item_14_H.luau', 'item_18_slot29.luau'):
        name = 'H.luau' if part['file'].endswith('H.luau') else 'kitfactory.luau'
        return (ROOT / 'work' / 'luaq' / 'pretty' / name).read_text(encoding='utf-8').strip()
    return (PARTS / part['file']).read_text(encoding='utf-8').strip()


items = []
for part in manifest:
    src = load(part, pretty)
    key = part['slot']
    if isinstance(key, str):
        items.append(f'["{key}"]={src}')
    else:
        items.append(f"[{key}]={src}")

table_src = ",\n".join(items)

# kit wrapper: replaces slot [29] with a proxy that wraps the kit return values
# at the given positions with call loggers (identity-transparent proxies).
WRAP_SRC = ''
if wrap:
    WRAP_SRC = f'''
local __orig_kit = rawget(__t, 29)
local __FULLHEX = {('true') if fullhex else ('false')}
local function __tostr(v)
    local t = type(v)
    if t == 'string' then
        local n = #v
        if n > 0 and __FULLHEX and n <= 700000 then
            local pre = __HEXCACHE
            if not pre then
                pre = {{}}
                for i = 0, 255 do pre[i + 1] = __fmt("%02x", i) end
                __HEXCACHE = pre
            end
            local out = {{}}
            for i = 1, n do out[i] = pre[__byte(v, i) + 1] end
            return "s(" .. n .. ")h" .. __concat(out)
        end
        if n > 24 then
            if __FULLHEX and n <= 700000 then
                local pre = __HEXCACHE
                if not pre then
                    pre = {{}}
                    for i = 0, 255 do pre[i + 1] = __fmt("%02x", i) end
                    __HEXCACHE = pre
                end
                local out = {{}}
                for i = 1, n do out[i] = pre[__byte(v, i) + 1] end
                return "s(" .. n .. ")h" .. __concat(out)
            end
            local pre = {{}}
            for i = 1, 24 do pre[i] = __fmt("%02x", __byte(v, i)) end
            return __fmt("s(%d)[%s]", n, __concat(pre))
        end
        return __fmt("s(%d)%q", n, v)
    elseif t == 'table' then
        return "t:" .. tostring(v)
    elseif t == 'boolean' then
        return tostring(v)
    elseif v == nil then
        return "nil"
    end
    return tostring(v)
end
local function __wrapval(pos, v)
    if type(v) ~= 'function' then return v end
    return function(...)
        local n = __sel('#', ...)
        local a = {{...}}
        for i = 1, n do a[i] = __tostr(a[i]) end
        local res = __pack(v(...))
        local rs = {{}}
        for i = 1, res.n do rs[i] = __tostr(res[i]) end
        __KITLOG.n = (__KITLOG.n or 0) + 1
        local cnt = __KITLOG.n
        if cnt <= {kitlog_limit} then
            __KITLOG[cnt] = __fmt("K:%d(%d) args=[%s] ret=[%s]", cnt, pos,
                __concat(a, ";", 1, n), __concat(rs, ";", 1, res.n))
        end
        return __unpack(res, 1, res.n)
    end
end
local function __kit_proxy(p)
    local res = __pack(__orig_kit(p))
    for _, pos in ipairs({{{','.join(str(w) for w in wrap)}}}) do
        if res[pos] ~= nil then res[pos] = __wrapval(pos, res[pos]) end
    end
    return __unpack(res, 1, res.n)
end
rawset(__t, 29, __kit_proxy)
'''

EXEC_SRC = 'return __fn(...);' if not no_exec else 'return __fn;'

HARNESS = '''-- luaq rebuilt module harness (generated: luaq_make_rebuilt.py)
-- module rebuilt from exact parts/ slices (pretty: readable H + kitfactory)
local READ_LIMIT = 6000
local reads, reads_n = {}, 0
local svc_calls = {}
local task_calls, cloneref_calls, crypt_calls = 0, 0, 0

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
            return function(...) task_calls = task_calls + 1; return 0.03, 0 end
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

local cloneref_stub = function(x) cloneref_calls = cloneref_calls + 1; return x end

local __sha = (function()
@@SHA256@@
end)()

local __CRYPTLOG = {}
local crypt_tbl = {
    hash = function(data, algo)
        crypt_calls = crypt_calls + 1
        local d = __sha.sha256(data)
        if crypt_calls <= 2600 then
            local hx = {}
            local n = #data
            local lim = n < 300 and n or 300
            for i = 1, lim do hx[i] = string.format("%02x", string.byte(data, i)) end
            __CRYPTLOG[crypt_calls] = string.format("CR %d len=%d hex=%s%s algo=%s dig=%s",
                crypt_calls, n, table.concat(hx), n > 200 and "..." or "", tostring(algo),
                __sha.tohex(d))
        end
        return d
    end,
}

local Enum_stub = setmetatable({}, {
    __index = function(t, k)
        return setmetatable({}, {__index = function(tt, kk) return nil end})
    end,
})

local env = setmetatable({
    game = game_stub, task = task_stub, cloneref = cloneref_stub,
    crypt = crypt_tbl, Enum = Enum_stub,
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

-- ==== module reconstructed from parts ====
__KITLOG = __KITLOG or {{}}
local __fmt = string.format
local __byte = string.byte
local __concat = table.concat
local __pack = table.pack
local __unpack = table.unpack
local __sel = select
local __HEXCACHE = nil
local function __module(...)
    local __t = {
@@TABLE@@
    };
@@WRAP@@
    local __fn = __t:H();
    @@EXEC@@
end
-- ========================================

setfenv(__module, env)
local t0 = os.clock()
local ok, r1, r2, r3 = pcall(__module)
local dt = os.clock() - t0
print("=== rebuilt module call:", tostring(ok), "res1:", tostring(r1), "elapsed:", dt)
print("=== env reads:", reads_n, "task.wait:", task_calls, "cloneref:", cloneref_calls,
      "crypt.hash:", crypt_calls, "svc probes:", #svc_calls)
for i = 1, #__CRYPTLOG do print(__CRYPTLOG[i]) end
if __KITLOG.n then
    for i = 1, math.min(#__KITLOG, 400000) do print(__KITLOG[i]) end
end
print("=== total kit-proxy calls:", __KITLOG.n or 0)
'''

OUT.parent.mkdir(parents=True, exist_ok=True)
out_src = (HARNESS
           .replace('@@SHA256@@', SHA)
           .replace('@@TABLE@@', table_src)
           .replace('@@WRAP@@', WRAP_SRC)
           .replace('@@EXEC@@', EXEC_SRC))
OUT.write_text(out_src, encoding='utf-8')
print(f'wrote {OUT} ({OUT.stat().st_size} bytes; pretty={pretty}, wrap={wrap[:5]}{"..." if len(wrap) > 5 else ""}, no-exec={no_exec}, fullhex={fullhex})')
