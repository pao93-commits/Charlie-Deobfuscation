-- Deobfuscated by deobf (dynamic trace)
-- source: 4945198ca1e91312.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: script error: LPH:23: LPH:11: [string "Luraph"]:1: Chilli Library bootstrap is invalid.
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/4945198ca1e91312.deobf.luau.harness.luau:5338
--   [string "Luraph"]:1 function ms
--   [string "Luraph"]:1
--   [string "Luraph"]:1
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/4945198ca1e91312.deobf.luau.harness.luau:5343
--   
-- 53 statements recorded in 1.44s
-- URLs requested:
--   https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink
--   https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli%20Library

-- [deobf] folded 2 repeated calls into 1 helper functions and 0 unrolled runs into loops
-- loadstring() of 166718 bytes: "return setmetatable({dW=function(Q,a,_,R,J,x,w,E,h)if w<=276 then h[E]=_;h[h[1]]=R[2];local w=Q[28](J,x);local Q,J=not not(128<=w)and 83 or 41,R[1];return Q,R[2],J,a,x,4,w;else local Q,J=(a-128)*128,x"
-- [deobf] removed 54 lines of the obfuscator's environment/anti-tamper probes
local function helper()
	local response = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink")
	loadstring(response)()
end

task.spawn(function()
	helper()
end, function()
	helper()
end)

local response3 = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli%20Library")
loadstring(response3)()
