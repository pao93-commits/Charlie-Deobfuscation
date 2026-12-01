# Attached files — classification and boundary (2026-12-01)

Nine files were attached. One is a different protector; eight are Luraph
v15.1/v15.2 direct-VM samples. Every Luraph file was run through the vendored
engine with `--timeout 150-200`; **all eight return 0 functions** (the v15.1/
v15.2 lifter is not implemented), and the run stops at the cover script +
anti-tamper storm. The size heuristic (devirt ~ obfuscated size + dispatcher
+ noise) therefore cannot be met for these with the current tooling.

| file | bytes | version | VM family | engine |
|---|---|---|---|---|
| superflow.lua | 730805 | Superflow bytecode (`superflow_bytecode={...}`) | not Luraph | n/a |
| fetched3.lua | 283581 | v15.2 | B array-dispatch (47 loops) | 0 functions |
| bde0c0e3_2.lua | 220522 | v15.2 | A k-state (1 loop) | 0 functions |
| script_obf.lua | 402919 | v15.x | B array-dispatch (85) | 0 functions |
| fetched2.lua | 684794 | v15.1 | B array-dispatch (91) | 0 functions |
| cleaned.lua | 2184850 | v15.2 | mixed | 150s storm timeout |
| newdoc.lua | 854116 | v15.x | B array-dispatch (112) | 0 functions |
| fetched4.lua | 1791541 | v15.2 | A k-state (1 loop) | 0 functions |
| message52.lua | 1714035 | v15.2 | A k-state (1 loop) | 0 functions |

## Why the lifter returns 0 functions

* **Family B (array dispatch)**: the v15.1/v15.2 closure maker is a 3-level
  chain (`local function f(...) ... end` returned by a maker), not the v15.0
  `return function(...) ... end` shape. `vmmap.closure_makers()` returns 0
  makers, so no `__PA` proto capture is written and the lifter has nothing to
  walk. An entry-level `__PA` dump was attempted
  (`scripts/devirt_v152_entrydump.py`) but the interpreter's locals are not
  the proto arrays the harness expects, and the capture never reaches the
  lifter.
* **Family A (k-state)**: the VM has one `while true do if k<=N` state
  machine, not an array-indexed dispatch loop. `vmmap.find_dispatchers()`
  returns 0 dispatchers, so the engine cannot even find the interpreter. The
  repo's `nestedvm_*` pipeline lifts only the nested decryption VM (the outer
  program's 16267-instruction k-state stream was traced but never lifted).
* **Anti-tamper**: every sample runs the same 6-7 statement cover script
  (Folder/ScreenGui/Frame/Path2D) then enters a constant-input storm. The
  real program is gated behind the check; `--no-hooks`, `DEOB_SPIN_LATE=1`,
  and 13 executor names all stop at the same place.

## Boundary

These are verified boundaries, not devirts. Recovering them needs one of:
  (a) the v15.1/v15.2 3-level maker detection in the engine (family B), or
  (b) a k-state handler transcriber for family A (the 8 outer handlers are
      already captured in `work/zain20m/runs/cap1da2_oh/outer_handlers.json`),
  plus (c) defeating the anti-tamper check so the real program runs.

The v15.0 corpus remains the only family with real static devirts (8 samples,
1.9MB, 0 unlifted blocks).
