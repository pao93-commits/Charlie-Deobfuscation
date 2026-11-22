local __o = nil
local __cb = nil

__o = Instance.new("RemoteEvent")
__o.Name = "SyncRemote"
__o.Parent = ReplicatedStorage
__o.Heartbeat:Connect(__cb)
__o = Instance.new("ScreenGui")
__o = Instance.new("Frame")
__o.Parent = ScreenGui
__o.Parent = PlayerGui
__o = Instance.new("Folder")
__o.Name = "PersistentData"
__o.Parent = Workspace
print("event-code intact true PersistentData")
print("done")
