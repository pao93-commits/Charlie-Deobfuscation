--!nocheck
-- Standalone repro of the dumpAll jsonValue failure on captured table shapes.
local function escJSON(s)
	return string.gsub(s, '[%c"\\]', function(c)
		return string.format('\\u%04x', string.byte(c))
	end)
end
local function fmtNum(n)
	if n ~= n then return '{"x":"nan"}' end
	if n == math.huge then return '{"x":"inf"}' end
	if n == -math.huge then return '{"x":"-inf"}' end
	return string.format('%.17g', n)
end
local __PID = {}
local function tidOf(t) return math.floor(tostring(t):match("0x%x+") or 0) end
local function addString(s) end

local jsonValue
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
		local ks, vs, maxk = {}, {}, 0
		for i, x in v do
			if type(i) == "number" and i % 1 == 0 and i >= 1 then
				ks[#ks + 1] = i
				vs[#vs + 1] = x
				if i > maxk then maxk = i end
			end
		end
		if maxk > 0 then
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
					.. '],"arrv":[' .. table.concat(vv, ",") .. (trunc and '],"arrtrunc":true' or '"]')
			end
		end
		local kv = {}
		for k, x in v do
			if type(k) == "string" then
				kv[#kv + 1] = '"' .. escJSON(k) .. '":' .. jsonValue(x, depth + 1, seen)
			elseif type(k) == "number" and (k < 1 or k % 1 ~= 0) then
				kv[#kv + 1] = '"n' .. fmtNum(k) .. '":' .. jsonValue(x, depth + 1, seen)
			end
		end
		if #kv > 0 then parts[#parts + 1] = '"kv":{' .. table.concat(kv, ",") .. "}" end
		if #parts > 0 then
			return string.format('{"t":%d,%s}', id, table.concat(parts, ","))
		end
		return string.format('{"t":%d}', id)
	end
	if tv == "buffer" then return '{"b":"' .. "00" .. '"}' end
	if tv == "function" then return '{"lf":1}' end
	return '{"x":"other"}'
end

-- Case A: huge sparse key (handler-table style [2^31])
local a = {}
a[2147483648] = 42
a[1] = "x"
print("A len:", #jsonValue(a, 0, {}))

-- Case B: dense 100k
local b = table.create(100000)
for i = 1, 100000 do b[i] = i end
print("B len:", #jsonValue(b, 0, {}))

-- Case C: table whose iteration yields number-as-key-with-meta chain (proxy table)
local real = {10, 20, 30}
local proxy = setmetatable({}, {
	__index = real,
	__pairs = nil,
})
print("C len:", #jsonValue(proxy, 0, {}))

-- Case D: table with a __len metamethod that returns a number (mimic VM state object)
local d = setmetatable({1,2,3}, { __len = function() return 999 end })
print("D len:", #jsonValue(d, 0, {}))

-- Case E: get length of number (mimic exact error): # applied to number
local ok, err = pcall(function() return #("x" and 5) end)
print("E:", ok, err)

-- Case F: sparse 1M keys
local f = {}
for i = 1, 1000000, 2 do f[i] = i end
print("F len:", #jsonValue(f, 0, {}))
print("ALL OK")
