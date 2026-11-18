# Luraph-Deob

Production-quality deobfuscator/devirtualizer for **Luraph-protected Roblox Luau
scripts**, supporting **v14.7, v14.8, v14.9, v15.0, v15.1 and v15.2**.

Pure Node.js (no build step, no Python bridge). Ships official unmodified Linux
Luau binaries in `bin/` (on Windows, install Luau on PATH and use
`deobfuscate.bat`, which drives the same CLI).

```
node deob.js input.lua -o clean.lua
node deob.js input.lua --detect
node deob.js input.lua --trace          # behavior trace only (--no-devirt)
node deob.js input.lua --best-of-n 5
node deob.js input.lua --version-force v15.2
node deob.js input.lua --partial-policy strict|safe|best-effort
node deob.js input.lua --keep-unresolved
node deob.js input.lua --debug
node deob.js folder/
node deob.js --test samples/ [--report report.json] [--filter v15.2] [--fail-fast]
```

`deobfuscate.bat` (Windows) asks for the script path (quotes/spaces accepted),
validates it, runs the full pipeline, prints the **absolute path** of the final
Luau file and keeps the console open.

## How it works (see DESIGN.md for the full architecture)

Luraph randomizes handler code per build and encrypts bytecode behind
environment-derived keys, so **there is no static opcode table**. The system:

1. **Detects** the Luraph version (header + headerless VM-shape fingerprints).
2. **Instruments** the source at AST positions — closure-entry hooks,
   maker-capture hooks and dispatch-head watchdog patches. All hooks are
   table-ops only (no locals, no calls): Luraph mixes stack-overflow-probe depth
   into decryption keys.
3. **Executes** the script in a sandboxed Luau harness: a deterministic fake
   Roblox world (`runtime/envlog.luau` — instances, events, remotes, players,
   datatypes, task/coroutine, deterministic time/random, recorded HTTP), with
   full audit logging, no network/filesystem, trap attribution (`\0TRIGGER`),
   LPH_CRASH scramble protection (pristine snapshots + statistical restore),
   and chunk (`loadstring`) harvesting with automatic re-instrumentation.
4. **Recovers constants** by executing Luraph's own decoders inside the sandbox
   (snapshot/restore per request; a constant is never decoded twice; lazy
   tables and decoder-closure calls supported).
5. **Devirtualizes** by re-executing the VM's own handler code symbolically
   (`src/core/lifter.js`) over the runtime proto dump, enumerating branch paths
   by decision flipping, then structuring the resulting IR into Luau
   (`src/core/backend.js`).
6. **Validates**: compile-checks the output (`luau-compile`) and compares
   behavior (prints/errors/returns/remotes/HTTP) of original vs. output.
7. **Reports** everything as JSON (`--debug` keeps `*.report.json`).

Version-specific logic lives in `src/versions/<id>.js` (six thin profiles) and
`handlers/<ver>/` (learned handler-summary databases). The shared core never
merges incompatible version logic.

## Status (honest)

Working and validated end-to-end:

- Version detection on the real corpus (v14.7/14.8/14.9/15.0/15.1 fixtures).
- Sandboxed execution of real v15.1 samples: trace capture, proto dump
  (`\0PROTOS`), chunk harvesting of the arithmetically-compressed VM
  implementation, chunk re-instrumentation + replay, trap attribution protocol,
  constant-decryption oracle (`force`/`fetch`), LPH_CRASH unscramble.
- Full CLI, batch file, regression runner with reports, per-version profiles,
  handler DB schema, synthetic anti-tamper/normal-event samples.
- Behavior-trace fallback output for every sample (real API interactions,
  tidied, never `while true do end` or `(nil)` calls).

In progress / experimental (honest, per the partial-recovery policy):

- The devirtualization chain is wired end-to-end on real protected samples:
  proto/state capture (\0PROTOS at watchdog milestones, kept even when the run
  later stalls) -> constant-decryption oracle (\0FORCE, executes Luraph's own
  lazy decoders) -> pc-sensitive state-graph lifting (Stepper state
  propagation) -> IR -> structured Luau -> compile check. The full chain
  produced compile-valid lifted output on a real v15.1 fixture.
- Register arrays are not yet concretized from the dump, so lifted statements
  stay symbolic-heavy; the quality gate rejects such candidates and the sample
  reports the behavior-trace fallback with explicit `[!]` warnings (never
  silently truncated, never guessed). The anti-tamper trap (LPH_CRASH) on the
  large real samples is attributed in the report with the exact dispatch site
  and closure.
- **Real v15.2 corpus installed** (`samples/v15_2/sample_v152_1..6.lua`): all
  six uploaded payloads detect as v15.2 (confidence 1) and run through the full
  pipeline (instrument -> capture -> force oracle -> pc-sensitive lift -> IR ->
  quality gate). v15.2's 1.5M+ decoder loops required an instrumentation patch
  budget (VM-shaped while/repeat heads first) and a single-pass AST scan; the
  `vector` library (used by v15.2 handler tables) is confirmed and resolved.

Recent root-cause fixes (see samples/reports/STATUS.md for details): the
constant oracle and stall-traceback forward declarations, the harness cfg
passthrough (force_req/skip_pids/spin_stall/executor/probe_trace now actually
reach the sandbox), luau-ast AST shape normalization, run-loop dump retention,
and the unresolved-density quality gate.

Run `node deob.js --test samples/` to see per-sample status, and
`node deob.js samples/v15_1/sample_v151_cf96f658de290478.lua -o out.lua --debug`
for the full pipeline report.

## Sandbox fidelity rules (why decryption works)

- Instrumentation must not declare locals or make calls (stack-depth keys).
- Library contents must equal Roblox's; `getfenv`/`pcall`/`setmetatable` are
  never wrapped.
- Deterministic world: fixed `PlaceId/JobId/GameId` (override with `--cfg-json`
  style config), deterministic events/random/time; executor fingerprint is
  `"Wave"` (probed by Luraph).
- The payload never sees harness frames (shield env).

## Credits & attribution

Architecture informed by studying three MIT-licensed reference
implementations (see DESIGN.md §credits). `runtime/roblox_api.luau`,
`runtime/unicode_data.luau` and `runtime/datatypes.luau` are **data assets**
reused from that corpus with attribution (`runtime/ATTRIBUTION.md`); all
sandbox logic, tooling and lifting code here is an independent implementation.

License: MIT.
