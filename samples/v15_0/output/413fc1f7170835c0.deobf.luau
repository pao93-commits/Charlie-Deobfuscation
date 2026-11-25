-- Deobfuscated by deobf (dynamic trace)
-- source: 413fc1f7170835c0.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 75 statements recorded in 1.02s
-- URLs requested:
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted
--   https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua
-- non-standard globals touched: decompile, load

-- [deobf] folded 6 repeated calls into 1 helper functions and 0 unrolled runs into loops
-- [deobf] removed 29 lines of the obfuscator's environment/anti-tamper probes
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
Folder2.Name = "34331178"
Folder:WaitForChild("34331178")
Folder:Destroy()
Folder2:Destroy()
local HttpService = game:GetService("HttpService")
onAttributeChanged(HttpService)
local RunService = game:GetService("RunService")
onAttributeChanged(RunService)
task.wait()
game:IsLoaded()

-- loadstring() of 794 bytes: " \n  function LPH_NO_VIRTUALIZE(f) return f end;\n  function LPH_JIT_MAX(f) return f end;\n  function LPH_JIT(f) return f end;\n\n  function LPH_ENCNUM(n, ...) return n end;\n  function LPH_ENCSTR(s, ...) r"
local response = request({
	Method = "GET",
	Url = "https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Key%20System/Encrypted"
})

response.Body:find("$", 1, true)

task.spawn(function()
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	Instance.new("VirtualInputManager")
	local Lighting = game:GetService("Lighting")
	local VirtualUser = game:GetService("VirtualUser")
	local CollectionService = game:GetService("CollectionService")
	local TeleportService = game:GetService("TeleportService")
	local TweenService = game:GetService("TweenService")
	local PathfindingService = game:GetService("PathfindingService")
	local CoreGui = game:GetService("CoreGui")
	Players.LocalPlayer:WaitForChild("PlayerGui")
	-- identifyexecutor() -> "Wave"
	local response2 = game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/refs/heads/main/Library/Lib_5.5.0.lua")
	local result = load(response2)
	result()
	-- loadstring() of 966 bytes: "local a={}do function a:Toggle(b,c,d,e,f,g,h)c=c or\"\"d=d or\"\"e=e or false;f=f or false;g=g or function()end;h=h or\"\"return b:AddToggle({Title=c,Content=d,Default=e,Callback=g,Saver=f,Warnings=h})end;f"
	local SharedModules = ReplicatedStorage:FindFirstChild("SharedModules")
	local TimeCycleData = SharedModules:FindFirstChild("TimeCycleData")
	require(TimeCycleData)
	decompile(TimeCycleData)
	-- [envlog] error: LPH:2158: LPH:1160: LPH:1081: LPH:1013: LPH:253: Script:3: invalid argument #1 to 'getfenv' (number expected, got userdata)
end)
