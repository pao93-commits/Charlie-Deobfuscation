-- Deobfuscated by deobf (dynamic trace)
-- source: 38f31a6f5b6bc6a5.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 618 statements recorded in 1.46s
-- URLs requested:
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua
--   https://raw.githubusercontent.com/AhmadV99/Main/main/Library/Example/FuncsV3
-- remotes fired/invoked:
--   RERegisterHit
--   Remotes2.CommF_
--   ReplicatedStorage.__ServerBrowser
-- non-standard globals touched: _ENV, Discord

-- [deobf] folded 10 repeated calls into 2 helper functions and 1 unrolled runs into loops
-- [deobf] removed 56 lines of the obfuscator's environment/anti-tamper probes
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
task.wait()
game:IsLoaded()

-- loadstring() of 794 bytes: " \n  function LPH_NO_VIRTUALIZE(f) return f end;\n  function LPH_JIT_MAX(f) return f end;\n  function LPH_JIT(f) return f end;\n\n  function LPH_ENCNUM(n, ...) return n end;\n  function LPH_ENCSTR(s, ...) r"
local response = request({
	Method = "GET",
	Url = "https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted"
})

response.Body:find("$", 1, true)

local function setupV(v2, parent)
	v2:FindFirstChild("HumanoidRootPart")
	local clone = v2.HumanoidRootPart:Clone()
	local result3 = v2.Name:gsub("Lv. ", "")
	local result4 = result3:gsub("[%[%] %d]", "")
	clone.Name = result4
	clone.Parent = parent
	clone.Anchored = true
	return result4
end

local function helper()
	task.spawn(function()
	end)
end

task.spawn(function()
	local response2 = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua", true)
	local response3 = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/main/Library/Example/FuncsV3", true)
	local Lib_550 = loadstring(response2)()
	local FuncsV3 = loadstring(response3)()

	local Window = Lib_550:CreateWindow({
	Title = "Speed Hub X | Version 5.5.0 | discord.gg/speedhubx",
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
	SaveSystem = { Enable = true, File = "Blox Fruits" },
	["Tab Width"] = 150
})

	local Tab = Window:CreateTab({ Name = "Home", Icon = "rbxassetid://10734942198" })
	local Tab2 = Window:CreateTab({ Name = "Main", Icon = "rbxassetid://10723407389" })
	Window:CreateTab({ Name = "Automatically", Icon = "rbxassetid://10734923549" })
	Window:CreateTab({ Name = "Sea Event", Icon = "rbxassetid://16175025368" })
	Window:CreateTab({ Name = "Teleport", Icon = "rbxassetid://10734910680" })
	Window:CreateTab({ Name = "Shop", Icon = "rbxassetid://10734952273" })
	Window:CreateTab({ Name = "Misc", Icon = "rbxassetid://11447063791" })
	Window:CreateTab({ Name = "Settings", Icon = "rbxassetid://10734950309" })
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local UserInputService = game:GetService("UserInputService")
	local VirtualInputManager = game:GetService("VirtualInputManager")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local CollectionService = game:GetService("CollectionService")
	local TeleportService = game:GetService("TeleportService")
	local Enemies = workspace:FindFirstChild("Enemies")
	workspace:FindFirstChild("Characters")
	workspace:FindFirstChild("Map")
	local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local Modules = ReplicatedStorage:FindFirstChild("Modules")
	Remotes:WaitForChild("CommF_")
	local Net = Modules:WaitForChild("Net")
	Net:WaitForChild("RE/RegisterAttack")
	local RERegisterHit = Net:WaitForChild("RE/RegisterHit")
	Net:WaitForChild("RE/ReceivedHit")
	Net:WaitForChild("RE/ShootGunEvent")
	require(ReplicatedStorage.ItemReplicationService)
	require(ReplicatedStorage.ItemReplicationService.KEYS)
	require(ReplicatedStorage.Economy.ItemId)
	require(ReplicatedStorage.ItemConfig)
	require(ReplicatedStorage.Modules.Asset.RarityUtil)
	require(ReplicatedStorage.PriceService)
	-- isfile("SpeedHubX/BloxFruit_V5.json") -> false
	FuncsV3:SetTable({})

	task.spawn(function()
		_G.ExecutedRemove = true
		local module = require(ReplicatedStorage.Util.CameraShaker)
		local Death = ReplicatedStorage.Effect.Container:FindFirstChild("Death")
		local module2 = require(Death)

		hookfunction(module2, function()
		end)

		module:Stop()
	end)

	task.spawn(function()
		local EnemySpawns = workspace:FindFirstChild("EnemySpawns")
		EnemySpawns.Name = "EnemySpawns"
		local EnemyCDKSpawns = workspace:FindFirstChild("EnemyCDKSpawns")
		EnemyCDKSpawns.Name = "EnemyCDKSpawns"
		local children = _WorldOrigin.EnemySpawns:GetChildren()

		for k, v in pairs(children) do
		end

		local children2 = Enemies:GetChildren()

		for k2, v2 in pairs(children2) do
		end

		local children3 = ReplicatedStorage:GetChildren()

		for k3, v3 in pairs(children3) do
		end

		local result4 = setupV(v, EnemySpawns)
		local result6 = setupV(v2, EnemySpawns)
		local result8 = setupV(v3, EnemySpawns)
		EnemySpawns:GetChildren()
		EnemyCDKSpawns:FindFirstChild(result4)
		EnemyCDKSpawns:FindFirstChild(result6)
		EnemyCDKSpawns:FindFirstChild(result8)
	end)

	local connection7 = RunService.Stepped:Connect(function(time, deltaTime)
		connection7:Disconnect()
	end)

	RERegisterHit:FireServer("078da")
	local children4 = ReplicatedStorage.FortBuilderReplicatedSpawnPositionsFolder:GetChildren()

	for k4, v4 in pairs(children4) do
		v4:GetAttribute("Active")
		v4:GetPivot()
	end

	local Remotes2 = ReplicatedStorage:WaitForChild("Remotes")
	Remotes2.CommF_:InvokeServer("GetFruits")

	task.spawn(function()
		_G.EnabledAimBot = true
		local Main = Players.LocalPlayer.PlayerGui:FindFirstChild("Main")
		local WhatsNew = Main:FindFirstChild("WhatsNew")
		WhatsNew:Destroy()
	end)

	local Section = Tab:AddSection("Discord", true)

	FuncsV3:Button(Section, "Copy Invite Link", "Copy Discord invite to clipboard", function()
		setclipboard(Discord)
	end)

	local Section2 = Tab:AddSection("Configuration")

	FuncsV3:Dropdown(Section2, "Weapon Tool", "Select weapon type", false, { "Melee", "Sword", "Blox Fruit", "Gun" }, { "Melee" }, function(arg11)
		local json = HttpService:JSONEncode({ ["Fast Attack Delay"] = 0, ["Weapon Tool"] = arg11 })
		-- isfolder("SpeedHubX") -> false
		makefolder("SpeedHubX")
		writefile("SpeedHubX/BloxFruit_V5.json", json)
	end)

	Section2:AddSeperator({ "Tween & Movement" })

	FuncsV3:Dropdown(Section2, "Farm Distance", "Distance from enemies", false, { "10", "20", "30", "40", "50", "60" }, { "20" }, function()
	end)

	FuncsV3:Dropdown(Section2, "Tween Speed", "Movement speed", false, { "100", "200", "300", "400", "500" }, { "300" }, function()
	end)

	Section2:AddSeperator({ "Mob Control" })

	FuncsV3:Toggle(Section2, "Bring Mob", "Pull enemies closer", true, function()
	end)

	FuncsV3:Dropdown(Section2, "Bring Mob Radius", "Pull radius", false, { "100", "200", "300", "400", "500" }, { "300" }, function()
	end)

	Section2:AddSeperator({ "Combat Settings" })

	FuncsV3:Toggle(Section2, "Fast Attack", "Faster attack speed", true, function()
	end)

	task.spawn(function()
		task.wait()
		task.wait()
		-- [envlog] the statements above repeat forever (loop)
	end)

	Section2:AddSeperator({ "Auto Abilities" })

	FuncsV3:Toggle(Section2, "Auto Dodge Skill", "Dodge enemy skills", false, function()
	end)

	FuncsV3:Toggle(Section2, "Auto Use Race V3", "Auto activate V3", false, function()
	end)

	FuncsV3:Toggle(Section2, "Auto Use Race V4", "Auto activate V4", false, function()
	end)

	task.spawn(function()
		helper()
		helper()
	end)

	local Section3 = Tab:AddSection("Local Player")

	FuncsV3:Textbox(Section3, "Dash Length", "Custom dash distance", "Save", function()
	end)

	FuncsV3:Button(Section3, "Apply Dash Length", "Apply dash length", function()
		Players.LocalPlayer.Character:SetAttribute("DashLength", tonumber(arg29))
	end)

	FuncsV3:Textbox(Section3, "Speed Multiplier", "Movement speed (1-10)", "Save", function()
	end)

	FuncsV3:Button(Section3, "Apply Speed", "Apply speed multiplier", function()
		Players.LocalPlayer.Character:SetAttribute("SpeedMultiplier", tonumber(arg33))
	end)

	local Section4 = Tab:AddSection("Server Manager")

	FuncsV3:Dropdown(Section4, "Max Player Count", "Max players before hop", false, { "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12" }, { "5" }, function()
	end)

	FuncsV3:Button(Section4, "Hop Server", "Teleport to another server", function()
		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response4 = ReplicatedStorage.__ServerBrowser:InvokeServer(1)

		for k5, v5 in pairs(response4) do
			-- condition: v5.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response5 = ReplicatedStorage.__ServerBrowser:InvokeServer(2)

		for k6, v6 in pairs(response5) do
			-- condition: v6.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response6 = ReplicatedStorage.__ServerBrowser:InvokeServer(3)

		for k7, v7 in pairs(response6) do
			-- condition: v7.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response7 = ReplicatedStorage.__ServerBrowser:InvokeServer(4)

		for k8, v8 in pairs(response7) do
			-- condition: v8.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response8 = ReplicatedStorage.__ServerBrowser:InvokeServer(5)

		for k9, v9 in pairs(response8) do
			-- condition: v9.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response9 = ReplicatedStorage.__ServerBrowser:InvokeServer(6)

		for k10, v10 in pairs(response9) do
			-- condition: v10.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response10 = ReplicatedStorage.__ServerBrowser:InvokeServer(7)

		for k11, v11 in pairs(response10) do
			-- condition: v11.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response11 = ReplicatedStorage.__ServerBrowser:InvokeServer(8)

		for k12, v12 in pairs(response11) do
			-- condition: v12.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response12 = ReplicatedStorage.__ServerBrowser:InvokeServer(9)

		for k13, v13 in pairs(response12) do
			-- condition: v13.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response13 = ReplicatedStorage.__ServerBrowser:InvokeServer(10)

		for k14, v14 in pairs(response13) do
			-- condition: v14.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response14 = ReplicatedStorage.__ServerBrowser:InvokeServer(11)

		for k15, v15 in pairs(response14) do
			-- condition: v15.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response15 = ReplicatedStorage.__ServerBrowser:InvokeServer(12)

		for k16, v16 in pairs(response15) do
			-- condition: v16.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response16 = ReplicatedStorage.__ServerBrowser:InvokeServer(13)

		for k17, v17 in pairs(response16) do
			-- condition: v17.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response17 = ReplicatedStorage.__ServerBrowser:InvokeServer(14)

		for k18, v18 in pairs(response17) do
			-- condition: v18.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response18 = ReplicatedStorage.__ServerBrowser:InvokeServer(15)

		for k19, v19 in pairs(response18) do
			-- condition: v19.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response19 = ReplicatedStorage.__ServerBrowser:InvokeServer(16)

		for k20, v20 in pairs(response19) do
			-- condition: v20.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response20 = ReplicatedStorage.__ServerBrowser:InvokeServer(17)

		for k21, v21 in pairs(response20) do
			-- condition: v21.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response21 = ReplicatedStorage.__ServerBrowser:InvokeServer(18)

		for k22, v22 in pairs(response21) do
			-- condition: v22.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response22 = ReplicatedStorage.__ServerBrowser:InvokeServer(19)

		for k23, v23 in pairs(response22) do
			-- condition: v23.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response23 = ReplicatedStorage.__ServerBrowser:InvokeServer(20)

		for k24, v24 in pairs(response23) do
			-- condition: v24.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response24 = ReplicatedStorage.__ServerBrowser:InvokeServer(21)

		for k25, v25 in pairs(response24) do
			-- condition: v25.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response25 = ReplicatedStorage.__ServerBrowser:InvokeServer(22)

		for k26, v26 in pairs(response25) do
			-- condition: v26.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response26 = ReplicatedStorage.__ServerBrowser:InvokeServer(23)

		for k27, v27 in pairs(response26) do
			-- condition: v27.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response27 = ReplicatedStorage.__ServerBrowser:InvokeServer(24)

		for k28, v28 in pairs(response27) do
			-- condition: v28.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response28 = ReplicatedStorage.__ServerBrowser:InvokeServer(25)

		for k29, v29 in pairs(response28) do
			-- condition: v29.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response29 = ReplicatedStorage.__ServerBrowser:InvokeServer(26)

		for k30, v30 in pairs(response29) do
			-- condition: v30.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response30 = ReplicatedStorage.__ServerBrowser:InvokeServer(27)

		for k31, v31 in pairs(response30) do
			-- condition: v31.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response31 = ReplicatedStorage.__ServerBrowser:InvokeServer(28)

		for k32, v32 in pairs(response31) do
			-- condition: v32.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response32 = ReplicatedStorage.__ServerBrowser:InvokeServer(29)

		for k33, v33 in pairs(response32) do
			-- condition: v33.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response33 = ReplicatedStorage.__ServerBrowser:InvokeServer(30)

		for k34, v34 in pairs(response33) do
			-- condition: v34.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response34 = ReplicatedStorage.__ServerBrowser:InvokeServer(31)

		for k35, v35 in pairs(response34) do
			-- condition: v35.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response35 = ReplicatedStorage.__ServerBrowser:InvokeServer(32)

		for k36, v36 in pairs(response35) do
			-- condition: v36.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response36 = ReplicatedStorage.__ServerBrowser:InvokeServer(33)

		for k37, v37 in pairs(response36) do
			-- condition: v37.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response37 = ReplicatedStorage.__ServerBrowser:InvokeServer(34)

		for k38, v38 in pairs(response37) do
			-- condition: v38.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response38 = ReplicatedStorage.__ServerBrowser:InvokeServer(35)

		for k39, v39 in pairs(response38) do
			-- condition: v39.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response39 = ReplicatedStorage.__ServerBrowser:InvokeServer(36)

		for k40, v40 in pairs(response39) do
			-- condition: v40.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response40 = ReplicatedStorage.__ServerBrowser:InvokeServer(37)

		for k41, v41 in pairs(response40) do
			-- condition: v41.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response41 = ReplicatedStorage.__ServerBrowser:InvokeServer(38)

		for k42, v42 in pairs(response41) do
			-- condition: v42.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response42 = ReplicatedStorage.__ServerBrowser:InvokeServer(39)

		for k43, v43 in pairs(response42) do
			-- condition: v43.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response43 = ReplicatedStorage.__ServerBrowser:InvokeServer(40)

		for k44, v44 in pairs(response43) do
			-- condition: v44.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response44 = ReplicatedStorage.__ServerBrowser:InvokeServer(41)

		for k45, v45 in pairs(response44) do
			-- condition: v45.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response45 = ReplicatedStorage.__ServerBrowser:InvokeServer(42)

		for k46, v46 in pairs(response45) do
			-- condition: v46.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response46 = ReplicatedStorage.__ServerBrowser:InvokeServer(43)

		for k47, v47 in pairs(response46) do
			-- condition: v47.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response47 = ReplicatedStorage.__ServerBrowser:InvokeServer(44)

		for k48, v48 in pairs(response47) do
			-- condition: v48.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response48 = ReplicatedStorage.__ServerBrowser:InvokeServer(45)

		for k49, v49 in pairs(response48) do
			-- condition: v49.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response49 = ReplicatedStorage.__ServerBrowser:InvokeServer(46)

		for k50, v50 in pairs(response49) do
			-- condition: v50.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response50 = ReplicatedStorage.__ServerBrowser:InvokeServer(47)

		for k51, v51 in pairs(response50) do
			-- condition: v51.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response51 = ReplicatedStorage.__ServerBrowser:InvokeServer(48)

		for k52, v52 in pairs(response51) do
			-- condition: v52.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response52 = ReplicatedStorage.__ServerBrowser:InvokeServer(49)

		for k53, v53 in pairs(response52) do
			-- condition: v53.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response53 = ReplicatedStorage.__ServerBrowser:InvokeServer(50)

		for k54, v54 in pairs(response53) do
			-- condition: v54.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response54 = ReplicatedStorage.__ServerBrowser:InvokeServer(51)

		for k55, v55 in pairs(response54) do
			-- condition: v55.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response55 = ReplicatedStorage.__ServerBrowser:InvokeServer(52)

		for k56, v56 in pairs(response55) do
			-- condition: v56.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response56 = ReplicatedStorage.__ServerBrowser:InvokeServer(53)

		for k57, v57 in pairs(response56) do
			-- condition: v57.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response57 = ReplicatedStorage.__ServerBrowser:InvokeServer(54)

		for k58, v58 in pairs(response57) do
			-- condition: v58.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response58 = ReplicatedStorage.__ServerBrowser:InvokeServer(55)

		for k59, v59 in pairs(response58) do
			-- condition: v59.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response59 = ReplicatedStorage.__ServerBrowser:InvokeServer(56)

		for k60, v60 in pairs(response59) do
			-- condition: v60.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response60 = ReplicatedStorage.__ServerBrowser:InvokeServer(57)

		for k61, v61 in pairs(response60) do
			-- condition: v61.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response61 = ReplicatedStorage.__ServerBrowser:InvokeServer(58)

		for k62, v62 in pairs(response61) do
			-- condition: v62.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response62 = ReplicatedStorage.__ServerBrowser:InvokeServer(59)

		for k63, v63 in pairs(response62) do
			-- condition: v63.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response63 = ReplicatedStorage.__ServerBrowser:InvokeServer(60)

		for k64, v64 in pairs(response63) do
			-- condition: v64.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response64 = ReplicatedStorage.__ServerBrowser:InvokeServer(61)

		for k65, v65 in pairs(response64) do
			-- condition: v65.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response65 = ReplicatedStorage.__ServerBrowser:InvokeServer(62)

		for k66, v66 in pairs(response65) do
			-- condition: v66.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response66 = ReplicatedStorage.__ServerBrowser:InvokeServer(63)

		for k67, v67 in pairs(response66) do
			-- condition: v67.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response67 = ReplicatedStorage.__ServerBrowser:InvokeServer(64)

		for k68, v68 in pairs(response67) do
			-- condition: v68.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response68 = ReplicatedStorage.__ServerBrowser:InvokeServer(65)

		for k69, v69 in pairs(response68) do
			-- condition: v69.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response69 = ReplicatedStorage.__ServerBrowser:InvokeServer(66)

		for k70, v70 in pairs(response69) do
			-- condition: v70.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response70 = ReplicatedStorage.__ServerBrowser:InvokeServer(67)

		for k71, v71 in pairs(response70) do
			-- condition: v71.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response71 = ReplicatedStorage.__ServerBrowser:InvokeServer(68)

		for k72, v72 in pairs(response71) do
			-- condition: v72.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response72 = ReplicatedStorage.__ServerBrowser:InvokeServer(69)

		for k73, v73 in pairs(response72) do
			-- condition: v73.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response73 = ReplicatedStorage.__ServerBrowser:InvokeServer(70)

		for k74, v74 in pairs(response73) do
			-- condition: v74.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response74 = ReplicatedStorage.__ServerBrowser:InvokeServer(71)

		for k75, v75 in pairs(response74) do
			-- condition: v75.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response75 = ReplicatedStorage.__ServerBrowser:InvokeServer(72)

		for k76, v76 in pairs(response75) do
			-- condition: v76.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response76 = ReplicatedStorage.__ServerBrowser:InvokeServer(73)

		for k77, v77 in pairs(response76) do
			-- condition: v77.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response77 = ReplicatedStorage.__ServerBrowser:InvokeServer(74)

		for k78, v78 in pairs(response77) do
			-- condition: v78.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response78 = ReplicatedStorage.__ServerBrowser:InvokeServer(75)

		for k79, v79 in pairs(response78) do
			-- condition: v79.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response79 = ReplicatedStorage.__ServerBrowser:InvokeServer(76)

		for k80, v80 in pairs(response79) do
			-- condition: v80.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response80 = ReplicatedStorage.__ServerBrowser:InvokeServer(77)

		for k81, v81 in pairs(response80) do
			-- condition: v81.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response81 = ReplicatedStorage.__ServerBrowser:InvokeServer(78)

		for k82, v82 in pairs(response81) do
			-- condition: v82.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response82 = ReplicatedStorage.__ServerBrowser:InvokeServer(79)

		for k83, v83 in pairs(response82) do
			-- condition: v83.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response83 = ReplicatedStorage.__ServerBrowser:InvokeServer(80)

		for k84, v84 in pairs(response83) do
			-- condition: v84.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response84 = ReplicatedStorage.__ServerBrowser:InvokeServer(81)

		for k85, v85 in pairs(response84) do
			-- condition: v85.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response85 = ReplicatedStorage.__ServerBrowser:InvokeServer(82)

		for k86, v86 in pairs(response85) do
			-- condition: v86.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response86 = ReplicatedStorage.__ServerBrowser:InvokeServer(83)

		for k87, v87 in pairs(response86) do
			-- condition: v87.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response87 = ReplicatedStorage.__ServerBrowser:InvokeServer(84)

		for k88, v88 in pairs(response87) do
			-- condition: v88.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response88 = ReplicatedStorage.__ServerBrowser:InvokeServer(85)

		for k89, v89 in pairs(response88) do
			-- condition: v89.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response89 = ReplicatedStorage.__ServerBrowser:InvokeServer(86)

		for k90, v90 in pairs(response89) do
			-- condition: v90.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response90 = ReplicatedStorage.__ServerBrowser:InvokeServer(87)

		for k91, v91 in pairs(response90) do
			-- condition: v91.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response91 = ReplicatedStorage.__ServerBrowser:InvokeServer(88)

		for k92, v92 in pairs(response91) do
			-- condition: v92.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response92 = ReplicatedStorage.__ServerBrowser:InvokeServer(89)

		for k93, v93 in pairs(response92) do
			-- condition: v93.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response93 = ReplicatedStorage.__ServerBrowser:InvokeServer(90)

		for k94, v94 in pairs(response93) do
			-- condition: v94.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response94 = ReplicatedStorage.__ServerBrowser:InvokeServer(91)

		for k95, v95 in pairs(response94) do
			-- condition: v95.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response95 = ReplicatedStorage.__ServerBrowser:InvokeServer(92)

		for k96, v96 in pairs(response95) do
			-- condition: v96.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response96 = ReplicatedStorage.__ServerBrowser:InvokeServer(93)

		for k97, v97 in pairs(response96) do
			-- condition: v97.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response97 = ReplicatedStorage.__ServerBrowser:InvokeServer(94)

		for k98, v98 in pairs(response97) do
			-- condition: v98.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response98 = ReplicatedStorage.__ServerBrowser:InvokeServer(95)

		for k99, v99 in pairs(response98) do
			-- condition: v99.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response99 = ReplicatedStorage.__ServerBrowser:InvokeServer(96)

		for k100, v100 in pairs(response99) do
			-- condition: v100.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response100 = ReplicatedStorage.__ServerBrowser:InvokeServer(97)

		for k101, v101 in pairs(response100) do
			-- condition: v101.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response101 = ReplicatedStorage.__ServerBrowser:InvokeServer(98)

		for k102, v102 in pairs(response101) do
			-- condition: v102.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response102 = ReplicatedStorage.__ServerBrowser:InvokeServer(99)

		for k103, v103 in pairs(response102) do
			-- condition: v103.Count <= tonumber(arg37)  (assumed false)
		end

		Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = "Singapore"
		local response103 = ReplicatedStorage.__ServerBrowser:InvokeServer(100)

		for k104, v104 in pairs(response103) do
			-- condition: v104.Count <= tonumber(arg37)  (assumed false)
		end
	end)

	FuncsV3:Button(Section4, "Rejoin Server", "Reconnect to current server", function()
		TeleportService:Teleport(0, Players.LocalPlayer)
	end)

	local Section5 = Tab:AddSection("Stat Manager")

	FuncsV3:Dropdown(Section5, "Points Per Stat", "Points per click", false, { "1", "5", "10", "15", "20", "25", "30", "35", "40", "50" }, { "1" }, function()
	end)

	for _, text in ipairs({
		"Auto Melee", "Auto Defense", "Auto Sword", "Auto Gun", "Auto Demon Fruit",
	}) do
		FuncsV3:Toggle(Section5, text, "Auto allocate points", "Save", function()
		end)
	end

	task.spawn(function()
		helper()
		helper()
		helper()
		helper()
		helper()
	end)

	Lighting:FindFirstChildOfClass("Sky")
	local Data = Players.LocalPlayer:WaitForChild("Data")
	local leaderstats = Players.LocalPlayer:WaitForChild("leaderstats")
	local Race = Data:WaitForChild("Race")
	Race:WaitForChild("C")
	Players.LocalPlayer:WaitForChild("VisionRadius")
	Data:WaitForChild("Level")
	Data:WaitForChild("Exp")
	leaderstats:WaitForChild("Bounty/Honor")
	Data:WaitForChild("Beli")
	Data:WaitForChild("Fragments")
	local Section6 = Tab2:AddSection("Server & Player Status", true)
	Section6:AddParagraph({ Title = "Status", Content = "" })
	-- [envlog] error: LPH:3352: LPH:3335: Script:3: attempt to compare number <= userdata
end)
