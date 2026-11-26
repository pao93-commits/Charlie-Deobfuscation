-- Deobfuscated by ccjvwsod on Discord
-- Detected obfuscation: Luraph v15
-- Local names are inferred from use (the original names are not in the bytecode)

local v = identifyexecutor or getexecutorname

if v then
	local ok, result = pcall(v)

	if ok and result then
		local str = tostring(result):lower()
		if str:find("solara") or str:find("xeno") then
			game:GetService("Players").LocalPlayer:Kick("EXECUTOR NOT SUPPORTED [PLEASE DON'T GET MAD THIS IS SOLARA/XENO'S FAULT]")
			return
		end
	end
end

local str = "https://raw.githubusercontent.com/seltonmt012/sel01-rbx/main/"
local str2 = "sel01/"
game:GetService("Players")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local sel = _G.__SEL
local n = (sel and sel.gen or 0) + 1

local function fn()
	local selTp = _G.__SEL_TP

	if type(selTp) ~= "string" and getgenv then
		local ok, result = pcall(getgenv)

		if ok and type(result) == "table" then
			selTp = result.__SEL_TP
		end
	end

	if type(selTp) == "string" then
		return selTp
	end

	local ok, result = pcall(function()
		if not (isfile and readfile and isfile("selux-queue.txt")) then
			return nil
		end
		return readfile("selux-queue.txt")
	end)

	if ok and type(result) == "string" then
		return (string.gsub(result, "%s", ""))
	end
	return nil
end

local function fn2()
	_G.__SEL_TP = nil

	if getgenv then
		pcall(function()
			getgenv().__SEL_TP = nil
		end)
	end

	pcall(function()
		if delfile then
			delfile("selux-queue.txt")
		elseif writefile then
			writefile("selux-queue.txt", "")
		end
	end)
end

local fn3 = writefile or function()
end

local v2 = readfile

local fn4 = isfile or function()
	return false
end

local fn5 = isfolder or function()
	return true
end

local fn6 = makefolder or function()
end

local queueOnTeleport = queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport
local queueOnTeleport2

if queueOnTeleport then
	queueOnTeleport2 = queueOnTeleport
else
	queueOnTeleport2 = fluxus and fluxus.queue_on_teleport
end

local v3 = fn()

if v3 == "" then
	v3 = nil
end

local flag = v3 ~= nil
fn2()

local function fn7(arg, arg2)
	print("[sel01] " .. arg)

	pcall(function()
		StarterGui:SetCore("SendNotification", { Title = "sel01", Text = arg, Duration = arg2 or 4 })
	end)
end

local function fn8(arg)
	local ok, result = pcall(function()
		return game:HttpGet(arg, false)
	end)

	if ok and type(result) == "string" and #result > 0 then
		return result
	end
	local request_ = syn and syn.request or http and http.request or http_request or request

	if request_ then
		local ok2, result2 = pcall(request_, { Url = arg, Method = "GET" })
		if ok2 and type(result2) == "table" and result2.StatusCode == 200 then
			return result2.Body
		end
	end

	return nil
end

local function fn9(arg)
	if not fn5("sel01/") then
		fn6("sel01/")
	end

	local str3 = str2 .. arg:gsub("/", "_")
	local v4 = fn8(str .. arg .. "?t=" .. tostring(os.time()))
	if v4 then
		pcall(fn3, str3, v4)
		return v4, "net"
	end

	if fn4(str3) and v2 then
		local ok, result = pcall(v2, str3)
		if ok and result and #result > 0 then
			return result, "cache"
		end
	end

	return nil
end

local function fn10(arg, arg2)
	local chunk, v4 = loadstring(arg, "@" .. arg2)
	if not chunk then
		return nil, v4
	end
	return chunk
end

local function fn11(arg)
	local ok, result = pcall(function()
		if not (fn4 and v2 and fn4(arg)) then
			return nil
		end
		local v4 = v2(arg)
		if type(v4) ~= "string" then
			return nil
		end
		return (string.gsub(v4, "%s", ""))
	end)

	if not ok then
		return nil
	end
	return result
end

local flag2 = false
local txt = fn11("selux-autoload.txt")

if type(txt) == "string" then
	local v4 = string.lower(txt)
	flag2 = v4 == "1" or v4 == "on" or v4 == "true"
end

local flag3 = false

local function fn12(arg)
	if type(arg) ~= "table" then
		return nil
	end
	local tbl = {}

	if type(arg.places) == "table" then
		for _, place in ipairs(arg.places) do
			local num = tonumber(place)

			if num then
				tbl[#tbl + 1] = string.format("%d", num)
			end
		end
	end

	local detect = type(arg.detect) == "string" and arg.detect or ""
	if #tbl == 0 and detect == "" then
		return nil
	end
	return "local P = {" .. table.concat(tbl, ",") .. "}\n" .. "local function belongs()\n" .. "for _, id in ipairs(P) do if id == game.PlaceId then return true end end\n" .. "local ok, r = pcall(function()\n" .. detect .. "\nend)\nreturn ok and r == true\nend\n"
end

local function fn13(arg)
	if flag3 or not queueOnTeleport2 then
		return
	end
	flag3 = true
	local alias

	if type(arg) == "table" and type(arg.alias) == "string" and arg.alias ~= "" then
		alias = arg.alias
	else
		local flag4 = type(arg) == "string" and arg ~= ""
		alias = "*"

		if flag4 then
			alias = arg
		end
	end

	local str3 = string.format("_G.__SEL_TP = %q; pcall(function() getgenv().__SEL_TP = %q end); pcall(function() writefile(%q, %q) end); loadstring(game:HttpGet(%q))()", alias, alias, "selux-queue.txt", alias, str .. "loader.lua")
	local flag4 = not flag2 and fn12(arg) or nil

	if flag4 then
		str3 = "task.spawn(function()\n" .. flag4 .. "local hit = false\n" .. "for _ = 1, 20 do if belongs() then hit = true break end task.wait(1) end\n" .. "if not hit then return end\n" .. str3 .. "\nend)"
	end

	pcall(queueOnTeleport2, str3)
end

if flag2 then
	fn13()
end

local json, v4 = fn9("index.json")

if not json then
	fn7("index.json unreachable and no cache - nothing loaded", 8)
	return
end

local ok, result = pcall(function()
	return HttpService:JSONDecode(json)
end)

if not ok or type(result) ~= "table" or type(result.games) ~= "table" then
	fn7("index.json is not valid JSON", 8)
	return
end

local v5 = nil

local function fn14()
	if v5 then
		return v5
	end
	local ui = result.ui or "lib/ui-template.lua"
	local v6 = fn9(ui)
	if not v6 then
		return nil
	end
	pcall(fn3, "ui-template.lua", v6)
	local v7 = fn10(v6, ui)
	if not v7 then
		return nil
	end
	local ok2, result2 = pcall(v7)

	if ok2 and type(result2) == "table" then
		v5 = result2
	end

	return v5
end

local function fn15(arg)
	if type(arg.places) ~= "table" then
		return false
	end

	for _, place in ipairs(arg.places) do
		local placeId = game.PlaceId
		if tonumber(place) == placeId then
			return true
		end
	end

	return false
end

local function fn16(arg)
	if type(arg.detect) ~= "string" or arg.detect == "" then
		return false
	end
	local v6 = fn10("return function() " .. arg.detect .. " end", "detect:" .. tostring(arg.alias))
	if not v6 then
		return false
	end
	local ok2, result2 = pcall(v6)
	if not ok2 or type(result2) ~= "function" then
		return false
	end
	local ok3, result3 = pcall(result2)
	return ok3 and result3 == true
end

local function fn17()
	for _, game_ in ipairs(result.games) do
		if fn15(game_) then
			return game_, "place"
		end
	end

	for _, game_ in ipairs(result.games) do
		if fn16(game_) then
			return game_, "detect"
		end
	end

	return nil
end

local function fn18(arg)
	local str3 = tostring(arg):lower()

	for _, game_ in ipairs(result.games) do
		if tostring(game_.alias):lower() == str3 then
			return game_
		end
	end

	for _, game_ in ipairs(result.games) do
		if tostring(game_.name):lower():find(str3, 1, true) then
			return game_
		end
	end

	return nil
end

local function fn19()
	local key = result.key
	if type(key) ~= "table" then
		return nil
	end

	if type(key.api) ~= "string" or key.api == "" then
		return nil
	end
	return key
end

local function fn20()
	local ok2, result2 = pcall(function()
		return game:GetService("RbxAnalyticsService"):GetClientId()
	end)

	if ok2 and type(result2) == "string" and #result2 > 4 then
		return result2
	end

	local ok3, result3 = pcall(function()
		return gethwid and gethwid()
	end)

	if ok3 and type(result3) == "string" and #result3 > 4 then
		return result3
	end
	return "fallback-" .. tostring(game.PlaceId)
end

local function fn21()
	local txt2 = fn11("selux-key.txt")
	if type(txt2) ~= "string" or txt2 == "" then
		return nil
	end
	local v6, v7 = string.match(txt2, "^([^;]+);?(%d*)$")
	if not v6 or v6 == "" then
		return nil
	end
	return v6, tonumber(v7) or 0
end

local function fn22(arg, arg2)
	pcall(fn3, "selux-key.txt", tostring(arg) .. ";" .. tostring(arg2 or 0))
end

local function fn23(arg)
	local ok2, result2 = pcall(function()
		return HttpService:UrlEncode(tostring(arg))
	end)

	if ok2 then
		return result2
	end
	return tostring(arg)
end

local function fn24(arg)
	local v6 = fn19()
	if not v6 then
		return false, "no key config in the registry"
	end
	local v7 = fn8(v6.api .. "/redeem?k=" .. fn23(arg) .. "&h=" .. fn23(fn20()))
	if not v7 then
		return false, "key server unreachable"
	end

	local ok2, result2 = pcall(function()
		return HttpService:JSONDecode(v7)
	end)

	if not ok2 or type(result2) ~= "table" then
		return false, "bad reply from key server"
	end

	if result2.ok then
		return true, tonumber(result2.expires) or 0
	end
	return false, tostring(result2.error or "invalid key")
end

local v6 = nil

local function fn25(arg, arg2)
	local v7 = fn19()
	local v8 = fn14()
	if not v8 or not v7 then
		fn7("key required for " .. tostring(arg.alias) .. " - " .. tostring(arg2), 12)
		return
	end

	if v6 then
		pcall(function()
			v6:Destroy()
		end)
	end

	local v9 = v8.Window({
		name = "SeluxKeyPanel",
		title = "SE",
		accentTitle = "LUX",
		subtitle = "key",
		badge = "🔑",
		width = 820,
		height = 582,
	})

	v6 = v9
	local key = v9:Page("KEY", v8.icon.shield)
	key:Card(string.upper(tostring(arg.name or arg.alias)), 0):Accent():Label("Dieses Skript ist geschützt. Hol dir einen Key über einen der " .. "beiden Links, füg ihn unten ein und drück EINLÖSEN. Ein Key gilt " .. tostring(v7.hours or 4) .. " Stunden und schaltet ALLE geschützten Skripte frei.")
	local v10 = key:Card("STATUS", 0):Readout(4)

	local function fn26(arg3, arg4)
		pcall(function()
			local v11 = v10
			local set = v11.set
			local tbl = {}
			local v12 = arg4
			local str3

			if arg4 then
				str3 = v12
			else
				str3 = ""
			end

			tbl[1] = arg3
			tbl[2] = str3
			tbl[3] = ""
			tbl[4] = ""
			set(v11, tbl)
		end)
	end

	fn26(arg2 and "  " .. arg2 or "  Kein gültiger Key gefunden.")
	local v11 = key:Card("SCHRITT 1 - KEY HOLEN", 1)
	local v12 = ipairs
	local links = type(v7.links) == "table" and v7.links or {}

	for _, link in v12(links) do
		if type(link) == "table" and type(link.url) == "string" then
			v11:Button(tostring(link.label or "LINK"), function()
				local v13 = v8.openUrl(link.url)
				fn26("  " .. tostring(link.label) .. " geöffnet (" .. tostring(v13) .. ")", v13 == "clipboard" and "  Link liegt in der Zwischenablage - im Browser einfügen." or "")
			end)
		end
	end

	local v13 = key:Card("SCHRITT 2 - EINLÖSEN", 2)
	local v14 = v13:Input("SELUX-XXXXX-XXXXX-XXXXX")

	v13:Button("EINLÖSEN", function()
		local v15 = string.gsub(tostring(v14.get and v14.get() or ""), "%s", "")
		if v15 == "" then
			fn26("  Bitte erst den Key einfügen.")
			return
		end
		fn26("  Prüfe...")
		local v16, v17 = fn24(v15)
		if not v16 then
			fn26("  Abgelehnt: " .. tostring(v17))
			return
		end
		fn22(v15, v17)
		fn26("  Key angenommen. Skript wird geladen...")

		task.delay(0.4, function()
			pcall(function()
				v9:Destroy()
			end)

			v6 = nil

			if _G.__SEL and _G.__SEL.loadGame then
				_G.__SEL.loadGame(arg, "key")
			end
		end)
	end, v8.theme.good)

	v13:Button("Key vergessen", function()
		pcall(function()
			if delfile and fn4 and fn4("selux-key.txt") then
				delfile("selux-key.txt")
			end
		end)

		pcall(fn3, "selux-key.txt", "")
		fn26("  Gespeicherter Key gelöscht.")
	end, v8.theme.bad)

	pcall(function()
		v9:Home()
	end)

	v9:Refresh()
end

local function fn26(game_, arg)
	if type(game_) == "string" then
		local v7 = fn18(game_)
		if not v7 then
			fn7("no game called '" .. game_ .. "' in the registry", 6)
			return false
		end
		game_ = v7
	end

	if not game_ then
		return false
	end
	local v7, source

	if game_.paid then
		local v8 = fn19()
		if not v8 then
			fn7("'" .. tostring(game_.alias) .. "' is key-protected but the registry has no key config", 10)
			return false
		end
		local v9 = fn21()
		if not v9 then
			fn25(game_, "Kein Key gespeichert.")
			return false
		end
		local v10, v11 = fn24(v9)
		if not v10 then
			fn25(game_, tostring(v11))
			return false
		end
		v7 = fn8(v8.api .. "/s?a=" .. fn23(game_.alias) .. "&k=" .. fn23(v9) .. "&h=" .. fn23(fn20()))
		local flag4 = not v7 or #v7 < 32
		source = "key"
		if flag4 then
			fn25(game_, "Key server lieferte nichts.")
			return false
		end
	else
		v7, source = fn9(game_.file)
	end

	if not v7 then
		fn7("could not fetch " .. tostring(game_.file), 8)
		return false
	end
	fn14()
	_G.__SEL.game = game_
	_G.__SEL.source = source

	if not game_.noqueue then
		fn13(game_)
	end

	local v8, v9 = fn10(v7, game_.file)

	if not v8 then
		fn7("syntax error in " .. game_.file .. ": " .. tostring(v9), 10)
		warn("[sel01] " .. tostring(v9))
		return false
	end

	fn7((game_.name or game_.alias) .. "  (" .. (arg or "manual") .. ", " .. source .. ")")
	local ok2, result2 = pcall(v8)

	if not ok2 then
		fn7("crashed: " .. tostring(result2), 10)
		warn("[sel01] " .. tostring(result2))
		return false
	end

	return true
end

local function fn27()
	fn7("no script for place " .. game.PlaceId .. " - pick one manually", 10)
	print("[sel01] _G.__SEL.load(\"alias\"):")

	for _, game_ in ipairs(result.games) do
		print(string.format("  %-14s %s", game_.alias or "?", game_.name or ""))
	end
end

local function fn28()
	local v7 = fn14()
	if not v7 or type(v7.Window) ~= "function" then
		return false
	end

	if _G.__SEL.pickerWindow then
		pcall(function()
			_G.__SEL.pickerWindow:Destroy()
		end)
	end

	local v8 = v7.Window({ title = "SEL", accentTitle = "01", subtitle = "seltonmt", badge = "☰", width = 760, height = 520 })
	local hub = v8:Page("HUB", v7.icon and v7.icon.list or nil)
	local place = hub:Card("PLACE", 1)
	place:Label("place " .. tostring(game.PlaceId))
	place:Label("no script registered for this game")

	place:Button("Re-check", function()
		local v9, v10 = fn17()

		if v9 then
			v8:Destroy()
			fn26(v9, v10)
		end
	end)

	local scripts = hub:Card("SCRIPTS", 2)

	for _, game_ in ipairs(result.games) do
		local warn_ = game_.status == "wip" and v7.theme.warn or nil

		scripts:Button(game_.name or game_.alias, function()
			v8:Destroy()
			_G.__SEL.pickerWindow = nil
			fn26(game_, "forced")
		end, warn_)
	end

	local str3 = "   " .. #result.games .. " scripts"
	v8:SetStatus("place " .. tostring(game.PlaceId) .. str3)
	v8:Refresh()
	_G.__SEL.pickerWindow = v8
	return true
end

local function fn29()
	local ok2, result2 = pcall(fn28)
	local flag4 = not ok2

	if flag4 or not result2 then
		fn27()
	end

	if flag4 then
		warn("[sel01] picker: " .. tostring(result2))
	end
end

_G.__SEL = {
	gen = n,
	base = str,
	index = result,
	hubVersion = result.version,
	indexFrom = v4,
	ui = nil,
	game = nil,
	fetch = fn9,
	load = function(arg)
		return fn26(arg, "manual")
	end,
	loadGame = fn26,
	key = {
		read = fn21,
		redeem = fn24,
		hwid = fn20,
		panel = fn25,
		forget = function()
			pcall(fn3, "selux-key.txt", "")
		end,
	},
	list = function()
		local tbl = {}

		for _, game_ in ipairs(result.games) do
			tbl[#tbl + 1] = string.format("%-14s %s", game_.alias or "?", game_.name or "")
		end

		return table.concat(tbl, "\n")
	end,
	autoStart = flag2,
	viaQueue = flag,
	from = v3,
	setAutoStart = function(arg)
		local autoStart = arg and true or false

		pcall(function()
			fn3("selux-autoload.txt", autoStart and "1" or "0")
		end)

		_G.__SEL.autoStart = autoStart
		fn7("Auto-Start in neuen Spielen: " .. (autoStart and "AN" or "AUS"), 4)
		flag2 = autoStart

		if autoStart then
			fn13(_G.__SEL.game)
		end

		return autoStart
	end,
	reload = function()
		local v7 = fn8(str .. "loader.lua?t=" .. tostring(os.time()))

		if v7 then
			local v8 = fn10(v7, "loader.lua")
			if v8 then
				return v8()
			end
		end

		fn7("reload failed", 6)
	end,
	picker = fn29,
}

setmetatable(_G.__SEL, { __index = function(arg, arg2)
	if arg2 == "ui" then
		return fn14()
	end
	return nil
end })

local v7, v8 = fn17()

if not (function()
	if not flag then
		return true
	end

	if flag2 then
		return true
	end
	return v7 ~= nil and v3 ~= nil and v3 ~= "" and tostring(v7.alias) == v3
end)() then
	local name

	if v7 then
		name = v7.name or v7.alias
	else
		name = v7
	end

	print("[sel01] auto-start is off - " .. tostring(name or "no script") .. " not started.")
	print("[sel01] run the loader line to start it here, or turn auto-start on:")
	print("[sel01]   _G.__SEL.setAutoStart(true)   (or the switch behind the mark in the panel)")
elseif v7 then
	fn26(v7, v8)
else
	local universal = fn18("universal")

	if not (universal and fn26(universal, "fallback")) then
		fn29()
	end
end
