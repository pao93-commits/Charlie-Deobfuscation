--!nocheck
-- fp_battery.luau -- environment fingerprint answer battery.
-- Runs inside the fake Roblox env; prints one key=value per line.
-- Both harnesses (ours and Tweety0ff's) run this unchanged; outputs are diffed.

local function out(k, ...)
	local parts = {}
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		local t = typeof and typeof(v) or type(v)
		if t == "number" then
			parts[#parts + 1] = string.format("%.17g", v)
		elseif t == "string" then
			parts[#parts + 1] = string.format("%q", v):gsub("[%c]", function(c) return string.format("\\%03d", string.byte(c)) end)
		elseif t == "buffer" then
			local hx = ""
			for j = 0, math.min(buffer.len(v), 64) - 1 do hx = hx .. string.format("%02x", buffer.readu8(v, j)) end
			parts[#parts + 1] = "buf:" .. hx
		elseif t == "Instance" or t == "table" or t == "userdata" then
			local cn = ""
			local okc, cls = pcall(function() return v.ClassName end)
			if okc then cn = tostring(cls) end
			parts[#parts + 1] = t .. "(" .. cn .. ")"
		else
			local sv = tostring(v)
			if type(sv) ~= "string" then sv = "obj:" .. t end
			parts[#parts + 1] = sv
		end
	end
	print(k .. "=" .. table.concat(parts, ","))
end

local function sec(name, fn)
	local ok, err = pcall(fn)
	if not ok then print(name .. "_ERROR=" .. tostring(err):gsub("[%c]", function(c) return string.format("\\%03d", string.byte(c)) end)) end
end

-- 1. basics
out("version", _VERSION)
do
	local tg = typeof and typeof(game) or type(game)
	if type(tg) ~= "string" then tg = "n" .. type(tg) end
	print("typeofgame=" .. tg)
end
out("gcinfo", gcinfo ~= nil and gcinfo() > 0 or false)

-- 2. number formatting (tostring %.14g semantics)
out("fmt1", tostring(0.1), tostring(1 / 3), tostring(2 ^ 70))
out("fmt2", tostring(-2 ^ 63), tostring(123456789012345678))
out("fmt3", tostring(0 / 0), tostring(1 / 0), tostring(-1 / 0), tostring(-0.0))
out("fmt4", tostring(1e15), tostring(1e16), tostring(1e-5), tostring(100))
out("fmt5", string.format("%.14g", 0.1), string.format("%.17g", 0.1), string.format("%g", 1e300))
out("fmt6", math.floor(-0.5), math.ceil(-0.5), math.abs(-0.0), math.round(2.5), math.round(-2.5))

-- 3. bit32 behavior
out("bit32", bit32.lshift(1, 31), bit32.band(-1, 255), bit32.bor(1, 2), bit32.bnot(0),
	bit32.bxor(-1, 255), bit32.rshift(-1, 1), bit32.lrotate(1, 31), bit32.rrotate(1, 1),
	bit32.countlz(255), bit32.countrz(128), bit32.countlz(0), bit32.countrz(0))
out("bit32neg", bit32.lshift(-1, 33), bit32.band(2 ^ 31, 2 ^ 31), bit32.replace(5, 1, 0))

-- 4. string library
out("str", string.byte("A"), ("abc"):sub(-2), ("abc"):rep(2, "-"))
out("strfind", ("hello world"):find("o w"), ("abc"):match("b"))
out("strgsub", ("aaa"):gsub("a", "b"))
out("strfmt", ("%d|%s|%5.2f|%x"):format(-42, "hi", 3.14159, 255))
out("strpack", string.pack("i4", -1), string.pack("<i2", 258))
out("strunpack", string.unpack("i4", string.pack("i4", -12345)))
out("strchar", string.char(72, 105), ("x"):byte())
out("strsplit", ("a,b,c"):gsub(",", ";"))
out("strlower", ("AbC"):lower(), ("AbC"):upper())
out("strlen", ("héllo"):len(), #"héllo")

-- 5. buffer library
local b = buffer.create(16)
buffer.writeu8(b, 0, 255)
buffer.writeu8(b, 1, 128)
buffer.writeu16(b, 2, 65535)
buffer.writeu32(b, 4, 4294967295)
buffer.writei32(b, 8, -2147483648)
buffer.writef32(b, 12, 0.5)
out("buf1", buffer.len(b), buffer.readu8(b, 0), buffer.readu8(b, 1), buffer.readu16(b, 2))
out("buf2", buffer.readu32(b, 4), buffer.readi32(b, 8), buffer.readf32(b, 12))
out("buf3", pcall(buffer.writebits, b, 100, 5, 21), pcall(buffer.readbits, b, 100, 5))
local b2 = buffer.fromstring("ABC")
out("buf4", buffer.len(b2), buffer.readstring(b2, 0, 3))
local b3 = buffer.create(8)
local okcopy = pcall(buffer.copy, b3, 0, b2, 0, 3)
out("buf4b", okcopy, buffer.tostring(b3))
local okfill = pcall(buffer.fill, b3, 0, 3, 65)
out("buf6", okfill, buffer.tostring(b3))
out("buf7", pcall(buffer.readu8, b, 16))
out("buf8", pcall(buffer.create, -1))
out("buf9", pcall(buffer.create, 0 / 0))

-- 14. error message formats (Luraph hashes pcall error strings)
out("err1", select(2, pcall(buffer.readu8, buffer.create(4), 100)))
out("err2", select(2, pcall(string.rep, "x", -1)))
out("err3", select(2, pcall(function() local t = nil return t.x end)))
out("err4", select(2, pcall(function() return 1 + {} end)))
out("err5", select(2, pcall(Vector2.new, "a", "b")))
out("err6", select(2, pcall(buffer.create, "x")))
out("err7", select(2, pcall(math.floor, "x")))
out("err8", select(2, pcall(string.sub, 1, 1)))
out("err9", select(2, pcall(buffer.writeu8, b, 100, 1)))
out("err10", select(2, pcall(function() return bit32.lshift("a", 1) end)))

-- 13. library table iteration order (Luraph hashes pairs() order)
local function keys(t)
	local a = {}
	for k in pairs(t) do a[#a + 1] = tostring(k) end
	return table.concat(a, "|")
end
out("pairs_bit32", keys(bit32))
out("pairs_string", keys(string))
out("pairs_buffer", keys(buffer))
out("pairs_math", keys(math))
out("pairs_table", keys(table))
out("pairs_task", keys(task))
out("pairs_utf8", keys(utf8))
out("pairs_coroutine", keys(coroutine))
out("pairs_os", keys(os))
out("pairs_vector", keys(vector))
out("pairs_globals", (function()
	local a, n = {}, 0
	for k in pairs(getfenv()) do
		n += 1
		if n <= 40 then a[#a + 1] = tostring(k) end
	end
	return table.concat(a, "|")
end)())
out("pairs_randommt", keys(getmetatable(Random.new()) or {}))

-- 15. tostring of functions / libs
do
	local t1, t2 = tostring(bit32.bxor), tostring(print)
	if type(t1) ~= "string" then t1 = "nonstring" end
	if type(t2) ~= "string" then t2 = "nonstring" end
	print("tostr=" .. t1:gsub("0x%x+", "PTR") .. "," .. t2:gsub("0x%x+", "PTR"))
end
out("typeofns", typeof(print), typeof(bit32.bxor), typeof(game.GetService))
out("pcallerr", pcall(error, "E1"))
out("pcallerr2", select(2, pcall(function() error({ code = 5 }) end)).code)

-- 6. float32/vector surface (risky: their env may lack members)
sec("v2", function()
	local v2 = Vector2.new(1.5, 2.5)
	out("v2", v2.X, v2.Y, v2.Magnitude, tostring(v2))
	out("v2unit", Vector2.new(3, 4).Unit.X, Vector2.new(3, 4).Unit.Y)
	out("v23", Vector2.new(1.5, 2.5, 3.5))
	out("v2zero", Vector2.new().X, Vector2.new(0, 0):Lerp(Vector2.new(10, 20), 0.25))
end)
sec("v3", function()
	local v3 = Vector3.new(1, 2, 3)
	out("v3", v3.X, v3.Y, v3.Z, v3.Magnitude, typeof(v3))
	out("v3unit", Vector3.new(1, 2, 3).Unit.X, Vector3.new(1, 2, 3).Unit.Z)
	out("v3ops", (v3 * 2).X, (v3 + v3).Z, v3:Dot(Vector3.new(4, 5, 6)), v3:Cross(Vector3.new(4, 5, 6)).Y)
	out("v3str", tostring(Vector3.new(1.25, 2.5, 3.75)))
	out("vlibabs", vector.abs(Vector3.new(-1, 2, -3)).X, vector.floor(Vector3.new(1.7, -1.2, 0.5)).Y)
	out("vlibmin", vector.min(Vector3.new(1, 5, 3), Vector3.new(2, 2, 2)).Y, vector.max(Vector3.new(1, 5, 3), Vector3.new(2, 2, 2)).Y)
	out("vzero", Vector3.zero.X, Vector3.one.Y, Vector2.zero.X, Vector2.one.Y)
end)
sec("math", function()
	out("math", math.log(-1), math.sqrt(-1), math.huge, math.pi, math.exp(1))
	out("math2", math.clamp(5, 0, 3), math.sign(-7), math.round(0.5), math.modf(-3.7))
	out("math3", math.sin(0), math.cos(0), math.atan2(1, 1), math.log(8, 2))
	out("math4", math.min(1, 2, 3), math.max(1, 2, 3), math.noise(0.5, 0.5))
end)
sec("rng", function()
	local r1 = Random.new(42)
	out("rng1", r1:NextInteger(1, 100), r1:NextInteger(1, 100))
	out("rng2", r1:NextNumber(), r1:NextNumber(0, 1), r1:NextNumber(-1, 1))
	local r2 = Random.new(-1)
	out("rng3", r2:NextInteger(-100, 100))
	local rv = Random.new(7)
	out("rng4", rv:NextVector2(-1, 1))
	out("rng5", rv:NextVector3(-1, 1))
	local rc = r1:Clone()
	out("rng6", rc:NextInteger(1, 100))
	out("rng7", pcall(function() return Random.new(42):NextInteger(5, 1) end))
	out("rng8", pcall(function() return Random.new():NextInteger(2 ^ 53, 2 ^ 53 + 10) end))
end)
sec("co", function()
	local co = coroutine.create(function() coroutine.yield(1) return 2 end)
	out("co1", coroutine.status(co), coroutine.resume(co))
	out("co2", coroutine.status(co), coroutine.resume(co), coroutine.status(co))
	out("co3", coroutine.running() ~= nil, coroutine.isyieldable())
	out("co4", typeof(coroutine.running()))
end)
sec("inst", function()
	Instance.new("Folder")
	local sg = Instance.new("ScreenGui")
	local fr = Instance.new("Frame")
	local p2d = Instance.new("Path2D")
	fr.Parent = sg
	p2d.Parent = fr
	out("inst1", p2d.Parent.ClassName, fr.Parent.ClassName)
	out("inst2", sg.Parent == nil, p2d.ClassName, fr.ClassName)
	out("inst3", game.Parent)
	out("inst4", workspace.Parent ~= nil, workspace.ClassName)
	out("inst5", p2d.Name ~= nil, fr.AbsolutePosition == nil)
end)
sec("p2d", function()
	local p2d = Instance.new("Path2D")
	out("p2dctrl", typeof(Path2DControlPoint.new(UDim2.new(0, 10, 0, 20))))
	out("p2dlen", p2d:GetLength())
	out("p2dpos", p2d:GetPositionOnCurve(0.5))
	out("p2dposarc", p2d:GetPositionOnCurveArcLength(5))
	out("p2dtan", p2d:GetTangentOnCurve(0.25))
	out("p2dtanarc", p2d:GetTangentOnCurveArcLength(3))
	local cpa = Path2DControlPoint.new(UDim2.new(0, 0, 0, 0))
	local cpb = Path2DControlPoint.new(UDim2.new(0, 100, 0, 50))
	out("p2dlerp", p2d:Lerp(cpa, cpb, 0.5))
end)
sec("misc", function()
	out("tick", type(tick))
	out("elapsed", type(elapsedTime))
	out("wait", type(wait), type(task))
	out("getfenv", type(getfenv(1)))
	out("setfenvok", pcall(setfenv, 1, getfenv(1)))
	out("typeofnum", typeof(1), typeof("s"), typeof(nil), typeof(true))
	out("unpack", unpack({ 1, 2, 3 }))
	out("tablepk", table.pack(1, 2).n, table.pack().n)
	out("tableclr", (function() local t = table.create(3, 7) table.clear(t) return next(t) == nil end)())
	out("tablefrz", typeof(table.freeze and table.freeze({}) or nil))
	out("newproxy", typeof(newproxy(true) and getmetatable(newproxy(true)) == nil))
	out("utf8", utf8.char(9731), utf8.len("a\xF0\x9F\x98\x80b"), utf8.codepoint("A"))
	out("select", select("#"), select("#", nil, nil), select(2, "a", "b", "c"))
	out("raw", rawequal(1, 1), rawlen("abcd") == nil)
	out("nextnil", next({}))
	out("tostringtb", tostring(setmetatable({}, { __tostring = function() return "MTS" end })))
	out("concat", 1 .. "" .. 2.5, ("x"):rep(3) .. "")
end)
