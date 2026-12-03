# Luraph-Deob: Architecture & Design

Production-quality deobfuscator/devirtualizer for Luraph-protected Roblox Luau
scripts (v14.7, v14.8, v14.9, v15.0, v15.1, v15.2). Pure Node.js. No build step.

## 1. What Luraph actually is (and why there is no static "bytecode parser")

Luraph compiles Luau source into custom bytecode (instruction/operand arrays
with per-build randomized opcodes), embeds it in the obfuscated file **in
encrypted form**, and ships a *VM written in Luau source* that decodes and
interprets it at runtime. Decryption keys mix in environment/anti-tamper state
(stack-overflow probe depth, `game.PlaceId`/`JobId`, buffer-tamper counters...).
A purely static unpacker is therefore impossible in general: the bytecode
decoders only run correctly inside their own VM with the environment they
expect.

Consequence (validated against three reference implementations): the only sound
architecture is **instrumented execution + symbolic re-execution of the VM's own
handler code**. We do not hardcode opcode tables anywhere. Handler semantics are
*discovered* by executing the VM's real dispatch code with concrete data (from a
runtime dump) and symbolic registers, then structuring the resulting per-
instruction IR back into Luau.

## 2. Pipeline

```
Obfuscated Luraph script
  |  detect.js            version detection (header + headerless VM-shape fingerprints)
  |  instrument.js        closure-entry hooks, maker-capture hooks, dispatch-head spin patch
  |  runner.js + runtime/envlog.luau
  |                       sandboxed run in bin/luau: fake Roblox world, \0-protocol trace,
  |                       proto capture (with pristine snapshots), trap attribution,
  |                       chunk (loadstring) harvesting
  |  antitamper.js        skip-and-rerun loop for LPH_CRASH traps (with rollback heuristic),
  |                       scramble detection + unscramble, probe fingerprints
  |  dump.js              PROTOS JSON -> LTable/Buf value model, lazy-constant sets, overrides
  |  constants.js         runtime constant-decryption oracle: force_req / force_buf rounds,
  |                       live fetch against a long-lived REPL, decoder call oracle
  |  stepper.js           per-version dispatch discovery; executes ONE VM instruction per
  |                       step by running the handler's real AST in luasym with a decision
  |                       log; enumerates all paths (<=64) by flipping decisions
  |  stategraph.js        SCCP walk over VM states (mode, vpc, loop-depth, jump-regs,
  |                       overlay hash, packs, carries); fact propagation kills opaque
  |                       predicates; restart on new facts
  |  ir.js / cfg.js       per-instruction IR tree -> block CFG; dominator/post-dominator,
  |                       control dependence, natural loops, merge/thread
  |  ssa.js               register webs (union-find), scopes, locals vs VM scratch, upvalue
  |                       boxes, params, varargs
  |  cfg structuring      if/elseif/else, while, repeat..until, numeric for, generic for,
  |                       break/continue-equivalent; irreducible-region node splitting
  |  types.js             conservative Luau type inference (widening only, nil-preserving)
  |  naming.js            readable names from Roblox API usage / string args / dtors
  |  emit.js              readable Luau emitter; stable formatting
  |  validate.js          luau-compile syntax check + behavioral equivalence (runs original
  |                       and output in the sandbox, compares prints/errors/remotes/returns)
  |  report.js            per-sample JSON report
  v
clean.lua
```

## 3. Module map (src/core/*)

| Module | Responsibility |
|---|---|
| `util.js` | latin-1 IO, chunk hash (h*31 mod 2^31), hex/bytes, JSON value codec, stable ordering |
| `detect.js` | obfuscator + version detection, confidence scores, `--version-force` |
| `ast.js` | bin/luau-ast wrapper: parse -> JSON, node locating, exact-offset text edits |
| `instrument.js` | hook synthesis (stack-shape-neutral: table ops only) per version profile |
| `profile.js` | version-profile registry; `src/versions/*.js` are pure configuration/hooks |
| `runner.js` | harness build, spawn bin/luau, `\0` protocol parsing, heartbeats/stall watchdog |
| `trace.js` | trace record model; `--no-devirt` fallback = tidied behavior trace (never the final devirt output) |
| `dump.js` | LTable/Buf models, lazy tables (`mtf` decoders), `late` constants, operand facts |
| `luasym.js` | symbolic Lua interpreter over luau-ast JSON: concrete dump values + symbolic registers, `bit32`/`buffer`/string/`math` semantics, decision logging |
| `stepper.js` | dispatch-loop discovery (while / repeat / bool-local forms), state stepping, path enumeration |
| `stategraph.js` | SCCP state walk: state keys, fact lattice, restarts, walk caps |
| `ir.js` | `Assign/CallStmt/SetList/ForPrep/Close`, outcomes `Next/Ret/Crash`, `Missing` |
| `cfg.js` | CFG build, dominators, post-dominators, control dependence, natural loops |
| `structure.js` | region-based structuring into if/while/repeat/for (+ irreducible splitting) |
| `ssa.js` | webs, renaming, local placement, Luau 200-local budget handling |
| `types.js` | conservative type lattice + inference from ops/observations |
| `naming.js` | API-aware identifier naming |
| `emit.js` | text rendering, string escaping, table/closure/vararg emission |
| `constants.js` | request-path protocol, force rounds, live fetch, caching |
| `antitamper.js` | trap loop, unscramble, probe fingerprint DB, safe bypass |
| `devirt.js` | per-proto lifting driver (VMModel, ProtoLifter, closures, upvalues) |
| `bestofn.js` | N candidate lifts with varied knobs + scoring |
| `policy.js` | `--partial-policy strict|safe|best-effort` |
| `validate.js` | compile + behavior equivalence |
| `report.js` | reports |
| `pipeline.js` | orchestration of everything for one file |

Version-specific logic lives in `src/versions/<id>.js` (each exports a profile
consumed by the shared core; incompatible logic is never merged into one module)
and `handlers/<ver>/` (learned handler fingerprint DB).

## 4. The execution engine

`bin/` ships Linux Luau binaries (luau, luau-ast, luau-compile, luau-analyze;
official release, unmodified). The harness file is generated by `runner.js`:

```
SHIELD stdlib (no getfenv/loadstring/_G escape hatches for the payload)
__SOURCE, __CONFIG, __P2D, __CHUNKS, __UNICODE, __ROBLOX(.datatypes)
envlog.luau   <- our sandbox (fresh implementation)
```

`runtime/roblox_api.luau` (generated Roblox API dump: enums/class/member tables)
and `runtime/unicode_data.luau` (Unicode tables) and the datatypes math models
are **data assets** reused with attribution from the reference corpus; all
sandbox logic (`envlog.luau`) is a fresh implementation.

Fidelity rules that make decryption work (learned from the references, all
enforced here):
- Instrumentation must be table-operations only, never declare locals (Luraph
  mixes stack-overflow-probe depth into decryption keys).
- Never wrap `getfenv`/`pcall`/`setmetatable` in proxies.
- Library contents must equal Roblox's (no extra/missing keys).
- Deterministic Roblox world: fixed `PlaceId/JobId/GameId` (from `--cfg-json`),
  deterministic event scheduling, recorded remote calls.
- The payload never sees harness frames (shield env + no stack climbing).

## 5. Anti-tamper policy

Probes are identified by *semantic fingerprint* (what they do, not what they
call): crash traps are found dynamically (`\0TRIGGER` + entry ring), bypassed by
skip-and-rerun, with rollback when disabling a function shortens the trace (that
function was the script's own integrity check). LPH_CRASH proto-scrambling is
defeated by pristine numeric snapshots taken at first closure + statistical
scramble detection (>=90% entries changed to random 32-bit words). Static
lifting detects crash traps semantically: a handler that stores the VM's own
proto table into a register is a crash, rendered as `LPH_CRASH()`. **Normal
Roblox event code is never removed**: the static probe matcher requires the full
context pattern (throwaway probe objects created, no observable effect, no
later reads); anything ambiguous stays.

## 6. Partial recovery policy

`--partial-policy strict|safe|best-effort` (default `safe`). Unresolved
constants are preserved as the original decoder call, unresolved control flow as
explicit `error("devirt: unresolved ...")` guards — never guessed. `strict`
rejects partial graphs; `best-effort` maximizes recovery but reports every
uncertainty. Output with more than a threshold of unresolved markers falls back
to the behavior trace rather than shipping broken code.

## 7. Validation

Every sample: detect -> run -> trace -> constants -> handlers -> state graph ->
IR -> SSA -> CFG -> emit -> `luau-compile` check -> run original & output in the
sandbox -> compare prints/errors/returns/remotes/events/yields. Reports in
`samples/reports/`. `node deob.js --test samples/ [--filter v15.2] [--fail-fast]
[--report report.json]`.

## 8. Honest scope notes

- Stock (unmodified) Luau binaries have no `vector` primitive; Roblox datatypes
  are pure-Luau models with float32 rounding (the same trade-off the reference
  corpus makes in offline mode). Scripts that mix `typeof(Vector3.new())`
  results into decryption keys are detected and reported (`P2DMISS`-style
  marker) rather than guessed.
- obfuscators with online auth gates (Luarmor etc.) are detected and rejected
  with a clear error, not lifted.
