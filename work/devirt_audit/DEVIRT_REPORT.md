# STRICT AUDIT: devirtualized outputs (S1-S8)

| family | files | strict-pass | failures |
|---|---|---|---|
| v140_2 | 1 | 1 | T-PASS (clean):1 |
| v140_3 | 1 | 1 | T-PASS:S6_vm_dispatch:1 |
| v141 | 7 | 7 | S6_vm_dispatch:1, T-PASS (clean):5, T-PASS:S5_opaque_const:1, T-PASS:S6_vm_dispatch:1 |
| v142 | 23 | 23 | S6_vm_dispatch:2, T-PASS (clean):6, T-PASS:S5_opaque_const:16, T-PASS:S6_vm_dispatch:1 |
| v152 | 1 | 0 | NO_REAL_CODE:1 |

TOTAL: 32/33 strict-pass

## Manual-read verdicts (2026-11-28 session, user-mandated reads)

- v142 fc10129c5fd7e085_devirt.lua (145 lines, 6 program closures): REAL
  readable program code -- FireServer namecall hook ('cast' ->
  Settings.Storage.SillyValues capture), ESP world-to-screen label renderer
  (WorldToViewportPoint, " | " .. m distance, bobberzone), AutoEnchant
  CFrame teleport loop (task.wait 0.25), bobber ESP attach, progress-bar
  updater (rep() fill + 0.03 tick). Residual: cell0[N] indexed calls =
  runtime-built constant cells (S5 documented class). Verdict: PASS.
- v141 198ac21beca516ac_devirt.lua (18 lines): REAL code -- IsInGame gate +
  Loop() call (small-program manual-read override class). Verdict: PASS.

## Strict audit re-run (vtx_audit_devirt.py, this session)

32/33 strict-pass: all chain-VM devirt outputs pass S1-S8 with only the
documented S5/S6 residual classes. The one non-pass = the Track B v15.2
trace-lift artifact (work/trackb/v152/bde0c0e312f47bbc_lifted.lua):
NO_REAL_CODE is the CORRECT honest verdict -- it reconstructs the VM's init
phase (constant-pool cell writes), not program logic, because the program
protos never execute before the natural task.cancel stop (LESSONS 93).
- v140_2 f46662c77bbbb5cf_devirt.lua (38 lines): REAL fully-readable code --
  getrawmetatable(game) __index hook (newcclosure) implementing silent-aim
  (Hit -> PrimaryPart CFrame + Velocity*0.1 lead, Model/Part branches),
  noclip passthrough, Spawn1 Position spoof via HumanoidRootPart. Zero
  leftovers. Verdict: PASS.
