#!/usr/bin/env python3
"""luaq_make_instr.py -- fully-instrumented Luaq VM harness generator.

Rebuilds the module from parts/ with the BEAUTIFIED H, applies text patches to
H's readable source, and runs the payload with execution. Dumps to stdout:

  PRD <json-ish>  every parsed proto structure (R dump)
  PKT <json-ish>  every decrypted group packet (op-group / v-group)
  STR <json-ish>  every decoded instruction stream E (proto, pc, elements)
  INS <json-ish>  every decoded instruction (proto, pc, magic, ops, regmap, G)
  TRC <n> <pc>    execution trace (first N steps; proto-index + pc + magic)

A force-walk materializes ALL protos (M over every B group, recursive) and
force-decodes ALL streams (a over every pc), so the dump covers the whole
program, not just the executed path.

Usage: python3 scripts/luaq_make_instr.py [--no-exec] [--trc-limit N] [OUT]
       bin/luau work/luaq/gen/instr.luau > work/luaq/dump/instr_run.txt
"""
import pathlib, sys, json

ROOT = pathlib.Path(__file__).resolve().parent.parent
PARTS = ROOT / 'work' / 'luaq' / 'parts'
SHA = (ROOT / 'work' / 'luaq' / 'gen' / 'sha256.luau').read_text(encoding='utf-8')
H_SRC = (ROOT / 'work' / 'luaq' / 'pretty' / 'H.luau').read_text(encoding='utf-8')
KF_SRC = (ROOT / 'work' / 'luaq' / 'pretty' / 'kitfactory.luau').read_text(encoding='utf-8')

args = sys.argv[1:]
no_exec = '--no-exec' in args
forcew = '--forcew' in args
trc_limit = 200000
if '--trc-limit' in args:
    trc_limit = int(args[args.index('--trc-limit') + 1])
pos_args = [a for a in args if not a.startswith('--')]
OUT = pathlib.Path(pos_args[-1]) if pos_args else ROOT / 'work' / 'luaq' / 'gen' / 'instr.luau'

manifest = json.loads((PARTS / 'manifest.json').read_text())

# ---------------- H patches (applied to pretty/H.luau text) ----------------
h = H_SRC


def patch(old, new, tag):
    global h
    assert h.count(old) == 1, f"anchor {tag} not unique: count={h.count(old)}"
    h = h.replace(old, new)


# P1: R dump (R's tail)
patch('''        V();
        return P;''',
'''        V();
        if __DUMPR then __DUMPR(P) end
        return P;''', 'P1-R-dump')

# P2: a() op-group -- capture V(387) at body start (before inner shadow)
patch('''    local function a(o,E,P)
        local G=o.G[P];''',
'''    local function a(o,E,P)
        local __VSUP=V;
        local G=o.G[P];''', 'P2-a-start')

# P2b: capture decrypted op-group packet before b gets shadowed
patch('''            local b,p,P=pk(G,o,E,o.op[G],e(52));
            local b,b,V=k(U(b));''',
'''            local b,p,P=pk(G,o,E,o.op[G],e(52));
            local __PKTBUF=U(b);
            local b,b,V=k(U(b));''', 'P2b-pkt-buf')

# P2c: dump packet + force-build all streams of the group
patch('''            local k=(G-1)*o.ou+1;
            for p=k,A(k+o.ou-1,o.oI) do 
                local G=b();
                if not o.G[p] then
                    o.L[p]=G;
                end ;
            end ;
            V();''',
'''            local k=(G-1)*o.ou+1;
            for p=k,A(k+o.ou-1,o.oI) do 
                local G=b();
                if not o.G[p] then
                    o.L[p]=G;
                end ;
            end ;
            if __DUMPA then __DUMPA(o,G,k,A(k+o.ou-1,o.oI),__PKTBUF) end
            for p=k,A(k+o.ou-1,o.oI) do 
                if not o.G[p] and o.L[p] then __VSUP(p,o,o.L[p]) end
            end ;
            V();''', 'P2c-a-force')

# P3: V(387) stream dump at cache write
patch('''        P.G[b]=E;
        P.L[b]= nil ;''',
'''        P.G[b]=E;
        if __DUMPS then __DUMPS(P,b,E) end
        P.L[b]= nil ;''', 'P3-stream-dump')

# P4: V(500) instruction decoder -- collect operands, dump at cache write
patch('''    local function V(I,G,P,E,b,u)
        local p=2;''',
'''    local function V(I,G,P,E,b,u)
        local __ops={};
        local p=2;''', 'P4-ops-init')

patch('''            G=o(i(G,7),b);
            p=p+1;
            return b;''',
'''            G=o(i(G,7),b);
            __ops[p]=b;
            p=p+1;
            return b;''', 'P4-ops-collect')

patch('''            P.D[b]=p;''',
'''            P.D[b]=p;
            if __DUMPI then __DUMPI(P,b,p,__ops) end''', 'P4-ins-dump')

# P5: execution trace at the dispatch fetch
patch('''                                            local p=o(y,g);
                                            local o=n[p] or j(b,G,p);
                                            S,P,Z,k=3692194423-g,o,o[1],p+1;
                                            R,Y=P,k;''',
'''                                            local p=o(y,g);
                                            local o=n[p] or j(b,G,p);
                                            if __TRC then __TRC(b,p,o[1]) end
                                            S,P,Z,k=3692194423-g,o,o[1],p+1;
                                            R,Y=P,k;''', 'P5-trace')

# P6: boot force-walk -- materialize every proto + decode every stream
#      (a, M, l are unshadowed at H top scope -- verified by scan)
patch('''        local G=R(p);
        p= nil ;''',
'''        local G=R(p);
        if __FORCEW then
            local __seen={};
            local function __walk(Pr)
                local key=tostring(Pr);
                if __seen[key] then return end
                __seen[key]=true;
                for i=1,#Pr.B do
                    local ok2,child=pcall(M,Pr,i,nil);
                    if ok2 and type(child)=="table" then __walk(child) end
                end
                for pc2=1,(Pr.oI or 0) do
                    pcall(a,Pr,l(Pr.oV,0),pc2);
                end
            end
            __walk(G)
        end
        p= nil ;''', 'P6-force-walk')

# P8: M probe -- dump (parent pid, idx, key, is-l-key)
patch('''    local function M(p,o,G)
        local P=p.c[o];''',
'''    local function M(p,o,G)
        if __DUMPM then __DUMPM(p,o,G) end
        local P=p.c[o];''', 'P8-M-probe')

# P7: v-group (constant) packet dump
patch('''        local b=b((F-1)/E.oF)+1;
        if E.v[b] then
            local G,p,o=pk(b,E,I,E.v[b],e(51));''',
'''        local b=b((F-1)/E.oF)+1;
        if E.v[b] then
            local G,p,o=pk(b,E,I,E.v[b],e(51));
            if __DUMPC then __DUMPC(E,b,U(G)) end''', 'P7-const-dump')

H_PATCHED = h

# ---------------- module table ----------------
items = []
for part in manifest:
    if part['file'] == 'item_14_H.luau':
        src = H_PATCHED.strip()
    elif part['file'] == 'item_18_slot29.luau':
        src = KF_SRC.strip()
    else:
        src = (PARTS / part['file']).read_text(encoding='utf-8').strip()
    key = part['slot']
    items.append(f'["{key}"]={src}' if isinstance(key, str) else f"[{key}]={src}")
table_src = ",\n".join(items)

EXEC_SRC = 'return __fn(...);' if not no_exec else 'return __fn;'

HARNESS = '''-- luaq fully-instrumented VM harness (generated: luaq_make_instr.py)
local READ_LIMIT = 300000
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

local crypt_tbl = {
    hash = function(data, algo)
        crypt_calls = crypt_calls + 1
        return __sha.sha256(data)
    end,
}

local Enum_stub = setmetatable({}, {
    __index = function(t, k)
        return setmetatable({}, {__index = function(tt, kk) return nil end})
    end,
})

-- ===== dump infrastructure (runs in the REAL env: fast) =====
local __fmt = string.format
local __byte = string.byte
local __concat = table.concat
local __sub = string.sub
local __floor = math.floor

local __PRD, __PKT, __STR, __INS, __MLOG = {}, {}, {}, {}, {}
local __PIDX, __PIDN = {}, 0
local __TRCLOG, __TRCN = {}, 0
local TRC_LIMIT = @TRCL@

local function __hx(s)
    local out = {}
    for i = 1, #s do out[i] = __fmt("%02x", __byte(s, i)) end
    return __concat(out)
end
local function __pid(t)
    local i = __PIDX[t]
    if not i then
        __PIDN = __PIDN + 1
        i = __PIDN
        __PIDX[t] = i
    end
    return i
end
local function __num(v)
    if type(v) == "number" then
        if v == __floor(v) and math.abs(v) < 2 ^ 53 then return __fmt("%d", v) end
        return __fmt("%.17g", v)
    end
    return nil
end

function __DUMPR(P)
    local function gser(g)
        if not g then return nil end
        local keys, n = {}, 0
        for k, vv in pairs(g[1]) do
            n = n + 1
            if n <= 400 then keys[#keys + 1] = __hx(k) .. "." .. __hx(vv) end
        end
        return { n = n, k = keys, s = g[2] and __hx(g[2]) }
    end
    local vgroups, opgroups, bgroups = {}, {}, {}
    for i = 1, #P.v do vgroups[i] = gser(P.v[i]) end
    for i = 1, #P.op do opgroups[i] = gser(P.op[i]) end
    for i = 1, #P.B do bgroups[i] = gser(P.B[i]) end
    local C = {}
    for i = 1, #P.C do C[i] = __num(P.C[i]) end
    __PRD[#__PRD + 1] = {
        pid = __pid(P), M = __num(P.M), T = __num(P.T), nC = #P.C, C = C,
        oo = __num(P.oo), oG = __num(P.oG), oP = __num(P.oP), ob = __num(P.ob),
        oV = __num(P.oV), ok = __hx(P.ok or ""), oE = __num(P.oE), oF = __num(P.oF),
        oI = __num(P.oI), ou = __num(P.ou), Bn = #P.B,
        v = vgroups, op = opgroups, B = bgroups,
    }
end

function __DUMPA(proto, gidx, pc0, pc1, packet)
    __PKT[#__PKT + 1] = {
        kind = "op", pid = __pid(proto), g = __num(gidx), pc0 = __num(pc0),
        pc1 = __num(pc1), data = __hx(packet),
    }
end

function __DUMPC(proto, gidx, packet)
    __PKT[#__PKT + 1] = {
        kind = "v", pid = __pid(proto), g = __num(gidx), data = __hx(packet),
    }
end

function __DUMPS(proto, pc, E)
    local els = {}
    for i = 1, #E do els[i] = __num(E[i]) or __hx(E[i]) end
    __STR[#__STR + 1] = { pid = __pid(proto), pc = __num(pc), e = els }
end

function __DUMPI(proto, pc, entry, ops)
    local oo = {}
    for k, v in pairs(ops) do
        oo[__num(k) or tostring(k)] = __num(v) or __hx(v)
    end
    local rm = entry[4]
    local rml = nil
    if rm then
        rml = {}
        for i = 1, #rm do rml[i] = __num(rm[i]) end
    end
    __INS[#__INS + 1] = {
        pid = __pid(proto), pc = __num(pc), m = __num(entry[1]),
        g = __num(entry[3]), ops = oo, rm = rml,
    }
end

function __DUMPM(parent, idx, key)
    __MLOG[#__MLOG + 1] = {
        pid = __pid(parent), i = __num(idx),
        key = type(key) == "number" and __num(key) or tostring(key),
        isL = tostring(key == l(parent.oV, 0)),
    }
end

function __TRC(proto, pc, magic)
    __TRCN = __TRCN + 1
    if __TRCN <= TRC_LIMIT then
        __TRCLOG[__TRCN] = __fmt("TRC %d %d %d", __pid(proto), pc, magic)
    end
end

local env = setmetatable({
    game = game_stub, task = task_stub, cloneref = cloneref_stub,
    crypt = crypt_tbl, Enum = Enum_stub,
    __DUMPR = __DUMPR, __DUMPA = __DUMPA, __DUMPC = __DUMPC,
    __DUMPS = __DUMPS, __DUMPI = __DUMPI, __TRC = __TRC, __FORCEW = @FORCEW@,
    __DUMPM = __DUMPM,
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

-- ==== module reconstructed from parts (patched H) ====
local function __module(...)
    local __t = {
@@TABLE@@
    };
    local __fn = __t:H();
    @@EXEC@@
end
-- ========================================

setfenv(__module, env)
local t0 = os.clock()
local ok, r1, r2, r3 = false, nil, nil, nil
local attempts = 0
for attempt = 1, 8 do
    attempts = attempt
    -- clear previous attempt's dumps (keep pid registry: table-identity keyed)
    __PRD, __PKT, __STR, __INS, __MLOG = {}, {}, {}, {}, {}
    __TRCLOG, __TRCN = {}, 0
    ok, r1, r2, r3 = pcall(__module)
    if not ok or #__PRD > 10 then break end
    print("=== attempt", attempt, "digest gate flaked (protos:", #__PRD, ") -- retrying")
end
local dt = os.clock() - t0
print("=== instr module call:", tostring(ok), "res1:", tostring(r1), "elapsed:", dt, "attempts:", attempts)
print("=== env reads:", reads_n, "task.wait:", task_calls, "crypt.hash:", crypt_calls)
print("=== counts: protos", #__PRD, "packets", #__PKT, "streams", #__STR,
      "instructions", #__INS, "trc", __TRCN)

local function __ser(v, depth)
    local t = type(v)
    if t == "table" and depth < 5 then
        -- detect array (sequential 1..n keys)
        local n = #v
        local isarr = n > 0
        if isarr then
            local cnt = 0
            for _ in pairs(v) do cnt = cnt + 1 end
            if cnt ~= n then isarr = false end
        end
        if isarr then
            local out = {}
            for i = 1, n do out[i] = __ser(v[i], depth + 1) end
            return "[" .. __concat(out, ",") .. "]"
        end
        local out = {}
        for k, vv in pairs(v) do
            local kk = '"' .. tostring(k) .. '"'
            out[#out + 1] = kk .. ":" .. __ser(vv, depth + 1)
        end
        return "{" .. __concat(out, ",") .. "}"
    elseif t == "string" then
        if #v > 20000 then return __fmt("%q", __sub(v, 1, 20000)) end
        return __fmt("%q", v)
    elseif t == "number" then
        return __num(v) or tostring(v)
    end
    return tostring(v)
end
for i = 1, #__PRD do print("PRD " .. __ser(__PRD[i], 0)) end
for i = 1, #__PKT do print("PKT " .. __ser(__PKT[i], 0)) end
for i = 1, #__STR do print("STR " .. __ser(__STR[i], 0)) end
for i = 1, #__MLOG do print("MLOG " .. __ser(__MLOG[i], 0)) end
for i = 1, #__INS do print("INS " .. __ser(__INS[i], 0)) end
for i = 1, math.min(#__TRCLOG, TRC_LIMIT) do print(__TRCLOG[i]) end
'''.replace('@TRCL@', str(trc_limit))

OUT.parent.mkdir(parents=True, exist_ok=True)
out_src = (HARNESS
           .replace('@@SHA256@@', SHA)
           .replace('@@TABLE@@', table_src)
           .replace('@@EXEC@@', EXEC_SRC).replace('@FORCEW@', 'true' if forcew else 'nil'))
OUT.write_text(out_src, encoding='utf-8')
print(f'wrote {OUT} ({OUT.stat().st_size} bytes; no-exec={no_exec}, trc-limit={trc_limit})')
