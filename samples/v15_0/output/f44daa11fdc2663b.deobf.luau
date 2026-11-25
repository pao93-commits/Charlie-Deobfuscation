-- Deobfuscated by deobf (dynamic trace)
-- source: f44daa11fdc2663b.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 64 statements recorded in 0.43s
-- URLs requested:
--   https://pastefy.app/riZWJFJk/raw
--   https://raw.githubusercontent.com/seltonmt012/sel01-rbx/main/index.json?t=1795638833

-- identifyexecutor() -> "Wave"
-- [deobf] removed 59 lines of the obfuscator's environment/anti-tamper probes
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
game:IsLoaded()
-- isfile("selux-queue.txt") -> false
_G.__SEL_TP = nil
getgenv().__SEL_TP = nil
delfile("selux-queue.txt")
-- isfile("selux-autoload.txt") -> false
-- isfolder("sel01/") -> false
makefolder("sel01/")
local response = game:HttpGet("https://raw.githubusercontent.com/seltonmt012/sel01-rbx/main/index.json?t=1795638833", false)
writefile("sel01/index.json", response)
HttpService:JSONDecode(response)
print("[sel01] index.json is not valid JSON")
StarterGui:SetCore("SendNotification", { Text = "index.json is not valid JSON", Title = "sel01", Duration = 8 })
