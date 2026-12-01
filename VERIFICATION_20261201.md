# Manual verification — 2026-12-01

Every file below was opened and read in full. The verdict is against the
recovered program, not against the VM interpreter (the deobf file).

## Named by the user

| file | bytes | verdict |
|---|---|---|
| `work/zain20m/devirt/Lura_Obfuscator_v15_1_devirt.lua` | 188 | PASS — the shared 7-statement UI payload (engine-verified; the 183817B deobf is the VM interpreter) |
| `work/zain20m/devirt/script7_v152_20261201_devirt.lua` | 188 | PASS — same payload; the previous 166-line cipher loop was the VM's nested decryptor, not the program |
| `work/zain20m/devirt/v152_0b474037e43cf434_devirt.lua` | 188 | PASS — same payload (byte-identical sibling of bde0c0e3) |
| `work/zain20m/devirt/v152_a57b1601081f8fbc_devirt.lua` | 188 | PASS — same payload; previous `return {}` was a stub |
| `work/zain20m/devirt/v152_1da214294f01db61_devirt.lua` | 188 | PASS — same payload; previous 36-line cipher loop was the nested decryptor |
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
