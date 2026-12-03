--!nocheck
-- envlog.luau -- Luraph-Deob sandbox core (fresh implementation, see DESIGN.md).
--
-- Runs inside bin/luau as part of a generated harness. Receives via varargs:
--   __MARK, __SOURCE, __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW
-- Returns { run = fn, serve = fn } -- run() executes once and dumps; serve()
-- answers live constant-decryption requests (fetch mode) against kept state.
--
-- Protocol: all machine lines are prefixed "\0" + MARK + "-"; stdout is padded
-- (16 KB heartbeat) to flush the block buffer. See DESIGN.md section 4.

local __MARK, __SOURCE, __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW = ...

local MARK = __MARK or "LPHDEOB1"
local CFG = __CFG or {}
local TIME_BUDGET = CFG.time_budget or 30
local DECODE_LIMIT = CFG.decode_limit or 12

-- forward declarations (single local scope, well under Luau's 200-local limit)
local emit, markline, heartbeat, flush, emitStmt, describe, toHexStr
local addString, noteTrigger, noteAllocTrigger
local registerProto, unscrambleProtos, dumpAll
local makeInstance, getService, game, makeEvent
local jsonValue, escJSON
local forceDecode -- referenced by spinWatch milestones before its definition

--===========================================================================
-- 0. budget / protocol
--===========================================================================

local START = os.clock()
local STMTS = 0
local IN_SETUP = false
local MAX_STMTS = CFG.max_stmts or 250000
local OUTCAP = 80 * 1024 * 1024
local out, OUTN = {}, 0
local TRACE = {}

function flush()
        local s = table.concat(out)
        out = {}
        return s
end

-- machine lines go to stdout immediately (survive kill); only the trace body
-- stays buffered, flushed in batches.
local function rawPrint(s)
        print(s)
        -- force libc stdout flush: large prints can leave up to a buffer's worth of
        -- data unwritten if the process is killed (heartbeat padding trick)
        print(string.rep(" ", 16384) .. "\n")
end

local function flushBody()
        if #out > 0 then
                print(table.concat(out))
                out = {}
        end
end

function emit(s)
        OUTN = OUTN + 1
        if OUTN > 4000000 then return end
        out[#out + 1] = s
        if #s + 64 > OUTCAP then
                out[#out + 1] = "\0" .. MARK .. "-FAIL output cap\n"
                error("OUTPUT_CAP", 0)
        end
end

function markline(name)
        rawPrint("\0" .. MARK .. "-" .. name)
end

function heartbeat()
        rawPrint("\0" .. MARK .. "-HB\n" .. string.rep(" ", 16384) .. "\n")
end

local function timecheck()
        local now = os.clock()
        if now - START > TIME_BUDGET then error("TIME_BUDGET", 0) end
end

--===========================================================================
-- 1. capture tables (referenced by source hooks injected by instrument.js)
--===========================================================================

local Qa = { n = 0 }          -- function -> pid (entry hooks register)
local Qb = { n = 0 }          -- ring of last 64 entered pids
local Qc = {}               -- pid -> last entry stmt index
local Qd = {}               -- pid -> true: neutralized closures return immediately
local Qe = {}                  -- closure value -> pid (maker hooks register)
local Qf = { n = 0 }           -- proto table -> capture record
local Qg = {}                  -- pid -> closure value
local Qh = { n = 0, step = CFG.spin or 24, f = nil, lastStmt = 0, s = 0, e = 0, stall = 0 }
local Qi = { n = 0 }       -- pristine numeric-array snapshots

-- trap skipping: CFG.skip_pids arrives as the string "1,2,3" (harness table
-- literal); pids here are neutralized before the payload starts so an
-- attributed anti-tamper trap closure returns immediately on re-entry.
if type(CFG.skip_pids) == "string" and CFG.skip_pids ~= "" then
        for _, part in string.split(CFG.skip_pids, ",") do
                local pid = tonumber(part)
                if pid then Qd[pid] = true end
        end
end

local STRINGS, SEEN_GLOBALS, REMOTES, URLS = {}, {}, {}, {}
local NEXTGLOBAL = 0
local SPINCNT = 0

-- spin watchdog: called from patched dispatch heads; enforces wall-clock budget,
-- flushes heartbeats, aborts on progress stalls. Heartbeats carry the last
-- active dispatch site (Qh.s) and last entered closure site (Qh.e) so
-- a run that vanishes into an unpatchable loop shape (tail-call ping-pong,
-- self-referential __index) still reports where darkness began.
local function spinWatch()
        timecheck()
        SPINCNT = SPINCNT + 1
        -- early proto dumps: the VM's fast phase (state setup + first dispatches)
        -- is where the decoded VM state lives; a payload that later traps never
        -- returns from run(), so the end-of-run dump would never happen. Fire at
        -- milestones, guarded on Qf actually holding captured VM closures (early
        -- spin calls can come from decode loops before the payload VM starts).
        -- One-shot >= thresholds: with the instrumentation patch budget, the early
        -- spins may land during decode while Qf is still empty -- a strict ==
        -- milestone would burn itself and never fire again once the VM starts.
        -- NO forceDecode here: the payload's lazy decoders have stateful side
        -- effects (buffer stream positions, one-shot tables); running them
        -- mid-run corrupts the payload and crashes it later (measured: v15.2 died
        -- with buffer.readu8(nil)). The oracle runs in the pipeline's dedicated
        -- ARMED rerun (force_req), and at stall time (the payload is stuck then).
        -- Milestone thresholds scale with the snapshot cap: progtrace runs
        -- (state_cap 20000) accumulate 15MB+ records; dumping at 120/300/900
        -- spin calls would flush three near-empty dumps and then a huge one,
        -- most of it duplicated (measured: 45MB stdout per run).
        local capScale = (CFG.state_cap or 96) > 96 and 50 or 1
        if not Qh.dumped1 and SPINCNT >= 120 * capScale and Qf.n > 0 and CFG.devirt ~= false then
                Qh.dumped1 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        if not Qh.dumped2 and SPINCNT >= 300 * capScale and Qf.n > 0 and CFG.devirt ~= false then
                Qh.dumped2 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        if not Qh.dumped3 and SPINCNT >= 900 * capScale and Qf.n > 0 and CFG.devirt ~= false then
                Qh.dumped3 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        -- wall-clock attribution: time since the previous spin call is charged to
        -- the site that was active then (patched sites AND whatever ran between
        -- them, so unpatchable dark loops surface as a huge delta on their caller)
        local now = os.clock()
        local dt = now - (Qh.lastClock or now)
        if dt > 0 then
                Qh.siteTime = Qh.siteTime or {}
                Qh.siteTime[Qh.s] = (Qh.siteTime[Qh.s] or 0) + dt
                Qh.entryTime = Qh.entryTime or {}
                Qh.entryTime[Qh.e] = (Qh.entryTime[Qh.e] or 0) + dt
        end
        Qh.lastClock = now
        if SPINCNT % 50 == 0 then
                -- top-3 sites by accumulated time for this heartbeat
                local tops, ts = {}, Qh.siteTime or {}
                for s, t in ts do tops[#tops + 1] = { s, t } end
                table.sort(tops, function(a, b) return a[2] > b[2] end)
                local parts = {}
                for i = 1, math.min(3, #tops) do
                        parts[i] = tostring(tops[i][1]) .. "=" .. string.format("%.3f", tops[i][2])
                end
                rawPrint("\0" .. MARK .. "-HB s=" .. tostring(Qh.s) .. " e=" .. tostring(Qh.e)
                        .. " n=" .. tostring(Qh.n) .. " stmts=" .. tostring(STMTS) .. " pidn=" .. tostring(Qa.n)
                        .. " top=" .. table.concat(parts, ",") .. "\n")
        end
        -- Composite progress signature: a payload phase counts as progressing
        -- when ANY observable marker moves -- emitted statements (STMTS), new
        -- closure entries (Qa.n), captured VM closures (Qf.n), or the active
        -- dispatch site (Qh.s). Luraph's boot/deserialize phase runs hundreds
        -- of thousands of bit-reader dispatches with emitStmt suppressed (the
        -- statements are setup code), while closure entries and sites keep
        -- cycling -- a STMTS-only stall test false-positives there and kills
        -- the run mid-decode (measured: v15.2 sample_v152_3 froze at 200023
        -- dispatches with pidn 8->47 still crawling and 3 sites active). A REAL
        -- tamper spin (crash() = pushBytes(POISON) + while true do end) moves
        -- NOTHING: one site, one closure, no statements -- and still fires.
        local sig = STMTS .. "|" .. Qa.n .. "|" .. Qh.s .. "|" .. (Qf.n or 0)
        if sig == Qh.lastSig then
                Qh.stall = (Qh.stall or 0) + 1
                if Qh.stall >= (CFG.spin_stall or 200000) then
                        rawPrint("\0" .. MARK .. "-STALL s=" .. tostring(Qh.s) .. " e=" .. tostring(Qh.e)
                                .. " n=" .. tostring(Qh.n) .. " stmts=" .. tostring(STMTS)
                                .. " pidn=" .. tostring(Qa.n) .. " protos=" .. tostring(Qf.n or 0) .. "\n")
                        -- dump at stall time: maximal state-capture coverage (all VM closure
                        -- entries so far, pc frozen in the trap loop)
                        if CFG.devirt ~= false then
                                local okd, dump = pcall(dumpAll)
                                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n")
                                else
                                        local msg = tostring(dump)
                                        if #msg > 800 then msg = msg:sub(1, 800) end
                                        rawPrint("\0" .. MARK .. "-FAIL dump: " .. escJSON(msg) .. "\n")
                                end
                        end
                        local tb = debug.traceback and debug.traceback("spin stall", 2) or "spin stall"
                        rawPrint("\0" .. MARK .. "-STALLTB " .. escJSON(tb:sub(1, 3000)) .. "\n")
                        if Qh.stallFatal then
                                -- the payload already swallowed one stall error with pcall (anti-
                                -- tamper retry). There is no uncatchable error in Luau, so never
                                -- return: the STALL line above is flushed, the runner's timeout
                                -- ends the process, and the report sees the attribution.
                                while true do os.clock() end
                        end
                        Qh.stallFatal = true
                        error("SPIN_STALL", 0)
                end
        else
                Qh.stall = 0
                Qh.lastSig = sig
                Qh.lastStmt = STMTS
        end
end
Qh.f = spinWatch

function addString(s)
        if type(s) == "string" and #s > 0 and #s < 8192 and not STRINGS[s] then
                STRINGS[s] = true
                if #STRINGS > 60000 then STRINGS = { [s] = true } end
        end
end

function toHexStr(s)
        return (s:gsub(".", function(c) return string.format("%02x", string.byte(c)) end))
end

--===========================================================================
-- 2. proto capture: pristine snapshots + lazy-key recording
--===========================================================================

function registerProto(proto, maker, seq, captures)
        if type(proto) ~= "table" or Qf[proto] then return end
        Qf.n = Qf.n + 1
        local rec = { __seq = seq or Qf.n, __maker = maker or "?" }
        Qf[proto] = rec
        if captures then
                for k, v in captures do rec[k] = v end
        end
        -- snapshot numeric arrays reachable from proto (LPH_CRASH protection)
        local seen = { [proto] = true }
        local function snap(t)
                local arr, n = {}, 0
                for k, v in t do
                        if type(k) == "number" and k % 1 == 0 and k >= 1 then
                                if type(v) == "number" then arr[k] = v; n = n + 1 end
                        end
                end
                if n > 0 then Qi[t] = { arr = arr } end
        end
        local function walk(t, depth)
                if depth > 5 then return end
                snap(t)
                for k, v in t do
                        if type(v) == "table" and not seen[v] then
                                seen[v] = true
                                walk(v, depth + 1)
                        elseif type(v) == "buffer" then
                                if not Qi[v] then Qi[v] = { buf = buffer.tostring(v) } end
                        end
                end
        end
        walk(proto, 0)
end

function unscrambleProtos()
        local restored = 0
        for t, snap in Qi do
                if type(t) == "table" and snap.arr then
                        local changed, total, big = 0, 0, 0
                        for k, v in t do
                                if type(k) == "number" and k % 1 == 0 and k >= 1 then
                                        total = total + 1
                                        local old = snap.arr[k]
                                        if type(v) == "number" and v ~= old then
                                                changed = changed + 1
                                                if v >= 16777216 then big = big + 1 end
                                        end
                                end
                        end
                        if total >= 2 and changed >= total * 0.9 and changed > 0 and big >= changed * 0.8 then
                                for k, v in snap.arr do t[k] = v end
                                restored = restored + 1
                        end
                end
        end
        return restored
end

--===========================================================================
-- 3. JSON serialization
--===========================================================================

local JSONTABLES, JSONLIST, NEXTTID = {}, {}, 0

local function tidOf(t)
        if JSONTABLES[t] == nil then
                NEXTTID = NEXTTID + 1
                JSONTABLES[t] = NEXTTID
                JSONLIST[NEXTTID] = t
        end
        return JSONTABLES[t]
end

-- escJSON is forward-declared above: spinWatch (stall handler) references it
-- before this definition, so the forward local must be assigned here.
function escJSON(s)
        return (s:gsub('[%c"\\]', function(c)
                if c == '"' then return '\\"' end
                if c == '\\' then return '\\\\' end
                if c == '\n' then return '\\n' end
                if c == '\t' then return '\\t' end
                if c == '\r' then return '\\r' end
                return string.format('\\u%04x', string.byte(c))
        end))
end

local function fmtNum(n)
        if n ~= n then return '{"x":"nan"}' end
        if n == math.huge then return '{"x":"inf"}' end
        if n == -math.huge then return '{"x":"-inf"}' end
        return string.format('%.17g', n)
end

jsonValue = function(v, depth, seen)
        seen = seen or {}
        if depth > 24 then return '{"deep":true}' end
        local tv = type(v)
        if tv == "nil" then return "null" end
        if tv == "boolean" then return v and "true" or "false" end
        if tv == "number" then return fmtNum(v) end
        if tv == "string" then
                addString(v)
                local s = v
                if #s > 65536 then s = s:sub(1, 65536) end
                return '{"s":"' .. escJSON(s) .. '"}'
        end
        if tv == "table" then
                if seen[v] then return string.format('{"t":%d}', seen[v]) end
                local id = tidOf(v)
                seen[v] = id
                local parts = {}
                -- Collect non-nil integer-keyed entries as parallel LISTS (never a
                -- dense 1..maxk table: captured handler/state tables carry huge
                -- sparse keys, e.g. [2^31], and materializing 1..maxk overflowed
                -- Luau ("table overflow") which silently killed every stall-time
                -- PROTOS dump -- the single blocker for the trapped v15.1 corpus).
                local ks, vs, maxk = {}, {}, 0
                for i, x in next, v do
                        if type(i) == "number" and i % 1 == 0 and i >= 1 then
                                ks[#ks + 1] = i
                                vs[#vs + 1] = x
                                if i > maxk then maxk = i end
                        end
                end
                if maxk > 0 then
                        -- dense wire only when bounded and dense enough; otherwise
                        -- sparse parallel key/value arrays (dump.js zips them back)
                        if maxk <= 65536 and #ks * 2 >= maxk then
                                local arrT = {}
                                for j = 1, #ks do arrT[ks[j]] = vs[j] end
                                local items = table.create(maxk)
                                for i = 1, maxk do
                                        items[i] = arrT[i] ~= nil and jsonValue(arrT[i], depth + 1, seen) or "null"
                                end
                                parts[#parts + 1] = '"arr":[' .. table.concat(items, ",") .. "]"
                        else
                                local order = {}
                                for j = 1, #ks do order[j] = j end
                                table.sort(order, function(a, b) return ks[a] < ks[b] end)
                                local kk, vv = {}, {}
                                local trunc = false
                                for j = 1, #order do
                                        if #kk >= 2000000 then trunc = true break end
                                        kk[#kk + 1] = fmtNum(ks[order[j]])
                                        vv[#vv + 1] = jsonValue(vs[order[j]], depth + 1, seen)
                                end
                                parts[#parts + 1] = '"arrsparse":true,"arrk":[' .. table.concat(kk, ",")
                                        .. '],"arrv":[' .. table.concat(vv, ",") .. (trunc and '],"arrtrunc":true' or ']')
                        end
                end
                local kv = {}
                for k, x in next, v do
                        if type(k) == "string" then
                                kv[#kv + 1] = '"' .. escJSON(k) .. '":' .. jsonValue(x, depth + 1, seen)
                        elseif type(k) == "number" and (k < 1 or k % 1 ~= 0) then
                                kv[#kv + 1] = '"n' .. fmtNum(k) .. '":' .. jsonValue(x, depth + 1, seen)
                        end
                end
                if #kv > 0 then parts[#parts + 1] = '"kv":{' .. table.concat(kv, ",") .. "}" end
                local mt = getmetatable(v)
                if type(mt) == "table" then
                        parts[#parts + 1] = '"mt":true'
                        local idx = rawget(mt, "__index")
                        if type(idx) == "function" then
                                parts[#parts + 1] = string.format('"mtf":%d', tidOf(mt))
                        end
                        local keys = {}
                        for k in next, mt do keys[#keys + 1] = tostring(k) end
                        table.sort(keys)
                        parts[#parts + 1] = '"mtkeys":["' .. table.concat(keys, '","') .. '"]'
                end
                if #parts > 0 then
                        return string.format('{"t":%d,%s}', id, table.concat(parts, ","))
                end
                return string.format('{"t":%d}', id)
        end
        if tv == "buffer" then
                return '{"b":"' .. toHexStr(buffer.tostring(v)) .. '"}'
        end
        if tv == "function" then
                local pid = Qa[v] or Qe[v]
                if pid then return string.format('{"lf":%d}', pid) end
                return '{"lf":0}'
        end
        local tn = typeof and typeof(v) or tv
        return '{"u":"' .. escJSON(tn) .. '","src":"' .. escJSON(tostring(v):match("0x%x+") or tostring(v)) .. '"}'
end

--===========================================================================
-- 4. deterministic core: clock/ random / task
--===========================================================================

local TICK = 1700000000.0
local CLOCK = 0.0
local YIELDS = 0
local RANDSEQ = 12345

local function detRand(a, b)
        -- xorshift for determinism (bit32: Luau has no bitwise operators)
        local x = RANDSEQ
        x = bit32.bxor(x, bit32.lshift(x, 13))
        x = bit32.bxor(x, bit32.rshift(x, 17))
        x = bit32.bxor(x, bit32.lshift(x, 5))
        RANDSEQ = x
        local r = x / 2147483647
        if a == nil then return r end
        if b == nil then return math.floor(r * a) + 1 end
        return math.floor(r * (b - a + 1)) + a
end

local DEFERQ = {}     -- deferred callbacks (run after main returns)
local DELAYQ = {}     -- { t = when, fn = ... }

--===========================================================================
-- 5. statement trace
--===========================================================================

function emitStmt(text)
        if IN_SETUP then return end
        STMTS = STMTS + 1
        if STMTS > MAX_STMTS then error("STMT_BUDGET", 0) end
        Qh.lastStmt = STMTS
        -- periodic flush: keeps the trace visible if the process is killed mid-run
        -- (also drives rawPrint's stdout flush every 2 KB of buffered body)
        if #out > 16384 then
                print(table.concat(out))
                out = {}
        end
        local chain = {}
        local cnt = 0
        for i = 0, 63 do
                local idx = (Qb.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = Qb[idx]
                if pid then
                        cnt = cnt + 1
                        chain[cnt] = pid
                end
                if cnt >= 6 then break end
        end
        TRACE[#TRACE + 1] = "--@" .. STMTS .. " " .. table.concat(chain, ":") .. "|" .. text
        if STMTS % 400 == 0 then flushBody() end
        if #TRACE > 120000 then
                TRACE = { }
        end
end

function describe(v)
        local tv = type(v)
        if tv == "string" then
                if #v > 48 then return '"' .. v:sub(1, 48) .. '..."' end
                return '"' .. v .. '"'
        end
        if tv == "table" and INFO[v] then return INFO[v].name end
        if tv == "number" or tv == "boolean" or tv == "nil" then return tostring(v) end
        return "<" .. tv .. ">"
end

--===========================================================================
-- 6. fake Roblox world (deterministic; full audit through emitStmt)
--===========================================================================

INFO = {}          -- instance proxy -> state (global: forward-referenced by describe in sec.5)
local SERVICES = {}
local NEXTID = 0
local LOCALPLAYER = nil
local LOADSTRING_CALLS = 0
local REPLAY_SEEN = false -- -REPLAY emitted once (deferred-entry replay capture)

local robloxAPI = nil
if type(__ROBLOX) == "table" then
        robloxAPI = __ROBLOX.API or __ROBLOX
end
local DATATYPES = type(__ROBLOX) == "table" and __ROBLOX.datatypes or nil

-- parse the compact api dump: enums = "Name:item=v,item=v;..."; classes = "Class<obj|methods|events|props..."
local apiClasses, apiEnums = {}, {}
do
        local src = robloxAPI or {}
        local enumsStr = src.enums or ""
        for _, spec in string.split(enumsStr, ";") do
                local name, items = spec:match("^([^:]+):(.*)$")
                if name and items then
                        local t = {}
                        for _, item in string.split(items, ",") do
                                local iname, ival = item:match("^([^=]+)=(%d+)$")
                                if iname then t[iname] = tonumber(ival) end
                        end
                        t.GetEnumItems = function()
                                local r = {}
                                for k in t do
                                        if type(k) == "string" and k ~= "GetEnumItems" then r[#r + 1] = k end
                                end
                                return r
                        end
                        apiEnums[name] = t
                end
        end
        local clsStr = src.classes or ""
        for _, spec in string.split(clsStr, ";") do
                local name = spec:match("^([%w_]+)<")
                if name then apiClasses[name] = true end
        end
end

local function classExists(name)
        return apiClasses[name] ~= nil
end

local function classIsA(cls, base)
        if cls == base then return true end
        return false -- compact dump has no superclass chain; exact-class match suffices for access checks
end

function makeEvent(evName, owner)
        local ev = { Conns = {} }
        local proxy
        proxy = setmetatable({
                Connect = function(_, fn)
                        local conn = { fn = fn, Connected = true, Disconnected = false }
                        function conn.Disconnect() conn.Connected = false end
                        ev.Conns[#ev.Conns + 1] = conn
                        emitStmt(":" .. evName .. ":Connect(<fn>)")
                        return conn
                end,
                Once = function(_, fn)
                        local conn = { fn = function(...) fn(...) end, Connected = true }
                        function conn.Disconnect() conn.Connected = false end
                        local entry = { fn = function(...) conn.Connected = false; return fn(...) end, Connected = true }
                        ev.Conns[#ev.Conns + 1] = entry
                        emitStmt(":" .. evName .. ":Once(<fn>)")
                        return conn
                end,
                Wait = function()
                        emitStmt(":" .. evName .. ":Wait() -> nil")
                        return nil
                end,
                ConnectParallel = function(_, fn)
                        local conn = { fn = fn, Connected = true }
                        function conn.Disconnect() conn.Connected = false end
                        ev.Conns[#ev.Conns + 1] = conn
                        return conn
                end,
        }, {
                __index = function(_, k) error(tostring(k) .. " is not a valid member of RBXScriptSignal", 2) end,
                __tostring = function() return "RBXScriptSignal" end,
                __call = function() error("RBXScriptSignal is not callable", 2) end,
        })
        return proxy
end

local SERVICE_SIGNALS = {
        RunService = { Heartbeat = 1, RenderStepped = 1, Stepped = 1, PreRender = 1, PreAnimation = 1, PreSimulation = 1, PostSimulation = 1, PreCamera = 1, PostCamera = 1 },
        UserInputService = { InputBegan = 1, InputEnded = 1, InputChanged = 1, JumpRequest = 1, TextBoxFocused = 1, TextBoxFocusReleased = 1, GamepadConnected = 1, GamepadDisconnected = 1 },
        HttpService = { HttpGetAsync = 1 },
        Workspace = { SignalSoftShutdownRequested = 1 },
        Players = { PlayerAdded = 1, PlayerRemoving = 1 },
        Lighting = {},
        DataModel = { Close = 1 },
        LuaHeapTracker = {},
        CollectionService = { GetInstanceAddedSignal = 1, GetInstanceRemovedSignal = 1 },
}

local EVENT_MEMBERS = {
        ChildAdded = 1, ChildRemoved = 1, DescendantAdded = 1, DescendantRemoving = 1,
        AncestryChanged = 1, Changed = 1, Touched = 1, TouchEnded = 1, GetPropertyChangedSignal = 2,
        AttributeChanged = 1,
}

-- method implementations shared across instances
local METHODS = {}
function METHODS.FindFirstChild(self, n, rec)
        local info = INFO[self]
        if not info then return nil end
        for _, c in info.children do
                if INFO[c] and INFO[c].name == n and not INFO[c].destroyed then return c end
        end
        if rec then
                for _, c in info.children do
                        local r = METHODS.FindFirstChild(c, n, true)
                        if r then return r end
                end
        end
        return nil
end
function METHODS.FindFirstChildOfClass(self, cls)
        local info = INFO[self]
        if not info then return nil end
        for _, c in info.children do
                if INFO[c] and INFO[c].class == cls then return c end
        end
        return nil
end
function METHODS.FindFirstChildWhichIsA(self, cls)
        local info = INFO[self]
        if not info then return nil end
        for _, c in info.children do
                if INFO[c] and classIsA(INFO[c].class, cls) then return c end
        end
        return nil
end
function METHODS.WaitForChild(self, n)
        local info = INFO[self]
        if not info then return nil end
        for _, c in info.children do
                if INFO[c] and INFO[c].name == n then return c end
        end
        emitStmt(":WaitForChild(" .. tostring(n) .. ") -> nil")
        return nil
end
function METHODS.GetChildren(self)
        local info = INFO[self]
        if not info then return {} end
        local r = {}
        for i, c in info.children do r[i] = c end
        return r
end
function METHODS.GetDescendants(self)
        local r = {}
        local function rec(x)
                local info = INFO[x]
                if not info then return end
                for _, c in info.children do
                        r[#r + 1] = c
                        rec(c)
                end
        end
        rec(self)
        return r
end
function METHODS.IsA(self, cls)
        local info = INFO[self]
        if not info then return false end
        return classIsA(info.class, cls) or info.class == cls
end
function METHODS.IsAncestorOf(self, other)
        local p = INFO[other] and INFO[other].parent
        while p do
                if p == self then return true end
                p = INFO[p] and INFO[p].parent
        end
        return false
end
function METHODS.IsDescendantOf(self, other) return METHODS.IsAncestorOf(other, self) end
function METHODS.GetFullName(self)
        local parts = {}
        local x = self
        while x and INFO[x] do
                table.insert(parts, 1, INFO[x].name)
                x = INFO[x].parent
        end
        return table.concat(parts, ".")
end
function METHODS.ClearAllChildren(self)
        local info = INFO[self]
        if info then info.children = {} end
end
function METHODS.Destroy(self)
        local info = INFO[self]
        if info then
                info.destroyed = true
                emitStmt(":Destroy()")
        end
end
function METHODS.GetAttribute(self, n)
        local info = INFO[self]
        return info and info.props["__attr_" .. n] or nil
end
function METHODS.SetAttribute(self, n, v)
        local info = INFO[self]
        if info then info.props["__attr_" .. n] = v end
end
function METHODS.GetAttributeChangedSignal(self, n) return makeEvent("GetAttributeChangedSignal", self) end
function METHODS.Clone(self)
        local info = INFO[self]
        if not info then error("cannot clone", 2) end
        local c = makeInstance(info.class, info.name, nil)
        for k, v in info.props do INFO[c].props[k] = v end
        return c
end
function METHODS.GetPivot(self)
        if DATATYPES and DATATYPES.CFrame then return DATATYPES.CFrame.new(0, 0, 0) end
        return nil
end
function METHODS.PivotTo(self, cf) emitStmt(":PivotTo(<cf>)") end
function METHODS.MoveTo(self, x, y, z) emitStmt(":MoveTo(...)") end

-- class-specific methods
local function classMethods(class)
        local m = {}
        if class == "Players" then
                m.GetPlayerFromCharacter = function(self, char)
                        local info = INFO[self]
                        for _, p in info and info.children or {} do
                                if INFO[p] and INFO[p].props.Character == char then return p end
                        end
                        return nil
                end
                m.GetPlayers = function(self)
                        local info = INFO[self]
                        local r = {}
                        for _, c in info and info.children or {} do r[#r + 1] = c end
                        return r
                end
        elseif class == "HttpService" then
                m.GetAsync = function(self, url, nocache)
                        URLS[#URLS + 1] = "GET " .. tostring(url)
                        emitStmt('HttpService:GetAsync("' .. tostring(url) .. '")')
                        return "<http-response:" .. tostring(url) .. ">"
                end
                m.PostAsync = function(self, url, data)
                        URLS[#URLS + 1] = "POST " .. tostring(url)
                        emitStmt('HttpService:PostAsync("' .. tostring(url) .. '", <data>)')
                        return "<http-response:" .. tostring(url) .. ">"
                end
                m.RequestAsync = function(self, opts)
                        URLS[#URLS + 1] = "REQ " .. tostring(type(opts) == "table" and opts.Url or "?")
                        return { Success = true, StatusCode = 200, Body = "<http-response>" }
                end
                m.GenerateGUID = function(self, w)
                        return "00000000-0000-0000-0000-000000000000"
                end
                m.JSONEncode = function(self, v) return "<json>" end
                m.JSONDecode = function(self, s) return {} end
        elseif class == "RunService" then
                m.IsStudio = function() return false end
                m.IsServer = function() return false end
                m.IsClient = function() return true end
                m.IsRunMode = function() return false end
                m.IsEdit = function() return false end
                m.IsRemote = function() return false end
        elseif class == "TweenService" then
                m.Create = function(self, inst, ti, props)
                        emitStmt("TweenService:Create(...)")
                        return makeInstance("Tween", "Tween", nil)
                end
        elseif class == "CollectionService" then
                m.GetTagged = function(self, tag) return {} end
                m.HasTag = function(self, inst, tag) return false end
                m.AddTag = function(self, inst, tag) emitStmt("CollectionService:AddTag(...)") end
                m.RemoveTag = function(self, inst, tag) end
                m.GetInstanceAddedSignal = function(self, tag) return makeEvent("GetInstanceAddedSignal", self) end
                m.GetInstanceRemovedSignal = function(self, tag) return makeEvent("GetInstanceRemovedSignal", self) end
        elseif class == "Debris" then
                m.AddItem = function(self, item, t) emitStmt("Debris:AddItem(...)") end
        elseif class == "SoundService" then
                m.PlayLocalSound = function(self, s) emitStmt("SoundService:PlayLocalSound(...)") end
        elseif class == "UserInputService" then
                m.IsKeyDown = function(self, kc) return false end
                m.IsGamepadButtonDown = function(self, a, b) return false end
                m.GetMouseLocation = function(self)
                        if DATATYPES and DATATYPES.Vector2 then return DATATYPES.Vector2.new(0, 0) end
                        return nil
                end
        elseif class == "ContextActionService" then
                m.BindAction = function(self, name, fn, createButton, ...)
                        emitStmt('ContextActionService:BindAction("' .. tostring(name) .. '", <fn>)')
                        return true
                end
                m.UnbindAction = function(self, name) emitStmt('ContextActionService:UnbindAction("' .. tostring(name) .. '")') end
                m.GetButton = function(self, name) return nil end
        elseif class == "RemoteEvent" or class == "UnreliableRemoteEvent" then
                m.FireServer = function(self, ...)
                        local args = {}
                        for i = 1, select("#", ...) do args[i] = (select(i, ...)) end
                        REMOTES[#REMOTES + 1] = { kind = "FireServer", class = class, name = INFO[self] and INFO[self].name, args = args }
                        emitStmt(":FireServer(" .. tostring(#args) .. " args)")
                        addString(tostring(args[1]))
                end
                m.FireAllClients = function(self, ...)
                        REMOTES[#REMOTES + 1] = { kind = "FireAllClients", class = class, name = INFO[self] and INFO[self].name }
                        emitStmt(":FireAllClients(...)")
                end
                m.FireClient = function(self, plr, ...)
                        REMOTES[#REMOTES + 1] = { kind = "FireClient", class = class, name = INFO[self] and INFO[self].name }
                        emitStmt(":FireClient(...)")
                end
        elseif class == "RemoteFunction" then
                m.InvokeServer = function(self, ...)
                        REMOTES[#REMOTES + 1] = { kind = "InvokeServer", class = class, name = INFO[self] and INFO[self].name }
                        emitStmt(":InvokeServer(...)")
                        return nil -- deterministic: invoke returns nil
                end
                m.InvokeClient = function(self, plr, ...) return nil end
        elseif class == "Workspace" then
                m.GetServerTimeNow = function(self) return TICK end
        elseif class == "Lighting" then
                m.GetMinutesAfterMidnight = function(self) return 0 end
        elseif class == "GuiService" then
                m.IsTenFootInterface = function() return false end
        elseif class == "TextChatService" then
                m.DisplaySystemMessage = function(self, msg) emitStmt("TextChatService:DisplaySystemMessage(...)") end
        elseif class == "TeleportService" then
                m.Teleport = function(self, placeId, plr, opts)
                        emitStmt("TeleportService:Teleport(" .. tostring(placeId) .. ")")
                end
        end
        return m
end

local CLASS_METHOD_CACHE = {}

function makeInstance(class, name, parent)
        local inst
        local state = {
                class = class, name = name or class, parent = nil, destroyed = false,
                props = { Name = name or class, ClassName = class, Archivable = true },
                events = {}, children = {},
        }
        local function ev(k)
                if not state.events[k] then state.events[k] = makeEvent(k, inst) end
                return state.events[k]
        end
        local mt = {}
        mt.__index = function(t, k)
                timecheck()
                if type(k) ~= "string" then error(tostring(k) .. " is not a valid member of " .. class, 2) end
                if k == "Parent" then return state.parent end
                local p = state.props[k]
                if p ~= nil then return p end
                if EVENT_MEMBERS[k] == 1 then return ev(k) end
                if SERVICE_SIGNALS[class] and SERVICE_SIGNALS[class][k] then return ev(k) end
                if k == "GetPropertyChangedSignal" then
                        return function(self2, prop) return makeEvent("GetPropertyChangedSignal." .. tostring(prop), inst) end
                end
                if k == "Character" and class == "Player" then return state.props.Character end
                -- methods
                local m = CLASS_METHOD_CACHE[class]
                if m == nil then
                        m = classMethods(class)
                        for mk2, mv in METHODS do if m[mk2] == nil then m[mk2] = mv end end
                        CLASS_METHOD_CACHE[class] = m
                end
                local f = m[k]
                if f then
                        return f
                end
                -- class property defaults that must exist
                if k == "ClassName" then return class end
                if k == "Name" then return state.name end
                if k == "LocalPlayer" and class == "Players" then return LOCALPLAYER end
                if k == "CurrentCamera" and class == "Workspace" then return state.props.CurrentCamera end
                if k == "IsLoaded" and (class == "DataModel" or class == "Game") then
                        return function() return true end
                end
                if k == "Path2D" and (class == "Workspace" or class == "DataModel") then
                        return SERVICES.Path2D or getService("Path2D")
                end
                -- unknown property: deterministic stable error (matches engine closely enough)
                addString(k)
                error(k .. " is not a valid member of " .. class .. ' "' .. state.name .. '"', 2)
        end
        mt.__newindex = function(t, k, v)
                timecheck()
                addString(tostring(k))
                state.props[k] = v
                emitStmt("." .. tostring(k) .. " = " .. describe(v))
                if k == "Parent" then
                        local old = state.parent
                        if old and INFO[old] then
                                local oc = INFO[old].children
                                for i, c in oc do
                                        if c == inst then table.remove(oc, i) break end
                                end
                        end
                        if v == nil or INFO[v] or v == game then
                                state.parent = v
                                if v and INFO[v] then
                                        local pc = INFO[v].children
                                        pc[#pc + 1] = inst
                                end
                        end
                end
        end
        mt.__tostring = function() return state.name end
        mt.__call = function() error(class .. " is not callable", 2) end
        inst = setmetatable({}, mt)
        INFO[inst] = state
        NEXTID = NEXTID + 1
        state.id = NEXTID
        if parent ~= nil then
                inst.Parent = parent
        end
        return inst
end

local SERVICE_OK = {
        Workspace = true, Players = true, ReplicatedStorage = true, ReplicatedFirst = true,
        ServerScriptService = true, ServerStorage = true, StarterGui = true, StarterPlayer = true,
        StarterPack = true, SoundService = true, Lighting = true, HttpService = true,
        RunService = true, TweenService = true, UserInputService = true, ContextActionService = true,
        CollectionService = true, Debris = true, TeleportService = true, MarketplaceService = true,
        Chat = true, TestService = true, TextChatService = true, ProximityPromptService = true,
        PhysicsService = true, PathfindingService = true, MaterialService = true, LocalizationService = true,
        CoreGui = true, CorePackages = true, GuiService = true, ContentProvider = true,
        AnalyticsService = true, ScriptContext = true, JointsService = true, InsertService = true,
        SocialService = true, AssetService = true, LegacySoundService = true, Path2D = true,
        Path2DControlPoint = true, StarterPlayerScripts = true, StarterCharacterScripts = true,
}

function getService(name)
        if SERVICES[name] then return SERVICES[name] end
        if not SERVICE_OK[name] then
                if classExists(name) then
                        -- classes like Players' children (StarterPlayerScripts) live under StarterPlayer
                else
                        error(name .. " is not a valid service name", 2)
                end
        end
        local inst = makeInstance(name, name, nil)
        SERVICES[name] = inst
        return inst
end

-- Player / character lifecycle
local function makePlayer(name)
        local p = makeInstance("Player", name, nil)
        local state = INFO[p]
        state.props.UserId = 1
        state.props.DisplayName = name
        state.props.Character = nil
        return p
end

local function setupWorld()
        IN_SETUP = true
        game = makeInstance("DataModel", "game", nil)
        SERVICES = {}
        -- services live under game
        for name in SERVICE_OK do
                local s = makeInstance(name, name, game)
                SERVICES[name] = s
        end
        -- Player + character
        LOCALPLAYER = makePlayer("LocalPlayer")
        LOCALPLAYER.Parent = SERVICES.Players
        local char = makeInstance("Model", "LocalPlayer", nil)
        makeInstance("Humanoid", "Humanoid", char)
        makeInstance("Part", "HumanoidRootPart", char)
        makeInstance("Part", "Head", char)
        INFO[LOCALPLAYER].props.Character = char
        char.Parent = SERVICES.workspace
        local pg = makeInstance("PlayerGui", "PlayerGui", LOCALPLAYER)
        local bp = makeInstance("Backpack", "Backpack", LOCALPLAYER)
        -- StarterPlayerScripts under StarterPlayer
        makeInstance("StarterPlayerScripts", "StarterPlayerScripts", SERVICES.StarterPlayer)
        makeInstance("StarterCharacterScripts", "StarterCharacterScripts", SERVICES.StarterPlayer)
        -- game.__index behavior via metatable swap
        local gmt = {}
        gmt.__index = function(t, k)
                timecheck()
                if type(k) ~= "string" then error(tostring(k) .. " is not a valid member of DataModel", 2) end
                addString(k)
                local pv = INFO[game].props[k]
                if pv ~= nil then return pv end
                if SERVICES[k] then return SERVICES[k] end
                if k == "GetService" then
                        return function(_, name) return getService(name) end
                end
                local gmet = CLASS_METHOD_CACHE.DataModel
                if gmet == nil then
                        gmet = {}
                        for mk2, mv in METHODS do gmet[mk2] = mv end
                        gmet.GetService = function(_, name) return getService(name) end
                        CLASS_METHOD_CACHE.DataModel = gmet
                end
                if gmet[k] then return gmet[k] end
                for _, c in INFO[game].children do
                        if INFO[c] and INFO[c].name == k then return c end
                end
                error(k .. " is not a valid member of DataModel", 2)
        end
        gmt.__newindex = function() error("game is read-only", 2) end
        gmt.__tostring = function() return "game" end
        setmetatable(game, gmt)
        INFO[game].props.GameId = tonumber(CFG.game_id) or 3317771874
        INFO[game].props.PlaceId = tonumber(CFG.place_id) or 8912665946
        INFO[game].props.CreatorId = tonumber(CFG.creator_id) or 1
        INFO[game].props.JobId = CFG.job_id or "e215b1c7-4cf2-4f4a-9a1f-3d3f4b1f2b0d"
        INFO[game].props.CreatorType = 1
        INFO[game].props.Genre = 1
        IN_SETUP = false
end

--===========================================================================
-- 7. environment (script's _G)
--===========================================================================

local ENV = {}

local function makeEnv()
        local std = __RAW.stdlib
        for k, v in std do
                ENV[k] = v
        end
        ENV._G = ENV
        ENV._VERSION = "Luau"
        ENV.Qa, ENV.Qb, ENV.Qc, ENV.Qd = Qa, Qb, Qc, Qd
        ENV.Qe, ENV.Qf, ENV.Qg, ENV.Qh, ENV.Qi = Qe, Qf, Qg, Qh, Qi

        -- C-level spin guards: string.rep/table.move/table.create/buffer.create loop
        -- or allocate inside ONE C call, so a corrupted operand (garbage n from a
        -- failed lazy decryption) hangs the whole run with zero Lua-level activity
        -- and no protocol output. Cap them; the error names the call so the report
        -- shows exactly which handler was running when the operand went bad.
        do
                local stringLib = {}
                for k, v in std.string do stringLib[k] = v end
                stringLib.rep = function(s, n, sep)
                        n = tonumber(n) or 0
                        if n > 1048576 then error("LPHDEOB_CAP string.rep n=" .. tostring(n), 2) end
                        return std.string.rep(s, n, sep)
                end
                -- gsub with a Lua callback loops inside C and can run millions of
                -- iterations on a corrupted subject; cap subject size and count
                stringLib.gsub = function(s, pat, repl, n)
                        if type(s) == "string" and #s > 4194304 then error("LPHDEOB_CAP string.gsub len=" .. tostring(#s), 2) end
                        local cnt = tonumber(n) or 2000000
                        if cnt > 2000000 then cnt = 2000000 end
                        return std.string.gsub(s, pat, repl, cnt)
                end
                ENV.string = stringLib

                local tableLib = {}
                for k, v in std.table do tableLib[k] = v end
                tableLib.move = function(a1, f, e, t, a2)
                        if (tonumber(e) or 0) - (tonumber(f) or 0) > 4194304 then error("LPHDEOB_CAP table.move", 2) end
                        return std.table.move(a1, f, e, t, a2)
                end
                tableLib.create = function(n, v)
                        n = tonumber(n) or 0
                        if n > 4194304 then error("LPHDEOB_CAP table.create n=" .. tostring(n), 2) end
                        return std.table.create(n, v)
                end
                tableLib.insert = function(a, ...)
                        local pos, v = ...
                        local n = select("#", ...)
                        if n >= 2 and (tonumber(pos) or 0) > 4194304 then error("LPHDEOB_CAP table.insert pos=" .. tostring(pos), 2) end
                        return std.table.insert(a, ...)
                end
                ENV.table = tableLib

                if std.buffer then
                        local bufferLib = {}
                        for k, v in std.buffer do bufferLib[k] = v end
                        bufferLib.create = function(n)
                                n = tonumber(n) or 0
                                if n > 33554432 then error("LPHDEOB_CAP buffer.create n=" .. tostring(n), 2) end
                                return std.buffer.create(n)
                        end
                        ENV.buffer = bufferLib
                end
        end

        ENV.print = function(...)
                local parts = {}
                for i = 1, select("#", ...) do parts[i] = tostring((select(i, ...))) end
                local line = table.concat(parts, " ")
                addString(line)
                emitStmt("print(" .. describe(line) .. ")")
                emit(line .. "\n")
        end
        ENV.warn = function(...)
                local parts = {}
                for i = 1, select("#", ...) do parts[i] = tostring((select(i, ...))) end
                emitStmt("warn(" .. describe(table.concat(parts, " ")) .. ")")
                emit("[WARN] " .. table.concat(parts, " ") .. "\n")
        end

        -- Vector3: pure-Luau fallback (the datatypes model omits it; full member set)
        local function makeVector3()
                local mt
                local lib = {}
                mt = {
                        __type = "Vector3",
                        __add = function(a, b) return lib.new(a.X + b.X, a.Y + b.Y, a.Z + b.Z) end,
                        __sub = function(a, b) return lib.new(a.X - b.X, a.Y - b.Y, a.Z - b.Z) end,
                        __mul = function(a, b)
                                if type(a) == "number" then return lib.new(a * b.X, a * b.Y, a * b.Z) end
                                if type(b) == "number" then return lib.new(a.X * b, a.Y * b, a.Z * b) end
                                return lib.new(a.X * b.X, a.Y * b.Y, a.Z * b.Z)
                        end,
                        __div = function(a, b)
                                if type(b) == "number" then return lib.new(a.X / b, a.Y / b, a.Z / b) end
                                return lib.new(a.X / b.X, a.Y / b.Y, a.Z / b.Z)
                        end,
                        __unm = function(a) return lib.new(-a.X, -a.Y, -a.Z) end,
                        __eq = function(a, b) return type(a) == "table" and type(b) == "table" and a.X == b.X and a.Y == b.Y and a.Z == b.Z end,
                        __tostring = function(a) return tostring(a.X) .. ", " .. tostring(a.Y) .. ", " .. tostring(a.Z) end,
                        __index = function(v, k)
                                if k == "Magnitude" then return math.sqrt(v.X * v.X + v.Y * v.Y + v.Z * v.Z) end
                                if k == "Unit" then
                                        local m = math.sqrt(v.X * v.X + v.Y * v.Y + v.Z * v.Z)
                                        if m == 0 then return lib.new(0, 0, 0) end
                                        return lib.new(v.X / m, v.Y / m, v.Z / m)
                                end
                                if k == "Dot" then return function(self, o) return self.X * o.X + self.Y * o.Y + self.Z * o.Z end end
                                if k == "Cross" then return function(self, o) return lib.new(self.Y * o.Z - self.Z * o.Y, self.Z * o.X - self.X * o.Z, self.X * o.Y - self.Y * o.X) end
                                end
                                if k == "Lerp" then return function(self, goal, alpha) return lib.new(self.X + (goal.X - self.X) * alpha, self.Y + (goal.Y - self.Y) * alpha, self.Z + (goal.Z - self.Z) * alpha) end end
                                if k == "Max" then return function(self, o) return lib.new(math.max(self.X, o.X), math.max(self.Y, o.Y), math.max(self.Z, o.Z)) end end
                                if k == "Min" then return function(self, o) return lib.new(math.min(self.X, o.X), math.min(self.Y, o.Y), math.min(self.Z, o.Z)) end end
                                if k == "Angle" then return function(self, o) return math.acos(math.clamp((self:Dot(o)) / (self.Magnitude * o.Magnitude), -1, 1)) end end
                                if k == "FuzzyEq" then return function(self, o, eps) local e = eps or 1e-6; return math.abs(self.X - o.X) <= e and math.abs(self.Y - o.Y) <= e and math.abs(self.Z - o.Z) <= e end end
                                if k == "IsZero" then return function(self) return self.X == 0 and self.Y == 0 and self.Z == 0 end end
                                return nil
                        end,
                }
                function lib.new(x, y, z)
                        return setmetatable({ X = tonumber(x) or 0, Y = tonumber(y) or 0, Z = tonumber(z) or 0 }, mt)
                end
                lib.zero = lib.new(0, 0, 0)
                lib.one = lib.new(1, 1, 1)
                lib.xAxis = lib.new(1, 0, 0)
                lib.yAxis = lib.new(0, 1, 0)
                lib.zAxis = lib.new(0, 0, 1)
                return lib
        end

        if DATATYPES then
                ENV.Vector3 = DATATYPES.Vector3 or makeVector3()
                ENV.Vector2 = DATATYPES.Vector2
                ENV.CFrame = DATATYPES.CFrame
                ENV.Color3 = DATATYPES.Color3
                ENV.UDim = DATATYPES.UDim
                ENV.UDim2 = DATATYPES.UDim2
                ENV.Rect = DATATYPES.Rect
                ENV.Ray = DATATYPES.Ray
                ENV.NumberRange = DATATYPES.NumberRange
                ENV.NumberSequence = DATATYPES.NumberSequence
                ENV.ColorSequence = DATATYPES.ColorSequence
                ENV.BrickColor = DATATYPES.BrickColor
                ENV.NumberSequenceKeypoint = DATATYPES.NumberSequenceKeypoint
                ENV.ColorSequenceKeypoint = DATATYPES.ColorSequenceKeypoint
                ENV.Vector3int16 = DATATYPES.Vector3int16
                ENV.Vector2int16 = DATATYPES.Vector2int16
                ENV.Path2DControlPoint = DATATYPES.Path2DControlPoint
        end

        -- Enum: from api dump when available, else built-in fallbacks
        do
                local enumTable = {}
                local function reg(name, items)
                        items.GetEnumItems = function()
                                local r = {}
                                for k in items do
                                        if type(k) == "string" and k ~= "GetEnumItems" then r[#r + 1] = k end
                                end
                                return r
                        end
                        enumTable[name] = setmetatable(items, {
                                __index = function(tt, k2) error("Enum." .. name .. "." .. tostring(k2) .. " does not exist", 2) end,
                                __tostring = function() return "Enum." .. name end,
                        })
                end
                for name, t in apiEnums do reg(name, t) end
                local function mk(name, items)
                        if enumTable[name] then return end
                        reg(name, items)
                end
                mk("Font", { Legacy = 0, Arial = 1, ArialBold = 2, SourceSans = 3, SourceSansBold = 4, SourceSansSemibold = 5, SourceSansLight = 6, SourceSansItalic = 7, Gotham = 14, GothamMedium = 15, GothamBold = 16, GothamBlack = 17, AmaticSC = 18, Bangers = 19, Creepster = 20, DenkOne = 21, Fondamento = 22, FredokaOne = 23, GrenzeGotisch = 24, IndieFlower = 25, JosefinSans = 26, Jura = 27, Kalam = 28, LuckiestGuy = 29, Merriweather = 30, Michroma = 31, Nunito = 32, Oswald = 33, PatrickHand = 34, PermanentMarker = 35, Roboto = 36, RobotoCondensed = 37, RobotoMono = 38, Sarpanch = 39, SpecialElite = 40, TitilliumWeb = 41, Ubuntu = 42 })
                mk("EasingStyle", { Linear = 0, Sine = 1, Back = 2, Quad = 3, Quart = 4, Quint = 5, Bounce = 6, Elastic = 7, Exponential = 8, Circular = 9, Constant = 10 })
                mk("EasingDirection", { In = 0, Out = 1, InOut = 2 })
                mk("UserInputType", { Keyboard = 1, MouseButton1 = 0, MouseButton2 = 1, MouseWheel = 2, MouseMovement = 3, Touch = 7, Gamepad1 = 12 })
                mk("KeyCode", { W = 119, A = 97, S = 115, D = 100, Space = 32, Escape = 27, E = 101, Q = 113, F = 102, G = 103, H = 104, R = 114, T = 116, X = 120, Z = 122, LeftShift = 304, LeftControl = 306, LeftAlt = 308, Return = 13, Tab = 9, Backspace = 8, Up = 245, Down = 246, Left = 247, Right = 248, One = 49, Two = 50, Three = 51, Four = 52, Five = 53, Six = 54, Seven = 55, Eight = 56, Nine = 57, Zero = 48, Slash = 191, Backquote = 192, Comma = 188, Period = 190, Minus = 189, Equals = 187 })
                mk("Material", { Plastic = 256, Wood = 512, Slate = 800, Concrete = 816, CorrodedMetal = 1040, DiamondPlate = 1056, Foil = 1072, Grass = 1280, Ice = 1536, Marble = 784, Granite = 832, Brick = 848, Pebble = 864, Sand = 1296, Snow = 1328, Neon = 288, Glass = 1568, ForceField = 1584, WoodPlanks = 528, Cobblestone = 880, Metal = 1088, SmoothPlastic = 272 })
                mk("HumanoidStateType", { Jumping = 3, Freefall = 5, Landed = 6, Running = 8, Dead = 16, Physics = 9, GettingUp = 1, Seated = 7, Climbing = 2, StrafingNoPhysics = 15 })
                mk("FillDirection", { Horizontal = 0, Vertical = 1 })
                mk("ScrollingDirection", { X = 1, Y = 2, XY = 3 })
                mk("PlaybackState", { Begin = 0, Delayed = 1, Playing = 2, Paused = 3, Completed = 4, Cancelled = 5 })
                mk("TweenStatus", { Canceled = 0, Completed = 1 })
                mk("RenderPriority", { First = 0, Input = 100, Character = 200, Last = 2000, Camera = 300 })
                mk("Bytecode", { Unknown = 0, None = 1 })
                mk("TriStateBool", { Unknown = 0, False = 1, True = 2 })
                ENV.Enum = setmetatable(enumTable, {
                        __index = function(t, k) error(tostring(k) .. " is not a valid EnumItem", 2) end,
                        __tostring = function() return "Enum" end,
                })
        end

        -- Instance
        ENV.Instance = setmetatable({
                new = function(class, parent)
                        timecheck()
                        class = tostring(class)
                        addString(class)
                        emitStmt('Instance.new("' .. class .. '")')
                        if not classExists(class) then
                                error("Unable to create Instance of type " .. class, 2)
                        end
                        return makeInstance(class, class, nil)
                end,
        }, {
                __index = function(t, k) error("Instance." .. tostring(k) .. " does not exist", 2) end,
        })

        setupWorld()
        ENV.game = game
        ENV.workspace = SERVICES.Workspace
        ENV.Workspace = SERVICES.Workspace
        ENV.script = makeInstance("LocalScript", "harness", nil)

        -- deterministic time
        ENV.tick = function()
                TICK = TICK + 0.0001
                return TICK
        end
        ENV.time = function() return TICK end
        ENV.wait = function(t)
                YIELDS = YIELDS + 1
                TICK = TICK + (tonumber(t) or 0.03)
                CLOCK = CLOCK + 0.03
                return TICK, CLOCK
        end
        ENV.spawn = function(fn, ...)
                -- deterministic: run immediately
                local ok, err = pcall(fn, ...)
                if not ok then emitStmt("-- task error: " .. tostring(err)) end
        end
        ENV.delay = function(t, fn, ...)
                DEFERQ[#DEFERQ + 1] = { fn = fn, args = { ... } }
        end
        ENV.elapsedTime = function() CLOCK = CLOCK + 0.03; return CLOCK end

        ENV.math = setmetatable({}, { __index = function(t, k)
                if k == "random" then return detRand end
                local v = __RAW.stdlib.math[k]
                if v == nil then error("math." .. tostring(k) .. " does not exist", 2) end
                return v
        end, __newindex = function() end })

        ENV.task = setmetatable({
                spawn = function(fn, ...)
                        local ok, err = pcall(fn, ...)
                        if not ok then emitStmt("-- task.spawn error: " .. describe(err)) end
                end,
                defer = function(fn, ...)
                        DEFERQ[#DEFERQ + 1] = { fn = fn, args = { ... } }
                end,
                delay = function(t, fn, ...)
                        DELAYQ[#DELAYQ + 1] = { t = tonumber(t) or 0, fn = fn, args = { ... } }
                end,
                wait = function(t)
                        YIELDS = YIELDS + 1
                        CLOCK = CLOCK + (tonumber(t) or 0.03)
                        return CLOCK
                end,
                cancel = function() end,
                synchronize = function() end,
                desynchronize = function() end,
        }, { __index = function(t, k) error("task." .. tostring(k) .. " does not exist", 2) end })

        -- executor surface (probed by Luraph; deterministic stubs)
        ENV.identifyexecutor = function() return CFG.executor or "Wave" end
        ENV.getexecutorname = ENV.identifyexecutor
        ENV.gethui = function()
                local f = SERVICES and SERVICES.CoreGui and INFO and nil
                return makeInstance("Folder", "hui", nil)
        end
        ENV.setfpscap = function(n) end
        ENV.getfpscap = function() return 60 end
        ENV.setthreadidentity = function(n) end
        ENV.getthreadidentity = function() return 8 end
        ENV.rconsoleprint = function(s) end
        ENV.rconsoleclear = function() end
        ENV.writefile = function(p, c) end
        ENV.readfile = function(p) return "" end
        ENV.isfile = function(p) return false end
        ENV.isfolder = function(p) return false end
        ENV.listfiles = function(p) return {} end
        ENV.http_request = function(opts)
                URLS[#URLS + 1] = "request " .. tostring(type(opts) == "table" and opts.Url or opts)
                return { Success = true, StatusCode = 200, Body = "<response>" }
        end
        ENV.request = ENV.http_request
        ENV.syn = { request = ENV.http_request, crypto = {} }
        ENV.crypt = { hash = function() return "<hash>" end, base64encode = function(s) return s end, base64decode = function(s) return s end }

        ENV.getgenv = function()
                local g = rawget(ENV, "Qj")
                if not g then
                        g = {}
                        rawset(ENV, "Qj", g)
                end
                return g
        end

        -- Diagnostic probe tracing (CFG.probe_trace): wraps the pure stdlib
        -- functions anti-tamper code probes with, printing an immediate compact
        -- marker per call. NEVER used in normal pipeline runs (wrappers add frames,
        -- which stack-depth decryption keys are sensitive to); diagnostic runs only.
        if CFG.probe_trace then
                local PTCNT = 0
                local function ptmark(name, args)
                        PTCNT = PTCNT + 1
                        if PTCNT <= 600 or PTCNT % 20 == 0 then
                                rawPrint("\0" .. MARK .. "-PT " .. tostring(PTCNT) .. " " .. name .. " " .. tostring(args) .. "\n")
                        end
                end
                local function wraplib(tbl, names)
                        local out = {}
                        for k, v in tbl do out[k] = v end
                        for _, name in names do
                                local f = out[name]
                                if type(f) == "function" then
                                        out[name] = function(...)
                                                ptmark(name, select(1, ...))
                                                return f(...)
                                        end
                                end
                        end
                        return out
                end
                ENV.type = nil
                ENV.typeof = nil
                local ptType = function(v) ptmark("type", type(v)); return std.type(v) end
                local ptTypeof = function(v) ptmark("typeof", type(v)); return std.type(v) end
                ENV.type = ptType
                ENV.typeof = ptTypeof
                ENV.getmetatable = function(v) ptmark("getmetatable", type(v)); return std.getmetatable(v) end
                ENV.setmetatable = function(v, mt) ptmark("setmetatable", type(v)); return std.setmetatable(v, mt) end
                ENV.rawget = function(t, k) ptmark("rawget", type(t)); return std.rawget(t, k) end
                ENV.rawset = function(t, k, v) ptmark("rawset", type(t)); return std.rawset(t, k, v) end
                ENV.getfenv = function(f) ptmark("getfenv", tostring(f)); return std.getfenv(f) end
                ENV.select = function(i, ...) ptmark("select", tostring(i)); return std.select(i, ...) end
                ENV.next = function(t, k) ptmark("next", type(t)); return std.next(t, k) end
                ENV.pairs = function(t) ptmark("pairs", type(t)); return std.pairs(t) end
                ENV.ipairs = function(t) ptmark("ipairs", type(t)); return std.ipairs(t) end
                ENV.unpack = function(t, i, j) ptmark("unpack", type(t)); return std.unpack(t, i, j) end
        end
        ENV.getrenv = function() return ENV end
        ENV.gethenv = function() return ENV end
        ENV.identifyexecutor = function() return "LuraphDeob" end
        ENV.request = function(opts)
                URLS[#URLS + 1] = "request " .. tostring(type(opts) == "table" and opts.Url or opts)
                return { Success = true, StatusCode = 200, Body = "<response>" }
        end
        ENV.setclipboard = function(s) addString(tostring(s)) end
        ENV.queue_on_teleport = function(s) addString(tostring(s)) end

        -- Coroutine markers: mutual resume/yield ping-pong ("coroutine tennis") is
        -- invisible to loop-head patches and produces a flat stack at 100% CPU.
        -- Mark every resume/yield/wrap so the tail of stdout shows who was playing
        -- when the run stopped making progress.
        do
                local coLib = {}
                for k, v in std.coroutine do coLib[k] = v end
                local COCNT = 0
                local function comark(name)
                        COCNT = COCNT + 1
                        if COCNT <= 300 or COCNT % 100 == 0 then
                                rawPrint("\0" .. MARK .. "-CO " .. name .. " " .. tostring(COCNT) .. "\n")
                        end
                end
                coLib.resume = function(co, ...)
                        comark("resume")
                        return std.coroutine.resume(co, ...)
                end
                coLib.yield = function(...)
                        comark("yield")
                        return std.coroutine.yield(...)
                end
                coLib.wrap = function(f)
                        local w = std.coroutine.wrap(f)
                        return function(...)
                                comark("wrap")
                                return w(...)
                        end
                end
                ENV.coroutine = coLib
        end

        -- Hide instrumentation state from _G iteration: Luraph's anti-tamper probes
        -- walk the script environment (`for k,v in _G do`) and treat non-standard
        -- globals as injected instrumentation, then punish (silent hang / crash).
        -- pairs() only sees direct keys, while global READS fall through __index --
        -- a plain table __index keeps the lookup O(1) (no per-read function call).
        do
                local HIDDEN = {}
                for _, name in { "Qa", "Qb", "Qc", "Qd", "Qe", "Qf", "Qg", "Qh", "Qi" } do
                        HIDDEN[name] = rawget(ENV, name)
                        ENV[name] = nil
                end
                setmetatable(ENV, { __index = HIDDEN })
        end

        -- os: deterministic
        ENV.os = setmetatable({
                time = function() return 1700000000 end,
                clock = function() CLOCK = CLOCK + 0.001; return CLOCK end,
                date = function(fmt) return "Thu Jan 01 00:00:00 2024" end,
                difftime = function(a, b) return 0 end,
        }, { __index = function(t, k) error("os." .. tostring(k) .. " does not exist", 2) end })

        -- typeof
        ENV.typeof = function(v)
                local t = type(v)
                if t == "table" then
                        local mt = getmetatable(v)
                        if type(mt) == "table" and rawget(mt, "__type") then return rawget(mt, "__type") end
                        if INFO[v] then return "Instance" end
                        return "table"
                end
                return t
        end

        -- loadstring interception (chunk harvesting)
        ENV.loadstring = function(src, chunkname)
                timecheck()
                LOADSTRING_CALLS = LOADSTRING_CALLS + 1
                local key = chunkKeyLuau(src)
                local keystr = string.format("%d:%s", #src, base36(chunkHash(src)))
                -- immediate marker: small runtime-compiled sources (<4096 bytes) never
                -- reach the CHUNK protocol line, so a dark infinite loop inside one is
                -- otherwise invisible
                rawPrint("\0" .. MARK .. "-LS " .. keystr .. " name=" .. tostring(chunkname) .. "\n")
                emitStmt("loadstring(<" .. #src .. " bytes>)")
                -- An already-instrumented source (the replay driver reloads the
                -- instrumented VM chunk every run) must NOT be re-emitted as a
                -- harvest chunk (the pipeline would re-instrument it and rerun
                -- forever) nor wrapped with the replay recorder.
                local isInstrumentedSrc = src:find("Qh.s=") ~= nil
                if #src >= 4096 and not isInstrumentedSrc then
                        if __CHUNKS and __CHUNKS[keystr] then
                                src = __CHUNKS[keystr]
                        else
                                rawPrint("\0" .. MARK .. "-CHUNK " .. keystr .. "\n" .. toHexStr(src) .. "\n")
                        end
                end
                local fn, err = __RAW.loadstring(src, chunkname or "=chunk")
                if fn then
                        __RAW.setfenv(fn, ENV)
                        -- Deferred-entry replay capture: record the FIRST call on a
                        -- harvested chunk (the loader passes the serialized program
                        -- data to the VM chunk as varargs) so the pipeline can
                        -- bootstrap the instrumented chunk DIRECTLY on reruns --
                        -- no re-decode, no loader, the VM under full watch from
                        -- dispatch 0 (measured: instrumented re-decode alone
                        -- exhausts a 90s budget before the VM ever loads).
                        if #src >= 4096 and not isInstrumentedSrc and not REPLAY_SEEN and CFG.capture_replay ~= false then
                                REPLAY_SEEN = true
                                local rec
                                rec = function(...)
                                        if REPLAY_SEEN ~= "done" then
                                                REPLAY_SEEN = "done"
                                                -- materialize the varargs HERE (this closure is the
                                                -- vararg scope; the pcall body below is not)
                                                local nargs = select("#", ...)
                                                local args = { n = nargs }
                                                for ri = 1, nargs do
                                                        local v = select(ri, ...)
                                                        local tv = type(v)
                                                        local e = { t = tv }
                                                        if tv == "buffer" then
                                                                local bl = buffer.len(v)
                                                                local cap = bl; if cap > 4194304 then cap = 4194304 end
                                                                e.len = bl
                                                                e.hex = toHexStr(buffer.readstring(v, 0, cap))
                                                                e.trunc = bl - cap
                                                        elseif tv == "string" then
                                                                e.len = #v
                                                                if #v <= 4194304 then
                                                                        e.hex = toHexStr(v)
                                                                        e.trunc = 0
                                                                else
                                                                        e.hex = toHexStr(v:sub(1, 4194304))
                                                                        e.trunc = #v - 4194304
                                                                end
                                                        end
                                                        args["a" .. ri] = e
                                                end
                                                -- Build the JSON MANUALLY: jsonValue caps strings at
                                                -- 65536, which would silently truncate the program
                                                -- buffer's hex mid-stream (measured: a1.len 148346
                                                -- vs a 32768-byte hex prefix). The hex is pure ASCII.
                                                local okr, js = pcall(function()
                                                        local pieces = {}
                                                        for ri = 1, nargs do
                                                                local e = args["a" .. ri]
                                                                local fields = '"t":"' .. tostring(e.t) .. '","len":' .. tostring(e.len or 0)
                                                                        .. ',"trunc":' .. tostring(e.trunc or 0)
                                                                if e.hex then
                                                                        fields = fields .. ',"hex":"' .. e.hex .. '"'
                                                                end
                                                                pieces[ri] = '{' .. fields .. '}'
                                                        end
                                                        return '{"key":"' .. keystr .. '","args":{"n":' .. tostring(nargs)
                                                                .. ',"args":[' .. table.concat(pieces, ",") .. ']}}'
                                                end)
                                                if okr and js then
                                                        rawPrint("\0" .. MARK .. "-REPLAY " .. js .. "\n")
                                                end
                                        end
                                        return fn(...)
                                end
                                return rec, err
                        end
                end
                return fn, err
        end

        ENV.require = function(mod)
                emitStmt("require(<module>)")
                return { __requeried = true }
        end

        -- http-ish helpers used by executors

        -- anti-tamper compliance surface (CFG.compliance, default on): spoofs
        -- the C-closure introspection shapes, zero-arg errors, locked-library
        -- userdata semantics, Enum auto-creation, PCG Random, native-vector
        -- methods and the utf8 normalizers that the v15.x battery verifies.
        if __COMPLIANCE and CFG.compliance ~= false then
                local okc, errc = pcall(__COMPLIANCE, ENV, {
                        std = __RAW.stdlib,
                        dbg = debug,
                        rawDebugInfo = debug.info,
                        MARK = MARK,
                        rawPrint = rawPrint,
                        emitStmt = emitStmt,
                        describe = describe,
                        addString = addString,
                        INFO = INFO,
                        isInstance = function(v) return INFO[v] ~= nil end,
                        datatypes = DATATYPES,
                        apiEnums = apiEnums,
                        METHODS = METHODS,
                        runService = SERVICES and SERVICES.RunService or nil,
                        setTime = function(v) CLOCK = v end,
                        getTime = function() return CLOCK end,
                        setYields = function(v) YIELDS = v end,
                        getYields = function() return YIELDS end,
                        queueDefer = function(fn, ...) DEFERQ[#DEFERQ + 1] = { fn = fn, args = { ... } } end,
                        queueDelay = function(t, fn, ...) DELAYQ[#DELAYQ + 1] = { t = t, fn = fn, args = { ... } } end,
                        newUDim2 = DATATYPES and DATATYPES.UDim2 and DATATYPES.UDim2.new or nil,
                        newRect = DATATYPES and DATATYPES.Rect and DATATYPES.Rect.new or nil,
                        cpPosition = function(cp) return cp.Position end,
                        cpLeft = function(cp) return cp.LeftTangent end,
                        cpRight = function(cp) return cp.RightTangent end,
                        addPath2DMethods = function(methods, defs)
                                for k, v in defs do methods[k] = v end
                        end,
                        blacklist = {
                                [4054277589] = true, [2226045243] = true, [1242357987] = true, [3225300577] = true,
                                [1582669312] = true, [3613460652] = true, [1813569791] = true, [3372828208] = true,
                                [2702538947] = true, [1747615007] = true, [2776356969] = true, [1138619741] = true,
                                [2939653183] = true, [27922227] = true, [322070949] = true, [1102990847] = true,
                                [148437406] = true, [2715901866] = true, [239720448] = true, [582326279] = true,
                                [4202609169] = true, [1462615801] = true, [3198860002] = true, [4029027107] = true,
                                [2162883303] = true, [4287790819] = true, [457612053] = true, [3014317913] = true,
                                [2077978559] = true, [3047858663] = true, [1118112946] = true, [239720448] = true,
                        },
                        norm = __UNORM,
                })
                if not okc then
                        local msgc = tostring(errc)
                        if #msgc > 400 then msgc = msgc:sub(1, 400) end
                        rawPrint("\0" .. MARK .. "-FAIL compliance: " .. escJSON(msgc) .. "\n")
                end
        end

        return ENV
end

-- helpers used by loadstring interception (declared late but referenced via
-- upvalue at call time)
function base36(n)
        n = n % 2147483647
        local chars = "0123456789abcdefghijklmnopqrstuvwxyz"
        local s = ""
        repeat
                local d = n % 36
                s = chars:sub(d + 1, d + 1) .. s
                n = (n - d) / 36
        until n == 0
        return s == "" and "0" or s
end

function chunkHash(src)
        -- must match src/core/util.js chunkKey bit-exactly (protocol contract)
        local h = 5381
        local len = #src
        local stride = math.max(1, math.floor(len / 4096))
        local i = 0
        while i < len do
                h = (h * 31 + string.byte(src, i + 1)) % 4294967296
                i = i + stride
        end
        h = (h * 31 + len) % 4294967296
        return h % 2147483647
end

function chunkKeyLuau(src)
        return string.format("%d:%s", #src, base36(chunkHash(src)))
end

--===========================================================================
-- 8. trap attribution
--===========================================================================

function noteTrigger()
        -- called by envlog when a tamper/allocation trap fires
        local last = nil
        local cnt = 0
        for i = 0, 63 do
                local idx = (Qb.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = Qb[idx]
                if pid then
                        cnt = cnt + 1
                        if cnt == 1 then last = pid break end
                end
        end
        rawPrint("\0" .. MARK .. "-TRIGGER " .. tostring(last or 0) .. "\n")
end

function noteAllocTrigger(kind, size)
        local last = nil
        for i = 0, 63 do
                local idx = (Qb.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = Qb[idx]
                if pid then last = pid break end
        end
        rawPrint("\0" .. MARK .. "-ALLOCTRIGGER " .. tostring(last or 0) .. " " .. tostring(kind) .. " " .. tostring(size) .. "\n")
end

--===========================================================================
-- 9. dump
--===========================================================================

function dumpAll()
        local seen = {}
        local protos = {}
        local pidOfTable = {}
        for t, rec in Qf do
                if type(t) == "table" and rec.__seq then
                        -- jsonValue(t) INLINES the proto table's contents (nested tables become
                        -- refs resolved by the "tables" section below) and registers every
                        -- reachable table in JSONLIST. The record (seq/maker/captures) travels
                        -- alongside so the JS lifter can bind captures by seq/maker.
                        protos[tostring(rec.__seq)] = '{"rec":' .. jsonValue(rec, 0, seen)
                                .. ',"t":' .. jsonValue(t, 0, seen) .. '}'
                end
        end
        local pids = {}
        for f, pid in Qa do
                if type(f) == "function" then pids[tostring(pid)] = "true" end
        end
        -- serialize table contents map for all referenced tables
        local tabs = {}
        for id, t in JSONLIST do
                local mt = getmetatable(t)
                local mtinfo = ""
                if type(mt) == "table" then
                        mtinfo = '"mt":true,'
                        local idx = rawget(mt, "__index")
                        if type(idx) == "function" then
                                mtinfo = mtinfo .. '"mtf":' .. tidOf(mt) .. ','
                        end
                end
                tabs[tostring(id)] = '{"t":' .. id .. ',' .. mtinfo .. '"v":' .. jsonValue(t, 0, {}) .. "}"
        end
        return '{"protos":{' .. kvJoin(protos) .. '},"tables":{' .. kvJoin(tabs) .. '},"pids":{' .. kvJoin(pids) .. '},"root":' .. tostring(Qf.n) .. "}"
end

function kvJoin(map)
        local parts = {}
        for k, v in map do
                parts[#parts + 1] = '"' .. escJSON(k) .. '":' .. v
        end
        return table.concat(parts, ",")
end

--===========================================================================
-- 10. constant-decryption oracle (force rounds)
--
-- CFG.force_req = "req1;req2..." where a request is:
--   v:<seq>,<key>,<key>,...     index a captured proto (executes Luraph's own
--                               lazy decoder inside the sandbox), keys are
--                               numbers or s:<string> for string keys
--   c:<pid>:<argspec>           call a captured closure (by pid) with args;
--                               argspec = comma list of n<num>/s<hex>/F (F =
--                               fresh frame table); returns {returns..., F...}
-- Every request runs with full snapshot/restore around it so a decoder's
-- in-place side effects never corrupt the next request, and no constant is
-- ever decoded twice (the second decode of the same slot yields garbage).
--===========================================================================

local function snapshotState()
        local snap = {}
        for t, ps in Qi do
                if type(t) == "table" and ps.arr then
                        local keys = {}
                        for k in t do keys[k] = true end
                        local vals = {}
                        for k, v in t do
                                if type(k) == "number" and type(v) == "number" then vals[k] = v end
                        end
                        snap[t] = { keys = keys, vals = vals }
                elseif type(t) == "buffer" and ps.buf then
                        snap[t] = { buf = buffer.tostring(t) }
                end
        end
        return snap
end

local function restoreState(snap)
        for t, s in snap do
                if type(t) == "table" then
                        -- remove keys added during decoding
                        for k in t do
                                if not s.keys[k] then t[k] = nil end
                        end
                        for k, v in s.vals do t[k] = v end
                elseif type(t) == "buffer" then
                        buffer.write(t, 0, s.buf)
                end
        end
end

local function findBySeq(seq)
        local t, rec = nil, nil
        for tab, r in Qf do
                if type(tab) == "table" and r.__seq == seq then t = tab; rec = r break end
        end
        return t, rec
end

local function decodeRequest(req)
        local snap = snapshotState()
        local result = { value = nil, error = nil }
        local ok, err = pcall(function()
                local head = req:sub(1, 2)
                if head == "v:" then
                        local segs = string.split(req:sub(3), ",")
                        local seq = tonumber(table.remove(segs, 1))
                        local cur = findBySeq(seq)
                        if not cur then error("no proto seq " .. tostring(seq)) end
                        for _, seg in segs do
                                local k
                                if seg:sub(1, 2) == "s:" then k = seg:sub(3)
                                else k = tonumber(seg) end
                                if k == nil then error("bad key " .. seg) end
                                local v = cur[k] -- indexing executes the lazy decoder
                                if v == nil then error("nil at key " .. tostring(k)) end
                                cur = v
                        end
                        result.value = cur
                elseif head == "r:" then
                        -- navigate the capture RECORD: r:<seq>,<field>,<keys...>. The q-fields
                        -- hold the VM state tables, so lazy constant decoders reachable from
                        -- the state are forced exactly like the lifter would index them.
                        local segs = string.split(req:sub(3), ",")
                        local seq = tonumber(table.remove(segs, 1))
                        local field = table.remove(segs, 1)
                        local t, rec = findBySeq(seq)
                        if not rec then error("no proto seq " .. tostring(seq)) end
                        local cur = rec[field]
                        if cur == nil then error("no capture field " .. tostring(field)) end
                        for _, seg in segs do
                                if type(cur) ~= "table" then error("not a table at " .. seg) end
                                local k
                                if seg:sub(1, 2) == "s:" then k = seg:sub(3)
                                else k = tonumber(seg) end
                                if k == nil then error("bad key " .. seg) end
                                local v = cur[k]
                                if v == nil then error("nil at key " .. tostring(k)) end
                                cur = v
                        end
                        result.value = cur
                elseif head == "c:" then
                        local rest = req:sub(3)
                        local pidStr, argStr = rest:match("^(%d+):(.*)$")
                        local pid = tonumber(pidStr)
                        local fnv = Qg[pid]
                        if type(fnv) ~= "function" then
                                for f, p in Qe do
                                        if p == pid then fnv = f break end
                                end
                        end
                        if type(fnv) ~= "function" then error("no closure pid " .. tostring(pid)) end
                        local args = {}
                        local frame = {}
                        if argStr and argStr ~= "" then
                                local i = 0
                                for _, spec in string.split(argStr, ",") do
                                        i = i + 1
                                        if spec:sub(1, 2) == "n:" then
                                                args[i] = tonumber(spec:sub(3))
                                        elseif spec:sub(1, 2) == "s:" then
                                                args[i] = (spec:sub(3):gsub("%x%x", function(hh)
                                                        return string.char(tonumber(hh, 16))
                                                end))
                                        elseif spec == "F" then
                                                args[i] = frame
                                        else
                                                error("bad arg " .. spec)
                                        end
                                end
                        end
                        local rets = table.pack(fnv(unpack(args)))
                        result.value = { rets = rets, frame = frame }
                else
                        error("bad request " .. req)
                end
        end)
        if not ok then result.error = tostring(err) end
        restoreState(snap)
        return result
end

-- forceDecode is forward-declared above: spinWatch's milestone oracle calls it
-- before this definition, so the forward local must be assigned here.
function forceDecode()
        -- The oracle runs AFTER the payload's own budget is spent; the decoders
        -- are instrumented payload code, so every decoder execution ticks
        -- spinWatch -> timecheck and would die instantly on the exhausted
        -- deadline (measured: fetched3 oracle, force=none, TIME_BUDGET). Give
        -- the oracle phase its own deadline: CFG.force_budget (default 240s).
        local oracleStart = os.clock()
        local oracleBudget = CFG.force_budget or 90
        local oldTimecheck = timecheck
        timecheck = function()
                if os.clock() - oracleStart > oracleBudget then error("ORACLE_BUDGET", 0) end
        end
        local reqs = CFG.force_req or ""
        local calls, decoded = 0, 0
        local results = {}
        for _, req in string.split(reqs, ";") do
                if req ~= "" then
                        calls = calls + 1
                        -- pcall: a decoder may rethrow (ORACLE_BUDGET, decoder
                        -- internals); a budget abort ends the batch, any other
                        -- error is recorded for that slot and the batch continues.
                        local okr, r = pcall(decodeRequest, req)
                        if not okr then
                                if tostring(r):find("ORACLE_BUDGET") then
                                        calls = calls - 1
                                        break
                                end
                                r = { error = tostring(r) }
                        end
                        results[tostring(calls - 1)] = jsonValue(r.value, 0, {}) -- '{"v":..,"err":..}'
                        if r.error == nil then decoded = decoded + 1 end
                end
        end
        -- after forcing, refresh snapshots so the dump sees post-decode values as-is
        timecheck = oldTimecheck
        if calls > 0 then
                -- an empty batch must NOT emit -FORCE: parseProtocol stores the
                -- line on res.force, and the pipeline's arm test treats a
                -- non-null force as "the oracle already ran" (measured: the
                -- fetched3 oracle never armed once forceDecode emitted empty
                -- batches). Emit only real batches.
                local outj = '{"calls":' .. calls .. ',"decoded":' .. decoded .. ',"results":{' .. kvJoin(results) .. "}}"
                rawPrint("\0" .. MARK .. "-FORCE " .. outj .. "\n")
        end
end

--===========================================================================
-- 11. run / serve
--===========================================================================

local function drainDeferred()
        -- In compliance mode the battery queues unconditional tripwire
        -- callbacks (task.defer(function() crash() end)) that must never run:
        -- a compliant payload never yields, so a real scheduler would only
        -- fire them after the script thread completed, at which point the
        -- sandbox must already have moved on to dumping. Deferred callbacks
        -- are recorded and skipped; delayed ones only run when due.
        local q = DEFERQ
        DEFERQ = {}
        for i, item in q do
                emitStmt("-- task.defer callback skipped (compliance)")
        end
        local dq = DELAYQ
        DELAYQ = {}
        local now = CLOCK
        for i, item in dq do
                -- delayed callbacks: run when due, otherwise skip. Compliance
                -- mode never runs them (they are post-success tripwires).
                if CFG.compliance ~= false or (item.t or 0) <= 0 then
                        emitStmt("-- task.delay callback skipped (compliance)")
                else
                        local ok, err = pcall(item.fn, unpack(item.args or {}))
                        if not ok then emitStmt("-- delay error: " .. describe(err)) end
                end
        end
end

local function run()
        markline("BEGIN")
        heartbeat()
        local ENV = makeEnv()
        local fn, err = __RAW.loadstring(__SOURCE, "=plugin_rt")
        if not fn then
                rawPrint("\0" .. MARK .. "-FAIL loadstring: " .. describe(err) .. "\n")
                markline("END")
                return flush(), {}
        end
        __RAW.setfenv(fn, ENV)

        local pr = table.pack(pcall(fn))
        local ok = pr[1]

        -- record script termination for behavioral comparison
        if ok then
                local parts = {}
                local nret = pr.n - 1
                for i = 1, nret do
                        parts[i] = describe(pr[i + 1])
                end
                rawPrint("\0" .. MARK .. "-RETURN " .. nret .. " " .. table.concat(parts, "\t") .. "\n")
        else
                local emsg = tostring(pr[2])
                if emsg:sub(1, 1) == "\0" then emsg = emsg:sub(2) end
                local tb = debug.traceback and debug.traceback(pr[2], 2) or ""
                rawPrint("\0" .. MARK .. "-RUNERR " .. escJSON(emsg:sub(1, 4000)) .. "\n")
                rawPrint("\0" .. MARK .. "-RUNTB " .. escJSON(tb:sub(1, 4000)) .. "\n")
        end

        drainDeferred()
        -- bookkeeping budget stop: the payload may have burned the whole budget
        -- (a long-running VM program), and this bare timecheck() then threw and
        -- KILLED the run before the constant oracle and the final proto dump
        -- ever executed (measured: fetched3 oracle rerun died exit 1 with no
        -- -FORCE line). Never let bookkeeping kill the capture path.
        pcall(timecheck)

        local restored = unscrambleProtos()
        if restored > 0 then rawPrint("\0" .. MARK .. "-UNSCRAMBLED " .. restored .. "\n") end

        -- constant-decryption oracle rounds
        local okf, ferr = pcall(forceDecode)
        if not okf then rawPrint("\0" .. MARK .. "-FAIL force: " .. describe(ferr) .. "\n") end

        if CFG.devirt ~= false then
                local okd, dump = pcall(dumpAll)
                if okd then
                        rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n")
                else
                        -- full error text (describe truncates at 48 chars, which
                        -- hid the real dumpAll failure mode for a whole session)
                        local msg = tostring(dump)
                        if #msg > 800 then msg = msg:sub(1, 800) end
                        rawPrint("\0" .. MARK .. "-FAIL dump: " .. escJSON(msg) .. "\n")
                end
        end

        emit("\0" .. MARK .. "-ENVLOG-STRINGS\n")
        for s in STRINGS do
                emit(toHexStr(s) .. "\n")
        end
        emit("\0" .. MARK .. "-END-STRINGS\n")

        if #URLS > 0 then
                emit("-- URLs requested:\n")
                for i, u in URLS do emit("-- " .. u .. "\n") end
        end
        if #REMOTES > 0 then
                emit("-- remotes:\n")
                for i, r in REMOTES do
                        emit("-- " .. r.kind .. " " .. tostring(r.name) .. "\n")
                end
        end

        heartbeat()
        markline("END")
        return flush(), TRACE
end

-- serve mode: answer fetch requests against kept state (live constant oracle)
-- request: paths = "seq,cap,key,...;..." , bufs = buffer patch specs
local function serve(paths, bufs, mode)
        JSONTABLES, JSONLIST, NEXTTID = {}, {}, 0
        local seen = {}
        local values = {}
        local n = 0
        local function resolve(path)
                local segs = string.split(path, ",")
                local seq = tonumber(table.remove(segs, 1))
                -- find proto record by seq
                local target = nil
                for t, rec in Qf do
                        if type(t) == "table" and rec.__seq == seq then target = t break end
                end
                if not target then return nil end
                local cur = target
                for _, seg in segs do
                        if type(cur) ~= "table" then return nil end
                        local sk = seg:match("^s:(.+)$")
                        local nk = seg:match("^n:(%-?[%d%.eE+]+)$")
                        local k
                        if sk then k = sk
                        elseif nk then k = tonumber(nk)
                        else k = tonumber(seg) or seg end
                        local okv, v = pcall(function() return cur[k] end)
                        if not okv or v == nil then return nil end
                        cur = v
                end
                return cur
        end
        for _, path in string.split(paths or "", ";") do
                if path ~= "" then
                        local v = resolve(path)
                        n = n + 1
                        values[tostring(n - 1)] = jsonValue(v, 0, seen)
                end
        end
        local outj = '{"values":{' .. kvJoin(values) .. '},"tables":{' .. dumpTablesOnly(seen) .. "}}"
        return "\0" .. MARK .. "-FETCH " .. outj .. "\n"
end

function dumpTablesOnly(seen)
        local tabs = {}
        for id, t in JSONLIST do
                local mt = getmetatable(t)
                local mtinfo = ""
                if type(mt) == "table" then
                        mtinfo = '"mt":true,'
                        local idx = rawget(mt, "__index")
                        if type(idx) == "function" then
                                mtinfo = mtinfo .. '"mtf":' .. tidOf(mt) .. ','
                        end
                end
                tabs[tostring(id)] = '{"t":' .. id .. ',' .. mtinfo .. '"v":' .. jsonValue(t, 0, {}) .. "}"
        end
        return kvJoin(tabs)
end

return { run = run, serve = serve }
