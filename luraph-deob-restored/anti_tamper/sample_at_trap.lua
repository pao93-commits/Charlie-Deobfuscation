-- Synthetic sample (not Luraph-obfuscated): exercises the anti-tamper probe
-- patterns the reference corpus documents, so the trap-detection logic can be
-- regression-tested without a real protected file.
local Folder = Instance.new("Folder")
Folder.Parent = workspace
local gui = Instance.new("ScreenGui")
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local p2d = Instance.new("Path2D")
p2d.Parent = workspace
print("probe-block done")
local ok, err = pcall(function()
	error("LPH_CRASH")
end)
print("pcall caught:", ok)
print("after-trap-line")
