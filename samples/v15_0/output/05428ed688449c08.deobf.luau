-- source: 05428ed688449c08.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: script error: [string "Luraph"]:1: attempt to get length of a number value
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/05428ed688449c08.deobf.luau.harness.luau:5337
--   [string "Luraph"]:1
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/05428ed688449c08.deobf.luau.harness.luau:5342
--   
-- 50 statements recorded in 2.28s

-- loadstring() of 233884 bytes: "return setmetatable({Rr=function(j,B,P,O,K,Z,T,i)if i<=17 then local i=j[106](O,2+B);return not not(128<=i)and 32 or 19,O,B,i;else local i,k,q,c=j[106](O,B+3),2097152*(K-128),Z-128,(T-128)*16384;local"
task.spawn(function(...)
end)
task.spawn(function(...)
end)
task.delay(953, function(...)
end)
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
Frame.Position = UDim2.new(0, 0, 0, 0)
Frame.Size = UDim2.new(0, 174, 0, 241)
Frame.Parent = ScreenGui
local Path2D = Instance.new("Path2D")
Path2D.Parent = Frame
Path2D:SetControlPoints({ Path2DControlPoint.new(UDim2.new(0, -4, 0.5, 1), UDim2.new(-0.0625, 2, 0, -7), UDim2.new(0.125, 6, 0, 0)), Path2DControlPoint.new(UDim2.new(0, 1, 0.5, 0), UDim2.new(0, 0, 0, 0), UDim2.new(0, -1, 0, 0)), Path2DControlPoint.new(UDim2.new(0, 2, 0, 4), UDim2.new(0, -2, 0, -2), UDim2.new(0, 0, 0, 0)), Path2DControlPoint.new(UDim2.new(0, 0, 0, -7), UDim2.new(0, -2, 0, 1), UDim2.new(0, 6, 0.0625, -2)), Path2DControlPoint.new(UDim2.new(0, -6, 0.5, 9), UDim2.new(0, -5, 0, -3), UDim2.new(0, 0, 0, 0)), Path2DControlPoint.new(UDim2.new(0, -4, 0.5, -10), UDim2.new(0, 0, 0, 0), UDim2.new(0, 2, 0, -6)) })
Path2D:GetLength()
Path2D:GetPositionOnCurve(0.28571429848670959)
Path2D:GetPositionOnCurve(0.66666668653488159)
Path2D:GetPositionOnCurve(0.86666667461395264)
Path2D:GetTangentOnCurve(0.60000002384185791)
Path2D:GetTangentOnCurve(0.3125)
Path2D:GetTangentOnCurve(0.5)
Path2D:GetTangentOnCurve(0.73333334922790527)
Path2D:GetPositionOnCurveArcLength(0.4285714328289032)
Path2D:GetPositionOnCurveArcLength(0.3333333432674408)
Path2D:GetPositionOnCurveArcLength(0.4285714328289032)
Path2D:GetTangentOnCurveArcLength(0.57142859697341919)
Path2D:GetTangentOnCurveArcLength(0.2142857164144516)
Path2D:GetTangentOnCurveArcLength(0.10000000149011612)
ScreenGui:Destroy()
local connection = game.AncestryChanged:Connect(function(child, parent)
end)
connection:Disconnect()
local connection2 = workspace.AncestryChanged:Connect(function(child2, parent2)
end)
connection2:Disconnect()
local Folder = Instance.new("Folder")
local connection3 = Folder.AncestryChanged:Connect(function(child3, parent3)
end)
connection3:Disconnect()
Folder:GetChildren()
Folder:Destroy()
local Folder2 = Instance.new("Folder", Folder)
local connection4 = Folder2.AncestryChanged:Connect(function(child4, parent4)
end)
connection4:Disconnect()
Folder2.Name = "945329626"
Folder:WaitForChild("945329626")
Folder:Destroy()
Folder2:Destroy()
local HttpService = game:GetService("HttpService")
local connection5 = HttpService.AncestryChanged:Connect(function(child5, parent5)
end)
connection5:Disconnect()
local RunService = game:GetService("RunService")
local connection6 = RunService.AncestryChanged:Connect(function(child6, parent6)
end)
connection6:Disconnect()
warn("JNKIE: Environment compatibility check failed (PC-R01).")
