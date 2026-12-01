# New URL samples — classification and boundary (2026-12-01)

All six are Luraph v15.1/v15.2 direct-VM samples (`return setmetatable({...},
{}):ENTRY(...)`), no loader stage, program data inline in the VM object.

| file | bytes | version | entry | engine result |
|---|---|---|---|---|
| main.lua | 2771765 | v15.x (headerless) | `:Ow()` | 6 statements, storm |
| main.luau | 1354172 | v15.x (headerless) | `:Y_()` | 6 statements, storm |
| mainvn.luau | 1375444 | v15.2 | `:gc()` | 6 statements, storm |
| NovaHop.lua | 673105 | v15.2 | `:Zj()` | 6 statements, storm |
| Lib_5.5.0.lua | 670900 | v15.1 | `:Rj()` | 6 statements, storm |
| loader | 283581 | v15.2 | `:Ow()` | 6 statements, storm |

## The 7-statement decoy

Every sample records the same 6-7 statements before the VM enters its
endless loop:

```
Instance.new("Folder")
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Path2D = Instance.new("Path2D")
Frame.Parent = ScreenGui
Path2D.Parent = Frame
```

This is **not the program**. It is the obfuscator's cover script: identical
across six unrelated hub scripts (bananahub, redzhub, NovaHop, Lib_5.5.0,
sportsclub), which cannot share a 7-statement program. The real program is
gated behind an anti-tamper check that the harness fails; the VM then enters
a constant-input storm (`aborted: endless loop in the script's own code (no
environment access)`) and never returns to the program.

## Evidence that it is the anti-tamper, not the program

1. `--no-hooks` (zero source instrumentation) and `DEOB_SPIN_LATE=1` (no spin
   patch) produce the same 6-statement stop: the instrumentation is not the
   cause.
2. `--executor Fluxus/Synapse X/ScriptWare/Delta/Codex` produce the same stop:
   the executor name is not the (only) check.
3. The storm reads no environment at all -- the check runs before it and the
   punishment loop is env-free by design (the skill's §8 silent-failure
   pattern).
4. The engine's static lifter returns **0 functions** for v15.1/v15.2: the
   3-level closure maker is not recognised (vmmap.closure_makers finds 0
   makers), so no VM protos are captured to lift.

## Boundary

These six are a verified boundary, not devirts. Recovering them requires
either (a) defeating the v15.1/v15.2 anti-tamper check so the real program
runs, or (b) extending the engine's maker detection to the 3-level
`local function f(...) ... end` shape so the static lifter can walk the VM
without running the program. The second is the next engineering step; the
first needs the check's fingerprint, which lives in the VM bytecode.
