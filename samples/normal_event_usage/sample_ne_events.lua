-- Synthetic sample (not Luraph-obfuscated): NORMAL Roblox event usage that must
-- NEVER be removed by the anti-tamper filters (regression guard against
-- false-positive probe removal).
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local remote = Instance.new("RemoteEvent")
remote.Name = "SyncRemote"
remote.Parent = game.ReplicatedStorage
local conn = RunService.Heartbeat:Connect(function(dt)
end)
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
frame.Parent = gui
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
local folder = Instance.new("Folder")
folder.Name = "PersistentData"
folder.Parent = workspace
print("event-code intact", frame.Parent == gui, folder.Name)
conn.Disconnect()
print("done")
