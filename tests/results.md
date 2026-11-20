# Round-trip verification (fresh run 2026-11-20T08:56:11Z)

Runtime: Lua 5.1.5  Copyright (C) 1994-2012 Lua.org, PUC-Rio (Lua 5.1.5). Pipeline: deob.lua -> deobf/ ; pretty.lua -> deobf_pretty/.
Verification: stdout of deobfuscated file must be byte-identical to the clean sample.

| sample | deob stdout match | pretty stdout match | deob time |
|---|---|---|---|
| out_Cff.lua | PASS | PASS | 0s |
| out_Medium.lua | PASS | FAIL | 2s |
| out_Minify.lua | PASS | PASS | 0s |
| out_Strong.lua | PASS | FAIL | 2s |
| out_Vmify.lua | PASS | PASS | 0s |
| out_Weak.lua | PASS | PASS | 1s |
| out2_Cff.lua | PASS | PASS | 0s |
| out2_Medium.lua | PASS | FAIL | 3s |
| out2_Minify.lua | PASS | PASS | 0s |
| out2_Strong.lua | PASS | FAIL | 3s |
| out2_Vmify.lua | PASS | PASS | 1s |
| out2_Weak.lua | PASS | PASS | 0s |

## Full VM decompilation (vmdecomp.lua)

| sample | decompiled output | stdout match |
|---|---|---|
| out_Vmify.lua | vmdecompiled/out_Vmify.lua | PASS |
| out_Medium.lua | vmdecompiled/out_Medium.lua | PASS |

(out2_* set: decompiles, loads and runs; one generic-for pattern still
materializes a truncated iterator value - documented in README; outputs
withheld rather than shipped unverified.)
