-- Deobfuscated by deobf (dynamic trace)
-- source: 289c2cb8cb4b9683.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: script error: LPH:84: LPH:83: Chilli Library failed to load: LPH:55: [string "Luraph"]:1: Chilli Library bootstrap is invalid.
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/289c2cb8cb4b9683.deobf.luau.harness.luau:5338
--   [string "Luraph"]:1 function Vn
--   [string "Luraph"]:1
--   [string "Luraph"]:1
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/289c2cb8cb4b9683.deobf.luau.harness.luau:5343
--   
-- 117 statements recorded in 3.47s
-- URLs requested:
--   https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink
--   https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli%20Library

-- [deobf] folded 2 repeated calls into 1 helper functions and 1 unrolled runs into loops
-- loadstring() of 177494 bytes: "return setmetatable({[16]=getfenv,U=function(q,K,g,k,P,r,C,_,O,v,B)if K<=72 then if K<=71 then local U=q[68](C,O+2);local S,V=not(128>U)and 56 or 199,P[1];return S,P[2],V,v,O,k,U;else _[g]=k;_[_[4]]=v"
-- [deobf] removed 58 lines of the obfuscator's environment/anti-tamper probes
local function helper()
	local response = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink")
	loadstring(response)()
end

task.spawn(function()
	helper()
end, function()
	helper()
end)

task.wait()
local CoreGui = game:GetService("CoreGui")
local hui = gethui()
local children = CoreGui:GetChildren()

for i, v in ipairs(children) do
	v:GetAttribute("ChilliLibraryOwned")
end

local children2 = hui:GetChildren()

for i2, v2 in ipairs(children2) do
	v2:GetAttribute("ChilliLibraryOwned")
end

local response3 = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli%20Library")

for _, value in ipairs({
	1.5, 2, 2.5, 3, 3.5,
}) do
	loadstring(response3)()
	task.wait(value)
	task.wait()
	local hui2 = gethui()
	local children3 = CoreGui:GetChildren()

	for i3, v3 in ipairs(children3) do
		v3:GetAttribute("ChilliLibraryOwned")
	end

	local children4 = hui2:GetChildren()

	for i4, v4 in ipairs(children4) do
		v4:GetAttribute("ChilliLibraryOwned")
	end
end

loadstring(response3)()
task.wait(4)
