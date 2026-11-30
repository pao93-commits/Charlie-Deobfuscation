local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
game:IsLoaded()
_G.__SEL_TP = nil
getgenv().__SEL_TP = nil
delfile("selux-queue.txt")
makefolder("sel01/")
local response = game:HttpGet("https://raw.githubusercontent.com/seltonmt012/sel01-rbx/main/index.json?t=1795638833", false)
writefile("sel01/index.json", response)
HttpService:JSONDecode(response)
print("[sel01] index.json is not valid JSON")
StarterGui:SetCore("SendNotification", { Text = "index.json is not valid JSON", Title = "sel01", Duration = 8 })
