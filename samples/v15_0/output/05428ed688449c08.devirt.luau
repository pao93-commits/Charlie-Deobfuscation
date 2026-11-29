-- source: 05428ed688449c08.lua
-- devirt: PARTIAL -- the loader's single traced function only; the inner
-- machine (chunk 233884B + bytecode 1037355B, both byte-exact, BOOT-PASS in
-- the js_prelude sim) is not lifted: the loader's Path2D curve anti-tamper
-- (PC-R01) requires exact Roblox curve math the offline sim cannot provide.
-- Evidence: work/v150/minrun + vmphases verdicts (DECODE-PASS/BOOT-PASS).
-- Detected obfuscation: Luraph v15
-- Local names are inferred from use (the original names are not in the bytecode)

error("devirt: storing a non-empty VM table into a register (at 2:5639)")
