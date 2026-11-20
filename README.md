# prometheus-deob

A deobfuscator for [Prometheus](https://github.com/prometheus-lua/Prometheus) Lua
obfuscator output, built to work on samples from **any preset or custom
pipeline**. Two entry points:

```bash
lua51 deob.lua <input.lua> [output.lua]     # universal pipeline (all presets)
lua51 vmdecomp.lua <input.lua> [output.lua] # full register-VM decompiler (Vmify/Medium)
```

Runs on Lua 5.1 (5.1.5 tested) or LuaJIT. The vendored `prometheus-src/` is used
for parsing and unparsing; `PROM_SRC=/path/to/Prometheus/src` overrides it.

## Validation

Round-trip test: obfuscate a clean program with each preset, deobfuscate it,
run it, and require byte-identical stdout against the clean program.

- `tests/run.sh` (small sample) and `tests/run2.sh` (complex sample with
  closures, upvalues, varargs, string ops, recursion): **12/12 PASS** across
  Minify / Weak / Cff / Medium / Strong / Vmify (outputs in `tests/deobf/`,
  pretty-printed variants in `tests/deobf_pretty/` — 10/12 verify, the two
  Medium pretty variants re-trigger the dispatcher-virtualized anti-beautify
  trap, see tests/results.md).
- `tests/suite.sh` runs the full deob+pretty matrix in one shot;
  `tests/regen.sh` regenerates the deliverable directories.
- `tests/runvm.sh` (full VM decompilation of the register-VM presets,
  verified on set 1): **2/2 PASS** for Vmify and Medium (outputs in
  `tests/vmdecompiled/`).
- Fresh timestamped matrix: `tests/results.md`.

## Entry point 1: deob.lua (universal pipeline)

Static layers + safe-fail devirtualization + binding-gate fallback:

| Pass | Reverses | Status |
|---|---|---|
| unwrap | `WrapInFunction` | complete |
| fold constants | `NumbersToExpressions` + representation mutations | complete |
| cff devirtualize | `Cff` block dispatcher | safe-fail (see below) |
| constant array | `ConstantArray` (base64/base85/mixed, rotate, shuffle, wrappers), executed statically in a sandbox | complete (e.g. 102 constants recovered on the Strong set-2 sample) |
| anti-tamper | `AntiTamper` guard removal (do-block shape, or reference-closure over the flattened statement run) | complete (Strong/Medium prologues stripped this session; see tests/results.md note (1) for the dispatcher-trapped Medium case) |
| string encryption | `EncryptStrings` (LCG keystream re-implementation) | complete |
| inline const tables | Cff string pools, VM string hoists | complete |
| vm devirtualize | `Vmify` register VM | detection only — output is produced by `vmdecomp.lua` instead |

For every preset the output is valid, runnable, semantically equivalent Lua
(stdout verified). For Weak / Cff / Medium / Strong the devirtualizer currently
safe-fails and the output is the original program with the static layers
applied — correct, but not structurally recovered. Do not trust a
"devirtualized" output that still references machinery symbols: the
unrecoverable-reference gate exists because earlier revisions silently swept
those to `nil`, producing runnable-looking but broken code.

### Cff devirtualization: what blocks it (root-caused, future work)

`cff.lua` recovers the container, helper chain (pack/unpackPacked/callFunction/
allocUpval/freeUpval/upvalsTable), creators, block ids and transitions, and
reaches the final gate — then bails. The remaining shapes, verified by
instrumented runs on the six test samples:

1. **Pack smuggling.** Multi-value values cross block boundaries only as
   `pack(...)` / `unpackPacked(...)` pairs; the rewriter collapses the
   `callFunction` shape but not top-level `unpackPacked(pack(X))` or
   cross-statement `reg = pack(X)` ... `unpackPacked(reg)` pairs.
2. **Upvalue arena model.** This Prometheus build stores upvalues in a
   number-keyed arena (`m[slot]` values + `T[slot]` refcounts, slot ids from
   `allocUpval`), not box closures; the current cell model aliases slots by
   register, which breaks when slot ids are copied between reused registers.
   Needs slot-id dataflow tracking across the dispatcher.
3. **Native functions in the machinery line.** `Cff` leaves small functions
   (below its flatten threshold) native inside the giant multi-assignment and
   the flattened body calls them; the gate treats every giant-LHS symbol as
   machinery. Fix requires re-emitting non-machinery functions as locals
   (the giant line is dropped on success).
4. **For-loop reconstruction.** Fixed this session: the numeric-for control
   variable is now emitted as a proper `LocalSymbol`. Remaining: reads of the
   runtime control register inside the loop body must be remapped to the loop
   variable, and the init/limit/step expressions collapse under the current
   single-def inliner when the setup block reassigns them.

## Entry point 2: vmdecomp.lua (register VM decompiler)

Decompiles `Vmify`-virtualized programs (including `Medium`, where the VM core
is not itself flattened) back to readable Lua: dynamic capture of the prototype
graph (stub-environment run + debug-hook shape detection of the
`(shards, count, root)` rebuild call), opcode-id recovery by canonicalized
skeleton matching against the obfuscator's own 56 handler templates, operand
slot recovery from the fetch line, and a register-VM decompiler. Modules in
`vm/`: `dlib.lua` (capture + canonical rebuild), `vmdec.lua` (runtime
analysis + templates), `vmcode.lua` (proto classification), `vmemit.lua`
(decompiler), `vinl.lua` (temp inlining).

Not applicable to Strong: its `Cff` (no `ExcludeVm`) flattens the VM runtime
itself into the block dispatcher, leaving no standalone runtime function to
template-match — vmdecomp reports "no VM runtime detected". Same blocker as the
dispatcher undo.

Fixed this session (all verified by round-trip):

- numeric-for control variable emitted as a `LocalSymbol` (was an expression
  wrapper, producing `for =...` output that cannot even load);
- nil-slot guard: missing expression operands / list holes now become `nil`
  literals instead of crashing the unparser's binding analysis;
- `IfElseExpression` (LuaU-only) lowered to if/else IIFEs for Lua 5.1 output;
- vararg repair: protos containing VARARG/ARGS reads get the vararg flag and
  parameter restored (randomized-key misclassification used to emit `...`
  inside non-vararg functions);
- tuple TAKE capture: multi-value call results are captured exactly once into
  locals sized by the highest TAKE index ahead (previously the first TAKE
  re-read registers that later TAKE targets overwrite, and non-adjacent TAKEs
  degenerated into bogus index expressions);
- generic-for loop variables: loop vars are TAKE→MOVE pairs after the control
  check; all pairs are now collected (2-var loops used to lose their second
  variable);
- **spread TAKEs from consumed call tuples**: a multiret call whose results are
  TAKE-read non-adjacently (generic-for: iterator value re-read inside the loop
  body) now sizes its assignment by scanning ahead and keeps a multiret cell so
  every later TAKE maps onto the assignment's lhs slot (virtual register slots
  are declared in the function prologue). This fixed the `for _, v in ipairs
  ({...})` / `sum(...)` crash on the set-2 sample — the decompiled program now
  runs end-to-end;
- **upvalue dead-store elimination**: `vinl.lua` counted reads only outside
  function literals, so a cell/upvalue initialization whose sole readers live
  inside a closure was removed as "dead" — breaking makeAcc-style accumulators
  (`acc = acc + delta` read nil). Closure bodies are now counted (by symbol
  identity) in the read map.

Known remaining gap (set-2 samples): two localized defects keep the decompiled
program from stdout-equivalence — (a) the string-reverse loop (`for i = #s, 1,
-1`) is materialized with a forward-implicit step, so `rev()` returns its input
unchanged; (b) one print call whose argument list mixes a single-ret call
result with a multiret call result is split into two calls with a truncated
first argument. Both are register-materialization issues in the call/for
regions of `vmemit.lua`; the generic-for tuple protocol itself is fixed.

## Safe-fail design

Devirtualization is correct-by-construction or nothing: machinery recognition
must classify every helper, every closure-creation call must be inlinable, the
rebuilt body is scanned for surviving machinery/container references, and the
whole tree passes a binding-invariant check (`bindcheck.lua`) before the
devirtualized output is accepted. Any failure rebuilds from the pristine parse
and applies only the static layer passes.

`ProxifyLocals` is not inverted (not used by any default preset). Variable
names are unrecoverable after VM/CFF compilation — reconstructed code uses
fresh register names, but control flow, strings, numbers and structure are
recovered.

## Architecture

```
deob.lua      driver/CLI + binding gate + sandboxed static evaluation + fallback logic
lib.lua       structural AST walker (bind-free), constant folding, unwrapping
static.lua    ConstantArray / EncryptStrings / AntiTamper undo, const-table inlining
cff.lua       Cff detection, machinery recognition, statement rewriting,
              closure inlining, unrecoverable-reference gate
structure.lua CFG utilities: dominators, post-dominators, loop classification,
              region structuring
vm.lua        Vmify detection, prototype/opcode recovery (used by deob.lua)
vmdecomp.lua  full VM decompiler driver (vm/ modules)
vm/           dlib, vmdec, vmcode, vmemit, vinl
bindcheck.lua binding-invariant checker (mirrors bindinganalysis.lua exactly)
pretty.lua    reparse + pretty-print a deobfuscated file (verified variant)
tests/        round-trip harness, clean samples, obfuscated samples per preset,
              deobf/ (canonical outputs), deobf_pretty/ (verified pretty outputs),
              vmdecompiled/ (verified full VM decompiles), results.md
prometheus-src/  vendored Prometheus (parser/unparser/AST + handler templates)
```

## Prior work

An earlier attempt at this tool (sandbox capture + alpha-equivalence opcode
matching + IR structuring) lives on the `prometheus-backup-*` branch of the
same repository; its approach validated the two techniques this tool uses for
`vmdecomp.lua` (startup-code capture and handler-template matching). The
Prometheus parser, unparser and AST are reused; Prometheus is by
levno-710 / the Prometheus authors.
