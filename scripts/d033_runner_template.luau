-- d033 runner (generated host). Roblox stub env + trace sinks + chunk VM boot.
local function dlog(...)
        print(...)
end

-- ============================ trace sinks ============================
local trace_buf = {}
local trace_n = 0
local TRACE_ON = true

local tag_counts = {}
local function budget(tag)
        local c = (tag_counts[tag] or 0) + 1
        tag_counts[tag] = c
        if tag == "F" or tag == "94" then
                return c <= 3000000
        end
        if tag == "MCB" or tag == "jB" or tag == "nB" or tag == "hB" or tag == "sB" or tag == "AB" or tag == "kB" or tag == "xB" then
		return c <= 40000
	end
	return c <= 4000
end

-- final-program map: (pid,pc) -> latest decoded instruction + coverage stop
local prog = {}
local seen_n = 0
local since_new = 0
local COV_STOP = 60000

function __PROGSTATS()
	local pids = {}
	for k in pairs(prog) do
		pids[k:match("^([^:]+):")] = (pids[k:match("^([^:]+):")] or 0) + 1
	end
	local list = {}
	for pid, n in pairs(pids) do
		list[#list + 1] = pid .. "=" .. n
	end
	table.sort(list, function(a, b)
		return (tonumber(a:match("^(%d+)=")) or 0) < (tonumber(b:match("^(%d+)=")) or 0)
	end)
	dlog("[PROG] distinct (pid,pc) per proto: " .. table.concat(list, " ") .. " total=" .. seen_n)
end

function __PROGDUMP()
	local keys = {}
	for k in pairs(prog) do
		keys[#keys + 1] = k
	end
	table.sort(keys, function(a, b)
		local pa, ca = a:match("^([^:]+):(.+)$")
		local pb, cb = b:match("^([^:]+):(.+)$")
		if pa ~= pb then
			return (tonumber(pa) or 0) < (tonumber(pb) or 0)
		end
		return (tonumber(ca) or 0) < (tonumber(cb) or 0)
	end)
	for _, k in ipairs(keys) do
		dlog("PROG " .. k .. " | " .. prog[k])
	end
end

function __T94(pid, pc, nm, bv, zv, Lv, Kv, zsv)
	if not TRACE_ON then
		return
	end
	local key = tostring(pid) .. ":" .. tostring(pc)
	if not prog[key] then
		prog[key] = true
		seen_n += 1
		since_new = 0
	elseif since_new > COV_STOP then
		if trace_n > 0 then
			dlog(table.concat(trace_buf, "\n"))
			trace_buf = {}
			trace_n = 0
		end
		__PROGSTATS()
		__PROGDUMP()
		error("__COVERAGE_STOP pid=" .. tostring(pid) .. " pc=" .. tostring(pc))
	end
	since_new += 1
	prog[key] = tostring(nm) .. "," .. tostring(bv) .. "," .. tostring(zv)
		.. "," .. tostring(Lv) .. "," .. tostring(Kv) .. "," .. tostring(zsv)
	trace_n += 1
	trace_buf[trace_n] = "94," .. tostring(pid) .. "," .. tostring(pc) .. "," .. tostring(nm)
		.. "," .. tostring(bv) .. "," .. tostring(zv) .. "," .. tostring(Lv) .. "," .. tostring(Kv)
	if trace_n >= 100000 then
		dlog(table.concat(trace_buf, "\n"))
		trace_buf = {}
		trace_n = 0
	end
end

function __TRACE2(tag, ...)
        if not TRACE_ON then
                return
        end
        if not budget(tag) then
                return
        end
        local cnt = select("#", ...)
        local parts = {}
        for i = 1, cnt do
                local v = select(i, ...)
                local t = type(v)
                parts[i] = t == "number" and string.format("%.17g", v) or tostring(v)
        end
        trace_n += 1
        trace_buf[trace_n] = tag .. "," .. table.concat(parts, ",")
        if trace_n >= 100000 then
                dlog(table.concat(trace_buf, "\n"))
                trace_buf = {}
                trace_n = 0
        end
end

local function lquote(s)
        local out = s:gsub('[%c\\"]', function(c)
                return string.format("\\x%02x", string.byte(c))
        end)
        if #out > 100 then
                out = out:sub(1, 100) .. "..."
        end
        return '"' .. out .. '"'
end

local function repr(v, depth, seen)
        local t = type(v)
        if t == "number" then
                if v ~= v or v == math.huge or v == -math.huge then
                        return "N:" .. tostring(v)
                end
                return string.format("N:%.17g", v)
        elseif t == "string" then
                return "S" .. #v .. ":" .. lquote(v)
        elseif t == "boolean" then
                return "B:" .. tostring(v)
        elseif t == "table" then
                if depth <= 0 then
                        return "T{...}"
                end
                if seen[v] then
                        return "CYC#" .. seen[v]
                end
                local id = (seen.__n or 0) + 1
                seen.__n = id
                seen[v] = id
                local parts = {}
                local n = 0
                for k, vv in pairs(v) do
                        n += 1
                        if n > 200 then
                                table.insert(parts, "...(" .. n .. "+)")
                                break
                        end
                        table.insert(parts, "[" .. repr(k, depth - 1, seen) .. "]=" .. repr(vv, depth - 1, seen))
                end
                return "T#" .. id .. "[" .. #v .. "]{" .. table.concat(parts, ",") .. "}"
        else
                return "X:" .. t
        end
end

local DUMP_ON = true

function __DUMP(label, ...)
        local once = tostring(label) ~= "s59"
        if once and not DUMP_ON then
                return
        end
        if once then
                DUMP_ON = false -- dump once (first entry)
        end
        local seen = { __n = 0 }
        dlog("DUMP[" .. tostring(label) .. "] begin")
        for i, v in ipairs({ ... }) do
                dlog("DUMP[" .. tostring(label) .. "][" .. i .. "] = " .. repr(v, 3, seen))
        end
        dlog("DUMP[" .. tostring(label) .. "] end")
end


local s59_n = 0
function __S59(u, J, C, x)
	s59_n += 1
	if s59_n > 3 then
		return
	end
	local n = 0
	local mx, mn = -1, 1e18
	local arrmax = 0
	for k, v in pairs(u) do
		n += 1
		if type(k) == "number" then
			if k > mx then mx = k end
			if k < mn then mn = k end
		end
	end
	arrmax = #u
	dlog(string.format("S59: key C=%d rawval=%s u: pairs=%d arraylen=%d minkey=%d maxkey=%d", C, tostring(x), n, arrmax, mn, mx))
	local found = u[x]
	dlog("S59: u[" .. tostring(x) .. "] = " .. tostring(found))
	-- sample neighbors
	for _, kk in ipairs({ x - 2, x - 1, x, x + 1, x + 2 }) do
		dlog("S59:   u[" .. kk .. "] = " .. tostring(u[kk]))
	end
end


local objids = {}
local function objid(v)
	if v == nil then
		return "-"
	end
	local id = objids[v]
	if not id then
		id = "T" .. (objids.__n or 0) + 1
		objids.__n = (objids.__n or 0) + 1
		objids[v] = id
	end
	return id
end

function __MCB(z, r, y, B, D, d, f, g, p, U, h)
	if not TRACE_ON then
		return
	end
	if not budget("MCB") then
		return
	end
	trace_n += 1
	trace_buf[trace_n] = string.format(
		"MCB,z=%s,r=%s,y=%s,B=%s,D=%s,d=%s,f=%s,g=%s,p=%s,U=%s,h=%s",
		tostring(z), tostring(r), objid(y), objid(B), tostring(D), tostring(d),
		tostring(f), tostring(g), tostring(p), tostring(U), tostring(h)
	)
	if trace_n >= 100000 then
		dlog(table.concat(trace_buf, "\n"))
		trace_buf = {}
		trace_n = 0
	end
end

-- ============================ stop mechanism ============================
-- The VM captures getfenv() at construction (zB): a pcall/xpcall wrapper that
-- re-throws the coverage-stop error makes the stop escape every VM-level
-- pcall (the anti-tamper wraps its checks in pcall and would swallow it).
local realpcall, realxpcall = pcall, xpcall
local function pcallx(f, ...)
	local rs = { realpcall(f, ...) }
	if rs[1] == false and tostring(rs[2]):find("__COVERAGE_STOP") then
		error(rs[2])
	end
	return table.unpack(rs)
end
pcall = pcallx
xpcall = function(f, handler, ...)
	return pcallx(f, ...)
end
getfenv().pcall = pcallx
getfenv().xpcall = xpcall

-- ============================ stub env ============================
-- roblox_env provides Vector2/3, CFrame, UDim/2, Enum, Instance, game, ...
-- (require() modules have isolated environments, so copy the returned surface
-- into THIS environment's globals -- the chunk VM reads the same globals)
local __env = require("./roblox_env")
for k, v in pairs(__env) do
        getfenv()[k] = v
end
if not UDim then
        UDim = { new = function(s, o) return { __udim = true, s = s, o = o } end }
end
if not Vector3 then
        Vector3 = { new = function(x, y, z) return { __v3 = true, x = x, y = y, z = z } end }
end
-- construction-time globals the chunk K-table references that roblox_env
-- may not cover (Rect/Color3) + runtime conveniences (task)
if not Rect then
        Rect = {
                new = function(...)
                        return { __rect = true, ... }
                end,
        }
end
if not Color3 then
        Color3 = {
                new = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
                fromRGB = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
        }
end
if not task then
        local function tstub(fn)
                return function(f, ...)
                        local args = { ... }
                        coroutine.wrap(function()
                                f(table.unpack(args))
                        end)()
                end
        end
        task = {
                spawn = tstub(),
                defer = tstub(),
                delay = function(d, f, ...)
                        tstub()(f, ...)
                end,
                wait = function() return 0 end,
                cancel = function() end,
        }
end

-- ============================ scheduler taps ============================
-- The chunk VM captures zB=getfenv() at construction: wrapping coroutine and
-- task here makes every wrap/resume/yield visible in the trace.
local thid = 0
local thname = {}
local function nameth(x)
	if type(x) ~= "thread" then
		return tostring(x)
	end
	if not thname[x] then
		thid += 1
		thname[x] = "TH" .. thid
	end
	return thname[x]
end
__lph_setro(coroutine, false)
do
	local rwrap, rresume, ryield, rstatus, rcreate =
		coroutine.wrap, coroutine.resume, coroutine.yield, coroutine.status, coroutine.create
	coroutine.wrap = function(f)
		thid += 1
		local id = "TH" .. thid
		__TRACE2("WRAP", id)
		local w = rwrap(function(...)
			__TRACE2("THRUN", id)
			return f(...)
		end)
		return function(...)
			__TRACE2("WRAPCALL", id)
			return w(...)
		end
	end
	coroutine.create = function(f)
		thid += 1
		local id = "TH" .. thid
		__TRACE2("CREATE", id)
		return rcreate(function(...)
			__TRACE2("THRUN", id)
			return f(...)
		end)
	end
	coroutine.resume = function(co, ...)
		__TRACE2("RESUME", nameth(co))
		return rresume(co, ...)
	end
	coroutine.yield = function(...)
		__TRACE2("YIELD", nameth(coroutine.running()))
		return ryield(...)
	end
	coroutine.status = function(co)
		return rstatus(co)
	end
	local rspawn, rdefer, rdelay, rcancel = task.spawn, task.defer, task.delay, task.cancel
	task.spawn = function(f, ...)
		__TRACE2("TASKSPAWN")
		return rspawn(f, ...)
	end
	task.defer = function(f, ...)
		__TRACE2("TASKDEFER")
		return rdefer(f, ...)
	end
	task.delay = function(d, f, ...)
		__TRACE2("TASKDELAY")
		return rdelay(d, f, ...)
	end
	task.cancel = function(t)
		__TRACE2("TASKCANCEL", nameth(t))
		return rcancel(t)
	end
end

-- ============================ boot ============================
local src = require("./chunk_text")
local fn = assert(loadstring(src, "Luraph"))
local bts = require("./bytecode_text")
local buf = buffer.fromstring(bts)
dlog(string.format("[*] chunk %dB compiled, bytecode %dB", #src, #bts))

local ok, ret = pcall(fn, buf)
if ok then
        dlog("[+] chunk deserialized; return type = " .. type(ret))
        if type(ret) == "function" then
                local ok2, err2 = pcall(ret, buf)
                if ok2 then
                	dlog("[+] root proto executed")
                elseif tostring(err2):find("__COVERAGE_STOP") then
                	dlog("[+] coverage-stable stop: " .. tostring(err2))
                	__PROGSTATS()
                	__PROGDUMP()
                else
                	dlog("[-] root proto error: " .. tostring(err2))
                	__PROGSTATS()
                end
        end
elseif tostring(ret):find("__COVERAGE_STOP") then
        dlog("[+] coverage stop at outer frame: " .. tostring(ret))
        __PROGSTATS()
else
        dlog("[-] chunk VM error: " .. tostring(err or ret))
end

if TRACE_ON and trace_n > 0 then
        dlog(table.concat(trace_buf, "\n"))
        trace_buf = {}
        trace_n = 0
end
dlog("[*] done")
