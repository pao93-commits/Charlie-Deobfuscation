-- run status: script error: Script:3: attempt to index nil with number
--   /home/z/my-project/Charlie-Deobfuscation/engine_tests/batch/v147_02a4a61ac9adb85a/output/02a4a61ac9adb85a.deobf.luau.harness.luau:5498
--   Script:3
--   Script:3 function RZ
--   Script:3 function G
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/engine_tests/batch/v147_02a4a61ac9adb85a/output/02a4a61ac9adb85a.deobf.luau.harness.luau:5503
--   
-- 2 statements recorded in 0.05s

local EncodingService = game:GetService("EncodingService")
EncodingService:DecompressBuffer(buffer.create(78514), Enum.CompressionAlgorithm.Zstd) --> buffer.create(157028) [stub: offline decompressbuffer]
