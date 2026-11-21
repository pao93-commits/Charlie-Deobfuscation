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

-- Path2D replay cache (integration of Tweety0ff/luraph-v15.2-deobf's design --
-- see vendor/tw152/deobf/envlog.luau and INTEGRATION.md). GATED: dormant
-- unless __P2D.records is non-empty (replay) or CFG.p2d_record is set (record).
-- Record mode: every Path2D method answer is emitted as a "\0MARK-P2D <json>"
-- protocol line (runner.js collects them; tools/p2d_collect.js saves them).
-- Replay mode: cfg.p2d.records (from a recorded run) are answered byte-exactly
-- instead of recomputing geometry with the sandbox's approximate model. With
-- neither gate set, Path2D behaves exactly as before (regression-safe).
local P2D_RECORDS = (type(__P2D) == "table" and type(__P2D.records) == "table"
        and #__P2D.records > 0) and __P2D.records or nil
local P2D_RECORD_MODE = CFG.p2d_record == true
local P2D_IDX -- built lazily by the Path2D surface wrapper
local P2D_BUF = buffer.create(8)
-- Roblox datatype models ERROR on unknown member reads ("X is not a valid
-- member of ..."), so every member probe goes through p2dMem/p2dLen shields.
local function p2dMem(x, k)
        local ok, v = pcall(function() return x[k] end)
        return ok and v or nil
end
local function p2dLen(x)
        local ok, n = pcall(function() return #x end)
        return ok and n or nil
end
local function p2df32(x)
        buffer.writef32(P2D_BUF, 0, tonumber(x) or 0)
        return buffer.readu32(P2D_BUF, 0)
end
local function p2df64(x)
        buffer.writef64(P2D_BUF, 0, tonumber(x) or 0)
        return string.format("%08x%08x", buffer.readu32(P2D_BUF, 4), buffer.readu32(P2D_BUF, 0))
end
local function p2dUdimKey(u)
        local X = p2dMem(u, "X")
        local Y = p2dMem(u, "Y")
        if X == nil or Y == nil then return "?" end
        return ("u:%08x,%d,%08x,%d"):format(p2df32(p2dMem(X, "Scale")), math.floor(tonumber(p2dMem(X, "Offset")) or 0),
                p2df32(p2dMem(Y, "Scale")), math.floor(tonumber(p2dMem(Y, "Offset")) or 0))
end
local function p2dRectKey(x)
        local mn, mx = p2dMem(x, "Min"), p2dMem(x, "Max")
        if mn == nil or mx == nil then return "?" end
        return ("r:%s,%s,%s,%s"):format(string.format("%.17g", tonumber(p2dMem(mn, "X")) or 0),
                string.format("%.17g", tonumber(p2dMem(mn, "Y")) or 0),
                string.format("%.17g", tonumber(p2dMem(mx, "X")) or 0),
                string.format("%.17g", tonumber(p2dMem(mx, "Y")) or 0))
end
local function p2dCPKey(cp)
        local ok, s = pcall(function()
                local f = {}
                for i, k in ipairs({ "Position", "LeftControl", "RightControl" }) do
                        local u = p2dMem(cp, k)
                        f[i] = (u ~= nil) and p2dUdimKey(u) or "-"
                end
                return table.concat(f, ";")
        end)
        return (ok and s) and ("c:" .. s) or "?"
end
-- Canonical call key from args: numbers -> n<f64hex>, strings -> x<hex> (capped
-- at 4096 bytes), booleans -> b0/b1, UDim2 models -> u:..., control points ->
-- c:...; anything else serializes to "?" (replay miss -> local model).
local function p2dArgKey(v)
        local tv = type(v)
        if tv == "number" then return "n" .. p2df64(v) end
        if tv == "string" then
            local src = #v > 4096 and v:sub(1, 4096) or v
            return "x" .. (src:gsub(".", function(c) return string.format("%02x", string.byte(c)) end))
        end
        if tv == "boolean" then return v and "b1" or "b0" end
        if tv == "nil" then return "-" end
        local ok, k = pcall(function()
                local n = p2dLen(v)
                if n ~= nil and n >= 1 and n <= 256 then
                        -- array-like arg (control-point list, ...): serialize elements
                        local parts = {}
                        for i = 1, n do
                                local ek = p2dArgKey(v[i])
                                if ek == "?" then return "?" end
                                parts[i] = ek
                        end
                        return "l:" .. table.concat(parts, ";")
                end
                if p2dMem(v, "Position") ~= nil then return p2dCPKey(v) end
                local X = p2dMem(v, "X")
                if X ~= nil and p2dMem(X, "Scale") ~= nil then return p2dUdimKey(v) end
                if p2dMem(v, "Min") ~= nil then return p2dRectKey(v) end
                return "?"
        end)
        return (ok and k) or "?"
end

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
        local bj = {}
        if __BUFOPS then
                local tot = 0
                for k, v in pairs(__BUFOPS) do bj[#bj + 1] = k .. "=" .. v; tot += v end
                if tot ~= (__LASTBUF or -1) then
                        __LASTBUF = tot
                        rawPrint("\0" .. MARK .. "-BUF " .. table.concat(bj, " ") .. "\n")
                end
        end
        rawPrint("\0" .. MARK .. "-HB\n" .. string.rep(" ", 16384) .. "\n")
end

local function timecheck()
        local now = os.clock()
        if now - START > TIME_BUDGET then error("TIME_BUDGET", 0) end
end

--===========================================================================
-- 1. capture tables (referenced by source hooks injected by instrument.js)
--===========================================================================

local __PID = { n = 0 }          -- function -> pid (entry hooks register)
local __ENT = { n = 0 }          -- ring of last 64 entered pids
local __PLAST = {}               -- pid -> last entry stmt index
local __SKIPP = {}               -- pid -> true: neutralized closures return immediately
local __PF = {}                  -- closure value -> pid (maker hooks register)
local __PA = { n = 0 }           -- proto table -> capture record
local __PK = {}                  -- pid -> closure value
local __SPIN = { n = 0, step = CFG.spin or 24, f = nil, lastStmt = 0, s = 0, e = 0, stall = 0 }
local __P2SNAP = { n = 0 }       -- pristine numeric-array snapshots
-- C-closure indistinguishability registry: the env's spin-guard wrappers and
-- stub library functions are Lua closures, which breaks anti-tamper
-- closure-integrity checks (iscclosure must be true / setfenv must fail /
-- debug.info must report "[C]" for library functions). Every stub registers
-- here; the closure-type stubs and the debug surface treat registry members
-- exactly like C builtins. Module-scope so instance method caches can
-- register their methods at creation time.
local C_LIKE = setmetatable({}, { __mode = "k" })

-- trap skipping: CFG.skip_pids arrives as the string "1,2,3" (harness table
-- literal); pids here are neutralized before the payload starts so an
-- attributed anti-tamper trap closure returns immediately on re-entry.
if type(CFG.skip_pids) == "string" and CFG.skip_pids ~= "" then
        for _, part in string.split(CFG.skip_pids, ",") do
                local pid = tonumber(part)
                if pid then __SKIPP[pid] = true end
        end
end

local STRINGS, SEEN_GLOBALS, REMOTES, URLS = {}, {}, {}, {}
local NEXTGLOBAL = 0
local SPINCNT = 0

-- spin watchdog: called from patched dispatch heads; enforces wall-clock budget,
-- flushes heartbeats, aborts on progress stalls. Heartbeats carry the last
-- active dispatch site (__SPIN.s) and last entered closure site (__SPIN.e) so
-- a run that vanishes into an unpatchable loop shape (tail-call ping-pong,
-- self-referential __index) still reports where darkness began.
local function spinWatch()
        timecheck()
        SPINCNT = SPINCNT + 1
        -- early proto dumps: the VM's fast phase (state setup + first dispatches)
        -- is where the decoded VM state lives; a payload that later traps never
        -- returns from run(), so the end-of-run dump would never happen. Fire at
        -- milestones, guarded on __PA actually holding captured VM closures (early
        -- spin calls can come from decode loops before the payload VM starts).
        -- One-shot >= thresholds: with the instrumentation patch budget, the early
        -- spins may land during decode while __PA is still empty -- a strict ==
        -- milestone would burn itself and never fire again once the VM starts.
        -- NO forceDecode here: the payload's lazy decoders have stateful side
        -- effects (buffer stream positions, one-shot tables); running them
        -- mid-run corrupts the payload and crashes it later (measured: v15.2 died
        -- with buffer.readu8(nil)). The oracle runs in the pipeline's dedicated
        -- ARMED rerun (force_req), and at stall time (the payload is stuck then).
        if not __SPIN.dumped1 and SPINCNT >= 120 and __PA.n > 0 and CFG.devirt ~= false then
                __SPIN.dumped1 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        if not __SPIN.dumped2 and SPINCNT >= 300 and __PA.n > 0 and CFG.devirt ~= false then
                __SPIN.dumped2 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        if not __SPIN.dumped3 and SPINCNT >= 900 and __PA.n > 0 and CFG.devirt ~= false then
                __SPIN.dumped3 = true
                local okd, dump = pcall(dumpAll)
                if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n") end
        end
        -- wall-clock attribution: time since the previous spin call is charged to
        -- the site that was active then (patched sites AND whatever ran between
        -- them, so unpatchable dark loops surface as a huge delta on their caller)
        local now = os.clock()
        local dt = now - (__SPIN.lastClock or now)
        if dt > 0 then
                __SPIN.siteTime = __SPIN.siteTime or {}
                __SPIN.siteTime[__SPIN.s] = (__SPIN.siteTime[__SPIN.s] or 0) + dt
                __SPIN.entryTime = __SPIN.entryTime or {}
                __SPIN.entryTime[__SPIN.e] = (__SPIN.entryTime[__SPIN.e] or 0) + dt
        end
        __SPIN.lastClock = now
        if SPINCNT % 50 == 0 then
                -- top-3 sites by accumulated time for this heartbeat
                local tops, ts = {}, __SPIN.siteTime or {}
                for s, t in ts do tops[#tops + 1] = { s, t } end
                table.sort(tops, function(a, b) return a[2] > b[2] end)
                local parts = {}
                for i = 1, math.min(3, #tops) do
                        parts[i] = tostring(tops[i][1]) .. "=" .. string.format("%.3f", tops[i][2])
                end
                rawPrint("\0" .. MARK .. "-HB s=" .. tostring(__SPIN.s) .. " e=" .. tostring(__SPIN.e)
                        .. " n=" .. tostring(__SPIN.n) .. " stmts=" .. tostring(STMTS) .. " pidn=" .. tostring(__PID.n)
                        .. " top=" .. table.concat(parts, ",") .. "\n")
        end
        if STMTS == __SPIN.lastStmt then
                __SPIN.stall = (__SPIN.stall or 0) + 1
                if __SPIN.stall >= (CFG.spin_stall or 200000) then
                        rawPrint("\0" .. MARK .. "-STALL s=" .. tostring(__SPIN.s) .. " e=" .. tostring(__SPIN.e)
                                .. " n=" .. tostring(__SPIN.n) .. " stmts=" .. tostring(STMTS) .. "\n")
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
                        if __SPIN.stallFatal then
                                -- the payload already swallowed one stall error with pcall (anti-
                                -- tamper retry). There is no uncatchable error in Luau, so never
                                -- return: the STALL line above is flushed, the runner's timeout
                                -- ends the process, and the report sees the attribution.
                                while true do os.clock() end
                        end
                        __SPIN.stallFatal = true
                        error("SPIN_STALL", 0)
                end
        else
                __SPIN.stall = 0
                __SPIN.lastStmt = STMTS
        end
end
__SPIN.f = spinWatch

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
        if type(proto) ~= "table" or __PA[proto] then return end
        __PA.n = __PA.n + 1
        local rec = { __seq = seq or __PA.n, __maker = maker or "?" }
        __PA[proto] = rec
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
                if n > 0 then __P2SNAP[t] = { arr = arr } end
        end
        local function walk(t, depth)
                if depth > 5 then return end
                snap(t)
                for k, v in t do
                        if type(v) == "table" and not seen[v] then
                                seen[v] = true
                                walk(v, depth + 1)
                        elseif type(v) == "buffer" then
                                if not __P2SNAP[v] then __P2SNAP[v] = { buf = buffer.tostring(v) } end
                        end
                end
        end
        walk(proto, 0)
end

function unscrambleProtos()
        local restored = 0
        for t, snap in __P2SNAP do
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
                local pid = __PID[v] or __PF[v]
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
        __SPIN.lastStmt = STMTS
        -- periodic flush: keeps the trace visible if the process is killed mid-run
        -- (also drives rawPrint's stdout flush every 2 KB of buffered body)
        if #out > 16384 then
                print(table.concat(out))
                out = {}
        end
        local chain = {}
        local cnt = 0
        for i = 0, 63 do
                local idx = (__ENT.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = __ENT[idx]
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

local robloxAPI = nil
if type(__ROBLOX) == "table" then
        robloxAPI = __ROBLOX.API or __ROBLOX
end
local DATATYPES = type(__ROBLOX) == "table" and __ROBLOX.datatypes or nil
local ENV -- the chunk environment (assigned in makeEnv; instance method builders read it)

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
        elseif class == "Path2D" then
                -- Path2D surface: control points are Path2DControlPoint values
                -- (Position/LeftControl/RightControl UDim2s); the curve is the
                -- cubic-Bezier chain through consecutive points. Geometry runs
                -- in absolute pixels (scale * parent size + offset, parent
                -- default 280x144 like the fingerprint's measure frame).
                local function cpFields(cp)
                        local f = DATATYPES and DATATYPES.typeOf and DATATYPES.typeOf(cp) == "Path2DControlPoint" and cp or nil
                        return f
                end
                local function cpGet(cp, k)
                        -- Position/LeftControl/RightControl as UDim2 models
                        local ok, v = pcall(function() return cp[k] end)
                        if ok then return v end
                        return nil
                end
                local function udim2Pixels(u, pw, ph)
                        -- UDim2 -> pixel pair; numeric pairs pass through
                        if type(u) == "table" or type(u) == "userdata" then
                                local xs = (tonumber(u.X.Scale) or 0) * pw + (tonumber(u.X.Offset) or 0)
                                local ys = (tonumber(u.Y.Scale) or 0) * ph + (tonumber(u.Y.Offset) or 0)
                                return xs, ys
                        end
                        return tonumber(u) or 0, tonumber(u) or 0
                end
                local function pts(self)
                        local st = INFO[self]
                        local list = st and st.props and st.props.ControlPoints or {}
                        return list
                end
                local function bez(p0, p1, p2, p3, t)
                        local u = 1 - t
                        return u * u * u * p0 + 3 * u * u * t * p1 + 3 * u * t * t * p2 + t * t * t * p3
                end
                local function segments(self, pw, ph)
                        local list = pts(self)
                        local segs = {}
                        for i = 1, math.max(0, #list - 1) do
                                local a, b = list[i], list[i + 1]
                                local ax, ay = udim2Pixels(cpGet(a, "Position"), pw, ph)
                                local bx, by = udim2Pixels(cpGet(b, "Position"), pw, ph)
                                local c1x, c1y = udim2Pixels(cpGet(a, "RightControl"), pw, ph)
                                local c2x, c2y = udim2Pixels(cpGet(b, "LeftControl"), pw, ph)
                                segs[#segs + 1] = { ax, ay, c1x, c1y, c2x, c2y, bx, by }
                        end
                        return segs
                end
                local PARENT_W, PARENT_H = 280, 144
                m.SetControlPoints = function(self, list)
                        local st = INFO[self]
                        if st and st.props then st.props.ControlPoints = list end
                        return nil
                end
                m.GetControlPoints = function(self)
                        local r = {}
                        for i, cp in pts(self) do r[i] = cp end
                        return r
                end
                m.GetControlPoint = function(self, i)
                        return pts(self)[tonumber(i) or 0]
                end
                m.GetMaxControlPoints = function(self) return 200 end
                m.UpdateControlPoint = function(self, i, cp)
                        local list = pts(self)
                        list[tonumber(i) or 0] = cp
                        return nil
                end
                m.InsertControlPoint = function(self, i, cp)
                        table.insert(pts(self), tonumber(i) or (#pts(self) + 1), cp)
                        return nil
                end
                m.RemoveControlPoint = function(self, i)
                        table.remove(pts(self), tonumber(i) or 0)
                        return nil
                end
                m.GetLength = function(self)
                        local total = 0
                        for _, s in segments(self, PARENT_W, PARENT_H) do
                                local prevx, prevy = s[1], s[2]
                                for k = 1, 100 do
                                        local t = k / 100
                                        local x = bez(s[1], s[3], s[5], s[7], t)
                                        local y = bez(s[2], s[4], s[6], s[8], t)
                                        total += math.sqrt((x - prevx) ^ 2 + (y - prevy) ^ 2)
                                        prevx, prevy = x, y
                                end
                        end
                        return total
                end
                m.GetBoundingRect = function(self)
                        local lox, loy, hix, hiy = math.huge, math.huge, -math.huge, -math.huge
                        for _, s in segments(self, PARENT_W, PARENT_H) do
                                for k = 0, 100 do
                                        local t = k / 100
                                        local x = bez(s[1], s[3], s[5], s[7], t)
                                        local y = bez(s[2], s[4], s[6], s[8], t)
                                        lox, hix = math.min(lox, x), math.max(hix, x)
                                        loy, hiy = math.min(loy, y), math.max(hiy, y)
                                end
                        end
                        return ENV.Rect.new(lox, loy, hix, hiy)
                end
                m.GetPositionOnCurve = function(self, alpha)
                        local a = math.clamp(tonumber(alpha) or 0, 0, 1)
                        local segs = segments(self, PARENT_W, PARENT_H)
                        if #segs == 0 then return ENV.UDim2.new(0, 0, 0, 0) end
                        local pos = a * #segs
                        local si = math.min(#segs, math.floor(pos) + 1)
                        local t = pos - math.floor(pos)
                        local s = segs[si]
                        local x = bez(s[1], s[3], s[5], s[7], t)
                        local y = bez(s[2], s[4], s[6], s[8], t)
                        return ENV.UDim2.new(0, x, 0, y)
                end
                m.GetPositionOnCurveArcLength = function(self, dist)
                        -- parameterize by arc length (uniform sampling walk)
                        local d = tonumber(dist) or 0
                        local segs = segments(self, PARENT_W, PARENT_H)
                        local acc = 0
                        for _, s in segs do
                                local px, py = s[1], s[2]
                                for k = 1, 100 do
                                        local t = k / 100
                                        local x = bez(s[1], s[3], s[5], s[7], t)
                                        local y = bez(s[2], s[4], s[6], s[8], t)
                                        local step = math.sqrt((x - px) ^ 2 + (y - py) ^ 2)
                                        if acc + step >= d then
                                                local f = step > 0 and (d - acc) / step or 0
                                                return ENV.UDim2.new(0, px + (x - px) * f, 0, py + (y - py) * f)
                                        end
                                        acc += step
                                        px, py = x, y
                                end
                        end
                        local last = segs[#segs]
                        if last then return ENV.UDim2.new(0, last[7], 0, last[8]) end
                        return ENV.UDim2.new(0, 0, 0, 0)
                end
                m.GetTangentOnCurve = function(self, alpha)
                        local a = math.clamp(tonumber(alpha) or 0, 0, 1)
                        local segs = segments(self, PARENT_W, PARENT_H)
                        if #segs == 0 then return ENV.UDim2.new(0, 1, 0, 0) end
                        local pos = a * #segs
                        local si = math.min(#segs, math.floor(pos) + 1)
                        local t = math.max(pos - math.floor(pos), 0.0001)
                        local s = segs[si]
                        local dx = bez(s[1], s[3], s[5], s[7], t) - bez(s[1], s[3], s[5], s[7], t - 0.0001)
                        local dy = bez(s[2], s[4], s[6], s[8], t) - bez(s[2], s[4], s[6], s[8], t - 0.0001)
                        local m2 = math.sqrt(dx * dx + dy * dy)
                        if m2 > 0 then dx, dy = dx / m2, dy / m2 end
                        return ENV.UDim2.new(0, dx, 0, dy)
                end
                m.GetTangentOnCurveArcLength = function(self, dist)
                        local p = self:GetPositionOnCurveArcLength(dist)
                        local a = math.clamp((tonumber(dist) or 0) / math.max(self:GetLength(), 1e-9), 0, 1)
                        return self:GetTangentOnCurve(a)
                end
                m.Lerp = function(self, a, b, alpha)
                        -- Roblox Path2D:Lerp(controlPointA, controlPointB, alpha) -> Path2DControlPoint
                        local ok, res = pcall(function()
                                local function mix(u, v, t)
                                        local sx = (tonumber(u.X.Scale) or 0) + ((tonumber(v.X.Scale) or 0) - (tonumber(u.X.Scale) or 0)) * t
                                        local ox = math.floor((tonumber(u.X.Offset) or 0) + ((tonumber(v.X.Offset) or 0) - (tonumber(u.X.Offset) or 0)) * t)
                                        local sy = (tonumber(u.Y.Scale) or 0) + ((tonumber(v.Y.Scale) or 0) - (tonumber(u.Y.Scale) or 0)) * t
                                        local oy = math.floor((tonumber(u.Y.Offset) or 0) + ((tonumber(v.Y.Offset) or 0) - (tonumber(u.Y.Offset) or 0)) * t)
                                        return ENV.UDim2.new(sx, ox, sy, oy)
                                end
                                local t = tonumber(alpha) or 0
                                local pos = mix(cpGet(a, "Position"), cpGet(b, "Position"), t)
                                local lc = mix(cpGet(a, "LeftControl"), cpGet(b, "LeftControl"), t)
                                local rc = mix(cpGet(a, "RightControl"), cpGet(b, "RightControl"), t)
                                return ENV.Path2DControlPoint.new(pos, lc, rc)
                        end)
                        if ok then return res end
                        error("bad arguments to Lerp: " .. tostring(res), 2)
                end
                -- P2D replay/record wrapper (gated; dormant without cfg.p2d
                -- records / cfg.p2d_record). Wraps every Path2D method:
                -- replay hits return the recorded engine answers byte-exactly;
                -- record mode emits \0MARK-P2D lines for later replay. Misses
                -- fall through to the local approximate model unchanged.
                if P2D_RECORDS or P2D_RECORD_MODE then
                        if not P2D_IDX then
                                P2D_IDX = {}
                                for _, rec in ipairs(P2D_RECORDS or {}) do
                                        if type(rec) == "table" and type(rec[1]) == "string"
                                                and type(rec[2]) == "string" and type(rec[3]) == "table" then
                                                -- rec[2] IS the full lookup key (name|argkey|...),
                                                -- built the same way at record time.
                                                P2D_IDX[rec[2]] = rec
                                        end
                                end
                        end
                        local function p2dEncUdim(u)
                                local X = p2dMem(u, "X")
                                local Y = p2dMem(u, "Y")
                                if X == nil or Y == nil then return nil end
                                local sx = p2dMem(X, "Scale")
                                local ox = p2dMem(X, "Offset")
                                local sy = p2dMem(Y, "Scale")
                                local oy = p2dMem(Y, "Offset")
                                if sx == nil or ox == nil or sy == nil or oy == nil then return nil end
                                return { tonumber(sx) or 0, math.floor(tonumber(ox) or 0),
                                        tonumber(sy) or 0, math.floor(tonumber(oy) or 0) }
                        end
                        local function p2dEncPair(x)
                                local ok, pr = pcall(function()
                                        local t = type(x)
                                        if t == "number" then return { "n", x } end
                                        if t == "string" then
                                                local h = {}
                                                for i = 1, #x do h[i] = string.format("%02x", string.byte(x, i)) end
                                                return { "x", table.concat(h) }
                                        end
                                        if t == "boolean" then return { "b", x and 1 or 0 } end
                                        if t == "nil" then return { "nil", 0 } end
                                        local pos = p2dMem(x, "Position")
                                        if pos ~= nil then
                                                local g = {}
                                                for _, k in ipairs({ "Position", "LeftControl", "RightControl" }) do
                                                        local u = p2dMem(x, k)
                                                        local ud = (u ~= nil) and p2dEncUdim(u) or nil
                                                        g[#g + 1] = ud and { "UD", ud } or { "nil", 0 }
                                                end
                                                return { "CP", g }
                                        end
                                        local X = p2dMem(x, "X")
                                        if X ~= nil and p2dMem(X, "Scale") ~= nil then
                                                local ud = p2dEncUdim(x)
                                                if ud then return { "UD", ud } end
                                        end
                                        local mn = p2dMem(x, "Min")
                                        if mn ~= nil and p2dMem(mn, "X") ~= nil then
                                                local mx = p2dMem(x, "Max")
                                                if mx ~= nil then
                                                        return { "RD", { tonumber(p2dMem(mn, "X")) or 0, tonumber(p2dMem(mn, "Y")) or 0,
                                                                tonumber(p2dMem(mx, "X")) or 0, tonumber(p2dMem(mx, "Y")) or 0 } }
                                                end
                                        end
                                        local n = p2dLen(x)
                                        if n ~= nil and n >= 1 and n <= 256 then
                                                local g = {}
                                                for i = 1, n do
                                                        local p = p2dEncPair(x[i])
                                                        if p[1] == "?" then return nil end
                                                        g[i] = p
                                                end
                                                return { "arr", g }
                                        end
                                        return nil
                                end)
                                if ok and pr then return pr end
                                return { "?", 0 }
                        end
                        local function p2dJSON(v)
                                local t = type(v)
                                if t == "number" then return string.format("%.17g", v) end
                                if t == "string" then return '"' .. escJSON(v) .. '"' end
                                if t == "boolean" then return v and "true" or "false" end
                                if t == "table" then
                                        local parts = {}
                                        for i = 1, #v do parts[i] = p2dJSON(v[i]) end
                                        return "[" .. table.concat(parts, ",") .. "]"
                                end
                                return "null"
                        end
                        local function p2dReify(pair)
                                local t, v = pair[1], pair[2]
                                if t == "n" then return tonumber(v) end
                                if t == "x" then
                                        local b = {}
                                        for i = 1, #v - 1, 2 do b[#b + 1] = string.char(tonumber(v:sub(i, i + 1), 16) or 0) end
                                        return table.concat(b)
                                end
                                if t == "b" then return v ~= 0 end
                                if t == "UD" then return ENV.UDim2.new(v[1], v[2], v[3], v[4]) end
                                if t == "RD" then return ENV.Rect.new(v[1], v[2], v[3], v[4]) end
                                if t == "CP" then
                                        local g = {}
                                        for i = 1, 3 do
                                                local p = v[i]
                                                g[i] = (type(p) == "table" and p[1] == "UD")
                                                        and ENV.UDim2.new(p[2][1], p[2][2], p[2][3], p[2][4]) or nil
                                        end
                                        return ENV.Path2DControlPoint.new(g[1], g[2], g[3])
                                end
                                if t == "arr" then
                                        local o = {}
                                        for i = 1, #v do o[i] = p2dReify(v[i]) end
                                        return o
                                end
                                return nil
                        end
                        local names = {}
                        for name, fn in pairs(m) do
                                if type(fn) == "function" then names[#names + 1] = name end
                        end
                        table.sort(names)
                        for _, name in ipairs(names) do
                                local fn = m[name]
                                m[name] = function(self, ...)
                                        local pk = table.pack(...)
                                        local key = name
                                        for i = 1, pk.n do key = key .. "|" .. p2dArgKey(pk[i]) end
                                        local rec = P2D_IDX[key]
                                        if rec then
                                                local outs = {}
                                                for i = 1, #rec[3] do outs[i] = p2dReify(rec[3][i]) end
                                                return table.unpack(outs, 1, #outs)
                                        end
                                        local res = table.pack(fn(self, table.unpack(pk, 1, pk.n)))
                                        if P2D_RECORD_MODE then
                                                local r = {}
                                                for i = 1, res.n do r[i] = p2dEncPair(res[i]) end
                                                rawPrint("\0" .. MARK .. "-P2D " .. p2dJSON({ name, key, r }))
                                        end
                                        return table.unpack(res, 1, res.n)
                                end
                        end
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
                        for mk3, mv3 in pairs(m) do
                                if type(mv3) == "function" and C_LIKE[mv3] == nil then C_LIKE[mv3] = mk3 end
                        end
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

ENV = {}

-- milestone dumps: runtime-created closures (the decoded chunk program) carry
-- no spin hooks, so once the payload's runner takes over the watchdog goes
-- silent and the end-of-run dump never fires. The runner still calls env
-- entry points (stdlib caps, executor stubs); counting those calls and dumping
-- at milestones captures the runner's protos while they are live.
local __BUFOPS = nil
local __BUFTOT = 0
local __DUMPFIRED = {}
local function milestoneDump(tag, n)
        if n == 200 or n == 600 or n == 1800 or n == 5400 or n == 16200 then
                local key = tag .. n
                if not __DUMPFIRED[key] then
                        __DUMPFIRED[key] = true
                        local okd, dump = pcall(dumpAll)
                        if okd then rawPrint("\0" .. MARK .. "-PROTOS " .. dump .. "\n")
                        else
                                local msg = tostring(dump)
                                rawPrint("\0" .. MARK .. "-FAIL dump: " .. escJSON(msg:sub(1, 400)) .. "\n")
                        end
                end
        end
end

local function makeEnv()
        local std = __RAW.stdlib
        for k, v in std do
                ENV[k] = v
        end
        ENV._G = ENV
        ENV._VERSION = "Luau"

        -- clock scaling (CFG.clock_scale): the payload's timecheck() errors when
        -- os.clock() exceeds the budget, and the payload pcall-RETRIES the whole
        -- decode -- so any budget below the decode time loops forever. Scaling
        -- the payload-visible clock lets long decodes finish inside the budget.
        -- The harness's own timecheck reads the shield env's os directly and is
        -- NOT affected.
        if CFG.clock_scale then
                local realClock = (std.os and std.os.clock) or os.clock
                local scale = tonumber(CFG.clock_scale) or 0.1
                local slowOs = {}
                for k, v in pairs(std.os or {}) do slowOs[k] = v end
                slowOs.clock = function()
                        local okc, c = pcall(realClock)
                        if okc then return c * scale end
                        return 0
                end
                C_LIKE[slowOs.clock] = "clock"
                ENV.os = slowOs
        end

        -- executor-standard getgenv FIRST (it doubles as the harness-state
        -- channel): the chunk env itself must stay free of tool-specific
        -- names -- Luraph's environment scan walks getfenv() tables and
        -- crashes into a junk loop when it sees deobfuscation-harness global
        -- names (fnv1a(__PA)/fnv1a(__SPIN)/fnv1a(__PID)/... are in its
        -- blacklist hash table -- verified against the reconstructed
        -- anti-tamper). getgenv() is a function VALUE in the env, so the scan
        -- never walks the table it returns.
        local __GENV = {}
        ENV.getgenv = function() return __GENV end
        -- all instrumented-hook state reachable ONLY through getgenv():
        __GENV.ZPID, __GENV.ZENT, __GENV.ZPLAST, __GENV.ZSKIPP = __PID, __ENT, __PLAST, __SKIPP
        __GENV.ZPA, __GENV.ZSPIN = __PA, __SPIN

        -- C-closure indistinguishability registry lives at module scope (see
        -- top of file) so instance method caches register methods too.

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
                C_LIKE[stringLib.rep] = "rep"
                -- gsub with a Lua callback loops inside C and can run millions of
                -- iterations on a corrupted subject; cap subject size and count
                stringLib.gsub = function(s, pat, repl, n)
                        if type(s) == "string" and #s > 4194304 then error("LPHDEOB_CAP string.gsub len=" .. tostring(#s), 2) end
                        local cnt = tonumber(n) or 2000000
                        if cnt > 2000000 then cnt = 2000000 end
                        return std.string.gsub(s, pat, repl, cnt)
                end
                C_LIKE[stringLib.gsub] = "gsub"
                ENV.string = stringLib

                local tableLib = {}
                for k, v in std.table do tableLib[k] = v end
                tableLib.move = function(a1, f, e, t, a2)
                        if (tonumber(e) or 0) - (tonumber(f) or 0) > 4194304 then error("LPHDEOB_CAP table.move", 2) end
                        return std.table.move(a1, f, e, t, a2)
                end
                C_LIKE[tableLib.move] = "move"
                tableLib.create = function(n, v)
                        __TCDN = (__TCDN or 0) + 1
                        milestoneDump("tc", __TCDN)
                        n = tonumber(n) or 0
                        -- garbage size from a failed lazy decryption can be
                        -- negative/NaN; emulate an empty table for those
                        if n ~= n or n < 0 then n = 0 end
                        if n > 4194304 then error("LPHDEOB_CAP table.create n=" .. tostring(n), 2) end
                        return std.table.create(n, v)
                end
                C_LIKE[tableLib.create] = "create"
                tableLib.insert = function(a, ...)
                        local pos, v = ...
                        local n = select("#", ...)
                        if n >= 2 and (tonumber(pos) or 0) > 4194304 then error("LPHDEOB_CAP table.insert pos=" .. tostring(pos), 2) end
                        return std.table.insert(a, ...)
                end
                C_LIKE[tableLib.insert] = "insert"
                ENV.table = tableLib

                if std.buffer then
                        local bufferLib = {}
                        for k, v in std.buffer do bufferLib[k] = v end
                        -- buffer.fill/readstring/write with a corrupted operand spin
                        -- inside ONE C call: no Lua activity, no watchdog, no output
                        -- (the dark C loop). Cap the sizes; the error names the call.
                        bufferLib.fill = function(b, off, cnt, val)
                                cnt = tonumber(cnt) or 0
                                if cnt > 33554432 then error("LPHDEOB_CAP buffer.fill cnt=" .. tostring(cnt), 2) end
                                return std.buffer.fill(b, off, cnt, val)
                        end
                        C_LIKE[bufferLib.fill] = "fill"
                        bufferLib.readstring = function(b, off, cnt)
                                cnt = tonumber(cnt) or 0
                                if cnt > 33554432 then error("LPHDEOB_CAP buffer.readstring cnt=" .. tostring(cnt), 2) end
                                return std.buffer.readstring(b, off, cnt)
                        end
                        C_LIKE[bufferLib.readstring] = "readstring"
                        bufferLib.writestring = function(b, off, s)
                                if type(s) == "string" and #s > 33554432 then error("LPHDEOB_CAP buffer.writestring len=" .. tostring(#s), 2) end
                                return std.buffer.writestring(b, off, s)
                        end
                        C_LIKE[bufferLib.writestring] = "writestring"
                        bufferLib.create = function(n)
                                __BCDN = (__BCDN or 0) + 1
                                milestoneDump("bc", __BCDN)
                                n = tonumber(n) or 0
                                -- garbage size from a failed lazy decryption can be
                                -- negative/NaN as well as huge; emulate an empty
                                -- buffer for those so the VM keeps running (the
                                -- huge case still reports the cap)
                                if n ~= n or n < 0 then n = 0 end
                                if n > 33554432 then error("LPHDEOB_CAP buffer.create n=" .. tostring(n), 2) end
                                return std.buffer.create(n)
                        end
                        C_LIKE[bufferLib.create] = "create"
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

        -- Enum system as userdata lookalike: Roblox Enum (container) / enum
        -- type / EnumItem are userdata with locked metatables and
        -- typeof = Enums / Enum / EnumItem. The environment fingerprint
        -- probes ALL of this (type(Enum) == "userdata", typeof(Enum) ==
        -- "Enums", getmetatable(Enum) == "The metatable is locked",
        -- item.EnumType identity via FromName/FromValue, IsA, ...).
        local ENUM_TYPEOF = setmetatable({}, { __mode = "k" })
        do
                local LOCK = "The metatable is locked"
                local function registerCLike(f, name)
                        if f and C_LIKE[f] == nil then C_LIKE[f] = name end
                end
                local function enumType(name, items)
                        local byName, byValue = {}, {}
                        local u2 -- the enum type proxy (referenced by item.EnumType)
                        for item, value in pairs(items) do
                                if type(item) == "string" and item ~= "GetEnumItems" then
                                        local u = newproxy(true)
                                        local m = getmetatable(u)
                                        m.__metatable = LOCK
                                        m.__index = function(t, k)
                                                if k == "Name" then return item end
                                                if k == "Value" then return value end
                                                if k == "EnumType" then return u2 end
                                                if k == "IsA" then
                                                        local isa = function(_, enumTypeName)
                                                                if enumTypeName == nil then error("Argument 1 to 'IsA' is required", 2) end
                                                                return name == tostring(enumTypeName)
                                                        end
                                                        registerCLike(isa, "IsA")
                                                        return isa
                                                end
                                                error(tostring(k) .. " is not a valid member of EnumItem " .. name .. "." .. item, 2)
                                        end
                                        m.__tostring = function() return "Enum." .. name .. "." .. item end
                                        byName[item], byValue[value] = u, u
                                        ENUM_TYPEOF[u] = "EnumItem"
                                end
                        end
                        u2 = newproxy(true)
                        local m = getmetatable(u2)
                        m.__metatable = LOCK
                        m.__index = function(t, k)
                                if k == "Name" then return name end
                                if byName[k] then return byName[k] end
                                if k == "GetEnumItems" then
                                        -- method-shaped: callers use both . and : syntax
                                        local f = function(_)
                                                local r = {}
                                                for item in pairs(byName) do r[#r + 1] = byName[item] end
                                                return r
                                        end
                                        registerCLike(f, "GetEnumItems")
                                        return f
                                end
                                if k == "FromName" then
                                        local f = function(_, n)
                                                local item = byName[tostring(n)]
                                                if item == nil then error(tostring(n) .. " is not a valid EnumItemName of " .. name, 2) end
                                                return item
                                        end
                                        registerCLike(f, "FromName")
                                        return f
                                end
                                if k == "FromValue" then
                                        local f = function(_, v)
                                                local item = byValue[tonumber(v)]
                                                if item == nil then error(tostring(v) .. " is not a valid EnumItemValue of " .. name, 2) end
                                                return item
                                        end
                                        registerCLike(f, "FromValue")
                                        return f
                                end
                                error(tostring(k) .. " is not a valid member of Enum." .. name, 2)
                        end
                        m.__tostring = function() return "Enum." .. name end
                        ENUM_TYPEOF[u2] = "Enum"
                        return u2
                end
                local enumContainer = newproxy(true)
                do
                        local m = getmetatable(enumContainer)
                        m.__metatable = LOCK
                        local types = {}
                        -- executor-independent fallbacks for enums missing from the dump
                        local fallback = {
                                Font = { Legacy = 0, Arial = 1, ArialBold = 2, SourceSans = 3, SourceSansBold = 4, SourceSansSemibold = 5, SourceSansLight = 6, SourceSansItalic = 7, Gotham = 14, GothamMedium = 15, GothamBold = 16, GothamBlack = 17 },
                                EasingStyle = { Linear = 0, Sine = 1, Back = 2, Quad = 3, Quart = 4, Quint = 5, Bounce = 6, Elastic = 7, Exponential = 8, Circular = 9, Constant = 10 },
                                EasingDirection = { In = 0, Out = 1, InOut = 2 },
                                UserInputType = { Keyboard = 1, MouseButton1 = 0, MouseButton2 = 1, MouseWheel = 2, MouseMovement = 3, Touch = 7, Gamepad1 = 12 },
                                KeyCode = { W = 119, A = 97, S = 115, D = 100, Space = 32, Escape = 27, E = 101, Q = 113, F = 102, G = 103, H = 104, R = 114, T = 116, X = 120, Z = 122, LeftShift = 304, LeftControl = 306, Return = 13, Tab = 9, Backspace = 8 },
                                Material = { Plastic = 256, Wood = 512, Slate = 800, Concrete = 816, Metal = 1088, Neon = 288, Glass = 1568, Grass = 1280, Ice = 1536, Marble = 784, Granite = 832, Brick = 848 },
                                HumanoidStateType = { Jumping = 3, Freefall = 5, Landed = 6, Running = 8, Dead = 16, Physics = 9, GettingUp = 1, Seated = 7, Climbing = 2 },
                                FillDirection = { Horizontal = 0, Vertical = 1 },
                                ScrollingDirection = { X = 1, Y = 2, XY = 3 },
                                PlaybackState = { Begin = 0, Delayed = 1, Playing = 2, Paused = 3, Completed = 4, Cancelled = 5 },
                                TweenStatus = { Canceled = 0, Completed = 1 },
                                RenderPriority = { First = 0, Input = 100, Character = 200, Last = 2000, Camera = 300 },
                                Bytecode = { Unknown = 0, None = 1 },
                                TriStateBool = { Unknown = 0, False = 1, True = 2 },
                        }
                        m.__index = function(t, k)
                                if types[k] then return types[k] end
                                local items = apiEnums[k] or fallback[k]
                                if items then
                                        types[k] = enumType(k, items)
                                        return types[k]
                                end
                                error(tostring(k) .. " is not a valid EnumItem", 2)
                        end
                        m.__tostring = function() return "Enum" end
                end
                ENUM_TYPEOF[enumContainer] = "Enums"
                ENV.Enum = enumContainer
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

        -- math must be a REAL table (anti-tamper hashCheck walks pairs(math);
        -- a __index proxy exposes zero members and fails instantly). Keep the
        -- deterministic random, everything else straight from the CLI lib.
        do
                local mathLib = {}
                for k, v in pairs(__RAW.stdlib.math) do mathLib[k] = v end
                mathLib.random = detRand
                mathLib.randomseed = function() end
                ENV.math = mathLib
        end

        -- task: coroutine-true stubs (anti-tamper suspends on task.wait and
        -- probes statuses; also the fingerprint traps rely on defer/delay NOT
        -- firing during the payload run). Library members register as C-like
        -- (checkFunction probes them).
        ENV.task = setmetatable({
                spawn = function(fn, ...)
                        if type(fn) ~= "function" then error("Expected function, got " .. (fn == nil and "no value" or typeof(fn)), 2) end
                        local co = coroutine.create(fn)
                        local ok, err = coroutine.resume(co, ...)
                        if not ok then emitStmt("-- task.spawn error: " .. describe(err)) end
                        return co
                end,
                defer = function(fn, ...)
                        if type(fn) ~= "function" then error("Expected function, got " .. (fn == nil and "no value" or typeof(fn)), 2) end
                        DEFERQ[#DEFERQ + 1] = { fn = fn, args = { ... } }
                end,
                delay = function(t, fn, ...)
                        if type(fn) ~= "function" then error("Expected function, got " .. (fn == nil and "no value" or typeof(fn)), 2) end
                        DELAYQ[#DELAYQ + 1] = { t = tonumber(t) or 0, fn = fn, args = { ... } }
                end,
                wait = function(t)
                        YIELDS = YIELDS + 1
                        CLOCK = CLOCK + (tonumber(t) or 0.03)
                        -- real task.wait suspends the calling thread; only yield
                        -- when resumable so a bare (non-coroutine) call still works
                        if coroutine.isyieldable() then
                                return coroutine.yield(CLOCK)
                        end
                        return CLOCK
                end,
                cancel = function(co)
                        -- real Roblox errors when called without a thread
                        if type(co) ~= "thread" then error("Expected thread, got " .. (co == nil and "no value" or typeof(co)), 2) end
                        return task and nil or nil
                end,
                synchronize = function() end,
                desynchronize = function() end,
        }, { __index = function(t, k) error("task." .. tostring(k) .. " does not exist", 2) end })
        do
                for tk, tv in pairs(ENV.task) do
                        if type(tv) == "function" then C_LIKE[tv] = tk end
                end
        end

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

        -- (getgenv is defined at the top of makeEnv -- it doubles as the
        -- harness-state channel; do not re-create it here.)

        -- executor closure-type checks: the chunk frameworks probe islclosure /
        -- iscclosure and their _l/_c aliases. A naive type-check stub breaks
        -- C-closure integrity checks (builtins must report C); discriminate via
        -- debug.info(f, "s") which yields "[C]" for builtins and a path for Lua.
        -- C_LIKE members (our spin-guard wrappers) must report EXACTLY like the
        -- builtins they replace.
        do
                local __dinfo = std.debug and std.debug.info
                local function isC(f)
                        if type(f) ~= "function" then return false end
                        if C_LIKE[f] then return true end
                        local ok, s = pcall(__dinfo, f, "s")
                        return ok and s == "[C]"
                end
                ENV.islclosure = function(f)
                        if type(f) ~= "function" then return false end
                        if C_LIKE[f] then return false end
                        local ok, s = pcall(__dinfo, f, "s")
                        return ok and s ~= nil and s ~= "[C]"
                end
                ENV.iscclosure = isC
                ENV.is_l_closure = ENV.islclosure
                ENV.is_c_closure = ENV.iscclosure
                ENV.is_executor_closure = ENV.iscclosure
                -- executor setfenv: must behave like the executor's (setfenv on
                -- ANY C function fails with the exact message anti-tamper
                -- expects; on our C_LIKE wrappers the CLI's setfenv would
                -- SUCCEED because they are Lua closures -- reject those too).
                ENV.setfenv = function(fn, env)
                        if type(fn) ~= "function" then error("bad argument #1 to 'setfenv' (function expected)", 2) end
                        if C_LIKE[fn] then
                                error("'setfenv' cannot change environment of given object", 2)
                        end
                        local okr, err = pcall(std.setfenv, fn, env)
                        if not okr then error(err, 2) end
                        return fn
                end
        end
        -- Random class (Roblox): BIT-EXACT PCG32 XSH-RR 64/32, Luau VM scheme
        -- (PCG32_INC=105; pcg32_seed: state=0, step, +seed, step; verified
        -- against Random.new(123):NextNumber() oracle 0.5576342002772471,
        -- 0.56777438777716, 0.932357652636514). 64-bit state kept as (hi, lo)
        -- 32-bit halves; all arithmetic in exact 16-bit limbs.
        do
                local MH, ML = 0x5851F42D, 0x4C957F2D -- 6364136223846793005 hi/lo
                local band, rrotate, floor = bit32.band, bit32.rrotate, math.floor

                -- multiply (ah,al)*(bh,bl) mod 2^64 -> (hi, lo); exact via limbs
                local function mul64(ah, al, bh, bl)
                        local a0, a1 = al % 0x10000, floor(al / 0x10000)
                        local a2, a3 = ah % 0x10000, floor(ah / 0x10000)
                        local b0, b1 = bl % 0x10000, floor(bl / 0x10000)
                        local b2, b3 = bh % 0x10000, floor(bh / 0x10000)
                        local p0 = a0 * b0
                        local p1 = a0 * b1 + a1 * b0
                        local p2 = a0 * b2 + a1 * b1 + a2 * b0
                        local p3 = a0 * b3 + a1 * b2 + a2 * b1 + a3 * b0
                        local r0 = p0 % 0x10000
                        local c0 = floor(p0 / 0x10000)
                        local r1 = (p1 + c0) % 0x10000
                        local c1 = floor((p1 + c0) / 0x10000)
                        local r2 = (p2 + c1) % 0x10000
                        local c2 = floor((p2 + c1) / 0x10000)
                        local r3 = (p3 + c2) % 0x10000
                        return r3 * 0x10000 + r2, r1 * 0x10000 + r0
                end

                -- 64-bit xor via 16-bit quarters: x = a + b - 2*(a and b)
                local function xor32(x, y)
                        local x0, x1 = x % 0x10000, floor(x / 0x10000)
                        local y0, y1 = y % 0x10000, floor(y / 0x10000)
                        local z0 = x0 + y0 - 2 * band(x0, y0)
                        local z1 = x1 + y1 - 2 * band(x1, y1)
                        return z1 * 0x10000 + z0
                end

                -- state (hi, lo) >> n (n < 32) -> (hi', lo')
                local function shr32(hi, lo, n)
                        local p = 2 ^ (32 - n)
                        return floor(hi / 2 ^ n), (hi % 2 ^ n) * p + floor(lo / 2 ^ n)
                end

                local function step(s)
                        local hi, lo = s[1], s[2]
                        -- new = old * MUL + 105 (mod 2^64)
                        local nh, nl = mul64(hi, lo, MH, ML)
                        nl = nl + 105
                        if nl >= 0x100000000 then nl = nl - 0x100000000; nh = nh + 1 end
                        if nh >= 0x100000000 then nh = nh - 0x100000000 end
                        s[1], s[2] = nh, nl
                        -- output: xorshifted = ((old>>18) ^ old) >> 27; rot = old>>59
                        local th, tl = shr32(hi, lo, 18)
                        local uh, ul = xor32(th, hi), xor32(tl, lo)
                        local wh, wl = shr32(uh, ul, 27)
                        local rot = floor(hi / 2 ^ 27)
                        return rrotate(wl, rot)
                end

                ENV.Random = {
                        new = function(seed)
                                if seed ~= nil and type(seed) ~= "number" then
                                        error("bad argument #1 to 'new' (number expected, got " .. typeof(seed) .. ")", 2)
                                end
                                local sd = floor(tonumber(seed) or 0) % 0x100000000
                                local s = { 0, 0 }
                                step(s)
                                s[2] = s[2] + sd
                                if s[2] >= 0x100000000 then s[2] = s[2] - 0x100000000; s[1] = s[1] + 1 end
                                if s[1] >= 0x100000000 then s[1] = s[1] - 0x100000000 end
                                step(s)
                                local obj = {}
                                obj.NextNumber = function(self, a, b)
                                        if a == nil and b == nil then
                                                local rl = step(s)
                                                local rh = step(s)
                                                return rh / 0x100000000 + rl / 0x10000000000000000
                                        end
                                        if b == nil then a, b = 0, a end
                                        if b < a then a, b = b, a end
                                        local rl = step(s)
                                        local rh = step(s)
                                        return a + (rh / 0x100000000 + rl / 0x10000000000000000) * (b - a)
                                end
                                obj.NextInteger = function(self, a, b)
                                        a = tonumber(a) or 0
                                        b = tonumber(b) or 1
                                        if b < a then a, b = b, a end
                                        local range = floor(b) - floor(a)
                                        if range > 2147483647 then error("interval is too large", 2) end
                                        local d = step(s)
                                        -- x = (range+1) * d (64-bit exact), return a + hi32(x)
                                        local ph = mul64(0, range + 1, 0, d)
                                        return floor(a) + ph
                                end
                                obj.NextFloat = function(self, a, b)
                                        return obj.NextNumber(self, a, b)
                                end
                                obj.NextUnitVector = function(self)
                                        -- uniform over the unit sphere (cube rejection)
                                        while true do
                                                local x = obj.NextNumber(self, -1, 1)
                                                local y = obj.NextNumber(self, -1, 1)
                                                local z = obj.NextNumber(self, -1, 1)
                                                local m = x * x + y * y + z * z
                                                if m > 0 and m <= 1 then
                                                        local f = 1 / math.sqrt(m)
                                                        return ENV.Vector3.new(x * f, y * f, z * f)
                                                end
                                        end
                                end
                                obj.Shuffle = function(self, list)
                                        if type(list) ~= "table" then error("bad argument #1 to 'Shuffle' (table expected)", 2) end
                                        for i = #list, 2, -1 do
                                                local j = obj.NextInteger(self, 0, i - 1)
                                                list[i + 1], list[j + 1] = list[j + 1], list[i + 1]
                                        end
                                        return list
                                end
                                obj.Clone = function(self)
                                        local c = ENV.Random.new(0)
                                        c.__state[1], c.__state[2] = s[1], s[2]
                                        return c
                                end
                                obj.__index = obj
                                obj.__state = s
                                for ok2, ov2 in pairs(obj) do
                                        if type(ov2) == "function" and C_LIKE[ov2] == nil then C_LIKE[ov2] = ok2 end
                                end
                                return setmetatable({}, obj)
                        end,
                }
                setmetatable(ENV.Random, { __call = function(_, seed) return ENV.Random.new(seed) end })
        end

        -- frozen-library lookalike: anti-tamper checkLibraryTable expects the
        -- Roblox datatype CLASS tables to be frozen with the exact locked
        -- string (getmetatable(t) == "The metatable is locked" and setmetatable
        -- on them must raise). Real Roblox locks these; our stub tables must
        -- too or the environment check fails into the junk loop.
        do
                local function freezeLib(t, name)
                        if type(t) ~= "table" then return end
                        local mt = getmetatable(t)
                        if type(mt) == "table" then
                                if mt.__metatable == nil then mt.__metatable = "The metatable is locked" end
                        elseif mt == nil then
                                pcall(setmetatable, t, { __metatable = "The metatable is locked" })
                        end
                end
                -- Roblox datatype class tables (our stubs -- the real CLI stdlib
                -- tables like bit32/buffer/utf8/task are readonly in bin/luau and
                -- getmetatable on them is nil; real Roblox locks the datatype
                -- classes, which is what the anti-tamper probes).
                freezeLib(ENV.Instance, "Instance")
                freezeLib(ENV.Vector3, "Vector3")
                freezeLib(ENV.Vector2, "Vector2")
                freezeLib(ENV.CFrame, "CFrame")
                freezeLib(ENV.Random, "Random")
                freezeLib(ENV.Color3, "Color3")
                freezeLib(ENV.UDim, "UDim")
                freezeLib(ENV.UDim2, "UDim2")
                freezeLib(ENV.Rect, "Rect")
                freezeLib(ENV.Path2DControlPoint, "Path2DControlPoint")
                freezeLib(ENV.Enum, "Enum")
                -- library tables too: a WRITABLE library (pcall(setmetatable,
                -- string, {}) succeeding) is a tamper signal the env check
                -- tests right after probing task members
                freezeLib(ENV.string, "string")
                freezeLib(ENV.table, "table")
                freezeLib(ENV.math, "math")
                freezeLib(ENV.task, "task")
                freezeLib(ENV.utf8, "utf8")
                freezeLib(ENV.buffer, "buffer")
                freezeLib(ENV.debug, "debug")
                freezeLib(ENV.os, "os")
                freezeLib(ENV.coroutine, "coroutine")
                freezeLib(ENV.vector, "vector")
        end

        -- preset executor globals (CFG.preset_globals = "K=V;K2=V2"; V parsed
        -- as nil/true/false/number/string) -- lets a run start with e.g. a
        -- SCRIPT_KEY already present so key-gated loaders take the main path
        if CFG.preset_globals then
                local __pg = ENV.getgenv()
                for __kv in string.gmatch(CFG.preset_globals, "[^;]+") do
                        local __k, __v = string.match(__kv, "^([^=]+)=(.*)$")
                        if __k then
                                if __v == "nil" then __pg[__k] = nil
                                elseif __v == "true" then __pg[__k] = true
                                elseif __v == "false" then __pg[__k] = false
                                elseif tonumber(__v) then __pg[__k] = tonumber(__v)
                                else __pg[__k] = __v end
                        end
                end
        end

        -- utf8 normalization + grapheme iteration (the environment fingerprint
        -- pushes the byte order of utf8.nfcnormalize/nfdnormalize output into
        -- the decryption key; the CLI's utf8 lib lacks all three). Algorithm
        -- per UAX#15 using the unicodedata-derived tables in __UNICODE:
        -- NFD = canonical decomposition + canonical reordering by combining
        -- class; NFC = NFD + canonical composition (primary composites only).
        do
                local UD = __UNICODE or {}
                local decompMap, cccMap, compMap = {}, {}, {}
                for spec in string.gmatch(UD.decomp or "", "[^;]+") do
                        local cp, seq = string.match(spec, "^(%x+):(.+)$")
                        if cp then
                                local r = {}
                                for h in string.gmatch(seq, "[^,]+") do r[#r + 1] = tonumber(h, 16) end
                                decompMap[tonumber(cp, 16)] = r
                        end
                end
                for spec in string.gmatch(UD.ccc or "", "[^;]+") do
                        local cp, cl = string.match(spec, "^(%x+):(%x+)$")
                        if cp then cccMap[tonumber(cp, 16)] = tonumber(cl, 16) end
                end
                for spec in string.gmatch(UD.comp or "", "[^;]+") do
                        local pair, res = string.match(spec, "^(%x+,%x+):(%x+)$")
                        if pair then
                                local a, b = string.match(pair, "^(%x+),(%x+)$")
                                compMap[tonumber(a, 16) .. "," .. tonumber(b, 16)] = tonumber(res, 16)
                        end
                end
                local function decp(s, i)
                        -- i is a BYTE position; returns codepoint + next byte position
                        local cp = utf8.codepoint(s, i, i)
                        return cp, i + #utf8.char(cp)
                end
                local function decompAll(cp, out)
                        local d = decompMap[cp]
                        if d then
                                for _, c in d do decompAll(c, out) end
                        else
                                out[#out + 1] = cp
                        end
                end
                local function nfd(s)
                        local cps = {}
                        local pos = 1
                        while pos <= #s do
                                local cp, nxt = decp(s, pos)
                                decompAll(cp, cps)
                                pos = nxt
                        end
                        -- canonical reorder: bubble non-starters back by combining class
                        for i = 2, #cps do
                                local ci = cccMap[cps[i]] or 0
                                if ci > 0 then
                                        local j = i
                                        while j > 1 do
                                                local cj = cccMap[cps[j - 1]] or 0
                                                if cj <= ci or cj == 0 then break end
                                                cps[j - 1], cps[j] = cps[j], cps[j - 1]
                                                j -= 1
                                        end
                                end
                        end
                        return cps
                end
                local function toStr(cps)
                        local parts = {}
                        for _, cp in cps do parts[#parts + 1] = utf8.char(cp) end
                        return table.concat(parts)
                end
                local __nfc
                __nfc = function(cps)
                        local out = {}
                        local i = 1
                        while i <= #cps do
                                local starter = cps[i]
                                local starterCCC = cccMap[starter] or 0
                                out[#out + 1] = starter
                                i += 1
                                if starterCCC == 0 and i <= #cps then
                                        -- compose starter with the following combining run
                                        local lastClass = 0
                                        while i <= #cps do
                                                local cp = cps[i]
                                                local cl = cccMap[cp] or 0
                                                if cl == 0 then break end
                                                local composed = compMap[starter .. "," .. cp]
                                                local blocked = lastClass ~= 0 and cl >= lastClass
                                                if composed and not blocked then
                                                        starter = composed
                                                        out[#out] = starter
                                                        lastClass = cl
                                                        i += 1
                                                else
                                                        out[#out + 1] = cp
                                                        lastClass = cl
                                                        i += 1
                                                end
                                        end
                                end
                        end
                        return out
                end
                local utf8lib = {}
                for k, v in pairs(std.utf8 or {}) do utf8lib[k] = v end
                utf8lib.nfdnormalize = function(s)
                        if type(s) ~= "string" then error("bad argument #1 to 'nfdnormalize' (string expected)", 2) end
                        return toStr(nfd(s))
                end
                utf8lib.nfcnormalize = function(s)
                        if type(s) ~= "string" then error("bad argument #1 to 'nfcnormalize' (string expected)", 2) end
                        return toStr(__nfc(nfd(s)))
                end
                utf8lib.graphemes = function(s, i, j)
                        s = tostring(s)
                        local pos = i or 1
                        local byteEnd = j or #s
                        return function()
                                if pos > byteEnd or pos > #s then return nil end
                                local _, b1 = decp(s, pos)
                                local nxtByte = b1
                                while nxtByte <= #s and nxtByte <= byteEnd do
                                        local cp = utf8.codepoint(s, nxtByte, nxtByte)
                                        if (cccMap[cp] or 0) == 0 then break end
                                        local _, b2 = decp(s, nxtByte)
                                        nxtByte = b2
                                end
                                local cluster = s:sub(b1, nxtByte - 1)
                                pos = nxtByte
                                return cluster
                        end
                end
                C_LIKE[utf8lib.nfcnormalize] = "nfcnormalize"
                C_LIKE[utf8lib.nfdnormalize] = "nfdnormalize"
                C_LIKE[utf8lib.graphemes] = "graphemes"
                ENV.utf8 = utf8lib
        end

        -- executor-style debug library: the chunk frameworks probe
        -- debug.getinfo/getlocal/getupvalue (Lua 5.1 debug surface). Vanilla
        -- Luau only ships info/traceback; without these the framework's
        -- environment check fails and the payload drops into the junk loop.
        do
                local __dbg = {}
                for k, v in pairs(std.debug or {}) do __dbg[k] = v end
                -- debug.info (Luau API): C_LIKE wrappers must report exactly like
                -- the C builtins they replace ("[C]", -1, name, 0 params, vararg);
                -- everything else passes through untouched.
                if std.debug and std.debug.info then
                        __dbg.info = function(target, what)
                                if type(target) == "function" and C_LIKE[target] then
                                        local vals = {}
                                        for i = 1, #what do
                                                local c = what:sub(i, i)
                                                if c == "s" then vals[#vals + 1] = "[C]"
                                                elseif c == "l" then vals[#vals + 1] = -1
                                                elseif c == "n" then vals[#vals + 1] = C_LIKE[target]
                                                elseif c == "a" then vals[#vals + 1] = 0; vals[#vals + 1] = true
                                                elseif c == "f" then vals[#vals + 1] = target
                                                end
                                        end
                                        return std.unpack(vals)
                                end
                                return std.debug.info(target, what)
                        end
                end
                __dbg.getinfo = function(f, what)
                        return { source = "=Script", short_src = "Script", what = "Lua", name = "main",
                                currentline = 1, linedefined = 0, lastlinedefined = 0, nups = 0, nparams = 0,
                                isvararg = false, func = type(f) == "function" and f or nil,
                                ftransfer = 0, ntransfer = 0, nvals = 0, maxstack = 0, namewhat = "" }
                end
                __dbg.getlocal = function() return nil end
                __dbg.setlocal = function() return nil end
                __dbg.getupvalue = function() return nil end
                __dbg.setupvalue = function() return nil end
                __dbg.getregistry = function() return {} end
                __dbg.sethook = function() end
                __dbg.gethook = function() return nil end
                __dbg.getconstants = function() return {} end
                __dbg.getproto = function() return nil end
                __dbg.getprotos = function() return {} end
                __dbg.getstack = function() return nil end
                __dbg.setstack = function() end
                __dbg.getcallbacks = function() return {} end
                local __DBGL = {}
                -- bounded read-probe logging: env checks read library members ONCE
        -- (early); the first 60 reads per library surface the probe sequence.
        -- DIAGNOSTIC ONLY (CFG.probe_reads): the wrapper table hides the lib's
        -- direct keys from pairs(), which breaks hashCheck-style probes, so
        -- normal runs use the real tables.
        if CFG.probe_reads then
                local function callLogLib(tbl, libname)
                        if type(tbl) ~= "table" then return tbl end
                        local n = 0
                        for k, v in pairs(tbl) do
                                if type(v) == "function" then
                                        pcall(function()
                                                tbl[k] = function(...)
                                                        n += 1
                                                        if n <= 40 then
                                                                rawPrint("\0" .. MARK .. "-CALL " .. libname .. "." .. tostring(k) .. "\n")
                                                        end
                                                        return v(...)
                                                end
                                        end)
                                end
                        end
                        return tbl
                end
                do
                        -- diagnostic: unfreeze for wrapping, re-freeze after
                        local taskmt = getmetatable(ENV.task)
                        if type(taskmt) == "table" then taskmt.__metatable = nil end
                        callLogLib(ENV.task, "task")
                        if type(taskmt) == "table" then taskmt.__metatable = "The metatable is locked" end
                        -- coroutine is the CLI's readonly table: leave it
                end
                local function readLogLib(tbl, libname)
                        if type(tbl) ~= "table" then return tbl end
                        local seen, capped = {}, false
                        return setmetatable({}, {
                                __index = function(t, k)
                                        local v = rawget(tbl, k)
                                        if v == nil then
                                                local mt = getmetatable(tbl)
                                                if type(mt) == "table" and type(mt.__index) == "function" then v = mt.__index(tbl, k) end
                                        end
                                        if not capped then
                                                seen[k] = (seen[k] or 0) + 1
                                                local n = 0
                                                for _ in pairs(seen) do n += 1 end
                                                if n > 60 then capped = true else
                                                        rawPrint("\0" .. MARK .. "-RD " .. libname .. "." .. tostring(k) .. "\n")
                                                end
                                        end
                                        return v
                                end,
                                __newindex = tbl,
                                __metatable = false,
                        })
                end
                -- apply AFTER all lib setup; keep the raw tables reachable for
                -- the harness internals (they capture locals, unaffected)
                local __rl = ENV.string
                ENV.string = readLogLib(__rl, "string")
                ENV.table = readLogLib(ENV.table, "table")
                ENV.bit32 = readLogLib(ENV.bit32, "bit32")
                ENV.coroutine = readLogLib(ENV.coroutine, "coroutine")
                ENV.math = readLogLib(ENV.math, "math")
                if type(ENV.os) == "table" then ENV.os = readLogLib(ENV.os, "os") end
                ENV.task = readLogLib(ENV.task, "task")
                ENV.utf8 = readLogLib(ENV.utf8, "utf8")
        end

        -- fingerprint probe (CFG.fp_probe): log CALLS with args+results for
        -- every env surface the anti-tamper fingerprint may consume. Value
        -- logging is bounded (300 calls) and escaped; wrappers keep behavior
        -- identical (same results, C_LIKE re-registered).
        if CFG.fp_probe then
                local FPN = { n = 0 }
                local fpesc = function(s)
                        return (string.gsub(s, "[%c\\]", function(c) return string.format("\\%03d", string.byte(c)) end))
                end
                local fpdesc = function(v)
                        local t = type(v)
                        if t == "string" then
                                local s = #v > 48 and v:sub(1, 48) .. "..." or v
                                return "s(" .. #v .. "):" .. fpesc(s)
                        elseif t == "number" then return "n:" .. tostring(v)
                        elseif t == "boolean" then return "b:" .. tostring(v)
                        elseif t == "buffer" then return "buf#" .. tostring(buffer.len(v))
                        elseif t == "table" or t == "userdata" then return t
                        elseif t == "function" then return "f"
                        else return t
                        end
                end
                local fplog = function(name, args, results)
                        if FPN.n >= 300 then return end
                        FPN.n += 1
                        rawPrint("\0" .. MARK .. "-FPC " .. name .. "(" .. args .. ") -> " .. results .. "\n")
                end
                local fpread = function(name)
                        if FPN.n >= 300 then return end
                        FPN.n += 1
                        rawPrint("\0" .. MARK .. "-FPR " .. name .. "\n")
                end
                local packfn = std.table.pack
                local unpackfn = std.unpack
                local wrapfn = function(orig, name)
                        if type(name) == "string" and (name:match("^buffer%.") or name:match("^Random:") or name:match("^utf8%.") or name:match("^Instance%.") or name:match("^math%.") or name:match("^os%.")) then
                                -- cheap op counter (dumped in the FORCE line)
                                if not __BUFOPS then __BUFOPS = {} end
                                local cntKey = name
                                local counted = orig
                                __BUFTOT = (__BUFTOT or 0)
                                orig = function(...)
                                        __BUFOPS[cntKey] = (__BUFOPS[cntKey] or 0) + 1
                                        local tot = __BUFTOT + 1
                                        __BUFTOT = tot
                                        if tot % 5000 == 0 then
                                                local bj = {}
                                                for k, v in pairs(__BUFOPS) do bj[#bj + 1] = k .. "=" .. v end
                                                rawPrint("\0" .. MARK .. "-BUF " .. tot .. " " .. table.concat(bj, " ") .. "\n")
                                        end
                                        return counted(...)
                                end
                        end
                        if type(name) == "string" and (name:match("^Random:") or name:match("^utf8%.")) then
                                -- fingerprint primitives: log args+results (bounded)
                                local fcnt = { n = 0 }
                                return function(...)
                                        fcnt.n += 1
                                        if fcnt.n <= 2000 then
                                                local nn = select("#", ...)
                                                local a = {}
                                                for i = 1, math.min(nn, 6) do a[i] = fpdesc((select(i, ...))) end
                                                local r = packfn(orig(...))
                                                local rr = {}
                                                for i = 1, math.min(r.n, 6) do rr[i] = fpdesc(r[i]) end
                                                rawPrint("\0" .. MARK .. "-API " .. name .. "(" .. table.concat(a, ",") .. ") -> " .. table.concat(rr, ",") .. "\n")
                                                return unpackfn(r, 1, r.n)
                                        end
                                        return orig(...)
                                end
                        end
                        if type(name) == "string" and name:match("^buffer%.writeu32$") then
                                -- position tracker: every 500th call, log the write
                                -- position (advancing = real decode; looping = junk)
                                -- DUMP points: capture the decoded blob at progress
                                -- marks (CFG.dump_w32 = "100000,147000,...")
                                local wcnt = { n = 0 }
                                local dumpAt = {}
                                if CFG.dump_w32 then
                                        for d in string.gmatch(tostring(CFG.dump_w32), "[^,]+") do
                                                dumpAt[tonumber(d)] = true
                                        end
                                end
                                return function(buf, pos, val)
                                        wcnt.n += 1
                                        if dumpAt[wcnt.n] then
                                                local okd, s = pcall(buffer.tostring, buf)
                                                if okd then
                                                        rawPrint("\0" .. MARK .. "-DUMPW32 c" .. wcnt.n .. " size" .. #s .. "\n")
                                                        print(s)
                                                        rawPrint("\0" .. MARK .. "-ENDW32\n")
                                                end
                                        end
                                        if wcnt.n % 500 == 0 then
                                                rawPrint("\0" .. MARK .. "-W32 " .. wcnt.n .. " pos=" .. tostring(pos) .. " val=" .. tostring(val) .. "\n")
                                        end
                                        return orig(buf, pos, val)
                                end
                        end
                        if type(name) == "string" and name:match("^buffer%.readu16$") then
                                -- junk-loop witness: after 400k reads, dump that buffer
                                local rcnt = { n = 0, done = false }
                                return function(buf, pos)
                                        rcnt.n += 1
                                        if not rcnt.done and rcnt.n == 400000 then
                                                rcnt.done = true
                                                local okd, s = pcall(buffer.tostring, buf)
                                                if okd then
                                                        rawPrint("\0" .. MARK .. "-DUMPR16 " .. #s .. "\n")
                                                        print(s)
                                                        rawPrint("\0" .. MARK .. "-ENDR16\n")
                                                end
                                        end
                                        return orig(buf, pos)
                                end
                        end
                        if type(name) == "string" and name:match("^buffer%.read") then
                                -- nil-buffer crash catcher: dump the Luau traceback
                                return function(buf, pos, ...)
                                        if buf == nil then
                                                rawPrint("\0" .. MARK .. "-BT " .. name .. "\n" .. tostring(debug.traceback("nil-buffer")) .. "\n")
                                        end
                                        local nn = select("#", ...)
                                        local a = { fpdesc(buf), fpdesc(pos) }
                                        for i = 1, math.min(nn, 2) do a[i + 2] = fpdesc((select(i, ...))) end
                                        local r = packfn(orig(buf, pos, ...))
                                        local rr = {}
                                        for i = 1, math.min(r.n, 2) do rr[i] = fpdesc(r[i]) end
                                        fplog(name, table.concat(a, ","), table.concat(rr, ","))
                                        return unpackfn(r, 1, r.n)
                                end
                        end
                        return function(...)
                                local nn = select("#", ...)
                                local a = {}
                                for i = 1, math.min(nn, 4) do a[i] = fpdesc((select(i, ...))) end
                                local r = packfn(orig(...))
                                local rr = {}
                                for i = 1, math.min(r.n, 2) do rr[i] = fpdesc(r[i]) end
                                fplog(name, table.concat(a, ","), table.concat(rr, ","))
                                return unpackfn(r, 1, r.n)
                        end
                end
                local function fpWrapLib(tbl, libname)
                        for k, v in pairs(tbl) do
                                if type(v) == "function" then
                                        local w = wrapfn(v, libname .. "." .. tostring(k))
                                        C_LIKE[w] = C_LIKE[v] or (libname .. "." .. tostring(k))
                                        tbl[k] = w
                                end
                        end
                end
                local function fpProxyLib(tbl, libname)
                        if type(tbl) ~= "table" then return tbl end
                        local cache = {}
                        return setmetatable({}, {
                                __index = function(t, k)
                                        local w = cache[k]
                                        if w ~= nil then return w end
                                        local v = rawget(tbl, k)
                                        if v == nil then
                                                local mt = getmetatable(tbl)
                                                if type(mt) == "table" and type(mt.__index) == "function" then v = mt.__index(tbl, k) end
                                        end
                                        fpread(libname .. "." .. tostring(k))
                                        if type(v) == "function" then
                                                w = wrapfn(v, libname .. "." .. tostring(k))
                                                C_LIKE[w] = C_LIKE[v] or (libname .. "." .. tostring(k))
                                                cache[k] = w
                                                return w
                                        end
                                        cache[k] = v
                                        return v
                                end,
                                __newindex = tbl,
                                __metatable = "The metatable is locked",
                        })
                end
                do
                        -- try in-place wrap (writable custom tables); fall back to
                        -- a per-read wrapping proxy for engine-readonly tables
                        local function wrapOrProxy(libname)
                                local tbl = ENV[libname]
                                if type(tbl) ~= "table" then return end
                                local mt = getmetatable(tbl)
                                if type(mt) == "table" then mt.__metatable = nil end
                                local ok = pcall(fpWrapLib, tbl, libname)
                                if ok then
                                        if type(mt) == "table" then mt.__metatable = "The metatable is locked" end
                                else
                                        ENV[libname] = fpProxyLib(tbl, libname)
                                end
                        end
                        for _, ln in { "string", "math", "os", "table", "bit32", "utf8", "task", "buffer" } do
                                wrapOrProxy(ln)
                        end
                        -- Random class + instances
                        do
                                local Rnew = ENV.Random.new
                                ENV.Random.new = function(seed)
                                        fplog("Random.new", fpdesc(seed), "r")
                                        local obj = Rnew(seed)
                                        for mk, mv in pairs(obj) do
                                                if type(mv) == "function" then
                                                        local ow = wrapfn(mv, "Random:" .. tostring(mk))
                                                        C_LIKE[ow] = C_LIKE[mv] or ("Random." .. tostring(mk))
                                                        obj[mk] = ow
                                                end
                                        end
                                        return obj
                                end
                                C_LIKE[ENV.Random.new] = "Random.new"
                        end
                        -- Instance.new: log class names
                        do
                                local Inew = ENV.Instance.new
                                ENV.Instance.new = function(class, parent)
                                        fplog("Instance.new", fpdesc(class), "i")
                                        return Inew(class, parent)
                                end
                                C_LIKE[ENV.Instance.new] = C_LIKE[Inew] or "Instance.new"
                        end
                end
        end

        ENV.debug = setmetatable(__dbg, { __index = function(t, k)
                error("debug." .. tostring(k) .. " does not exist", 2)
        end })
        end


        -- preset executor globals (CFG.preset_globals = "K=V;K2=V2"; V parsed
        -- as nil/true/false/number/string) -- lets a run start with e.g. a
        -- SCRIPT_KEY already present so key-gated loaders take the main path
        if CFG.preset_globals then
                local __pg = ENV.getgenv()
                for __kv in string.gmatch(CFG.preset_globals, "[^;]+") do
                        local __k, __v = string.match(__kv, "^([^=]+)=(.*)$")
                        if __k then
                                if __v == "nil" then __pg[__k] = nil
                                elseif __v == "true" then __pg[__k] = true
                                elseif __v == "false" then __pg[__k] = false
                                elseif tonumber(__v) then __pg[__k] = tonumber(__v)
                                else __pg[__k] = __v end
                        end
                end
        end

        -- (typeof is defined in the datatypes section below -- Enum/EnumItem/
        -- CFrame/Vector model-aware -- and falls back to Instance/__type there)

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
                if #src >= 4096 then
                        if __CHUNKS and __CHUNKS[keystr] then
                                src = __CHUNKS[keystr]
                        else
                                rawPrint("\0" .. MARK .. "-CHUNK " .. keystr .. "\n" .. toHexStr(src) .. "\n")
                        end
                end
                local fn, err = __RAW.loadstring(src, chunkname or "=chunk")
                if fn then __RAW.setfenv(fn, ENV) end
                return fn, err
        end

        ENV.require = function(mod)
                emitStmt("require(<module>)")
                return { __requeried = true }
        end

        -- http-ish helpers used by executors
        

        -- type/typeof must speak Roblox datatypes: type(Vector3.new()) ==
        -- "vector" / type(Vector2.new()) == "vector", typeof = "Vector3" /
        -- "Vector2" / "CFrame" / "Enums" / "Enum" / "EnumItem". The VM calls
        -- type() constantly, so the fast path is the native type and only
        -- userdata values take the model lookup.
        do
                local __stdtype = std.type
                local __dtof = DATATYPES and DATATYPES.typeOf or nil
                ENV.type = function(v)
                        local tv = __stdtype(v)
                        if tv == "userdata" and __dtof then
                                local t2 = __dtof(v)
                                if t2 == "Vector3" or t2 == "Vector2" then return "vector" end
                        end
                        return tv
                end
                local __stdtypeof = std.typeof
                ENV.typeof = function(v)
                        local t2 = __dtof and __dtof(v) or nil
                        if t2 then return t2 end
                        local t3 = ENUM_TYPEOF[v]
                        if t3 then return t3 end
                        if __stdtype(v) == "table" then
                                local mt = getmetatable(v)
                                if type(mt) == "table" and rawget(mt, "__type") then return rawget(mt, "__type") end
                                if INFO[v] then return "Instance" end
                        end
                        if __stdtypeof then return __stdtypeof(v) end
                        return __stdtype(v)
                end
                -- tostring: Roblox renders C functions as "function: builtin";
                -- the CLI renders addresses ("function: 0x..."), which an
                -- executor fingerprint can spot-check on library members
                local __stdtostring = std.tostring
                ENV.tostring = function(v)
                        if __stdtype(v) == "function" and C_LIKE[v] then return "function: builtin" end
                        return __stdtostring(v)
                end
        end

        -- vector lib backed by the Vector3 model: the CLI's native vector
        -- VALUES cannot carry methods (setmetatable rejects them), so the
        -- fingerprint's vector.create(...):Abs() surface must come from the
        -- model. Members mirror the CLI vector library surface.
        do
                local V3 = ENV.Vector3
                if V3 then
                        ENV.vector = {
                                create = function(x, y, z) return V3.new(x, y, z) end,
                                magnitude = function(v) return v.Magnitude end,
                                normalize = function(v) return v.Unit end,
                                dot = function(a, b) return a:Dot(b) end,
                                cross = function(a, b) return a:Cross(b) end,
                                abs = function(v) return v:Abs() end,
                                ceil = function(v) return v:Ceil() end,
                                floor = function(v) return v:Floor() end,
                                sign = function(v) return v:Sign() end,
                                max = function(a, b) return a:Max(b) end,
                                min = function(a, b) return a:Min(b) end,
                                minmax = function(a, b) return a:Min(b), a:Max(b) end,
                                lerp = function(a, b, t) return a:Lerp(b, t) end,
                        }
                end
        end

        -- library-function C-registration sweep: anti-tamper checkFunction
        -- probes the library surface (task.*, datatype .new/.FromAxis,
        -- Instance.new, service methods, coroutine.isyieldable, ...) and
        -- expects every library member to be a C closure. Register every
        -- function member of the library tables under its member name.
        do
                local function reglib(tbl)
                        if type(tbl) ~= "table" then return end
                        for k, v in pairs(tbl) do
                                if type(v) == "function" and C_LIKE[v] == nil then C_LIKE[v] = k end
                        end
                end
                reglib(ENV.task)
                reglib(ENV.debug)
                reglib(ENV.Instance)
                reglib(ENV.Vector3)
                reglib(ENV.Vector2)
                reglib(ENV.CFrame)
                reglib(ENV.Color3)
                reglib(ENV.UDim)
                reglib(ENV.UDim2)
                reglib(ENV.Rect)
                reglib(ENV.Random)
                reglib(ENV.Path2DControlPoint)
                reglib(ENV.string)
                reglib(ENV.table)
                reglib(ENV.buffer)
                reglib(ENV.math)
                reglib(ENV.utf8)
                reglib(ENV.coroutine)
                reglib(ENV.bit32)
                if type(ENV.setfenv) == "function" then C_LIKE[ENV.setfenv] = "setfenv" end
                if type(ENV.getfenv) == "function" then C_LIKE[ENV.getfenv] = "getfenv" end
                if type(ENV.typeof) == "function" then C_LIKE[ENV.typeof] = "typeof" end
                if type(ENV.type) == "function" then C_LIKE[ENV.type] = "type" end
                if type(ENV.tostring) == "function" then C_LIKE[ENV.tostring] = "tostring" end
                for cls, m in pairs(CLASS_METHOD_CACHE) do
                        for k, v in pairs(m) do
                                if type(v) == "function" and C_LIKE[v] == nil then C_LIKE[v] = k end
                        end
                end
        end

        -- diagnostic: log missing-global reads (nil-returning, so behavior is
        -- unchanged); a framework check that probes an absent executor global
        -- shows up here as the probe it performed before dropping into a trap
        do
                local __rseen = {}
                local __ts = tostring
                setmetatable(ENV, { __index = function(t, k)
                        if not __rseen[k] then
                                __rseen[k] = true
                                rawPrint("\0" .. MARK .. "-G? " .. __ts(k) .. "\n")
                        end
                        return nil
                end })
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
                local idx = (__ENT.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = __ENT[idx]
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
                local idx = (__ENT.n - 1 - i) % 64
                if idx < 0 then idx = idx + 64 end
                local pid = __ENT[idx]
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
        for t, rec in __PA do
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
        for f, pid in __PID do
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
        return '{"protos":{' .. kvJoin(protos) .. '},"tables":{' .. kvJoin(tabs) .. '},"pids":{' .. kvJoin(pids) .. '},"root":' .. tostring(__PA.n) .. "}"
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
        for t, ps in __P2SNAP do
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
        for tab, r in __PA do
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
                        local fnv = __PK[pid]
                        if type(fnv) ~= "function" then
                                for f, p in __PF do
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
        local reqs = CFG.force_req or ""
        local calls, decoded = 0, 0
        local results = {}
        for _, req in string.split(reqs, ";") do
                if req ~= "" then
                        calls = calls + 1
                        local r = decodeRequest(req)
                        results[tostring(calls - 1)] = jsonValue(r.value, 0, {}) -- '{"v":..,"err":..}'
                        if r.error == nil then decoded = decoded + 1 end
                end
        end
        -- after forcing, refresh snapshots so the dump sees post-decode values as-is
        local bufj = {}
        if __BUFOPS then
                for k, v in pairs(__BUFOPS) do bufj[#bufj + 1] = '"' .. k .. '":' .. v end
        end
        local outj = '{"calls":' .. calls .. ',"decoded":' .. decoded .. ',"results":{' .. kvJoin(results) .. '},"bufops":{' .. table.concat(bufj, ",") .. "}}"
        rawPrint("\0" .. MARK .. "-FORCE " .. outj .. "\n")
end

--===========================================================================
-- 11. run / serve
--===========================================================================

local function drainDeferred()
        local q = DEFERQ
        DEFERQ = {}
        for i, item in q do
                local ok, err = pcall(item.fn, unpack(item.args or {}))
                if not ok then emitStmt("-- deferred error: " .. describe(err)) end
        end
        local dq = DELAYQ
        DELAYQ = {}
        for i, item in dq do
                local ok, err = pcall(item.fn, unpack(item.args or {}))
                if not ok then emitStmt("-- delay error: " .. describe(err)) end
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

        -- chunk vararg emulation: some payload variants read their bytecode
        -- buffer from the chunk varargs (K.F = ... at the loader); the real
        -- caller supplies it. When CFG.chunk_vararg_hex is set the sandbox
        -- decodes that hex string into a buffer for the first chunk vararg.
        -- The payload runs inside a COROUTINE with a mini scheduler loop:
        -- task.wait must SUSPEND the payload (anti-tamper probes thread
        -- status after resuming a task.wait coroutine, and a payload that
        -- yields on the main thread would otherwise die with "cannot yield").
        local pr
        local function payloadCall(...)
                -- CFG.main_thread: run the payload DIRECTLY on the main thread
                -- (a real executor does not wrap scripts in a coroutine). The
                -- coroutine wrapper is detectable via coroutine.running/status
                -- and corrupts stack-derived decryption keys.
                if CFG.main_thread then
                        local pack = table.pack
                        local ok, a, b, c, d = pcall(fn, ...)
                        if not ok then
                                return false, a
                        end
                        return true, a
                end
                local co = coroutine.create(fn)
                local resumed = 0
                local ok, r1, r2, r3
                if select("#", ...) > 0 then
                        ok, r1, r2, r3 = coroutine.resume(co, ...)
                else
                        ok, r1, r2, r3 = coroutine.resume(co)
                end
                resumed += 1
                while ok and coroutine.status(co) == "suspended" and resumed < 4096 do
                        -- payload yielded (task.wait / task.wait-style): tick the
                        -- simulated clock, run the scheduler housekeeping, resume.
                        -- Deferred tasks (task.defer/task.delay) run HERE, between
                        -- payload resumations -- exactly when the Roblox scheduler
                        -- would run them (a payload that defers a callback then
                        -- waits EXPECTS it to have run after the wait returns).
                        CLOCK = CLOCK + 0.03
                        drainDeferred()
                        heartbeat()
                        ok, r1, r2, r3 = coroutine.resume(co)
                        resumed += 1
                end
                if not ok then
                        -- resume failure carries the runtime error
                        return false, r1
                end
                if coroutine.status(co) == "suspended" then
                        -- still suspended after the cap: report as terminated
                        return true, "yield-cap-reached"
                end
                return true, r1
        end
        if CFG.chunk_vararg_hex ~= nil and CFG.chunk_vararg_hex ~= "" then
                local hx = tostring(CFG.chunk_vararg_hex):gsub("[^0-9a-fA-F]", "")
                local bytes = {}
                for i = 1, #hx - #hx % 2, 2 do
                        bytes[#bytes + 1] = string.char(tonumber(hx:sub(i, i + 1), 16) or 0)
                end
                local okb, buf = pcall(buffer.fromstring, table.concat(bytes))
                if okb and buf then
                        pr = table.pack(payloadCall(buf))
                else
                        pr = table.pack(payloadCall())
                end
        else
                pr = table.pack(payloadCall())
        end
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
        timecheck()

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
                for t, rec in __PA do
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
