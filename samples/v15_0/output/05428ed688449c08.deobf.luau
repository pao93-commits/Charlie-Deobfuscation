-- run status: script error: [string "Luraph"]:1: attempt to get length of a number value
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/05428ed688449c08.deobf.luau.harness.luau:5500
--   [string "Luraph"]:1
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/05428ed688449c08.deobf.luau.harness.luau:5505
--   
-- 50 statements recorded in 2.24s

-- loadstring() of 233884 bytes: "return setmetatable({Rr=function(j,B,P,O,K,Z,T,i)if i<=17 then local i=j[106](O,2+B);return not not(128<=i)and 32 or 19,O,B,i;else local i,k,q,c=j[106](O,B+3),2097152*(K-128),Z-128,(T-128)*16384;local"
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
Folder2.Name = "945329626"
Folder:WaitForChild("945329626")
Folder:Destroy()
Folder2:Destroy()
local HttpService = game:GetService("HttpService")
onAncestryChanged(HttpService)
local RunService = game:GetService("RunService")
onAncestryChanged(RunService)
warn("JNKIE: Executor compatibility check failed (PC-E01).")
