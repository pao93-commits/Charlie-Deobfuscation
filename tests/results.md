# Round-trip verification (fresh run 2026-11-20)

Runtime: Lua 5.1.5 (LuaJIT 2.1 for the suite). Pipeline: deob.lua -> deobf/ ;
pretty.lua -> deobf_pretty/. Verification: stdout of the deobfuscated file must
be byte-identical to the clean sample; the pretty variant is re-parsed,
re-printed and re-verified the same way. `tamper=` counts leftover
"Tamper Detected!" literals (Prometheus AntiTamper machinery).

## deob + pretty matrix (both sample sets x all presets)

| sample | deob stdout match | pretty stdout match | tamper left | note |
|---|---|---|---|---|
| out_Cff.lua | PASS | PASS | 0 | |
| out_Medium.lua | PASS | FAIL | 0 | (1) |
| out_Minify.lua | PASS | PASS | 0 | |
| out_Strong.lua | PASS | PASS | 0 | AntiTamper closure removal (this session) |
| out_Vmify.lua | PASS | PASS | 0 | |
| out_Weak.lua | PASS | PASS | 0 | |
| out2_Cff.lua | PASS | PASS | 0 | |
| out2_Medium.lua | PASS | FAIL | 0 | (1) |
| out2_Minify.lua | PASS | PASS | 0 | |
| out2_Strong.lua | PASS | PASS | 0 | AntiTamper closure removal (this session) |
| out2_Vmify.lua | PASS | PASS | 0 | |
| out2_Weak.lua | PASS | PASS | 0 | |

**12/12 deob, 10/12 pretty.**

(1) Medium applies `Cff` with `ExcludeVm=true`, which flattens the AntiTamper
prologue into the block dispatcher; the tamper strings live in the dispatcher's
own string pool and are decrypted at runtime, so no textual removal is possible
without full Cff devirtualization (blocked, see README). The check itself still
passes at runtime in the minified deob output (stdout verified); only the
pretty variant re-triggers the anti-beautify trap. The fully readable Medium
deobfuscation is `vmdecompiled/out_Medium.lua` (the entire program is Vmify
bytecode, so the decompiled program IS the whole deliverable).

Session progress on the Medium Cff devirtualization gap: the reference gate
now hoists function-literal helpers (pack/unpackPacked/callFunction) referenced
by rebuilt bodies instead of bailing, rewrites env-param index accesses into
plain global accesses, and the structurer's ForIn emission was fixed to use
the AST `symbols` field (this also removed 81 spurious pos references). The
remaining blockers are the container's upvalue-table machinery (`z`/`Q`, role
"table") that the flattened VM runtime reads and writes through allocUpval /
freeUpval bookkeeping — hoisting an empty table would break reads, and the
sweep must nil the calls, so the dispatcher that contains the whole VM runtime
still falls back to static-only mode.

## Full VM decompilation (vmdecomp.lua)

| sample | decompiled output | stdout match |
|---|---|---|
| out_Vmify.lua | vmdecompiled/out_Vmify.lua | PASS |
| out_Medium.lua | vmdecompiled/out_Medium.lua | PASS |

out2 set: decompiles, loads and runs end-to-end as of this session (generic-for
TAKE-spread fix + upvalue dead-store fix below), producing 3 of 5 output lines
correct; the remaining defects (string-reverse loop materialized with a
forward-implicit step, and one print argument list split into two calls) keep
the outputs withheld rather than shipped unverified.

out_Strong/out2_Strong: "no VM runtime detected" — Strong's `Cff` (no
ExcludeVm) flattens the VM runtime itself into the block dispatcher, so there
is no standalone runtime function to template-match. Blocked behind the same
Cff devirtualization gap as the dispatcher undo.

## Manual verification

All twelve deobf_pretty outputs were additionally read and hand-traced this
session (see session notes): out_Minify/out2_Minify are full program
reconstructions (values re-derived by hand: 52/92/55, 6/30/87, 136/54/18,
"ezilautrived", branch routing); out_Weak/out_Cff dispatch blocks carry the
original statements with recognizable constants and control flow;
out_Vmify/out_Medium program content is verified via vmdecompiled/*.
