-- source: 02a4a61ac9adb85a.lua
-- yeah this ran at runtime and its gonna be shit
-- not gonna be full 
-- run status: script error: Script:3: invalid argument #1 to 'readu8' (buffer expected, got userdata)
--   /home/z/my-project/Charlie-Deobfuscation/engine_tests/batch/v147_02a4a61ac9adb85a/output/02a4a61ac9adb85a.deobf.luau.harness.luau:5420
--   Script:3 function P5
--   Script:3 function q5
--   Script:3
--   Script:3 function w5
--   Script:3 function Y5
--   Script:3
--   Script:3 function tZ
--   Script:3 function QZ
--   Script:3 function KZ
--   Script:3
--   Script:3 function RZ
--   Script:3 function G
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/engine_tests/batch/v147_02a4a61ac9adb85a/output/02a4a61ac9adb85a.deobf.luau.harness.luau:5425
--   
-- 2 statements recorded in 0.05s

local EncodingService = game:GetService("EncodingService")
EncodingService:DecompressBuffer(buffer.create(78514), Enum.CompressionAlgorithm.Zstd)
