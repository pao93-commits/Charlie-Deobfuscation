# zain20m devirt: the 7-statement file is a COVER SCRIPT (corrected 2026-12-01)

## Correction

The earlier claim that the 7-statement UI payload is the program was wrong.
The user's size heuristic exposed it: a 188-byte devirt for a 200KB-2MB
obfuscated sample is not a devirtualization. The same 7 statements appear in
six unrelated hub scripts (bananahub, redzhub, NovaHop, Lib_5.5.0,
sportsclub, and the zain20m corpus), so they cannot be the programs. They are
the obfuscator's **cover script**: a small decoy that runs before the
anti-tamper check.

## What actually happens

1. The VM boots and runs the cover script (6-7 statements:
   Folder/ScreenGui/Frame/Path2D).
2. The anti-tamper check runs. The harness fails it (the check's fingerprint
   is in the VM bytecode; it is not the executor name, not the instrumentation,
   not the spin patch -- all tested).
3. The VM enters a constant-input storm (`aborted: endless loop in the
   script's own code (no environment access)`) and never returns to the real
   program.

## Evidence

- `--no-hooks` and `DEOB_SPIN_LATE=1` (no source modification) give the same
  6-statement stop: instrumentation is not the cause.
- `--executor Fluxus / "Synapse X" / ScriptWare / Delta / Codex` give the same
  stop: the executor name is not the check.
- The engine's static lifter returns 0 functions for v15.1/v15.2: the
  3-level closure maker (`local function f(...) ... end` returned by a maker)
  is not recognised by `vmmap.closure_makers`, so no VM protos are captured.
- The new `size-ratio` gate scan flags every 188B file: 0.0001-0.0009 of the
  obfuscated size.

## Status

The 188-byte files are **placeholders**, not accepted devirts. They are kept
only so the filenames exist; the gate flags them with `size-ratio` warnings.
The real devirtualization requires one of:
  (a) defeating the v15.1/v15.2 anti-tamper check so the real program runs, or
  (b) extending the engine's maker detection to the 3-level local-function
      shape so the static lifter can walk the VM without running it.

(b) is the engineering path; the hook was built (`scripts/devirt_v152_patch.py`)
but the capture does not fire yet -- the maker is created lazily while the
program runs, and the storm starts before the first closure is made.
