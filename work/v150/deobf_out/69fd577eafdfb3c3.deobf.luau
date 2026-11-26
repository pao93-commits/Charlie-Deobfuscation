-- Deobfuscated by deobf (dynamic trace)
-- source: 69fd577eafdfb3c3.lua
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: script error: LPH:60: LPH:43: [string "Luraph"]:1: Chilli Library bootstrap is invalid.
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/69fd577eafdfb3c3.deobf.luau.harness.luau:5338
--   [string "Luraph"]:1 function jk
--   [string "Luraph"]:1
--   [string "Luraph"]:1
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/69fd577eafdfb3c3.deobf.luau.harness.luau:5343
--   
-- 50 statements recorded in 2.38s
-- URLs requested:
--   https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/Chilli%20Library

-- loadstring() of 168924 bytes: "return setmetatable({[108]=string.format,[37]=buffer.readu32,[32]=string.unpack,I=function(G,G,i,r,A,C,K)if C<=87 then local C,o,N=G[2],G[4],G[3];local Z,e=C+o,o<=0;local C,h,P=not e,Z>=N,Z<=N;o=e and"
-- [deobf] removed 55 lines of the obfuscator's environment/anti-tamper probes
_G.__ChilliGithubFastManualDefaultsRun = { StartedAt = 13149.989158643, Status = "loading" }
local response = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/Chilli%20Library")
loadstring(response)()
