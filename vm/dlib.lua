-- dlib.lua: shared infrastructure for the Prometheus deobfuscator.
-- Runs under Lua 5.1; reuses Prometheus's own parser/AST/unparser.

local DL = {}

local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
local PROM = os.getenv("PROM_SRC") or (scriptDir .. "../prometheus-src")
package.path = PROM .. "/?.lua;" .. package.path

local Ast = require("prometheus.ast")
local Parser = require("prometheus.parser")
local Unparser = require("prometheus.unparser")
local visitast = require("prometheus.visitast")
local Enums = require("prometheus.enums")
local Source = require("prometheus.source")

DL.Ast = Ast
DL.Parser = Parser
DL.Unparser = Unparser
DL.visitast = visitast
DL.Enums = Enums
DL.Source = Source
DL.Kind = Ast.AstKind

-- ---------------------------------------------------------------- pretty unparse

function DL.unparsePretty(ast)
	local un = Unparser:new({ LuaVersion = Enums.LuaVersion.Lua51 })
	un.PrettyPrint = true
	un:setPrettyPrint(true)
	return un:unparse(ast)
end

-- ---------------------------------------------------------------- serializer

local function escapeStr(s)
	local out = { '"' }
	for i = 1, #s do
		local b = string.byte(s, i)
		local c = string.sub(s, i, i)
		if b == 34 then
			out[#out + 1] = '\\"'
		elseif b == 92 then
			out[#out + 1] = "\\\\"
		elseif b == 10 then
			out[#out + 1] = "\\n"
		elseif b == 13 then
			out[#out + 1] = "\\r"
		elseif b < 32 or b > 126 then
			out[#out + 1] = string.format("\\%d", b)
		else
			out[#out + 1] = c
		end
	end
	out[#out + 1] = '"'
	return table.concat(out)
end

local function isSequence(t)
	local n = 0
	for _ in pairs(t) do n = n + 1 end
	if n ~= #t then return false end
	for i = 1, #t do
		if t[i] == nil then return false end
	end
	return true
end

local function serialize(value, indent)
	local t = type(value)
	if t == "string" then return escapeStr(value) end
	if t == "number" then
		return string.format("%.17g", value)
	end
	if t == "boolean" then return tostring(value) end
	if t == "nil" then return "nil" end
	if t == "function" or t == "userdata" or t == "thread" then
		return '"<' .. t .. '>"'
	end
	if t == "table" then
		if indent:len() > 4000 then return '"<deep>"' end
		local parts = {}
		if isSequence(value) then
			for i = 1, #value do
				parts[#parts + 1] = serialize(value[i], indent .. " ")
			end
		else
			local keys = {}
			for k in pairs(value) do keys[#keys + 1] = k end
			table.sort(keys, function(a, b)
				local ta, tb = type(a), type(b)
				if ta ~= tb then return ta < tb end
				return a < b
			end)
			for _, k in ipairs(keys) do
				local keyStr
				if type(k) == "number" then
					keyStr = "[" .. string.format("%.17g", k) .. "]"
				elseif type(k) == "string" then
					keyStr = "[" .. escapeStr(k) .. "]"
				else
					keyStr = '["<?nonprim>"]'
				end
				parts[#parts + 1] = keyStr .. "=" .. serialize(value[k], indent .. " ")
			end
		end
		return "{" .. table.concat(parts, ",") .. "}"
	end
	return '"<?>'
end

function DL.serialize(value)
	return serialize(value, "")
end

-- ---------------------------------------------------------------- canonical rebuild (from vm/data.lua)

function DL.rebuild(shards, count, root)
	local tables = {}
	for i = 1, count do tables[i] = {} end
	for i = 1, #shards do
		local shard = shards[i]
		for j = 1, #shard do
			local record = shard[j]
			local value = record[3]
			if record[4] then value = tables[value] end
			tables[record[1]][record[2]] = value
		end
	end
	return tables, root
end

-- ---------------------------------------------------------------- instrumented run

-- Run a Lua 5.1 source string in a stub environment, capturing the VM data
-- reconstruction call (shards, count, root). The shards are deep-copied at
-- call time (the real rebuild destroys its input) and the proto graph is
-- rebuilt with the canonical rebuild implementation.
function DL.captureVmData(source)
	local stubEnv = {
		print = function() end,
		io = setmetatable({}, { __index = function() return function() end end }),
		os = { time = function() return 0 end, clock = function() return 0 end, date = function() return "" end,
			getenv = function() return nil end },
		string = string, math = math, table = table,
		pairs = pairs, ipairs = ipairs, next = next, unpack = unpack, select = select,
		tonumber = tonumber, tostring = tostring, type = type, rawget = rawget, rawset = rawset,
		setmetatable = setmetatable, getmetatable = getmetatable, setfenv = setfenv, getfenv = getfenv,
		pcall = pcall, xpcall = xpcall, error = error, assert = assert, loadstring = loadstring,
		collectgarbage = function() return 0 end,
		newproxy = newproxy,
	}
	stubEnv._G = stubEnv

	local captured = nil
	local markedFunc = nil

	local function looksLikeShards(t)
		if type(t) ~= "table" then return false end
		local n = #t
		if n < 1 or n > 6 then return false end
		local recs = 0
		for i = 1, n do
			local shard = t[i]
			if type(shard) ~= "table" then return false end
			for j = 1, #shard do
				local rec = shard[j]
				recs = recs + 1
				if type(rec) ~= "table" or #rec < 3 or #rec > 4 then return false end
				if type(rec[1]) ~= "number" or type(rec[2]) ~= "number" then return false end
				local v = rec[3]
				local tv = type(v)
				if tv ~= "string" and tv ~= "number" and tv ~= "boolean" and tv ~= "nil" then return false end
				if #rec == 4 and rec[4] ~= 1 then return false end
				if #rec == 4 and tv ~= "number" then return false end
			end
		end
		return recs > 0
	end

	local function hook(ev)
		local info = debug.getinfo(2, "f")
		if not info or not info.func then return end
		if ev == "call" and not markedFunc then
			local n1, v1 = debug.getlocal(2, 1)
			local n2, v2 = debug.getlocal(2, 2)
			local n3, v3 = debug.getlocal(2, 3)
			local n4, v4 = debug.getlocal(2, 4)
			if v4 ~= nil then return end
			if type(v1) == "table" and looksLikeShards(v1) and type(v2) == "number" and type(v3) == "number" then
				markedFunc = info.func
				-- deep copy now: the real rebuild consumes/destroys the shards
				local copy = {}
				for i = 1, #v1 do
					local shard = v1[i]
					local cs = {}
					for j = 1, #shard do
						local rec = shard[j]
						cs[j] = { rec[1], rec[2], rec[3], rec[4] }
					end
					copy[i] = cs
				end
				captured = { count = v2, root = v3, shardsCopy = copy, tables = nil }
			end
		elseif ev == "return" and captured and captured.shardsCopy and not captured.tables then
			-- rebuild ourselves from the deep-copied shards (tail calls hide the
			-- callee frame at return events, so do it once after the run)
			local okR, graph, rootId = pcall(DL.rebuild, captured.shardsCopy, captured.count, captured.root)
			if okR then
				captured.tables = graph
				captured.rootId = rootId
			end
			captured.shardsCopy = nil
		end
	end

	debug.sethook(hook, "cr")
	local chunk, err = loadstring(source, "=@obfuscated")
	if not chunk then
		debug.sethook()
		error("failed to load obfuscated source: " .. tostring(err))
	end
	setfenv(chunk, stubEnv)
	local ok, rerr = pcall(chunk)
	-- ensure rebuild happens even without a matching return event
	if captured and captured.shardsCopy and not captured.tables then
		local okR, graph, rootId = pcall(DL.rebuild, captured.shardsCopy, captured.count, captured.root)
		if okR then
			captured.tables = graph
			captured.rootId = rootId
		end
	end
	debug.sethook()
	return captured, ok, rerr
end

return DL
