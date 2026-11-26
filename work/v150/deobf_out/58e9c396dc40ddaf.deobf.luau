-- Deobfuscated by deobf (dynamic trace)
-- source: 58e9c396dc40ddaf.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 296 statements recorded in 2.18s
-- URLs requested:
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/KeySystemV2.5.lua
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Get%20Key%20API.lua
--   https://sdkapi-public.luarmor.net/sync
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Example/FuncsV4.lua
-- remotes fired/invoked:
--   UpdateSpeed
--   SummerEventItemsShopRequestState
-- non-standard globals touched: script_key, load

-- [deobf] folded 44 repeated calls into 9 helper functions and 0 unrolled runs into loops
-- [deobf] removed 25 lines of the obfuscator's environment/anti-tamper probes
local function onAttributeChanged(value)
	local connection = value.AttributeChanged:Connect(function(attribute)
	end)

	connection:Disconnect()
end

onAttributeChanged(game)
onAttributeChanged(workspace)
local Folder = Instance.new("Folder")
onAttributeChanged(Folder)
Folder:GetChildren()
Folder:Destroy()
local Folder2 = Instance.new("Folder", Folder)
onAttributeChanged(Folder2)
Folder2.Name = "2049309042"
Folder:WaitForChild("2049309042")
Folder:Destroy()
Folder2:Destroy()
local HttpService = game:GetService("HttpService")
onAttributeChanged(HttpService)
local RunService = game:GetService("RunService")
onAttributeChanged(RunService)
task.wait()
game:IsLoaded()
-- loadstring() of 794 bytes: " \n  function LPH_NO_VIRTUALIZE(f) return f end;\n  function LPH_JIT_MAX(f) return f end;\n  function LPH_JIT(f) return f end;\n\n  function LPH_ENCNUM(n, ...) return n end;\n  function LPH_ENCSTR(s, ...) r"
-- isfile("SpeedHubX_Key.txt") -> false
local response = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/KeySystemV2.5.lua")
local KeySystemV25 = loadstring(response)()
local response2 = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Get%20Key%20API.lua")
loadstring(response2)()

local result4 = KeySystemV25.Load({
	Name = "Speed Hub X",
	Color = Color3.fromRGB(204, 33, 10),
	DiscordLink = "discord.gg/speedhubx",
	Icon = 136890595976124,
	Callback = function(arg)
		local result2 = arg:gsub("%s+", " ")
		local result3 = result2:gsub("^%s*(.-)%s*$", "%1")
		local response3 = http_request({ Method = "GET", Url = "https://sdkapi-public.luarmor.net/sync" })
		local data = HttpService:JSONDecode(response3.Body)
		tostring(result3) .. "_cfver1.0_" .. "e821edf60189009796fd23711192d93d" .. "_time_" .. ((1795635901 + data.st) - 1795635901):byte(1)
		-- [envlog] error: LPH:4655: LPH:4599: LPH:4487: LPH:4432: LPH:4413: Script:3: attempt to compare userdata < number
	end
})

result4.Explain("Keyless will be enabled every weekend.")

local function getResult(url)
	local response4 = game:HttpGet(url)
	local result5 = load(response4)
	local result6 = result5()
	return result6
end

local function onOnClientEvent(summerEventItemsShopShopUpdate)
	local connection7 = summerEventItemsShopShopUpdate.OnClientEvent:Connect(function()
		connection7:Disconnect()
	end)
end

local function onCharacterAdded(players)
	local connection10 = players.LocalPlayer.CharacterAdded:Connect(function(character)
		connection10:Disconnect()
	end)
end

local function helper()
	task.spawn(function()
	end)
end

local function getResult2(module2, arg, arg2)
	local result10 = module2.Get(arg, arg2)
	result10.GoldTreadmillActive = true
	return result10
end

local function getResult3(module2, arg, arg2)
	local result11 = getResult2(module2, arg, arg2)
	result11.DiamondTreadmillActive = true
	return result11
end

local function getResult4(module2, arg, arg2)
	local result12 = getResult3(module2, arg, arg2)
	result12.CandyTreadmillActive = true
	return result12
end

local function getResult5(module2, arg, arg2)
	local result13 = getResult4(module2, arg, arg2)
	result13.AdminTreadmillActive = true
	return result13
end

task.spawn(function(...)
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	Instance.new("VirtualInputManager")
	local Lighting = game:GetService("Lighting")
	local VirtualUser = game:GetService("VirtualUser")
	local CollectionService = game:GetService("CollectionService")
	local TeleportService = game:GetService("TeleportService")
	local CoreGui = game:GetService("CoreGui")
	local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	Players.LocalPlayer.Character:WaitForChild("Humanoid")
	Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local UpdateSpeed = Remotes:FindFirstChild("UpdateSpeed")
	local ShowWin = Remotes:FindFirstChild("ShowWin")
	local Packages = ReplicatedStorage:FindFirstChild("Packages")
	local remo = Packages:FindFirstChild("remo")
	local container = remo:FindFirstChild("container")
	local ClientState = ReplicatedStorage:FindFirstChild("ClientState")
	local module = require(ClientState)
	local result6 = getResult("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua")
	local result8 = getResult("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Example/FuncsV4.lua")

	task.spawn(function()
		_G.Speed_AntiAFK = true
		task.wait(600)
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
		task.wait(600)
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
		task.wait(600)
		-- [envlog] the statements above repeat forever (loop)
	end)

	local TweenService = game:GetService("TweenService")
	local ContextActionService = game:GetService("ContextActionService")
	local SummerEventItemsShopRequestState = container:WaitForChild("SummerEventItemsShop.RequestState")
	container:WaitForChild("SummerEventItemsShop.BuyCoins")
	local SummerEventItemsShopShopUpdate = container:WaitForChild("SummerEventItemsShop.ShopUpdate")
	onOnClientEvent(SummerEventItemsShopShopUpdate)
	container:WaitForChild("requestState")
	local stateUpdate = container:WaitForChild("stateUpdate")
	container:WaitForChild("claimQuest")
	onOnClientEvent(stateUpdate)
	local ItemAction = Remotes:WaitForChild("ItemAction")
	onOnClientEvent(ItemAction)
	local Config = ReplicatedStorage:WaitForChild("Config")
	require(Config)
	onCharacterAdded(Players)
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()

	local Window = result6:CreateWindow({
	Title = "Speed Hub X | 1.2.0 | discord.gg/speedhubx",
	Description = "",
	Key = "KZgN0t5pK6hBaqVLAMLg27aqXNDb8v",
	Key1 = "c9RkyXAjNpJc9u1fexvw1cbxYTWvMy",
	Key2 = "Xp8712WzbaRn8EtrLnXk8gDdzQB8jF",
	Key3 = "wixUQtibEtmkTQ7WpSFGq4YfBuqJQy",
	Key4 = "KbSf6UWZ6vndbgp8Vh9EHdM0dU8DFf",
	Key5 = "mP3tTRKYwhNKLkpFCdVuj922xqTgJp",
	Key6 = "heMGEmHXFUaiTaStAihwTfwgSJguUwQQxdE",
	Key7 = "khEXYXSHSJpDabFqudKJWEWbEyzXYgLmgTF",
	Key8 = "MLGkWCxxHaqhumMpSmpvJMuiUEpeqUAYvxN",
	SaveSystem = { Enable = true, File = "Plus1Speed" },
	["Tab Width"] = 130
})

	local Tab = Window:CreateTab({ Name = "Home", Icon = "rbxassetid://10734942198" })
	local Tab2 = Window:CreateTab({ Name = "Automation", Icon = "rbxassetid://10723407389" })
	local Tab3 = Window:CreateTab({ Name = "Shop", Icon = "rbxassetid://10734952479" })
	local Tab4 = Window:CreateTab({ Name = "Special", Icon = "rbxassetid://10709806995" })
	local Tab5 = Window:CreateTab({ Name = "Risk", Icon = "rbxassetid://10723374276" })
	local Tab6 = Window:CreateTab({ Name = "Misc", Icon = "rbxassetid://11447063791" })
	local Tab7 = Window:CreateTab({ Name = "Settings", Icon = "rbxassetid://10734950309" })
	local Section = Tab:AddSection("Discord", true)

	result8:Button(Section, "Discord Invite", "Copy invite link", function()
		setclipboard("https://discord.gg/speedhubx")
	end)

	local Section2 = Tab2:AddSection("Events", true)

	result8:Toggle(Section2, "Auto Collect Coins", "Collect Summer Coins Automatically", false, true, function()
	end)

	result8:Toggle(Section2, "Auto Claim Summer Quests", "Claim completed Summer Quests Automatically", false, true, function()
	end)

	local Section3 = Tab2:AddSection("Auto Win")
	Section3:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(Section3, "Select Win Amount", "", false, nil, { "" }, true, function()
		local LevelFrame = PlayerGui.SpeedGameUI.Frames:WaitForChild("LevelFrame")
		LevelFrame.ProgressBg.LevelText.Text:match("%d+")
	end)

	result8:Textbox(Section3, "Movement Speed", "", "150", true, function()
		-- [envlog] error: LPH:3505: Script:3: attempt to compare userdata <= number
	end)

	result8:Toggle(Section3, "Smart Speed", "Use Your Current Max Speed", false, true, function()
	end)

	result8:Textbox(Section3, "Loop Delay", "", "2", true, function()
	end)

	Section3:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(Section3, "Auto Win", "", false, true, function()
		local LevelFrame2 = PlayerGui.SpeedGameUI.Frames:WaitForChild("LevelFrame")
		LevelFrame2.ProgressBg.LevelText.Text:match("%d+")

		task.spawn(function()
			UpdateSpeed:FireServer("Walking")
			task.wait(0.1)
			UpdateSpeed:FireServer("Walking")
			task.wait(0.1)
			-- [envlog] the statements above repeat forever (loop)
		end)

		onOnClientEvent(ShowWin)
	end)

	local Section4 = Tab2:AddSection("Auto Rebirth")

	result8:Toggle(Section4, "Auto Rebirth", "", false, true, function()
	end)

	local Section5 = Tab2:AddSection("World Teleport")
	Section5:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(Section5, "World Selection", "", false, { "World 1", "World 2", "World 3", "World 4 (G2)" }, { "" }, true, function()
	end)

	Section5:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(Section5, "Auto Teleport World", "10s Before Teleport", false, true, function()
	end)

	local Section6 = Tab3:AddSection("Buy Trails")
	Section6:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(Section6, "Select Buy Trails", "", true, {
	"Green",
	"Blue",
	"Purple",
	"Red",
	"Rainbow",
	"Cosmic",
	"Void",
	"Supernova",
	"Godlike",
	"Divine",
	"Celestial",
	"Eternal",
	"Ascendant",
	"Transcendent"
}, {}, true, function()
	end)

	Section6:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(Section6, "Auto Buy Trails", "", false, true, function()
	end)

	local Section7 = Tab3:AddSection("Buy Aura")
	Section7:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(Section7, "Select Buy Aura", "", true, { "Glow", "Wind", "Water", "Fire", "Electric", "Chocolate", "Candy", "Storm", "Alphabet" }, {}, true, function()
	end)

	result8:Dropdown(Section7, "Select Buy Aura (Galaxy 2)", "", true, { "Orange", "Pink", "Cyan", "Yellow", "Caramel", "WhiteChocolate" }, {}, true, function()
	end)

	Section7:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(Section7, "Auto Buy Aura", "", false, true, function()
	end)

	result8:Toggle(Section7, "Auto Buy Aura (Galaxy 2)", "", false, true, function()
	end)

	local Section8 = Tab3:AddSection("Buy Items")
	Section8:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(Section8, "Select Buy Rarity", "", true, { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret" }, {}, true, function()
	end)

	Section8:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(Section8, "Auto Buy Items", "", false, true, function()
	end)

	local Section9 = Tab3:AddSection("Equip Items")

	result8:Toggle(Section9, "Auto Equip Best", "", false, true, function()
	end)

	local Section10 = Tab3:AddSection("Merge Items")

	result8:Toggle(Section10, "Auto Merge Items", "Merge 5 same items to upgrade tier", false, true, function()
	end)

	local lastSection2 = Tab3:AddSection("Summer Shop")
	lastSection2:AddSeperator({ " - [ Config ] - " })

	result8:Dropdown(lastSection2, "Select Buy Slot", "", true, { "Common", "Uncommon", "Rare", "Mysterious" }, {}, true, function()
	end)

	result8:Button(lastSection2, "Buy Selected (Coins)", "Buy one selected summer item with Summer Coins", function()
		SummerEventItemsShopRequestState:FireServer()
		task.wait(0.75)

		for i, v in ipairs(arg49) do
		end

		result6:SetNotification({ "SUMMER SHOP", "", "No selected slot in stock", 4, 0.5 })
	end)

	lastSection2:AddSeperator({ " - [ Toggle ] - " })

	result8:Toggle(lastSection2, "Auto Buy Summer Shop", "", false, true, function()
	end)

	local Section12 = Tab4:AddSection("Unlock Gamepass")
	Section12:AddSeperator({ " - [ Treadmill ] - " })

	result8:Toggle(Section12, "Gold Treadmill", "", false, true, function()
		module.Get = function(arg57, arg58)
			local result9 = module.Get(arg57, arg58)
			result9.GoldTreadmillActive = true
		end
	end)

	result8:Toggle(Section12, "Diamond Treadmill", "", false, true, function()
		module.Get = function(arg61, arg62)
			local result10 = getResult2(module, arg61, arg62)
			result10.DiamondTreadmillActive = true
		end
	end)

	result8:Toggle(Section12, "Candy Treadmill", "", false, true, function()
		module.Get = function(arg65, arg66)
			local result11 = getResult3(module, arg65, arg66)
			result11.CandyTreadmillActive = true
		end
	end)

	result8:Toggle(Section12, "Admin Treadmill", "", false, true, function()
		module.Get = function(arg69, arg70)
			local result12 = getResult4(module, arg69, arg70)
			result12.AdminTreadmillActive = true
		end
	end)

	Section12:AddSeperator({ " - [ Visuals ] - " })

	result8:Dropdown(Section12, "Select Visual Trail", "", false, {
	"Ascendant",
	"Bbno",
	"BbnoFace",
	"Blue",
	"Brazil",
	"Burger",
	"Canada",
	"Caramel",
	"Celestial",
	"Cosmic",
	"Cyan",
	"Divine",
	"Dollars",
	"Eternal",
	"Galaxy",
	"Godlike",
	"Green",
	"Infinity",
	"Larper",
	"Orange",
	"Pink",
	"Purple",
	"Rainbow",
	"Red",
	"Supernova",
	"Transcendent",
	"Void",
	"WhiteChocolate",
	"Yellow"
}, { "Green" }, true, function(arg71)
	end)

	result8:Toggle(Section12, "Equip Trails Visual", "Visual only for unowned trails", false, true, function()
		module.Get = function(arg75, arg76)
			local result13 = getResult5(module, arg75, arg76)
			arg71:find("Trail$")
			result13.EquippedTrail = arg71
			result13.Trail = arg71
		end
	end)

	result8:Dropdown(Section12, "Select Visual Aura", "", false, {
	"Alphabet",
	"Burger",
	"Candy",
	"Chocolate",
	"Cruz",
	"Darkness",
	"Dollars",
	"Electric",
	"Fire",
	"Glow",
	"Medal",
	"Splink",
	"Storm",
	"Water",
	"Wind"
}, { "Glow" }, true, function(arg77)
	end)

	result8:Toggle(Section12, "Equip Aura Visuals", "Visual only for unowned auras", false, true, function()
		module.Get = function(arg81, arg82)
			local result14 = getResult5(module, arg81, arg82)
			arg71:find("Trail$")
			result14.EquippedTrail = arg71
			result14.Trail = arg71
			arg77:find("Aura$")
			result14.EquippedAura = arg77
			result14.Aura = arg77
		end
	end)

	Section12:AddSeperator({ " - [ Sound ] - " })

	result8:Dropdown(Section12, "Select Sound Pack", "", false, {
	"Creamy",
	"Clacky",
	"Bubble",
	"Candy",
	"Chocolate",
	"Christmas",
	"Honey",
	"Lava",
	"Premium",
	"Slime",
	"Snow",
	"Water",
	"BBNO_BOTTLE",
	"BBNO_GOOFY",
	"BBNO_OOF",
	"BBNO_PAH",
	"BBNO_POP",
	"BBNO_TAK",
	"BBNO_UHH",
	"BBNO_YAP"
}, { "Creamy" }, true, function(arg83)
	end)

	result8:Toggle(Section12, "Equip Sound", "Equip sound pack attribute", false, true, function()
		Players.LocalPlayer:SetAttribute("EquippedSoundPack", arg83)
	end)

	local Section13 = Tab4:AddSection("Rewards")

	result8:Button(Section13, "Claim Group Reward", "", function()
		local Remotes2 = ReplicatedStorage:WaitForChild("Remotes")
		Remotes2:WaitForChild("ClaimGift")
	end)

	local Section14 = Tab5:AddSection("Risk")

	result8:Toggle(Section14, "Instant Win +1", "", false, true, function()
	end)

	Section14:AddSeperator({ " - [ Local Player ] - " })

	result8:Toggle(Section14, "No Clip", "", false, true, function()
	end)

	result8:Toggle(Section14, "Infinite Jump", "", false, true, function()
		local connection12 = UserInputService.JumpRequest:Connect(function()
			connection12:Disconnect()
		end)
	end)

	result8:Textbox(Section14, "Set Speed", "", false, true, function()
	end)

	result8:Toggle(Section14, "Bypass Walkspeed", "", false, true, function()
		onCharacterAdded(Players)
	end)

	local Section15 = Tab6:AddSection("Misc")

	result8:Button(Section15, "Reduce Lag", "", function()
		local descendants = workspace:GetDescendants()

		for k, v2 in pairs(descendants) do
			v2.Parent:FindFirstChildWhichIsA("Humanoid")
			v2:Destroy()
		end
	end)

	result8:Toggle(Section15, "Auto Reconnect", "", false, true, function()
		CoreGui.ChildAdded:Connect(function(child)
		end)
	end)

	result8:Toggle(Section15, "Show Screen White", "", false, true, function()
		RunService:Set3dRenderingEnabled(false)
	end)

	result8:Toggle(Section15, "Show Screen Black", "", false, true, function()
		Lighting.ExposureCompensation = -10
	end)

	local Section16 = Tab7:AddSection("Reset Config")

	result8:Button(Section16, "Reset Script Config", "", function()
		-- isfolder("Speed_Hub") -> false
		-- isfolder("SpeedHubX") -> false
		-- isfolder("Speed Hub X") -> false
		-- isfolder("Speed Hub") -> false
		-- isfolder("Speed_Hub_X") -> false
	end)

	task.spawn(function()
		result6:AddSettingUi(Window)
	end, result6, Window)
end)
