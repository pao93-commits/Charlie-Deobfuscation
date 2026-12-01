# Manual verification — 2026-12-01

Every file below was opened and read in full. The verdict is against the
recovered program, not against the VM interpreter (the deobf file).

## Named by the user

| file | bytes | verdict |
|---|---|---|
| `work/zain20m/devirt/Lura_Obfuscator_v15_1_devirt.lua` | 188 | COVER SCRIPT (corrected) — not the program; gated by the anti-tamper storm |
| `work/zain20m/devirt/script7_v152_20261201_devirt.lua` | 188 | COVER SCRIPT (corrected) — not the program |
| `work/zain20m/devirt/v152_0b474037e43cf434_devirt.lua` | 188 | COVER SCRIPT (corrected) — not the program |
| `work/zain20m/devirt/v152_a57b1601081f8fbc_devirt.lua` | 188 | COVER SCRIPT (corrected) — not the program |
| `work/zain20m/devirt/v152_1da214294f01db61_devirt.lua` | 188 | COVER SCRIPT (corrected) — not the program |
| `work/devirt/v140_2/f46662c77bbbb5cf_devirt.lua` | 1266 | PASS — direct `installIndexHook()`; cells renamed metaRef/targetRef/playerRef; no progN/return table |
| `work/devirt/v140_3/43bce581c7d5b909_devirt.lua` | 1110 | PASS — direct `hookNamecall(...)` + `programFunction2()`; no progN/return table |
| `samples/v15_0/output/05428ed688449c08.devirt.luau` | 694 | PASS — the 33-line executor compatibility check (engine-recorded, linear program) |
| `samples/v15_0/output/9eccab05cff67267.devirt.luau` | 36 | PASS — the one-line precheck; the previous 288-line file was the VM's CFF dispatcher |

## work/devirt (32 chain-VM outputs)

All 32 regenerated from the raw closure tables:
- `progN(ctx)` factory wrappers removed,
- `return {progN}` export tables removed,
- functions renamed from content (`installIndexHook`, `hookNamecall`,
  `walkSpeedHook`, `worldScan`, `espRenderer`, ...),
- cells renamed from use (`metaRef`, `playerRef`, `targetRef`, `constRef`),
- obfuscator locals (`cellN`, `varN`) renamed to neutral `valueN`/`tempN`,
- beautified and folded; `bin/luau-ast` 32/32, gate 0 errors.

Known limitation: the constant-pool cells (`constRef[1][constRef[2]]`) are
runtime-built by the VM and are not recovered statically; the names are
neutral placeholders, not inferred semantics. A faithful capture needs the
VM's per-closure cell table, which the quiet harness does not reach.

## Gate (2026-12-01, final)

- 131 output files scanned, 44 errors, 514 warns.
- 8 files fail: 4 documented boundaries (`loadstring3`, `392628`,
  `b88d` x2) and 4 attachment files whose devirts were moved to
  `work/devirt15/attachments/boundaries/`.
- The warns are the neutral `constN`/`valueN`/`tempN` names above.

## v15.0 real static devirts (engine --timeout 500)

The vendored engine's static lifter completes on seven v15.0 samples when the
run timeout is raised from 90s to 500s. Each reports **0 unlifted blocks**:

| sample | devirt bytes | functions |
|---|---|---|
| 289c2cb8cb4b9683 | 718652 | 1740 |
| 69fd577eafdfb3c3 | 463764 | 1138 |
| 413fc1f7170835c0 | 224550 | 545 |
| 38f31a6f5b6bc6a5 | 191214 | 520 |
| 58e9c396dc40ddaf | 185482 | -- |
| 4945198ca1e91312 | 160110 | 457 |
| 917b1ddbe4c97928 | 113069 | -- |

These replace the previous behaviour-trace files (the traces were the
executed prefix; the devirts include untaken branches and are the real
programs: the Chilli Library loader, the LPH-stub loader, the TextButton
"Value" destroyer, etc.). All pass `bin/luau-ast` and the gate after the
single-use folds.

f44daa11 also produced a real static devirt (645 lines, gate PASS) from the
round-3 walk; 05428ed still fails the lifter with WalkIncomplete and keeps
the 33-line compat check recovered at the harness boundary; 9eccab keeps the
one-line precheck. 392628 is the Centurion boundary.

## Final gate (2026-12-01)

130 output files, 13 errors, 472 warns. The 4 failing files are the
documented boundaries:

| file | boundary |
|---|---|
| `samples/attachments/output/loadstring3.devirt.luau` | VM chunk without its program-data stage (`readu8` nil) |
| `samples/v15_0/output/392628e9da400b8a.devirt.luau` | Centurion env family (60+ non-standard globals, not Luraph v15) |
| `samples/zain20m/output/v150_b88d27811c408631.devirt.luau` | silent program (0 statements in the harness) |
| `work/zain20m/devirt/v150_b88d27811c408631_devirt.lua` | same sample |

The warns are the neutral `constN`/`valueN`/`tempN`/`fnN` names. The
constant-pool cells of the v14.x chain VMs are runtime-built and not
recovered statically; the names are placeholders, not inferred semantics.

## Engine coverage

| family | static devirt | notes |
|---|---|---|
| v15.0 | 8 samples, 1.9MB, 0 unlifted blocks | `--timeout 500` |
| v15.1 | 0 functions | VM generation not supported by the lifter |
| v15.2 | 0 functions | same |
| v14.7-14.9 | semantic only | static lift resolves bootstrap scaffolding; program recovered as a compact trace-assisted reconstruction |
| v14.0-14.6 | closure extraction | program functions are real Lua closures in the chunk; restructured to direct top-level functions |


## Correction (2026-12-01, later)

The zain20m 188-byte files are **cover scripts**, not devirts. The user's
size heuristic (devirt size ~ obfuscated size) exposed it: the same 7
statements appear in six unrelated hub scripts. The real programs are gated
behind the anti-tamper storm; the engine's static lifter returns 0 functions
for v15.1/v15.2 because the 3-level closure maker is not recognised. The
`size-ratio` gate scan now flags every such file. See
`work/zain20m/devirt/PAYLOAD_RECOVERY.md`.
