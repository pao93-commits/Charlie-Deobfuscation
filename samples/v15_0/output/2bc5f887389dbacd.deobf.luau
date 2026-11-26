-- Deobfuscated by deobf (dynamic trace)
-- source: 2bc5f887389dbacd.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 1239 statements recorded in 2.69s
-- URLs requested:
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Data%20Game/Grow%20A%20Garden/Crafting%20Table.json
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Data%20Game/Grow%20A%20Garden/Data.json
--   https://games.roblox.com/v1/games/0/servers/Public?sortOrder=Asc&limit=100
-- non-standard globals touched: Username, load, settings, State

-- [deobf] folded 123 repeated calls into 4 helper functions and 45 unrolled runs into loops
-- [deobf] removed 30 lines of the obfuscator's environment/anti-tamper probes
local function onAncestryChanged(value)
	local connection = value.AncestryChanged:Connect(function(child, parent)
	end)

	connection:Disconnect()
end

onAncestryChanged(game)
onAncestryChanged(workspace)
local Folder = Instance.new("Folder")
onAncestryChanged(Folder)
Folder:GetChildren()
Folder:Destroy()
local Folder2 = Instance.new("Folder", Folder)
onAncestryChanged(Folder2)
Folder2.Name = "339458540"
Folder:WaitForChild("339458540")
Folder:Destroy()
Folder2:Destroy()
local HttpService = game:GetService("HttpService")
onAncestryChanged(HttpService)
local RunService = game:GetService("RunService")
onAncestryChanged(RunService)
task.wait()
game:IsLoaded()

-- loadstring() of 794 bytes: " \n  function LPH_NO_VIRTUALIZE(f) return f end;\n  function LPH_JIT_MAX(f) return f end;\n  function LPH_JIT(f) return f end;\n\n  function LPH_ENCNUM(n, ...) return n end;\n  function LPH_ENCSTR(s, ...) r"
task.spawn(function()
	local Players = game:GetService("Players")
	Players.LocalPlayer:Kick("Unofficial script detected! \n\n Join the official server to get the real script: discord.gg/speedhubx")
	task.wait()
	local CoreGui = game:GetService("CoreGui")
	CoreGui.RobloxPromptGui.promptOverlay.ErrorPrompt.TitleFrame.ErrorTitle.Text = "Speed Hub X | Security"
	CoreGui.RobloxPromptGui.promptOverlay.ErrorPrompt.MessageArea.ErrorFrame.ErrorMessage.Text = "Unofficial script detected! \n\n Join the official server to get the real script: discord.gg/speedhubx"
end)

local response = request({
	Method = "GET",
	Url = "https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted"
})

response.Body:find("$", 1, true)

local function helper()
	task.spawn(function()
	end)
end

local function onChildAdded(promptOverlay2)
	local connection13 = promptOverlay2.ChildAdded:Connect(function(child7)
		connection13:Disconnect()
	end)
end

local function getData(url)
	local response3 = game:HttpGet(url)
	local data = HttpService:JSONDecode(response3)
	return data
end

task.spawn(function(...)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	Instance.new("VirtualInputManager")
	local Lighting = game:GetService("Lighting")
	local VirtualUser = game:GetService("VirtualUser")
	local CollectionService = game:GetService("CollectionService")
	local TeleportService = game:GetService("TeleportService")
	local MarketplaceService = game:GetService("MarketplaceService")
	local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	local GameEvents = ReplicatedStorage:WaitForChild("GameEvents")
	-- identifyexecutor() -> "Wave"
	local response2 = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua")
	local result = load(response2)
	local result2 = result()

	-- loadstring() of 966 bytes: "local a={}do function a:Toggle(b,c,d,e,f,g,h)c=c or\"\"d=d or\"\"e=e or false;f=f or false;g=g or function()end;h=h or\"\"return b:AddToggle({Title=c,Content=d,Default=e,Callback=g,Saver=f,Warnings=h})end;f"
	task.spawn(function()
		-- isfolder(result2.FolderPath .. "/PetTeams") -> false
		makefolder(result2.FolderPath .. "/PetTeams")
	end)

	local data = getData("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Data%20Game/Grow%20A%20Garden/Crafting%20Table.json")
	local data2 = getData("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Data%20Game/Grow%20A%20Garden/Data.json")
	Players.LocalPlayer:GetAttribute("Holdable_Client_Initialized")

	local connection7 = GameEvents.DataStream.OnClientEvent:Connect(function()
		connection7:Disconnect()
	end)

	local connection8 = GameEvents.EggReadyToHatch_RE.OnClientEvent:Connect(function()
		connection8:Disconnect()
	end)

	local connection9 = GameEvents.PetCooldownsUpdated.OnClientEvent:Connect(function()
		connection9:Disconnect()
	end)

	TeleportService.TeleportInitFailed:Connect(function()
	end)

	result2.OnUnloaded:Connect(function()
	end)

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
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()

	local connection10 = RunService.Heartbeat:Connect(function(deltaTime)
		connection10:Disconnect()
	end)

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
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()
	helper()

	local Window = result2:CreateWindow({
	Title = "Speed Hub X | Version 5.5.3 | discord.gg/speedhubx",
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
	SaveSystem = { Enable = true, File = "Grow a Garden" },
	["Tab Width"] = 130
})

	local Tab = Window:CreateTab({ Name = "Home", Icon = "rbxassetid://10734942198" })
	local Tab2 = Window:CreateTab({ Name = "Main", Icon = "rbxassetid://10723407389" })
	local Tab3 = Window:CreateTab({ Name = "Automatically", Icon = "rbxassetid://10734923549" })
	local Tab4 = Window:CreateTab({ Name = "Inventory", Icon = "rbxassetid://10709769841" })
	local Tab5 = Window:CreateTab({ Name = "Shop", Icon = "rbxassetid://10734952273" })
	local Tab6 = Window:CreateTab({ Name = "Trading Market", Icon = "rbxassetid://82291850711895" })
	local Tab7 = Window:CreateTab({ Name = "Webhook", Icon = "rbxassetid://17320556264" })
	local Tab8 = Window:CreateTab({ Name = "Misc", Icon = "rbxassetid://11447063791" })
	local Tab9 = Window:CreateTab({ Name = "Settings", Icon = "rbxassetid://10734950309" })
	local Section = Tab:AddSection("Discord", true)

	Section:AddButton({
	Title = "Discord Invite",
	Content = "Copy invite link",
	Warnings = "",
	Callback = function()
			setclipboard("https://discord.gg/speedhubx")
		end
})

	local Section2 = Tab:AddSection("LocalPlayer")

	Section2:AddInput({
	Title = "Set Speed",
	Content = "",
	Default = "",
	Saver = true,
	Callback = function()
		end
})

	Section2:AddToggle({
	Title = "Enable Walkspeed",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
				end)
			else
				task.spawn(function(...)
					task.spawn(function()
						local Humanoid = Players.LocalPlayer.Character:FindFirstChild("Humanoid")
						Humanoid.WalkSpeed = 16
					end)
				end)
			end
		end
})

	Section2:AddToggle({
	Title = "No Clip",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if not state then
				task.spawn(function()
					local children = Players.LocalPlayer.Character:GetChildren()

					for k, v in pairs(children) do
						v.CanCollide = true
					end
				end)
			end
		end
})

	Section2:AddToggle({
	Title = "Infinite Jump",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				local connection11 = UserInputService.JumpRequest:Connect(function()
					connection11:Disconnect()
				end)
			else
				local connection12 = UserInputService.JumpRequest:Connect(function()
					connection12:Disconnect()
				end)
			end
		end
})

	local Section3 = Tab2:AddSection("Automation Plants")

	for k2, v2 in data2.Fruits do
	end

	Section3:AddDropdown({
	Title = "Select Seeds",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k2 },
	Saver = true,
	Callback = function()
		end
})

	Section3:AddDropdown({
	Title = "Select Position",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Good Position", "Random", "Player Position" },
	Saver = true,
	Callback = function()
		end
})

	Section3:AddInput({
	Title = "Delay To Plants",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Plants Seed", "Auto Plants All Seeds",
	}) do
		Section3:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section4 = Tab2:AddSection("Automation Collection")
	Section4:AddSeperator({ " - [ Config ] - " })

	for _, item in ipairs({
		{ title = "Stop Collect If Weather Is Here", content = "" },
		{ title = "Instant Collect", content = "It will lag/freeze if you have too many plants, but the lag/freeze will stop after 5 seconds." },
		{ title = "Stop Collect If Backpack Is Full Max", content = "" },
	}) do
		Section4:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section4:AddToggle({
	Title = "Disable Collect Prompt",
	Content = "Prevention Accident Collect",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
					local Farm = workspace:FindFirstChild("Farm")
					local children2 = Farm:GetChildren()

					for i, v3 in ipairs(children2) do
						local Important = v3:FindFirstChild("Important")
						local Data = Important:FindFirstChild("Data")
						Data:FindFirstChild("Owner")
					end
				end, function()
					local Farm2 = workspace:FindFirstChild("Farm")
					local children3 = Farm2:GetChildren()

					for i2, v4 in ipairs(children3) do
						local Important2 = v4:FindFirstChild("Important")
						local Data2 = Important2:FindFirstChild("Data")
						Data2:FindFirstChild("Owner")
					end
					-- [envlog] error: LPH:3084: Script:3: attempt to index nil with 'QueryDescendants'
				end)
			else
				task.spawn(function()
					local Farm = workspace:FindFirstChild("Farm")
					local children2 = Farm:GetChildren()

					for i, v3 in ipairs(children2) do
						local Important = v3:FindFirstChild("Important")
						local Data = Important:FindFirstChild("Data")
						Data:FindFirstChild("Owner")
					end
				end, function()
				end)

				task.spawn(function()
					local Farm3 = workspace:FindFirstChild("Farm")
					local children4 = Farm3:GetChildren()

					for i3, v5 in ipairs(children4) do
						local Important3 = v5:FindFirstChild("Important")
						local Data3 = Important3:FindFirstChild("Data")
						Data3:FindFirstChild("Owner")
					end
					-- [envlog] error: LPH:3098: Script:3: attempt to index nil with 'QueryDescendants'
				end)
			end
		end
})

	Section4:AddInput({
	Title = "Delay To Collect",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section4:AddSeperator({ " - [ Collect Whitelist Fruit ] - " })

	for k3, v6 in data2.Fruits do
	end

	Section4:AddDropdown({
	Title = "Select Whitelist Fruit",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k3 },
	Saver = true,
	Callback = function()
		end
})

	Section4:AddToggle({
	Title = "Auto Collect Whitelisted Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section4:AddSeperator({ " - [ Collect Whitelist Mutation ] - " })

	for k4, v7 in data2.Mutations do
	end

	Section4:AddDropdown({
	Title = "Select Whitelist Mutations",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k4 },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Auto Collect Whitelisted Mutations", text = " - [ Collect Whitelist ] - ", title2 = "Select Whitelist Fruits", title3 = "Select Whitelist Mutation", title4 = "Select Whitelist Variant", title5 = "Whitelist Weight Mode", title6 = "Whitelist Weight" },
		{ title = "Auto Collect Fruits ", text = " - [ Collect Blacklist ] - ", title2 = "Select Blacklist Fruits", title3 = "Select Blacklist Mutation", title4 = "Select Blacklist Variant", title5 = "Blacklist Weight Mode", title6 = "Blacklist Weight" },
	}) do
		Section4:AddToggle({
		Title = item.title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})

		Section4:AddSeperator({ item.text })

		for k5, v8 in data2.Fruits do
		end

		Section4:AddDropdown({
		Title = item.title2,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { "None", k5 },
		Saver = true,
		Callback = function()
			end
		})

		for k6, v9 in data2.Mutations do
		end

		Section4:AddDropdown({
		Title = item.title3,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { k6 },
		Saver = true,
		Callback = function()
			end
		})

		Section4:AddDropdown({
		Title = item.title4,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
		Saver = true,
		Callback = function()
			end
		})

		Section4:AddDropdown({
		Title = item.title5,
		Content = "",
		Default = { "" },
		Multi = false,
		Options = { "Above", "Below" },
		Saver = true,
		Callback = function()
			end
		})

		Section4:AddInput({
		Title = item.title6,
		Content = "If you don't use this, Just Input `0`",
		Default = "0",
		Saver = true,
		Callback = function()
			end
		})
	end

	Section4:AddToggle({
	Title = "Auto Collect Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section4:AddSeperator({ " - [ Other ] - " })

	Section4:AddToggle({
	Title = "Auto Collect All Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section5 = Tab2:AddSection("Automation Sprinkler")
	local children5 = ReplicatedStorage.ObjectModels:GetChildren()

	for k9, v12 in pairs(children5) do
		v12.Name:find("Sprinkler")
	end

	Section5:AddDropdown({
	Title = "Select Sprinkler",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v12.Name },
	Saver = true,
	Callback = function()
		end
})

	for k10, v13 in data2.Fruits do
	end

	Section5:AddDropdown({
	Title = "Select Plants ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k10 },
	Saver = true,
	Callback = function()
		end
})

	Section5:AddDropdown({
	Title = "Select Position ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Selected Plant", "Random", "Player Position" },
	Saver = true,
	Callback = function()
		end
})

	Section5:AddInput({
	Title = "Delay To Sprinkler",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section5:AddToggle({
	Title = "Auto Sprinkler",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section6 = Tab2:AddSection("Automation Eggs / Crate")
	local children6 = ReplicatedStorage.Assets.Models.EggModels:GetChildren()

	for k11, v14 in pairs(children6) do
	end

	Section6:AddDropdown({
	Title = "Select Eggs",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v14.Name },
	Saver = true,
	Callback = function()
		end
})

	Section6:AddDropdown({
	Title = "Select Position  ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Good Position", "Random", "Player Position" },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Delay To Place Eggs", default = "0" },
		{ title = "Place Egg Max", default = "3" },
	}) do
		Section6:AddInput({
		Title = item.title,
		Content = "",
		Default = item.default,
		Saver = true,
		Callback = function()
			end
		})
	end

	for _, item in ipairs({
		{ title = "Allow Placing If No Egg in Garden", content = "This means if your garden doesn’t have any eggs, it will place egg. If there is already an egg, it will stop." },
		{ title = "Auto Place Eggs", content = "" },
	}) do
		Section6:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section6:AddSeperator({ " - [ Hatch Eggs ] - " })
	local children7 = ReplicatedStorage.Assets.Models.EggModels:GetChildren()

	for k12, v15 in pairs(children7) do
	end

	Section6:AddDropdown({
	Title = "Select Eggs ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "All", v15.Name },
	Saver = true,
	Callback = function()
		end
})

	Section6:AddInput({
	Title = "Delay To Hatch",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section6:AddToggle({
	Title = "All Eggs Ready Only",
	Content = "Auto Hatch Egg will only work when all of your eggs are ready. If even one egg isn’t ready, Auto Hatch Egg won’t work",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section6:AddDropdown({
	Title = "Select Filter Mode",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Whitelist", "Blacklist" },
	Saver = true,
	Callback = function()
		end
})

	for k13, v16 in pairs(data2.Pets) do
	end

	Section6:AddDropdown({
	Title = "Choose Pets ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k13 },
	Saver = true,
	Callback = function()
		end
})

	Section6:AddDropdown({
	Title = "Select Threshold Mode       ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	Section6:AddInput({
	Title = "Weights Pet Threshold ",
	Content = "if you don't want use this, just input '0' ",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section6:AddToggle({
	Title = "Auto Hatch Eggs",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section6:AddSeperator({ " - [ Crate ] - " })
	local CrateModels = ReplicatedStorage:FindFirstChild("CrateModels", true)
	local children8 = CrateModels:GetChildren()

	for k14, v17 in pairs(children8) do
	end

	Section6:AddDropdown({
	Title = "Select Crate",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v17.Name },
	Saver = true,
	Callback = function()
		end
})

	Section6:AddInput({
	Title = "Delay To Place Crate",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section6:AddToggle({
	Title = "Auto Place Crate",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section7 = Tab2:AddSection("Automation Sell")
	Section7:AddSeperator({ " - [ Config ] - " })

	Section7:AddInput({
	Title = "Delay To Sell Inventory",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section7:AddToggle({
	Title = "Allow Sell If Backpack Is Max",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section7:AddSeperator({ " - [ Seller ] - " })

	for k15, v18 in data2.Fruits do
	end

	Section7:AddDropdown({
	Title = "Prevent Sell Fruits",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k15 },
	Saver = true,
	Callback = function()
		end
})

	for k16, v19 in data2.Mutations do
	end

	Section7:AddDropdown({
	Title = "Prevent Sell Mutation",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k16 },
	Saver = true,
	Callback = function()
		end
})

	Section7:AddDropdown({
	Title = "Prevent Sell Variant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Enable Prevent Mode", "Auto Sell",
	}) do
		Section7:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section7:AddButton({
	Title = "Sell",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local children9 = Players.LocalPlayer.Backpack:GetChildren()

				for i4, v20 in ipairs(children9) do
					v20:GetAttribute("b")
				end

				local children10 = Players.LocalPlayer.Character:GetChildren()

				for k17, v21 in children10 do
					v21.Parent = Players.LocalPlayer.Backpack
				end
			else
				Players.LocalPlayer.Backpack:GetChildren()
				v21:GetAttribute("b")
				local children11 = Players.LocalPlayer.Character:GetChildren()

				for k18, v22 in children11 do
					v22.Parent = Players.LocalPlayer.Backpack
				end
			end
		end
})

	Section7:AddSeperator({ " - [ Sell Pets ] - " })

	for _, title in ipairs({
		"Sell Pets", "Anti-Sell Pets",
	}) do
		for k19, v23 in pairs(data2.Pets) do
		end

		Section7:AddDropdown({
		Title = title,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { k19 },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section7:AddDropdown({
	Title = "Select Threshold Mode  ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below", "Don't Sell Above", "Don't Sell Below" },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Weights Threshold  ", content = "if you don't want use this, just input '0' " },
		{ title = "Age Threshold  ", content = "if you don't want use this, just input '0' " },
		{ title = "Delay to Sell Pets", content = "" },
	}) do
		Section7:AddInput({
		Title = item.title,
		Content = item.content,
		Default = "0",
		Saver = true,
		Callback = function()
			end
		})
	end

	Section7:AddDropdown({
	Title = "Select Sell Version",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "V1", "V2" },
	Saver = true,
	Callback = function()
		end
})

	Section7:AddToggle({
	Title = "Auto Sell Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section7:AddButton({
	Title = "Sell Held Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local Tool = Players.LocalPlayer.Character:FindFirstChildWhichIsA("Tool")
				Tool:GetAttribute("b")
			else
				local Tool2 = Players.LocalPlayer.Character:FindFirstChildWhichIsA("Tool")
				Tool2:GetAttribute("b")
			end
		end
})

	Section7:AddButton({
	Title = "Sell All Pets",
	Content = "",
	Warnings = "This will sell all the pets in your backpack. Are you sure you want to do this?",
	Callback = function(state)
			Players.LocalPlayer.Backpack:GetChildren()

			if state then
				local children12 = Players.LocalPlayer.Character:GetChildren()

				for i5, v25 in ipairs(children12) do
				end

				v21:GetAttribute("PetType")
				v22:GetAttribute("PetType")
				v25:GetAttribute("PetType")
			else
				local children13 = Players.LocalPlayer.Character:GetChildren()

				for i6, v26 in ipairs(children13) do
				end

				v21:GetAttribute("PetType")
				v22:GetAttribute("PetType")
				v26:GetAttribute("PetType")
			end

			result2:SetNotification({ "Speed Hub X", "", "No pets to sell!", 5, 0.5 })
		end
})

	local Section8 = Tab2:AddSection("Automation Pets")
	Section8:AddSeperator({ " - [ Equip Pets ] - " })

	Section8:AddToggle({
	Title = "Auto Equip All Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section8:AddSeperator({ " - [ Lead Pets ] - " })
	local PetsPhysical = workspace:FindFirstChild("PetsPhysical")
	local children14 = PetsPhysical:GetChildren()

	for k21, v27 in pairs(children14) do
		v27:GetAttribute("OWNER")
	end

	local Dropdown = Section8:AddDropdown({
	Title = "Select Pets        ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section8:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown:Clear()

			if state then
				local PetsPhysical2 = workspace:FindFirstChild("PetsPhysical")
				local children15 = PetsPhysical2:GetChildren()

				for k22, v28 in pairs(children15) do
					v28:GetAttribute("OWNER")
				end
			else
				local PetsPhysical3 = workspace:FindFirstChild("PetsPhysical")
				local children16 = PetsPhysical3:GetChildren()

				for k23, v29 in pairs(children16) do
					v29:GetAttribute("OWNER")
				end
			end

			Dropdown:Refresh({}, { "" })
		end
})

	Section8:AddToggle({
	Title = "Auto Lead Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section8:AddSeperator({ " - [ Cleansing Pet Shard ] - " })
	local PetsPhysical4 = workspace:FindFirstChild("PetsPhysical")
	local children17 = PetsPhysical4:GetChildren()

	for k24, v30 in pairs(children17) do
		v30:GetAttribute("OWNER")
	end

	local Dropdown2 = Section8:AddDropdown({
	Title = "Select Pets         ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section8:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown2:Clear()

			if state then
				local PetsPhysical5 = workspace:FindFirstChild("PetsPhysical")
				local children18 = PetsPhysical5:GetChildren()

				for k25, v31 in pairs(children18) do
					v31:GetAttribute("OWNER")
				end
			else
				local PetsPhysical6 = workspace:FindFirstChild("PetsPhysical")
				local children19 = PetsPhysical6:GetChildren()

				for k26, v32 in pairs(children19) do
					v32:GetAttribute("OWNER")
				end
			end

			Dropdown2:Refresh({}, { "" })
		end
})

	Section8:AddDropdown({
	Title = "Select Pet Mutations",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = data2.PetMutations,
	Saver = true,
	Callback = function()
		end
})

	Section8:AddToggle({
	Title = "Auto Cleansing Pet Shard",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section8:AddSeperator({ " - [ Feed Pets ] - " })
	local PetsPhysical7 = workspace:FindFirstChild("PetsPhysical")
	local children20 = PetsPhysical7:GetChildren()

	for k27, v33 in pairs(children20) do
		v33:GetAttribute("OWNER")
	end

	local Dropdown3 = Section8:AddDropdown({
	Title = "Select Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section8:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown3:Clear()

			if state then
				local PetsPhysical8 = workspace:FindFirstChild("PetsPhysical")
				local children21 = PetsPhysical8:GetChildren()

				for k28, v34 in pairs(children21) do
					v34:GetAttribute("OWNER")
				end
			else
				local PetsPhysical9 = workspace:FindFirstChild("PetsPhysical")
				local children22 = PetsPhysical9:GetChildren()

				for k29, v35 in pairs(children22) do
					v35:GetAttribute("OWNER")
				end
			end

			Dropdown3:Refresh({}, { "" })
		end
})

	Section8:AddDropdown({
	Title = "Select Feed Type",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Food", "Fruit" },
	Saver = true,
	Callback = function()
		end
})

	for k30, v36 in data2.Fruits do
	end

	Section8:AddDropdown({
	Title = "Select Fruits",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k30 },
	Saver = true,
	Callback = function()
		end
})

	Section8:AddDropdown({
	Title = "Select Food",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Corndog",
		"CandyApple",
		"Soup",
		"Waffle",
		"Donut",
		"Pie",
		"Smoothie",
		"Sushi",
		"Pizza",
		"Sandwich",
		"Spaghetti",
		"HotDog",
		"SweetTea",
		"Salad",
		"Cake",
		"Burger",
		"Porridge",
		"IceCream"
	},
	Saver = true,
	Callback = function()
		end
})

	for k31, v37 in data2.Mutations do
	end

	Section8:AddDropdown({
	Title = "Prevent Feed Mutation Fruit",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k31 },
	Saver = true,
	Callback = function()
		end
})

	Section8:AddInput({
	Title = "Threshold Hunger % ",
	Content = "",
	Default = "50",
	Saver = true,
	Callback = function()
		end
})

	Section8:AddToggle({
	Title = "Auto Feed Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section8:AddSeperator({ " - [ Automation Pick Place ] - " })

	for k32, v38 in pairs(data2.Pets) do
	end

	Section8:AddDropdown({
	Title = "Select Pets            ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k32 },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Pet Timer", default = "15" },
		{ title = "Delay To Pick", default = "0.5" },
		{ title = "Delay To Place", default = "0.5" },
	}) do
		Section8:AddInput({
		Title = item.title,
		Content = "",
		Default = item.default,
		Saver = true,
		Callback = function()
			end
		})
	end

	for _, title in ipairs({
		"Reduce Pets VFX", "Auto Pick Place",
	}) do
		Section8:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section9 = Tab2:AddSection("Automation Shovel")

	for k33, v39 in data2.Fruits do
	end

	Section9:AddDropdown({
	Title = "Select Tree  ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k33 },
	Saver = true,
	Callback = function()
		end
})

	Section9:AddInput({
	Title = "Delay To Shovel Tree",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section9:AddToggle({
	Title = "Auto Shovel Tree",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section9:AddSeperator({ " - [ Fruits Shovel ] - " })

	for k34, v40 in data2.Fruits do
	end

	Section9:AddDropdown({
	Title = "Select Fruits      ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k34 },
	Saver = true,
	Callback = function()
		end
})

	for k35, v41 in data2.Mutations do
	end

	Section9:AddDropdown({
	Title = "Select Mutation         ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k35 },
	Saver = true,
	Callback = function()
		end
})

	Section9:AddDropdown({
	Title = "Select Variant         ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	Section9:AddDropdown({
	Title = "Select Threshold Mode",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Weight Threshold", content = "if you don't want use this, just input '0'" },
		{ title = "Delay To Shovel Fruit", content = "" },
	}) do
		Section9:AddInput({
		Title = item.title,
		Content = item.content,
		Default = "0",
		Saver = true,
		Callback = function()
			end
		})
	end

	Section9:AddToggle({
	Title = "Auto Shovel Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section9:AddSeperator({ " - [ Sprinkler Shovel ] - " })
	local children23 = ReplicatedStorage.ObjectModels:GetChildren()

	for k36, v42 in pairs(children23) do
		v42.Name:find("Sprinkler")
	end

	Section9:AddDropdown({
	Title = "Select Sprinkler  ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v42.Name },
	Saver = true,
	Callback = function()
		end
})

	Section9:AddInput({
	Title = "Delay To Shovel Sprinkler",
	Content = "",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section9:AddToggle({
	Title = "Auto Shovel Sprinkler",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section10 = Tab2:AddSection("Automation Favorite Plants")

	for k37, v43 in data2.Fruits do
	end

	Section10:AddDropdown({
	Title = "Select Tree   ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k37 },
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Favorite Tree", "Auto UnFavorite Tree",
	}) do
		Section10:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section10:AddSeperator({ " - [ Favorite Fruits ] - " })

	for k38, v44 in data2.Fruits do
	end

	Section10:AddDropdown({
	Title = "Select Fruits       ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k38 },
	Saver = true,
	Callback = function()
		end
})

	for k39, v45 in data2.Mutations do
	end

	Section10:AddDropdown({
	Title = "Select Mutation          ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k39 },
	Saver = true,
	Callback = function()
		end
})

	Section10:AddDropdown({
	Title = "Select Variant          ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	Section10:AddDropdown({
	Title = "Select Threshold Mode ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	Section10:AddInput({
	Title = "Weight Threshold ",
	Content = "if you don't want use this, just input '0'",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Favorite Fruits", "Auto UnFavorite Fruits",
	}) do
		Section10:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section10:AddSeperator({ " - [ Other ] - " })

	for _, title in ipairs({
		"Auto UnFavorite All Tree", "Auto UnFavorite All Fruits",
	}) do
		Section10:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section11 = Tab2:AddSection("Automation Water")

	for k40, v46 in data2.Fruits do
	end

	Section11:AddDropdown({
	Title = "Select Fruits  ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k40 },
	Saver = true,
	Callback = function()
		end
})

	Section11:AddInput({
	Title = "Delay to Water ",
	Content = "",
	Default = "1",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Equip Watering Can", "Auto Water Fruits",
	}) do
		Section11:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section12 = Tab3:AddSection("Automation Fall Event")
	Section12:AddSeperator({ " - [ Fall Bloom ] - " })

	for _, title in ipairs({
		"Auto Collect Required Fruit", "Auto Submit Fall Bloom",
	}) do
		Section12:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section12:AddSeperator({ " - [ Fall Shop ] - " })

	Section12:AddDropdown({
	Title = "Select Fall Market Seed Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Turnip",
		"Parsley",
		"Autumn Seed Pack",
		"Meyer Lemon",
		"Carnival Pumpkin",
		"Kniphofia",
		"Golden Peach",
		"Maple Resin"
	},
	Saver = true,
	Callback = function()
		end
})

	Section12:AddDropdown({
	Title = "Select Fall Market Gear Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Firefly Jar",
		"Sky Lantern",
		"Maple Leaf Kite",
		"Leaf Blower",
		"Maple Syrup",
		"Maple Sprinkler",
		"Bonfire",
		"Harvest Basket",
		"Maple Leaf Charm",
		"Golden Acorn"
	},
	Saver = true,
	Callback = function()
		end
})

	Section12:AddDropdown({
	Title = "Select Fall Market Cosmetic Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Fall Crate",
		"Fall Leaf Chair",
		"Maple Flag",
		"Fall Hay Bale",
		"Flying Kite",
		"Autumn Crate",
		"Fall Fountain"
	},
	Saver = true,
	Callback = function()
		end
})

	Section12:AddDropdown({
	Title = "Select Fall Market Pet Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Fall Egg", "Chipmunk", "Red Squirrel", "Marmot", "Sugar Glider", "Space Squirrel" },
	Saver = true,
	Callback = function()
		end
})

	Section12:AddToggle({
	Title = "Auto Buy Fall Shop",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section13 = Tab3:AddSection("Automation Bee Event")
	Section13:AddSeperator({ " - [ Honey Compressor ] - " })

	Section13:AddToggle({
	Title = "Auto Honey Compressor",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section13:AddSeperator({ " - [ Bee Egg Inventory ] - " })

	Section13:AddToggle({
	Title = "ESP Bee Egg",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if not state then
				task.spawn(function()
					local children24 = workspace:GetChildren()

					for k41, v47 in children24 do
						v47.Name:find("Bee Egg")
						v47:GetAttribute("OwnerUserId")
					end
				end)
			end
		end
})

	Section13:AddSeperator({ " - [ Bee Wasp ] - " })
	Section13:AddParagraph({ Title = "Dungeon Wasp Status: ", Content = "N/A" })

	task.spawn(function()
		task.wait(2)
		task.wait(2)
		-- [envlog] the statements above repeat forever (loop)
	end)

	for _, item in ipairs({
		{ title = "Instant Kill Wasp", content = "" },
		{ title = "God Mode in Dungeon Wasp", content = "This helps you reach 100 waves. If your bee gets killed, you won’t be defeated, allowing you to reach higher waves using Instant Kill and AFK grinding." },
		{ title = "Auto Enter Dungeon Wasp", content = "" },
		{ title = "Auto Exit/Claim Dungeon at 100 Wave", content = "Use this to exit if you're stuck at Wave 100." },
		{ title = "Auto Collect Chest", content = "" },
		{ title = "Hop servers if no wasp is found", content = "" },
	}) do
		Section13:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section13:AddSeperator({ " - [ Upgrade Tree ] - " })

	Section13:AddToggle({
	Title = "Auto Upgrade Tree",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section13:AddSeperator({ " - [ Bee Egg Shop ] - " })

	Section13:AddDropdown({
	Title = "Select Bee Egg Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", "Common Bee Egg", "Rare Bee Egg", "Mythical Bee Egg", "Transcendent Bee Egg" },
	Saver = true,
	Callback = function()
		end
})

	Section13:AddToggle({
	Title = "Auto Buy Bee Egg Shop",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section13:AddSeperator({ " - [ Honey Seed Shop ] - " })

	Section13:AddDropdown({
	Title = "Select Honey Seed Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Honey Carrot",
		"Honey Strawberry",
		"Honey Blueberry",
		"Honey Buttercup",
		"Honey Tomato",
		"Honey Corn",
		"Honey Daffodil",
		"Honey Watermelon",
		"Honey Pumpkin",
		"Honey Apple",
		"Honey Bamboo",
		"Honey Coconut",
		"Honey Cactus",
		"Honey Dragon Fruit",
		"Honey Mango",
		"Honey Grape",
		"Honey Mushroom",
		"Honey Pepper",
		"Honey Cacao",
		"Honey Sunflower",
		"Honey Beanstalk",
		"Honey Ember Lily",
		"Honey Sugar Apple",
		"Honey Burning Bud",
		"Honey Giant Pinecone",
		"Honey Elder Strawberry",
		"Honey Romanesco",
		"Honey Crimson Thorn",
		"Honey Zebrazinkle",
		"Honey Octobloom",
		"Honey Alien Apple",
		"Honey Pollenvine"
	},
	Saver = true,
	Callback = function()
		end
})

	Section13:AddToggle({
	Title = "Auto Buy Honey Seed Shop",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section13:AddSeperator({ " - [ Honey Coin Shop ] - " })

	Section13:AddDropdown({
	Title = "Select Honey Coin Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Honey Honey Daisy",
		"Honey Honey Dew",
		"Honey Hive Seed Pack",
		"Honey Ambercomb",
		"Pollen Radar 2026",
		"Honey Coneflower",
		"Hive Egg",
		"Hive Crate",
		"Professor Bee",
		"Honey Birds of Paradise",
		"Honey Badger",
		"Honey Honey Hollow"
	},
	Saver = true,
	Callback = function()
		end
})

	Section13:AddToggle({
	Title = "Auto Buy Honey Coin Shop",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section13:AddSeperator({ " - [ Royal Jelly Shop ] - " })

	Section13:AddDropdown({
	Title = "Select Royal Jelly Shop",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Pollen Puffball",
		"Grape Droplet",
		"Carpenter Bee",
		"Pet Shard RoyalJelly",
		"Royal Jelly Fountain",
		"King Bee",
		"Pohutukawa"
	},
	Saver = true,
	Callback = function()
		end
})

	Section13:AddToggle({
	Title = "Auto Buy Royal Jelly Shop",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section14 = Tab3:AddSection("Automation Cooking Pot")
	Section14:AddSeperator({ " - [ Cooking Pot ] - " })

	for _, title in ipairs({
		"Ingredient 1", "Ingredient 2", "Ingredient 3", "Ingredient 4", "Ingredient 5",
	}) do
		for k42, v48 in data2.Fruits do
		end

		Section14:AddDropdown({
		Title = title,
		Content = "",
		Default = { "" },
		Multi = false,
		Options = { "None", k42 },
		Saver = true,
		Callback = function()
			end
		})
	end

	for _, item in ipairs({
		{ title = "Only Mutation Fruits", content = "This means that if you enable it, Auto Cook Pot will only use mutated fruits." },
		{ title = "Auto Cook Pot", content = "" },
		{ title = "Auto Claim Cooked Pot", content = "" },
	}) do
		Section14:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section15 = Tab3:AddSection("Automation Pet Mutations")

	for k47, v53 in pairs(data2.Pets) do
	end

	Section15:AddDropdown({
	Title = "Select Pets     ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k47 },
	Saver = true,
	Callback = function()
		end
})

	Section15:AddDropdown({
	Title = "Prevent Mutations Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = data2.PetMutations,
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Select Slot (For EXP Farm)", content = "Put pets that will help level up the focus pet (example: Peacocks + Ferret + the pet you want to age)" },
		{ title = "Select Slot (For Mutation Chamber Boost)", content = "Put Golem + Peacock. This slot is used to make the chamber time faster" },
		{ title = "Select Slot (For Phoenix Team)", content = "" },
	}) do
		Section15:AddDropdown({
		Title = item.title,
		Content = item.content,
		Default = { "" },
		Multi = false,
		Options = { "None", "1", "2", "3" },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section15:AddInput({
	Title = "Threshold Level Pet",
	Content = "Only submit pets that reach this level (example: 100 = only use level 100 pets)",
	Default = "100",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Allows Switch Loadouts", "Auto Mutations Pets",
	}) do
		Section15:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section16 = Tab3:AddSection("Automation Pet Boost")
	local PetsPhysical10 = workspace:FindFirstChild("PetsPhysical")
	local children25 = PetsPhysical10:GetChildren()

	for k48, v54 in pairs(children25) do
		v54:GetAttribute("OWNER")
	end

	local Dropdown4 = Section16:AddDropdown({
	Title = "Select Pets      ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section16:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown4:Clear()

			if state then
				local PetsPhysical11 = workspace:FindFirstChild("PetsPhysical")
				local children26 = PetsPhysical11:GetChildren()

				for k49, v55 in pairs(children26) do
					v55:GetAttribute("OWNER")
				end
			else
				local PetsPhysical12 = workspace:FindFirstChild("PetsPhysical")
				local children27 = PetsPhysical12:GetChildren()

				for k50, v56 in pairs(children27) do
					v56:GetAttribute("OWNER")
				end
			end

			Dropdown4:Refresh({}, { "" })
		end
})

	local PetBoosts = ReplicatedStorage:FindFirstChild("PetBoosts", true)
	local children28 = PetBoosts:GetChildren()

	for k51, v57 in children28 do
	end

	Section16:AddDropdown({
	Title = "Select Boost Item",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v57.Name },
	Saver = true,
	Callback = function()
		end
})

	Section16:AddToggle({
	Title = "Auto Boost Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section16:AddSeperator({ " - [ Maple Syrup ] - " })
	local PetsPhysical13 = workspace:FindFirstChild("PetsPhysical")
	local children29 = PetsPhysical13:GetChildren()

	for k52, v58 in pairs(children29) do
		v58:GetAttribute("OWNER")
	end

	local Dropdown5 = Section16:AddDropdown({
	Title = "Select Pets       ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section16:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown5:Clear()

			if state then
				local PetsPhysical14 = workspace:FindFirstChild("PetsPhysical")
				local children30 = PetsPhysical14:GetChildren()

				for k53, v59 in pairs(children30) do
					v59:GetAttribute("OWNER")
				end
			else
				local PetsPhysical15 = workspace:FindFirstChild("PetsPhysical")
				local children31 = PetsPhysical15:GetChildren()

				for k54, v60 in pairs(children31) do
					v60:GetAttribute("OWNER")
				end
			end

			Dropdown5:Refresh({}, { "" })
		end
})

	Section16:AddToggle({
	Title = "Auto Maple Syrup Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section17 = Tab3:AddSection("Automation Ascension")

	Section17:AddInput({
	Title = "Multiplier Ascension",
	Content = "If you use the Vulnerability Multiplier method, you will get a lot of Garden Coins, but you will lose a lot of Sheckles. Use it at your own risk",
	Default = "100",
	Saver = true,
	Callback = function()
		end
})

	Section17:AddToggle({
	Title = "Auto Ascension",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section18 = Tab3:AddSection("Automation Finder")

	for _, title in ipairs({
		"Auto Find Marmot Mound", "Auto Find Acorn", "Auto Find Camel",
	}) do
		Section18:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section19 = Tab3:AddSection("Automation Crafting")

	for _, title in ipairs({
		"Select Gear Recipes", "Select Seed Recipes",
	}) do
		for k55, v61 in data do
		end

		Section19:AddDropdown({
		Title = title,
		Content = "",
		Default = { "" },
		Multi = false,
		Options = { "None" },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section19:AddToggle({
	Title = "Auto Craft",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section20 = Tab3:AddSection("Move Plants System")

	for k57, v63 in data2.Fruits do
	end

	Section20:AddDropdown({
	Title = "Select Plants",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k57 },
	Saver = true,
	Callback = function()
		end
})

	Section20:AddDropdown({
	Title = "Select Position   ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Random", "Player Position" },
	Saver = true,
	Callback = function()
		end
})

	Section20:AddToggle({
	Title = "Enable Move Plants",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section20:AddSeperator({ " - [ Move Plant To Pets ] - " })
	local PetsPhysical16 = workspace:FindFirstChild("PetsPhysical")
	local children32 = PetsPhysical16:GetChildren()

	for k58, v64 in pairs(children32) do
		v64:GetAttribute("OWNER")
	end

	local Dropdown6 = Section20:AddDropdown({
	Title = "Select Pets   ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {},
	Saver = true,
	Callback = function()
		end
})

	Section20:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown6:Clear()

			if state then
				local PetsPhysical17 = workspace:FindFirstChild("PetsPhysical")
				local children33 = PetsPhysical17:GetChildren()

				for k59, v65 in pairs(children33) do
					v65:GetAttribute("OWNER")
				end
			else
				local PetsPhysical18 = workspace:FindFirstChild("PetsPhysical")
				local children34 = PetsPhysical18:GetChildren()

				for k60, v66 in pairs(children34) do
					v66:GetAttribute("OWNER")
				end
			end

			Dropdown6:Refresh({}, { "" })
		end
})

	for k61, v67 in data2.Fruits do
	end

	Section20:AddDropdown({
	Title = "Select Plants  ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None", k61 },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Allow Move Plants to Pets If Passive is ready", content = "This means that if your pet's passive is ready, it will enable moving plants to the pet on Auto Move Plants To Pets" },
		{ title = "Auto Move Plants To Pets", content = "" },
	}) do
		Section20:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section21 = Tab3:AddSection("Reclaimer Plants System")

	for k62, v68 in data2.Fruits do
	end

	Section21:AddDropdown({
	Title = "Select Plants  ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k62 },
	Saver = true,
	Callback = function()
		end
})

	Section21:AddToggle({
	Title = "Auto Reclaimer Plants",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section22 = Tab3:AddSection("Automation Spray")
	Section22:AddSeperator({ " - [ Cleaning Spray ] - " })

	for k63, v69 in data2.Fruits do
	end

	Section22:AddDropdown({
	Title = "Select Fruits     ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k63 },
	Saver = true,
	Callback = function()
		end
})

	for k64, v70 in data2.Mutations do
	end

	Section22:AddDropdown({
	Title = "Select Mutations     ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k64 },
	Saver = true,
	Callback = function()
		end
})

	Section22:AddToggle({
	Title = "Auto Cleaning Spray Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section22:AddSeperator({ " - [ Spray Mutations ] - " })

	Section22:AddDropdown({
	Title = "Select Spray Mutations",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Choc",
		"Pollinated",
		"Shocked",
		"Cloudtouched",
		"Burnt",
		"Chilled",
		"Amber",
		"Windstruck",
		"Verdant",
		"Disco",
		"Wet",
		"Tranquil",
		"Corrupt",
		"HoneyGlazed",
		"Fried",
		"Cooked",
		"Bloom",
		"Glimmering"
	},
	Saver = true,
	Callback = function()
		end
})

	for k65, v71 in data2.Fruits do
	end

	Section22:AddDropdown({
	Title = "Select Fruits        ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k65 },
	Saver = true,
	Callback = function()
		end
})

	Section22:AddToggle({
	Title = "Auto Spray Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section23 = Tab3:AddSection("Automation Seed pack")

	Section23:AddDropdown({
	Title = "Select Seed Pack",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"All",
		"Night Seed Pack",
		"Festive Container",
		"Rainbow Exotic Flower Seed Pack",
		"Rare Gift",
		"Zenith Seed Pack",
		"Rainbow Exotic Culinarian Chest",
		"Rainbow Exotic Crafters Seed Pack",
		"Rainbow Exotic Enchanted Seed Pack",
		"Gourmet Seed Pack",
		"Normal Seed Pack",
		"Flower Seed Pack",
		"Silver Divine Seed Pack",
		"Exotic Hive Seed Pack",
		"Rainbow Exotic Sprout Seed Pack",
		"Rainbow Exotic Hive Seed Pack",
		"Exotic Gardener Seed Pack",
		"Hive Seed Pack",
		"Silver Common Seed Pack",
		"Silver Rare Seed Pack",
		"Exotic Kitsune Chest",
		"Exotic Zen Seed Pack",
		"Honey Hive Seed Pack",
		"Rainbow Exotic Easter Seed Pack",
		"Exotic Easter Seed Pack",
		"Exotic Santa's Surprise Present",
		"Easter Seed Pack",
		"Rainbow Exotic Enchanted Chest",
		"Admin Pack",
		"Exotic Enchanted Seed Pack",
		"Premium Night Seed Pack",
		"Rainbow Exotic Kitsune Chest",
		"Exotic Zenith Seed Pack",
		"Rainbow Gift",
		"Gold Gift",
		"Elemental Container",
		"Safari Seed Pack",
		"Mythical Gift",
		"Culinarian Chest",
		"Kitsune Chest",
		"Exotic Season 4 Seed Pack",
		"Rainbow Exotic Nutty Chest",
		"Rainbow Exotic Holiday Seed Pack",
		"Exotic Flower Seed Pack",
		"Bad Present",
		"Exotic Holiday Seed Pack",
		"Basic Seed Pack",
		"Exotic Nutty Chest",
		"Prime Seed Pack",
		"Exotic Summer Seed Pack",
		"Rainbow Exotic Santa's Surprise Present",
		"Rainbow Exotic Season 4 Seed Pack",
		"Rainbow Exotic Gourmet Seed Pack",
		"Halloween Gear Box",
		"Enchanted Chest",
		"Sprout Seed Pack",
		"Christmas Present",
		"Normal Present",
		"Silver Legendary Seed Pack",
		"Rare Present",
		"Rainbow Exotic Buttercup Chest",
		"Rainbow Exotic Skyroot Chest",
		"Exotic Buttercup Chest",
		"Exotic Ancient Seed Pack",
		"Rainbow Buttercup Chest",
		"Rainbow Basic Seed Pack",
		"Silver Mythical Seed Pack",
		"Silver Uncommon Seed Pack",
		"Rainbow Premium Seed Pack",
		"Artisan Container",
		"Zen Seed Pack",
		"Exotic Gem Chest",
		"Nutty Chest",
		"Rainbow Exotic Gem Chest",
		"Season 4 Seed Pack",
		"Gem Chest",
		"Rainbow Exotic Safari Seed Pack",
		"Exotic Crafters Seed Pack",
		"Exotic Safari Seed Pack",
		"Special Exotic Spooky Chest",
		"Common Gift",
		"Santa's Surprise Present",
		"Exotic Season 5 Seed Pack",
		"Exotic Spooky Chest",
		"Rainbow Exotic Fall Seed Pack",
		"Holiday Seed Pack",
		"Rainbow Exotic Season 5 Seed Pack",
		"Exotic Seed Pack",
		"Ancient Seed Pack",
		"Season 5 Seed Pack",
		"Silver Fall Seed Pack",
		"Rainbow Exotic Zen Seed Pack",
		"Rainbow Exotic Prime Seed Pack",
		"Exotic Enchanted Chest",
		"Exotic Culinarian Chest",
		"Enchanted Seed Pack",
		"Exotic Fall Seed Pack",
		"Rainbow Exotic Zenith Seed Pack",
		"Fall Seed Pack",
		"Summer Seed Pack",
		"Exotic Sprout Seed Pack",
		"Rainbow Gardener Seed Pack",
		"Crafters Seed Pack",
		"Rainbow Exotic Ancient Seed Pack",
		"Silver Prismatic Seed Pack",
		"Exotic Skyroot Chest",
		"Skyroot Chest",
		"Premium Seed Pack",
		"Gardener Seed Pack",
		"Buttercup Chest",
		"Spooky Chest",
		"Exotic Prime Seed Pack",
		"Exotic Gourmet Seed Pack",
		"Rainbow Exotic Summer Seed Pack"
	},
	Saver = true,
	Callback = function()
		end
})

	Section23:AddToggle({
	Title = "Auto Open Seedpack",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section23:AddSeperator({ " - [ Skipper ] - " })

	Section23:AddDropdown({
	Title = "Select Rarity Seed ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Common", "Uncommon", "Rare", "Legendary", "Mythical", "Divine", "Prismatic" },
	Saver = true,
	Callback = function()
		end
})

	Section23:AddToggle({
	Title = "Auto Skipper At Rarity",
	Content = "This will get you a good seed or something by skipping.",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section24 = Tab3:AddSection("Automation Weather")

	Section24:AddToggle({
	Title = "Auto Activate Crystal",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local lastSection3 = Tab2:AddSection("Automation Crate")

	for k66, v72 in pairs(data2.Crates) do
	end

	lastSection3:AddDropdown({
	Title = "Select Items  ",
	Content = "Note: Xeno ,Solara, Luna, JJSploit is not supports",
	Default = { "" },
	Multi = true,
	Options = { v72 },
	Saver = true,
	Callback = function()
		end
})

	lastSection3:AddInput({
	Title = "Delay To Hop",
	Content = "Recommended: 10",
	Default = "5",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Hop Until Found Crate Has Items  ", "Auto Open If Found Crate Has Items  ",
	}) do
		lastSection3:AddToggle({
		Title = title,
		Content = "Note: Xeno ,Solara, Luna, JJSploit is not supports",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section26 = Tab4:AddSection("Favourite Fruits")

	for k67, v73 in data2.Fruits do
	end

	Section26:AddDropdown({
	Title = "Select Fruits    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k67 },
	Saver = true,
	Callback = function()
		end
})

	for k68, v74 in data2.Mutations do
	end

	Section26:AddDropdown({
	Title = "Select Mutations    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k68 },
	Saver = true,
	Callback = function()
		end
})

	Section26:AddDropdown({
	Title = "Select Variant    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	Section26:AddDropdown({
	Title = "Threshold Weight Mode  ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	Section26:AddInput({
	Title = "Threshold Weight   ",
	Content = "If you don't use this, Just Input `0`",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Favourite Fruits", "Auto UnFavourite Fruits", "Auto Favourite / UnFavourite Fruits",
		"Auto UnFavourite All Fruits",
	}) do
		Section26:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section27 = Tab4:AddSection("Favourite Pets")

	for k69, v75 in pairs(data2.Pets) do
	end

	Section27:AddDropdown({
	Title = "Select Pets       ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k69 },
	Saver = true,
	Callback = function()
		end
})

	Section27:AddDropdown({
	Title = "Select Threshold Mode     ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Weights Threshold     ", "Age Threshold     ",
	}) do
		Section27:AddInput({
		Title = title,
		Content = "if you don't want use this, just input '0' ",
		Default = "0",
		Saver = true,
		Callback = function()
			end
		})
	end

	for _, title in ipairs({
		"Auto Favourite Pets", "Auto UnFavourite Pets", "Auto Favourite / UnFavourite Pets",
		"Auto UnFavourite All Pets",
	}) do
		Section27:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section28 = Tab4:AddSection("Automation Trade / Gift")
	local players = Players:GetPlayers()

	for k70, v76 in players do
	end

	local Dropdown7 = Section28:AddDropdown({
	Title = "Select Players",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { v76.Name },
	Saver = true,
	Callback = function()
		end
})

	Section28:AddButton({
	Title = "Refresh Select Players",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown7:Clear()

			if state then
				local players2 = Players:GetPlayers()

				for k71, v77 in players2 do
				end

				Dropdown7:Refresh({ v77.Name }, { "" })
			else
				local players3 = Players:GetPlayers()

				for k72, v78 in players3 do
				end

				Dropdown7:Refresh({ v78.Name }, { "" })
			end
		end
})

	Section28:AddSeperator({ " - [ Fruits ] - " })

	for k73, v79 in data2.Fruits do
	end

	Section28:AddDropdown({
	Title = "Select Fruits   ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k73 },
	Saver = true,
	Callback = function()
		end
})

	for k74, v80 in data2.Mutations do
	end

	Section28:AddDropdown({
	Title = "Select Mutation   ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k74 },
	Saver = true,
	Callback = function()
		end
})

	Section28:AddDropdown({
	Title = "Select Variant   ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	Section28:AddInput({
	Title = "Delay To Gift",
	Content = "",
	Default = "0.1",
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Give Fruits To Player", "Auto Give Favourited Fruits To Player",
	}) do
		Section28:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section28:AddSeperator({ " - [ Pets ] - " })

	for k75, v81 in pairs(data2.Pets) do
	end

	Section28:AddDropdown({
	Title = "Choose Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k75 },
	Saver = true,
	Callback = function()
		end
})

	Section28:AddDropdown({
	Title = "Select Threshold Mode   ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Weights Threshold   ", content = "if you don't want use this, just input '0' ", default = "0" },
		{ title = "Age Threshold   ", content = "if you don't want use this, just input '0' ", default = "0" },
		{ title = "Delay To Give", content = "", default = "0.1" },
	}) do
		Section28:AddInput({
		Title = item.title,
		Content = item.content,
		Default = item.default,
		Saver = true,
		Callback = function()
			end
		})
	end

	Section28:AddToggle({
	Title = "Auto Give Pet To Players",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section28:AddSeperator({ " - [ Other ] - " })

	Section28:AddInput({
	Title = "Delay To Accept",
	Content = "",
	Default = "0.1",
	Saver = true,
	Callback = function()
		end
})

	Section28:AddToggle({
	Title = "Auto Accept Trade",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section28:AddSeperator({ " - [ Trade System ] - " })

	Section28:AddToggle({
	Title = "Hide Trade Ui",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
					local TradingUI = PlayerGui:FindFirstChild("TradingUI")
					local LiveTrade = TradingUI:FindFirstChild("LiveTrade")
					local result3 = Lighting:QueryDescendants("BlurEffect")

					for k76, v82 in result3 do
						v82.Enabled = false
					end

					LiveTrade.Visible = false
				end)
			else
				task.spawn(function()
					local TradingUI2 = PlayerGui:FindFirstChild("TradingUI")
					local LiveTrade2 = TradingUI2:FindFirstChild("LiveTrade")
					local result4 = Lighting:QueryDescendants("BlurEffect")

					for k77, v83 in result4 do
						v83.Enabled = true
					end

					LiveTrade2.Visible = true
				end)
			end
		end
})

	local Section29 = Tab5:AddSection("Shop Seeds")
	local Seed_Shop = PlayerGui:FindFirstChild("Seed_Shop")
	Seed_Shop:FindFirstChild("Frame")
	local ScrollingFrame = Seed_Shop.Frame:FindFirstChild("ScrollingFrame")
	local children35 = ScrollingFrame:GetChildren()

	for k78, v84 in pairs(children35) do
		v84.Name:find("Padding")
	end

	Section29:AddDropdown({
	Title = "Select Seed ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Buy Seeds", "Auto Buy All Seeds", "Auto Buy Best Seeds",
	}) do
		Section29:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	Section29:AddSeperator({ " - [ Dailys Deals ] - " })

	Section29:AddDropdown({
	Title = "Select Dailys Deals",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Feijoa",
		"Cocomango",
		"Avocado",
		"Mushroom",
		"Romanesco",
		"Bell Pepper",
		"Pitcher Plant",
		"Cacao",
		"Grape",
		"Broccoli",
		"Kiwi",
		"Giant Pinecone",
		"Burning Bud",
		"Prickly Pear",
		"Cauliflower",
		"Sugar Apple",
		"Ember Lily",
		"Beanstalk",
		"Pepper",
		"Orange Tulip",
		"Crimson Thorn",
		"Elder Strawberry",
		"Loquat",
		"Pineapple",
		"Green Apple",
		"Banana",
		"Rafflesia",
		"Potato",
		"Brussels Sprout"
	},
	Saver = true,
	Callback = function()
		end
})

	Section29:AddToggle({
	Title = "Auto Buy Dailys Deals",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	for _, item in ipairs({
		{ text = "Shop Eggs", childName = "PetShop_UI", title2 = "Select Eggs  ", text2 = "Auto Buy Eggs", text3 = "Auto Buy All Eggs", text4 = "Auto Buy Best Eggs" },
		{ text = "Shop Gears", childName = "Gear_Shop", title2 = "Select Gears", text2 = "Auto Buy Gears", text3 = "Auto Buy All Gears", text4 = "Auto Buy Best Gears" },
		{ text = "Shop Garden Ascension", childName = "GardenCoinShop_UI", title2 = "Select Garden", text2 = "Auto Buy Garden", text3 = "Auto Buy All Garden", text4 = "Auto Buy Best Garden" },
	}) do
		local Section30 = Tab5:AddSection(item.text)
		local PetShop_UI = PlayerGui:FindFirstChild(item.childName)
		PetShop_UI:FindFirstChild("Frame")
		local ScrollingFrame2 = PetShop_UI.Frame:FindFirstChild("ScrollingFrame")
		local children36 = ScrollingFrame2:GetChildren()

		for k79, v85 in pairs(children36) do
			v85.Name:find("Padding")
		end

		Section30:AddDropdown({
		Title = item.title2,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { "None" },
		Saver = true,
		Callback = function()
			end
		})

		for _, title in ipairs({
			item.text2, item.text3, item.text4,
		}) do
			Section30:AddToggle({
			Title = title,
			Content = "",
			Default = false,
			Saver = true,
			Warnings = "",
			Callback = function()
				end
			})
		end
	end

	local Section33 = Tab5:AddSection("Shop Pass Season")

	Section33:AddDropdown({
	Title = "Select Pass Season",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"Season 7 Crate",
		"Smith Hammer of Harvest",
		"Anchor",
		"Season 7 Seed Pack",
		"Levelup Lollipop",
		"Grow All",
		"Spirecrest"
	},
	Saver = true,
	Callback = function()
		end
})

	Section33:AddToggle({
	Title = "Auto Buy Pass Season",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section34 = Tab5:AddSection("Shop Cosmetic")
	local CosmeticShop_UI = PlayerGui:FindFirstChild("CosmeticShop_UI")
	local TopSegment = CosmeticShop_UI:FindFirstChild("TopSegment", true)
	local BottomSegment = CosmeticShop_UI:FindFirstChild("BottomSegment", true)
	local children39 = TopSegment:GetChildren()

	for k82, v88 in children39 do
	end

	local children40 = BottomSegment:GetChildren()

	for k83, v89 in children40 do
	end

	Section34:AddDropdown({
	Title = "Select Cosmetic",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { v88.Name, v89.Name },
	Saver = true,
	Callback = function()
		end
})

	Section34:AddToggle({
	Title = "Auto Buy Cosmetic",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section35 = Tab5:AddSection("Merchant Shop")

	Section35:AddDropdown({
	Title = "Select American Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", "Liberty Lily", "Firework Flower", "Firework", "Bald Eagle", "July 4th Crate" },
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Gnome Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", "Common Gnome Crate", "Farmers Gnome Crate", "Classic Gnome Crate", "Iconic Gnome Crate" },
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Honey Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", "Flower Seed Pack", "Honey Sprinkler", "Bee Egg", "Bee Crate", "Honey Crafters Crate" },
	Saver = true,
	Callback = function()
		end
})

	for _, item in ipairs({
		{ title = "Select Sky Merchant", text = "Night Staff", text2 = "Star Caller", text3 = "Mutation Spray Cloudtouched" },
		{ title = "Select Spray Merchant", text = "Mutation Spray Wet", text2 = "Mutation Spray Windstruck", text3 = "Mutation Spray Verdant" },
	}) do
		Section35:AddDropdown({
		Title = item.title,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { "None", item.text, item.text2, item.text3 },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section35:AddDropdown({
	Title = "Select Sprinkler Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Tropical Mist Sprinkler",
		"Berry Blusher Sprinkler",
		"Spice Spritzer Sprinkler",
		"Sweet Soaker Sprinkler",
		"Flower Froster Sprinkler",
		"Stalk Sprout Sprinkler"
	},
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Summer Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Cauliflower",
		"Rafflesia",
		"Green Apple",
		"Avocado",
		"Banana",
		"Pineapple",
		"Kiwi",
		"Bell Pepper",
		"Prickly Pear",
		"Loquat",
		"Feijoa",
		"Pitcher Plant",
		"Common Summer Egg",
		"Rare Summer Egg",
		"Paradise Egg"
	},
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Fall Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Fall Seed Pack",
		"Kniphofia",
		"Maple Resin",
		"Fall Egg",
		"Chipmunk",
		"Space Squirrel",
		"Red Panda",
		"Bonfire",
		"Harvest Basket",
		"Super Leaf Blower",
		"Rake",
		"Fall Crate",
		"Maple Crate",
		"Fall Fountain"
	},
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Halloween Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Spider Vine",
		"Monster Flower",
		"Frightwork",
		"Vampire Fang",
		"Specter",
		"Lich Statue",
		"SKULL",
		"GRAVE"
	},
	Saver = true,
	Callback = function()
		end
})

	Section35:AddDropdown({
	Title = "Select Safari Merchant",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = {
		"None",
		"Orange Delight",
		"Explorer's Compass",
		"Safari Crate",
		"Zebra Whistle",
		"Protea",
		"Lush Sprinkler",
		"Mini Shipping Container",
		"Baobab",
		"Pet Shard JUMBO",
		"Savannah Crate",
		"Gecko",
		"Hyena",
		"Cape Buffalo",
		"Hippo",
		"Ancestral Horn",
		"Crocodile",
		"Lion"
	},
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Auto Buy Merchant", "Auto Buy All Merchant", "Auto Buy Best Merchant",
	}) do
		Section35:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section36 = Tab6:AddSection("Booths")
	Section36:AddSeperator({ " - [ Claim Booths ] - " })

	Section36:AddToggle({
	Title = "Auto Claim Booths",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section37 = Tab6:AddSection("Sniper Booth Pets")
	Section37:AddSeperator({ " - [ Snipe Booth Pets ] - " })

	for k84, v90 in pairs(data2.Pets) do
	end

	Section37:AddDropdown({
	Title = "Choose Pets  ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k84 },
	Saver = true,
	Callback = function()
		end
})

	Section37:AddDropdown({
	Title = "Choose Mutations Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = data2.PetMutations,
	Saver = true,
	Callback = function()
		end
})

	Section37:AddDropdown({
	Title = "Select Threshold Mode          ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	for _, title in ipairs({
		"Weights Threshold      ", "Age Threshold      ", "Purchase Token Max",
	}) do
		Section37:AddInput({
		Title = title,
		Content = "if you don't want use this, just input '0' ",
		Default = "0",
		Saver = true,
		Callback = function()
			end
		})
	end

	Section37:AddToggle({
	Title = "Hop Server If Not Found",
	Content = "Automatically hop to another server if no matching pets are found in current server booths",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section37:AddSeperator({ " - [ Webhook ] - " })

	Section37:AddInput({
	Title = "Webhook URL Snipe",
	Content = "Input your webhook URL for snipe notifications",
	Default = "",
	Saver = true,
	Callback = function()
		end
})

	Section37:AddToggle({
	Title = "Webhook Snipe Booth",
	Content = "Send webhook notification when successfully sniping a pet",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section37:AddSeperator({ " - [ Snipe ] - " })

	Section37:AddToggle({
	Title = "Auto Snipe Booth Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section38 = Tab7:AddSection("Config Webhook")

	for _, item in ipairs({
		{ title = "Webhook URL", content = "Input your webhook URL." },
		{ title = "Ping Message/ID", content = "" },
	}) do
		Section38:AddInput({
		Title = item.title,
		Content = item.content,
		Default = "",
		Saver = true,
		Callback = function()
			end
		})
	end

	Section38:AddToggle({
	Title = "Allow Ping On Ping Message/ID",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section39 = Tab7:AddSection("Webhook Hatch Egg")

	for k85, v91 in pairs(data2.Pets) do
	end

	Section39:AddDropdown({
	Title = "Select Whitelist Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "All", k85 },
	Saver = true,
	Callback = function()
		end
})

	Section39:AddDropdown({
	Title = "Select Threshold Mode    ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	Section39:AddInput({
	Title = "Weights Threshold    ",
	Content = "if you don't want use this, just input '0' ",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section39:AddToggle({
	Title = "Webhook Hatch Eggs",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section40 = Tab7:AddSection("Webhook Mutations Machine")

	for k86, v92 in data2.PetMutations do
	end

	Section40:AddDropdown({
	Title = "Select Whitelist Mutations Pets",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "All", v92 },
	Saver = true,
	Callback = function()
		end
})

	Section40:AddToggle({
	Title = "Webhook Mutations Machine",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section41 = Tab7:AddSection("Webhook Egg Once Ready")
	local children41 = ReplicatedStorage.Assets.Models.EggModels:GetChildren()

	for k87, v93 in pairs(children41) do
	end

	Section41:AddDropdown({
	Title = "Select Whitelist Eggs",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "All", v93.Name },
	Saver = true,
	Callback = function()
		end
})

	for k88, v94 in pairs(data2.Pets) do
	end

	Section41:AddDropdown({
	Title = "Select Whitelist Pets ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "All", k88 },
	Saver = true,
	Callback = function()
		end
})

	Section41:AddDropdown({
	Title = "Select Threshold Mode      ",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Above", "Below" },
	Saver = true,
	Callback = function()
		end
})

	Section41:AddInput({
	Title = "Weights Pet Threshold",
	Content = "if you don't want use this, just input '0' ",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section41:AddToggle({
	Title = "Webhook Egg Once Ready",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	local Section42 = Tab7:AddSection("Webhook Disconnection Detection")

	Section42:AddToggle({
	Title = "Webhook Disconnection",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	task.spawn(function()
		local RobloxPromptGui = CoreGui:FindFirstChild("RobloxPromptGui")
		local promptOverlay = RobloxPromptGui:FindFirstChild("promptOverlay")
		onChildAdded(promptOverlay)
	end)

	local Section43 = Tab8:AddSection("Pet Loadout Switcher")

	for _, item in ipairs({
		{ title = "Select Slot (For Egg Reduction Time)", content = "" },
		{ title = "Select Slot (For Hatch Egg)", content = "" },
		{ title = "Select Slot (For Sell Pet)", content = "" },
		{ title = "Select Slot (For Farm Size Pet In Egg)", content = "When your egg becomes large, it will hatch all other eggs except the big one. Then it will switch to ‘Select File (For Farm Size Pet)’ to increase the egg’s size. Wait 15 seconds, and after that, it will hatch the big egg" },
	}) do
		Section43:AddDropdown({
		Title = item.title,
		Content = item.content,
		Default = { "" },
		Multi = false,
		Options = { "None", "1", "2", "3", "4", "5", "6" },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section43:AddInput({
	Title = "Weight Threshold (For Farm Size Pet In Egg)  ",
	Content = "If you don't use this, Just Input `0`",
	Default = "0",
	Saver = true,
	Callback = function()
		end
})

	Section43:AddDropdown({
	Title = "Select Slot (For Default)",
	Content = "Switch back to this slot after hatching or selling pets",
	Default = { "" },
	Multi = false,
	Options = { "None", "1", "2", "3", "4", "5", "6" },
	Saver = true,
	Callback = function()
		end
})

	Section43:AddInput({
	Title = "Delay To Switch",
	Content = "",
	Default = "10",
	Saver = true,
	Callback = function()
		end
})

	local Toggle = Section43:AddToggle({
	Title = "Auto Switch Loadouts",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	_G.AutoSwitchSlot = Toggle
	Section43:AddSeperator({ " - [ Craft ] - " })

	for _, title in ipairs({
		"Select Slot (For Crafting)", "Select Slot (For Speed Up)", "Select Slot (For Claim Craft)",
	}) do
		Section43:AddDropdown({
		Title = title,
		Content = "",
		Default = { "" },
		Multi = false,
		Options = { "None", "1", "2", "3" },
		Saver = true,
		Callback = function()
			end
		})
	end

	Section43:AddInput({
	Title = "Delay To Switch ",
	Content = "",
	Default = "10",
	Saver = true,
	Callback = function()
		end
})

	local Toggle2 = Section43:AddToggle({
	Title = "Auto Switch Loadouts ",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	_G.AutoSwitchSlot1 = Toggle2
	local Section44 = Tab8:AddSection("Pet Team Switcher")

	local Dropdown8 = Section44:AddDropdown({
	Title = "Select File (For Egg Reduction Time)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.File_Team1 = Dropdown8

	local Dropdown9 = Section44:AddDropdown({
	Title = "Select File (For Hatch Egg)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.File_Team2 = Dropdown9

	local Dropdown10 = Section44:AddDropdown({
	Title = "Select File (For Sell Pet)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.File_Team3 = Dropdown10

	local Dropdown11 = Section44:AddDropdown({
	Title = "Select File (For Farm Size Pet In Egg)",
	Content = "When your egg becomes large, it will hatch all other eggs except the big one. Then it will switch to ‘Select File (For Farm Size Pet)’ to increase the egg’s size. Wait 15 seconds, and after that, it will hatch the big egg",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.File_Team4 = Dropdown11

	local Dropdown12 = Section44:AddDropdown({
	Title = "Select File (For Default)",
	Content = "Switch back to this file/team after hatching or selling pets",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.File_DefaultTeam = Dropdown12

	for _, item in ipairs({
		{ title = "Weight Threshold (For Farm Size Pet In Egg)    ", content = "If you don't use this, Just Input `0`", default = "0" },
		{ title = "Delay To Switch  ", content = "", default = "10" },
	}) do
		Section44:AddInput({
		Title = item.title,
		Content = item.content,
		Default = item.default,
		Saver = true,
		Callback = function()
			end
		})
	end

	local Toggle3 = Section44:AddToggle({
	Title = "Auto Switch File",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	_G.AutoSwitchFile = Toggle3
	Section44:AddSeperator({ " - [ Craft ] - " })

	local Dropdown13 = Section44:AddDropdown({
	Title = "Select File (For Crafting)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.CraftFile1 = Dropdown13

	local Dropdown14 = Section44:AddDropdown({
	Title = "Select File (For Speed Up)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.CraftFile2 = Dropdown14

	local Dropdown15 = Section44:AddDropdown({
	Title = "Select File (For Claim Craft)",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.CraftFile3 = Dropdown15

	Section44:AddInput({
	Title = "Delay To Switch   ",
	Content = "",
	Default = "10",
	Saver = true,
	Callback = function()
		end
})

	local Toggle4 = Section44:AddToggle({
	Title = "Auto Switch File ",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	_G.AutoSwitchFile1 = Toggle4
	local Section45 = Tab8:AddSection("Pet Teams")
	Section45:AddSeperator({ " - [ Create Saver File ] - " })

	Section45:AddInput({
	Title = "File Name",
	Content = "",
	Default = "",
	Saver = true,
	Callback = function()
		end
})

	Section45:AddButton({
	Title = "Create File",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local children42 = workspace.PetsPhysical:GetChildren()

				for k89, v95 in pairs(children42) do
					v95:GetAttribute("OWNER")
				end
			else
				local children43 = workspace.PetsPhysical:GetChildren()

				for k90, v96 in pairs(children43) do
					v96:GetAttribute("OWNER")
				end
			end
		end
})

	Section45:AddSeperator({ " - [ Switch Pet Teams ] - " })

	local Dropdown16 = Section45:AddDropdown({
	Title = "Select File",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "None" },
	Saver = true,
	Callback = function()
		end
})

	_G.SelectFilePetTeam = Dropdown16

	Section45:AddButton({
	Title = "Switch File Pet Team",
	Content = "",
	Warnings = "",
	Callback = function()
			-- [envlog] error: LPH:5491: LPH:609: Script:3: attempt to concatenate boolean with string
		end
})

	Section45:AddSeperator({ " - [ Delete Pet Teams ] - " })

	Section45:AddButton({
	Title = "Delete File",
	Content = "",
	Warnings = "",
	Callback = function()
			-- [envlog] error: LPH:5543: LPH:618: Script:3: attempt to concatenate boolean with string
		end
})

	local Section46 = Tab8:AddSection("Performance")

	for _, item in ipairs({
		{ text = " - [ Tree ] - ", title = "Select Blacklist Tree", title2 = "Hide All Tree", content = "This won't Destroy your tree, Only Hide" },
		{ text = " - [ Fruit ] - ", title = "Select Blacklist Fruits  ", title2 = "Hide All Fruits", content = "This won't Destroy your Fruit, Only Hide" },
	}) do
		Section46:AddSeperator({ item.text })

		for k91, v97 in data2.Fruits do
		end

		Section46:AddDropdown({
		Title = item.title,
		Content = "",
		Default = { "" },
		Multi = true,
		Options = { "None", k91 },
		Saver = true,
		Callback = function()
			end
		})

		Section46:AddToggle({
		Title = item.title2,
		Content = item.content,
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
				task.spawn(function()
				end)
			end
		})
	end

	Section46:AddSeperator({ " - [ Other ] - " })

	Section46:AddButton({
	Title = "Remove All Garden Players",
	Content = "This does NOT mean removing your garden, it can remove other players' gardens to fix lag",
	Warnings = "",
	Callback = function(state)
			if state then
				local players4 = Players:GetPlayers()

				for k93, v99 in pairs(players4) do
					local Farm4 = workspace:FindFirstChild("Farm")
					local children44 = Farm4:GetChildren()

					for i7, v100 in ipairs(children44) do
						local Important4 = v100:FindFirstChild("Important")
						local Data4 = Important4:FindFirstChild("Data")
						Data4:FindFirstChild("Owner")
					end
				end
			else
				local players5 = Players:GetPlayers()

				for k94, v101 in pairs(players5) do
					local Farm5 = workspace:FindFirstChild("Farm")
					local children45 = Farm5:GetChildren()

					for i8, v102 in ipairs(children45) do
						local Important5 = v102:FindFirstChild("Important")
						local Data5 = Important5:FindFirstChild("Data")
						Data5:FindFirstChild("Owner")
					end
				end
			end
		end
})

	Section46:AddToggle({
	Title = "Auto Remove All Garden Players",
	Content = "This does NOT mean removing your garden, it can remove other players' gardens to fix lag",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section46:AddToggle({
	Title = "Remove Notification UI",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
					PlayerGui.Top_Notification.Enabled = false
				end)
			else
				task.spawn(function()
					PlayerGui.Top_Notification.Enabled = true
				end)
			end
		end
})

	local Section47 = Tab8:AddSection("Calculator")
	Section47:AddParagraph({ Title = "Inventory Total : 0", Content = "" })
	Section47:AddParagraph({ Title = "Plants Total : 0", Content = "" })

	Section47:AddButton({
	Title = "Update Inventory Total",
	Content = "",
	Warnings = "",
	Callback = function()
			local Backpack = Players.LocalPlayer:FindFirstChild("Backpack")
			local children46 = Backpack:GetChildren()

			for k95, v103 in pairs(children46) do
				local Item_String = v103:FindFirstChild("Item_String")
				v103:FindFirstChild("Variant")
				v103:FindFirstChild("Weight")
				local result5 = Item_String.Value:gsub("%b[]", "")
				result5:gsub("^%s*(.-)%s*$", "%1")
			end
			-- [envlog] error: LPH:5657: LPH:1116: LPH:1093: Script:3: attempt to index number with number
		end
})

	Section47:AddButton({
	Title = "Update Plants Total",
	Content = "",
	Warnings = "",
	Callback = function()
			local Farm6 = workspace:FindFirstChild("Farm")
			local children47 = Farm6:GetChildren()

			for i9, v104 in ipairs(children47) do
				local Important6 = v104:FindFirstChild("Important")
				local Data6 = Important6:FindFirstChild("Data")
				Data6:FindFirstChild("Owner")
			end
			-- [envlog] error: LPH:5670: LPH:904: Script:3: attempt to index nil with 'GetChildren'
		end
})

	local Section48 = Tab8:AddSection("Stealer")

	Section48:AddParagraph({
	Title = "Best Value",
	Content = "Player: N/A \nFruit: N/A\nWeight: N/A \nMutation: N/A \nVariant: N/A \nValue: N/A \n"
})

	Section48:AddButton({
	Title = "Update Best Value",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local players6 = Players:GetPlayers()

				for k96, v105 in pairs(players6) do
					local Farm7 = workspace:FindFirstChild("Farm")
					local children48 = Farm7:GetChildren()

					for i10, v106 in ipairs(children48) do
						local Important7 = v106:FindFirstChild("Important")
						local Data7 = Important7:FindFirstChild("Data")
						Data7:FindFirstChild("Owner")
					end
				end
			else
				local players7 = Players:GetPlayers()

				for k97, v107 in pairs(players7) do
					local Farm8 = workspace:FindFirstChild("Farm")
					local children49 = Farm8:GetChildren()

					for i11, v108 in ipairs(children49) do
						local Important8 = v108:FindFirstChild("Important")
						local Data8 = Important8:FindFirstChild("Data")
						Data8:FindFirstChild("Owner")
					end
				end
			end
		end
})

	Section48:AddButton({
	Title = "Steal Best Value",
	Content = "only If you have robux",
	Warnings = "",
	Callback = function(state)
			if state then
				local players8 = Players:GetPlayers()

				for k98, v109 in pairs(players8) do
					local Farm9 = workspace:FindFirstChild("Farm")
					local children50 = Farm9:GetChildren()

					for i12, v110 in ipairs(children50) do
						local Important9 = v110:FindFirstChild("Important")
						local Data9 = Important9:FindFirstChild("Data")
						Data9:FindFirstChild("Owner")
					end
				end
			else
				local players9 = Players:GetPlayers()

				for k99, v111 in pairs(players9) do
					local Farm10 = workspace:FindFirstChild("Farm")
					local children51 = Farm10:GetChildren()

					for i13, v112 in ipairs(children51) do
						local Important10 = v112:FindFirstChild("Important")
						local Data10 = Important10:FindFirstChild("Data")
						Data10:FindFirstChild("Owner")
					end
				end
			end
		end
})

	local Section49 = Tab8:AddSection("Inventory Ui")
	local BackpackGui = PlayerGui:WaitForChild("BackpackGui")
	local Backpack2 = BackpackGui:WaitForChild("Backpack")
	local Hotbar = Backpack2:WaitForChild("Hotbar")
	local Inventory = Backpack2:WaitForChild("Inventory")
	local ScrollingFrame5 = Inventory:WaitForChild("ScrollingFrame")
	local UIGridFrame = ScrollingFrame5:WaitForChild("UIGridFrame")

	Section49:AddToggle({
	Title = "Show Value Money In Fruits",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.defer(function()
					local children61 = Hotbar:GetChildren()

					for k109, v130 in pairs(children61) do
						local Value3 = v130:FindFirstChild("Value")
						Value3:Destroy()
					end

					local children62 = UIGridFrame:GetChildren()

					for k110, v131 in pairs(children62) do
						local Value4 = v131:FindFirstChild("Value")
						Value4:Destroy()
					end
				end)
			else
				task.defer(function()
					local children59 = Hotbar:GetChildren()

					for k107, v128 in pairs(children59) do
						local Value = v128:FindFirstChild("Value")
						Value:Destroy()
					end

					local children60 = UIGridFrame:GetChildren()

					for k108, v129 in pairs(children60) do
						local Value2 = v129:FindFirstChild("Value")
						Value2:Destroy()
					end
				end)
			end
		end
})

	local Section50 = Tab8:AddSection("Prompt Purchase")
	Section50:AddSeperator({ " - [ Config ] - " })

	Section50:AddDropdown({
	Title = "Purchase Type",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Token", "Robux" },
	Saver = true,
	Callback = function()
		end
})

	Section50:AddSeperator({ " - [ Shop Purchase ] - " })

	local Dropdown17 = Section50:AddDropdown({
	Title = "Select Purchase",
	Content = "",
	Default = { "" },
	Multi = false,
	Options = { "Please Click Load Purchase List Option" },
	Saver = true,
	Callback = function()
		end
})

	Section50:AddButton({
	Title = "Load Purchase List Option",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local developerProductsAsync = MarketplaceService:GetDeveloperProductsAsync()
				result2:SetNotification({ "Speed Hub X", "", "Loading Purchase List...", 5, 0.5 })
				local currentPage = developerProductsAsync:GetCurrentPage()

				for i14, v113 in ipairs(currentPage) do
				end

				result2:SetNotification({ "Speed Hub X", "", "Purchase List Loaded.", 5, 0.5 })
				Dropdown17:Clear()
				Dropdown17:Refresh({ v113.Name }, { "" })
			else
				local developerProductsAsync2 = MarketplaceService:GetDeveloperProductsAsync()
				result2:SetNotification({ "Speed Hub X", "", "Loading Purchase List...", 5, 0.5 })
				local currentPage2 = developerProductsAsync2:GetCurrentPage()

				for i15, v114 in ipairs(currentPage2) do
				end

				result2:SetNotification({ "Speed Hub X", "", "Purchase List Loaded.", 5, 0.5 })
				Dropdown17:Clear()
				Dropdown17:Refresh({ v114.Name }, { "" })
			end
		end
})

	Section50:AddButton({
	Title = "Purchase",
	Content = "",
	Warnings = "This has some risk. If you buy something that doesn’t give you anything in-game, you use it at your own risk.",
	Callback = function()
			result2:SetNotification({ "Speed Hub X", "", "Please Select Purchase.", 5, 0.5 })
		end
})

	local Section51 = Tab8:AddSection("Server")
	Section51:AddSeperator({ " - [ Ping ] - " })

	Section51:AddInput({
	Title = "Set Ping",
	Content = "",
	Default = "500",
	Saver = true,
	Callback = function()
		end
})

	Section51:AddToggle({
	Title = "Enable Set Ping",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
					local result6 = settings()
					local NetworkSettings = result6:GetService("NetworkSettings")
					-- [envlog] error: LPH:6031: Script:3: attempt to perform arithmetic (mul) on nil and number
				end)
			else
				task.spawn(function()
					settings()
					NetworkSettings.IncomingReplicationLag = 0
				end)
			end
		end
})

	Section51:AddSeperator({ " - [ Job Server ] - " })

	Section51:AddInput({
	Title = "Job ID",
	Content = "",
	Default = "",
	Saver = true,
	Callback = function()
		end
})

	Section51:AddButton({
	Title = "Join Job ID",
	Content = "",
	Warnings = "",
	Callback = function()
			TeleportService:TeleportToPlaceInstance(0, State["Job ID"], Players.LocalPlayer)
		end
})

	Section51:AddSeperator({ " - [ Other ] - " })

	for _, item in ipairs({
		{ title = "Auto Execute Script When Reconnected", content = "this means when you reconnectd and then execute the speed hub x script without manually executing, and you must enable 'Auto Reconnect' first, it is useful for farmers ugphone or somethings", default = true },
		{ title = "Auto Reconnect", content = "", default = false },
	}) do
		Section51:AddToggle({
		Title = item.title,
		Content = item.content,
		Default = item.default,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	task.spawn(function()
		local RobloxPromptGui2 = CoreGui:FindFirstChild("RobloxPromptGui")
		local promptOverlay2 = RobloxPromptGui2:FindFirstChild("promptOverlay")
		onChildAdded(promptOverlay2)
	end)

	local Section52 = Tab8:AddSection("Hop Server")
	Section52:AddSeperator({ " - [ Hop Place Version | Current : 0 ] - " })

	Section52:AddInput({
	Title = "Place Version",
	Content = "",
	Default = "",
	Saver = true,
	Callback = function()
		end
})

	Section52:AddToggle({
	Title = "Saver Auto Hop Until Place Version",
	Content = "This means that when you enable 'Auto Hop Until Place Version', it will stay enabled even after rejoining or hopping",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section52:AddToggle({
	Title = "Auto Hop Until Place Version",
	Description = "",
	Default = false,
	Saver = false,
	Callback = function()
			task.spawn(function()
			end)
		end
})

	Section52:AddSeperator({ " - [ Hop Server ] - " })

	Section52:AddButton({
	Title = "Hop Server",
	Content = "",
	Warnings = "",
	Callback = function(state)
			-- isfolder("Speed Hub X Server System") -> false
			makefolder("Speed Hub X Server System")

			if state then
				-- isfile("Speed Hub X Server System/Cached_Server_0.json") -> false
				-- isfile("Speed Hub X Server System/Cursor_0.txt") -> false
				local response5 = game:HttpGet("https://games.roblox.com/v1/games/0/servers/Public?sortOrder=Asc&limit=100")
				local data3 = HttpService:JSONDecode(response5)
				writefile("Speed Hub X Server System/Cursor_0.txt", data3.nextPageCursor)
				local json = HttpService:JSONEncode({ Cached_Time = 1795635501, Server = data3.data })
				writefile("Speed Hub X Server System/Cached_Server_0.json", json)

				for i16, v115 in ipairs(data3.data) do
					-- condition: v115.playing < v115.maxPlayers  (assumed true)
				end

				TeleportService:TeleportToPlaceInstance(0, v115.id)
			else
				for i17, v116 in ipairs(data3.data) do
					-- condition: v116.playing < v116.maxPlayers  (assumed true)
				end

				TeleportService:TeleportToPlaceInstance(0, v116.id)
			end
		end
})

	local Section53 = Tab8:AddSection("ESP")

	for k100, v117 in data2.Fruits do
	end

	Section53:AddDropdown({
	Title = "Select Fruits    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "None", k100 },
	Saver = true,
	Callback = function()
		end
})

	for k101, v118 in data2.Mutations do
	end

	Section53:AddDropdown({
	Title = "Select Mutations    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { k101 },
	Saver = true,
	Callback = function()
		end
})

	Section53:AddDropdown({
	Title = "Select Variant    ",
	Content = "",
	Default = { "" },
	Multi = true,
	Options = { "Normal", "Gold", "Rainbow", "Silver", "Diamond", "Jelly" },
	Saver = true,
	Callback = function()
		end
})

	Section53:AddToggle({
	Title = "Allow Show Value Money",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section53:AddToggle({
	Title = "ESP Fruit",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if not state then
				task.spawn(function()
					local Farm11 = workspace:FindFirstChild("Farm")
					local children52 = Farm11:GetChildren()

					for i18, v119 in ipairs(children52) do
						local Important11 = v119:FindFirstChild("Important")
						local Data11 = Important11:FindFirstChild("Data")
						Data11:FindFirstChild("Owner")
					end
					-- [envlog] error: LPH:6130: LPH:904: Script:3: attempt to index nil with 'GetChildren'
				end)
			end
		end
})

	Section53:AddSeperator({ " - [ Eggs ] - " })

	Section53:AddToggle({
	Title = "Disable ESP Cooldown Egg",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function()
		end
})

	Section53:AddToggle({
	Title = "ESP Eggs",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if not state then
				task.spawn(function()
					local Farm12 = workspace:FindFirstChild("Farm")
					local children53 = Farm12:GetChildren()

					for i19, v120 in ipairs(children53) do
						local Important12 = v120:FindFirstChild("Important")
						local Data12 = Important12:FindFirstChild("Data")
						Data12:FindFirstChild("Owner")
					end
				end)
			end
		end
})

	Section53:AddSeperator({ " - [ Other ] - " })

	Section53:AddToggle({
	Title = "ESP Crates",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if not state then
				task.spawn(function()
					local Farm13 = workspace:FindFirstChild("Farm")
					local children54 = Farm13:GetChildren()

					for i20, v121 in ipairs(children54) do
						local Important13 = v121:FindFirstChild("Important")
						local Data13 = Important13:FindFirstChild("Data")
						Data13:FindFirstChild("Owner")
					end
				end)
			end
		end
})

	local PetsPhysical19 = workspace:FindFirstChild("PetsPhysical")
	local children55 = PetsPhysical19:GetChildren()

	for k102, v122 in pairs(children55) do
		v122:GetAttribute("OWNER")
	end

	local Dropdown18 = Section53:AddDropdown({
	Title = "Select Pets    ",
	Content = "",
	Default = { "All" },
	Multi = true,
	Options = { "All" },
	Saver = true,
	Callback = function()
		end
})

	Section53:AddButton({
	Title = "Refresh Select Pets",
	Content = "",
	Warnings = "",
	Callback = function(state)
			Dropdown18:Clear()

			if state then
				local PetsPhysical20 = workspace:FindFirstChild("PetsPhysical")
				local children56 = PetsPhysical20:GetChildren()

				for k103, v123 in pairs(children56) do
					v123:GetAttribute("OWNER")
				end
			else
				local PetsPhysical21 = workspace:FindFirstChild("PetsPhysical")
				local children57 = PetsPhysical21:GetChildren()

				for k104, v124 in pairs(children57) do
					v124:GetAttribute("OWNER")
				end
			end

			Dropdown18:Refresh({ "All" }, { "" })
		end
})

	Section53:AddToggle({
	Title = "ESP Pets",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				task.spawn(function()
				end)
			else
				task.spawn(function()
					local PetsPhysical22 = workspace:FindFirstChild("PetsPhysical")
					local children58 = PetsPhysical22:GetChildren()

					for i21, v125 in ipairs(children58) do
						v125:GetAttribute("OWNER")
					end
				end)
			end
		end
})

	local Section54 = Tab8:AddSection("More FPS")

	Section54:AddButton({
	Title = "Reduce Lag",
	Content = "",
	Warnings = "",
	Callback = function(state)
			if state then
				local descendants = workspace:GetDescendants()

				for k105, v126 in pairs(descendants) do
					v126.Parent:FindFirstChildWhichIsA("Humanoid")
					v126:Destroy()
				end
			else
				local descendants2 = workspace:GetDescendants()

				for k106, v127 in pairs(descendants2) do
					v127.Parent:FindFirstChildWhichIsA("Humanoid")
					v127:Destroy()
				end
			end
		end
})

	Section54:AddToggle({
	Title = "Show Screen White",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				RunService:Set3dRenderingEnabled(false)
			else
				RunService:Set3dRenderingEnabled(true)
			end
		end
})

	Section54:AddToggle({
	Title = "Show Screen Black",
	Content = "",
	Default = false,
	Saver = true,
	Warnings = "",
	Callback = function(state)
			if state then
				Lighting.ExposureCompensation = -10
			else
				Lighting.ExposureCompensation = 0
			end
		end
})

	for _, title in ipairs({
		"Reduce Pet Visual Effects", "Reduce Pet Animation",
	}) do
		Section54:AddToggle({
		Title = title,
		Content = "",
		Default = false,
		Saver = true,
		Warnings = "",
		Callback = function()
			end
		})
	end

	local Section55 = Tab9:AddSection("Reset Config")

	Section55:AddButton({
	Title = "Reset Script Config",
	Content = "",
	Warnings = "",
	Callback = function()
			-- isfolder("Speed_Hub") -> false
			-- isfolder("SpeedHubX") -> false
			-- isfolder("Speed Hub X") -> false
			-- isfolder("Speed Hub") -> false
			-- isfolder("Speed_Hub_X") -> false
		end
})

	task.spawn(function()
		result2:AddSettingUi(Window)
	end, result2, Window)
end)
