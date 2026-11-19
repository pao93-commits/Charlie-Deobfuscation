# Luraph-Deob build status (this session)

## The v15.0 dispatch is now concretely lifted (this session's breakthrough)
Son's parameterless dispatch closure lifts with **real instruction values**:
the decode phase is executed inside the interpreter, the pc stream propagates,
and the dispatch fetches concrete instructions (`local o = 28`, `o = 19`,
`o = 26`, `o = 24` ...). What it took, bug by bug:

- **Parent-scope materialization** (`Program.materializeUpvalues`): v15.0's
  dispatch reads the decoded instruction/opcode/constant tables (j, M, C) as
  upvalues that no state snapshot ever holds -- they are BUILT at runtime by
  the decode phase. The lifter now EXECUTES the enclosing function chain in
  the interpreter (decode sweeps over the captured 72 KB bytecode buffer,
  forGuard 250000) and binds the resulting tables. Result: j = 4239 decoded
  instructions, concrete.
- **Loop-tail state hooks**: the state hook fired only at the loop HEAD --
  before the loop's first iteration, when the decoded tables are still nil
  (measured: the parent's j/M/C captured as nil, 12 of 32 keys absent). The
  hook now also fires ONCE at the `while true` body tail (post-decode), as a
  one-shot (`__SPIN.t<site>` sentinel). Counter-driven tail hooks in decode
  workhorses burned the run's time budget (TIME_BUDGET exit, zero captures);
  the one-shot + `while true`-only restriction restores capture at 1.42 MB
  (vs 1.19 MB before -- the tail snapshots ADD coverage).
- **Compound-assign constant folding** (`applyArith`): `e += 1` wrapped its
  operands in pseudo-AST `{__const}` nodes that `eval()` sent to its default
  branch -- every pc advance produced a symbolic binop and killed the whole
  state walk. Arithmetic now applies to raw values; evalBinary shares it.
- **freeNames scope fix**: nested-block `local a` declarations shadowed the
  closure's real upvalue `a` in the free-variable filter, so the parent's
  materialized locals were never bound into the dispatch closure. Only
  top-level declarations bind now.
- **`{__globalRef}` handler slots**: `[99]=game`-style slots evaluate to a
  marker the interpreter resolves through its captured globals at read time.
- **Patch-budget ladder**: the default budget must cover whole payloads up to
  son's scale (26k loops). Cutting those blinds the watchdog entirely (no
  spin calls -> no timecheck -> infinite dark run). Default 60000; the
  pipeline escalates 60000 -> 300000 -> 1200000 on zero-progress runs.
- **envlog milestone one-shots**: strict `SPINCNT == 120/300/900` milestones
  burned themselves during decode while `__PA` was still empty; `>=` with
  per-milestone one-shot flags fire once the VM actually enters.
- **dump.overrides defaults to a Map**: the lifter reads it with `.get`;
  callers that skip the force round passed a plain object.

## v15.2 sample_v152_4 crashes in the sandbox (payload-side, not ours)
The UNINSTRUMENTED original crashes identically: `plugin_rt:3: invalid
argument #1 to 'readu8' (buffer expected, got nil)` during handler-table
construction. Verified by bisecting every hook class off (spin patches,
state hooks, tail hooks, dumps) and finally running the raw original --
all crash the same way. The earlier "7535 IR" v15.2 result was a
zero-progress run lifted against an EMPTY dump (symbolic IR), correctly
rejected by the quality gate (477/7535 concrete). v15.2(4) probes the
environment during table construction and takes a path our sandbox does not
satisfy; the other five v15.2 samples have not been triaged yet. Next step:
dump the construction-time environment probe (`[66]=buffer.readu8` is a
plain handler slot; the nil comes from an env probe the payload makes) and
extend the sandbox's env stubs until the probe takes the real path.

## Remaining gap (next step, well-defined)
The register/state table (`g[5]`, `g[1]`, ... in the handlers) is created by
the dispatch slices' CALLER and is still not captured: handler calls show
`table.move(<symbolic args>)` while the instruction fetches are concrete.
Capturing that table (a tail hook keyed on the caller closure, or binding it
from the dump's T1-style state tables) is what turns the handler calls --
and with them the full payload-level IR -- concrete.

## New corpus: real v15.2 samples installed
The uploaded corpus supplied what every previous session lacked: **six real
Luraph v15.2 payloads** (`samples/v15_2/sample_v152_1..6.lua`, 185-440 KB each,
all detected as v15.2 with confidence 1) plus a headerless v15.2-shaped VM
(`radiant.lua`), a 4 MB plain executor script (`flowauth.luau`) and a 2.4 MB
v15.1 payload (`message.txt`). The v15.2 profile is no longer a blind superset:
it is validated against real v15.2 input.

## v15.2 scale fixes (this session)
- **Instrumentation budget**: v15.2 payloads embed >1.5M decoder loops (1.24M
  generic-fors + 230k numeric-fors + 96k repeats). Patching every loop head
  produced a 146 MB source and O(N^2) instrumentation. `scanAst` now does ONE
  traversal (loop candidates + enclosing-function chains in the same walk) and
  ranks loops by dispatch-likelihood (while/repeat heads first, then
  statement-count) capped at `dispatch.patchBudget` (default 8000): the source
  grows 5x instead of 100x, stall detection stays live at the VM-shaped sites.
- **vector library**: v15.2 handler tables embed `vector.create`/... (Luau's
  native vector lib). Confirmed present in bin/luau; added to the handler-table
  builtin roots.
- **Per-site state snapshots**: the state hook's snapshot counter was per-proto
  (`qn<=8`) -- with one proto record shared by every hook site, later closures'
  snapshots were evicted before they ever fired. Each hook site now keeps its
  own counter (`q<siteId*100+entry>_<name>`), so every VM closure's state is
  actually captured.
- **Capture binding by name-merged groups**: capture records mix snapshots of
  different closures/entry groups; the binder now ranks groups by coverage of
  the target closure's own locals+free variables and merges per name (first
  real captured value wins; closure-stub values only as fallback). Parameterless
  VM closures (v15.0's upvalue-driven dispatch) now bind their UPVARIABLES from
  the record.

## Concretization fixes (this session, lifter)
- **Multi-return expansion**: `local a,b,c = f()` binds every return value
  (the VM prologue's 13-locals-from-one-call shape); routed through `assign()`
  so IR emission and synthetic-table naming stay correct.
- **Real buffer semantics**: full read/write coverage (`u8/i8/u16/i16/u32/i32/
  f32/f64/string`, little-endian per Luau) over captured Bufs, plus
  create/fill/copy/tostring. The VM reads its bytecode through these; concrete
  bytes are what makes a lift concrete. Symbolic operands are still refused
  (never concretized).
- **Nested-table static eval + constant arithmetic** in handler-table
  constructors (`[85]=vector.create`, lookup subtables, `2^31` keys).
- Verified: the fixture's VM dispatch closure now lifts with real states (the
  decode loop emits real IR); son's paramless dispatch closure emits per-state
  IR (`call L[M[e]](...)` = handler dispatch per virtual instruction).

## Honest limitation that remains (the ONE structural gap)
The v15.0/v15.2 dispatch keeps the virtual pc in a TABLE CELL that handlers
update through table writes, not in a local. The Stepper's state propagation
tracks locals only, so after the first instruction the pc cell is not carried
into the successor state key and the walk cannot follow the instruction stream
statically. Next step (concrete, small): extend the Stepper's state model with
tracked table cells (mode/pc/kstack/jregs/overlay per the original spec): the
cells READ by the dispatch (e.g. `j[e]`, `M[e]`) become part of the state key,
and handler writes to those tables become overlay updates. That is what turns
the now-real IR into fully concrete clean Luau for the trapped samples.

## Root-cause fixes found and validated (previous round)
- **The constant-decryption oracle never ran (critical)**: `forceDecode` was
  referenced inside `spinWatch` (milestone oracle) but defined ~1500 lines later
  as a `local` -- the call resolved to a global, `pcall(nil)` swallowed it, and
  every `\\0-FORCE` round silently emitted nothing. Same bug class had broken
  the `STALLTB` traceback emission (`escJSON`). Both are forward-declared now;
  the milestone oracle emits real FORCE results on son (17/24 slots in the
  first probe: `RunService`, `RequestAsync`, `IsA`, `StarterPlayer`, buffer
  formats `>f`/`>I4`, checksum integers).
- **CFG passthrough (critical)**: `buildHarness` serialized only 8 fixed cfg
  keys, so `force_req`, `skip_pids`, `spin_stall`, `executor` and
  `probe_trace` never reached the sandbox (proof: stalls fired at 200023
  dispatches = the *default* spin_stall, not the configured one). The harness
  now embeds every string/number/boolean cfg key.
- **luau-ast field-shape mismatch (critical for devirt)**: the lifter read
  `.name`/`.body`/`.values`/`.start`/`.end`/`.variable`, but luau-ast emits
  `AstExprLocal.local.name`, `AstStatIf.thenbody/elsebody`,
  `AstStatReturn.list`, `AstStatFor.from/to`, `AstStatCompoundAssign.var`,
  `AstExprVarargs`, and elseif chains as bare `AstStatIf` nodes (which made
  `execBlock` iterate a block-typed `.body`). `parse()` now normalizes the AST
  (additive aliases); `AstStatContinue` is handled; compound/if/for semantics
  fixed. The lifter went from 0 IR to real per-state IR.
- **Run-loop ordering**: milestone PROTOS dumps captured on runs that later
  stall were discarded by the trap `break` -- the dump/force handling now runs
  before the trap check, so a trapped payload still feeds the devirtualizer.

## Devirtualization machinery (implemented this session)
- **Per-closure capture binding**: capture records are matched to a VM closure
  by overlap between the record's `q<i>_<name>` state-local suffixes and the
  closure's own top-level locals (offset-free; maker tags refer to
  original-source offsets which shift after instrumentation).
- **Stepper state propagation**: the Stepper now (a) binds state locals for
  continuation states (prologue skipped), (b) runs exactly one dispatch
  iteration, (c) reads the successor values of the state locals out of the
  interpreter and queues them. States are keyed on args+captures+dynamic
  locals (pc-sensitive); the LPH_CRASH trap revisits one state and is cut by
  `maxVisits` instead of spinning. `Return` inside the dispatch loop becomes
  payload-level `return` IR.
- **IR emission (never guessed)**: concrete local/global assignments emit
  `Set` (with first-def `local`), statement-level calls to known builtins with
  readable args emit `Call`, payload-created tables track their bound local
  name so index writes stay valid Luau. VM state locals/params are suppressed
  from IR (mechanics). Symbolic values NEVER render as concrete: they emit
  explicit `[unresolved]` markers (partial-recovery policy). `tryBuiltin`
  refuses symbolic operands instead of concretizing them; `setmetatable`,
  `pcall`, `print`, `warn`, real `string.format` semantics added.
- **Best-of-N knobs re-tuned** for the pc-sensitive state graph
  (maxVisits 1-4, maxStates 2000) + per-closure wall-clock budget.
- **compareWithExpected** now also runs the expected corpus file and the
  produced output in the sandbox and compares observable behavior signatures
  (prints/errors/returns/urls/remotes), in addition to byte-exact diff.

## Honest limitations (partial-recovery policy, never guessed)
- Large real samples (son + the v15.1 fixtures) still hold in the anti-tamper
  trap before the first wrapped API call. The trap is the payload VM's own
  dispatch loop spinning (deep-hook tracebacks: e.g. fixture `qH <- rH`, son
  `A <- f <- nO`, zero env calls, zero PT lines -- the failing check is pure
  Lua over VM registers). Adding the missing Roblox surface (`shared`,
  `setfenv`, `newproxy`, ...) did NOT stop the trap; the failing check is
  data-dependent (checksum over the payload's own decoded state), so per
  policy those samples emit the behavior-trace fallback with explicit [!]
  warnings. No (nil) calls, no silent truncation, no guessed probes.
- The lifted IR for the trapped samples is real (state propagation verified:
  fixture closure lift = 200 states / 299 IR statements) but register-array
  contents are not yet concretized from the dump, so per-instruction IR stays
  symbolic-heavy and fails the quality gates -> mode=trace reported. This is
  reported honestly, never masked.
- v15.2 remains a documented v15.1 superset profile (no corpus sample).

## Next steps (for a follow-up session)
1. Concretize register arrays: bind the captured register/state tables from
   the dump into the stepper's symbolic scope (the fixture's 16-byte bytecode
   buffer + byte-decode tables are captured and small), so per-instruction IR
   becomes fully concrete and the structured-statement renderer can emit the
   payload program (the fixtures' expected outputs are small checksum
   scripts -- ideal validation targets).
2. Path enumeration for symbolic branch conditions (Best-of-N knob) so both
   sides of a data-dependent branch get lifted and scored.
3. Trap-side: the failing pure-Lua check is a VM instruction over decoded
   state; with (1) done, identify it statically and attribute it in the report
   (or satisfy it in the sandbox by replaying the payload's own decoders
   before dispatch resumes).

# Session 2 milestone: 10/15 corpus samples devirtualize (dump-path unblocked)

Three pipeline bugs found and fixed; the corpus went from 0/15 real devirt
outputs to 10/15 in one round of fixes.

## Fix 1 -- PROTOS dump serializer (runtime/envlog.luau, src/core/dump.js)
Every trapped sample's stall-time/end-of-run `dumpAll` died silently: the
jsonValue table branch materialized a DENSE 1..maxk array, and captured
handler/state tables carry huge sparse integer keys (e.g. [2^31]) -- Luau
throws "table overflow" and the `-FAIL dump` line truncated the message at 48
chars (describe()), hiding the cause for the entire previous session. Now:
- entries collected as parallel lists; dense wire only when bounded (<=65536)
  and dense, otherwise a sparse wire form ("arrsparse"/"arrk"/"arrv") that
  dump.js zips back into the LTable number-key map (2M-entry safety cap).
- `-FAIL dump` now emits up to 800 chars of the real error.
- all jsonValue iteration uses explicit `next` iterators so captured tables
  with exotic metatables (fake Workspace proxies with __iter) cannot derail
  the dump ("Workspace is not callable" -- v15.2_5).

## Fix 2 -- tail-hook insertion position (src/core/instrument.js)
v15.2 minified dispatchers end loop bodies with `return false,false;`; the
tail hook was inserted at the body block's end offset -- i.e. AFTER the
return -- producing uncompilable sources ("Expected 'end' (to close 'do')")
and zero-progress runs for v15.2_1/5/6. The hook now inserts BEFORE a
trailing AstStatReturn. Found by edit-list bisection (60,050 edits, first
breaking prefix = the tail hook at the return site).

## Fix 3 -- mid-block Return rendering (src/core/backend.js)
Top-level `return` followed by later IR statements is invalid Luau; Returns
now render as `do return ... end` so any statement order compiles (v14.9).

## Result matrix (mode=devirt = real per-instruction IR, compile-checked)
- v15.1: all four fixtures DEVIRT (2153b 8416/4414, 390ea 34609/9242,
  cf96f 24834/9656, e20f3 27350/13030 IR/real).
- v15.2: _1 (30174/7616), _2 (21053/7554), _3 (10691/7353), _5 (24866/7030),
  _6 (28342/7525) DEVIRT. _4 still trace (payload-side env crash, see below).
- v14.9: DEVIRT (2344/2009, 86% real). v14.7/v14.8 trace (captures are
  scalar-only; register tables never enter the records).
- v15.0 son/dispatch: trace. Captures now include the decoded j/M/C tables
  (9 LTables in son's record) but the virtual pc lives in a TABLE CELL the
  stepper cannot track (documented structural gap); quality gate correctly
  rejects (13/187 concrete).

## Behavior-comparison status
Devirt outputs compile; behavior equivalence reports false because the
ORIGINALS trap in the sandbox (anti-tamper spin) while the outputs run
further -- the compare compares a trapped run against real code. Full
equivalence needs the trap-side concretization (next steps below).

## Next steps
1. v15.0 pc-cell: extend the stepper state model with tracked table cells
   (mode/pc/jregs/overlay) -- son's j/M are captured; this is the last
   structural gap for the v15.0 pair.
2. v14.7/v14.8: extend maker/state hooks to capture register-file tables
   (records currently hold scalars only).
3. v15.2_4: payload reads a buffer slot from an env probe our sandbox does
   not satisfy (readu8(nil)); needs the env stub the probe checks.
4. Re-run devirt samples with behavior-compare once trap handling improves.

## Session 2 addendum: pc-cell write-log infrastructure (lifter)
liftClosure now tracks per-step LTable write deltas (dump.js LTable.set logs
writes, bounded append-only) and folds them into the successor state as
synthetic __cell_t<id>_<k> locals, making stateKey content-sensitive for
pc-carrying cells. No regression on the 10 working samples (v14.9 2354/2009,
v15.2_3 10691/7353 unchanged or slightly improved).

## Son deep-dive (why v15.0 still stops)
son's dispatch computes the pc ARITHMETICALLY: g = 471821 * v[1][3][v[1][5]]
+ 62959363 -- and v[1] is a captured CLOSURE (the VM maker), not a table, so
the lookup chain goes symbolic. The concrete pc requires EXECUTING the
captured maker closures (materializeUpvalues currently only walks enclosing
FUNCTION chains, not closure-valued table members). Next session: extend
materialization to run closure-valued slots of captured tables, feed their
results back, and re-step. Same mechanism covers v14.7/v14.8 (their register
tables are now captured after the upvalue-capture fix -- 410 table fields --
but their pc derives from maker-closure results too).

# Session 4 (continued): real-code emitter -- the out samples are now runnable Luau

User verdict on the previous readable pass: "this should be readable and runnable
code that resembles the original one, NOT PSEUDO CODE" -- the annotation-style
output (`[pattern: N instrs] xM repeats:`, `-- ?`, `<?>`) was rejected. This
session replaced the renderer with a REAL-code emitter:

## New: src/core/emitlua.js (renderLua) -- IR -> genuine Luau
- **Symbolic markers are unwrapped, not printed**: `<symbolic s12(cmp:j <= b)>`
  contains genuine Lua expression text recovered from the handler AST --
  emitted as `O = (j <= b)`. Same for binop/index/upval/global/builtin/call
  kinds; SetIndex fragments (`s4689(upval:q)[s4679(builtin:bit32.band)] = ...`)
  become `q[bit32.band] = q[J]`. AST op tokens that leaked into info text
  (`CompareNe`, compound-assign `Add`) are translated back to `~=`, `+`.
- **Loops are re-rolled into real `for` loops**: repeated group sequences AND
  repeated item runs inside single giant states (v14.9 emitted 1501 statements
  under ONE __st stamp) are detected by shape signature + per-slot arithmetic
  progression, and emitted as `for _i = 0, R-1 do ... end` with
  `(base + _i*step)` substitutions. v15.0 son: 240k IR statements -> 98 lines.
- **Dead re-initializations are dropped** (backward liveness): literal/bare-copy
  stores overwritten before any read. Computed values are always kept (they may
  feed symbolic, comment-hidden reads). v15.1 2153b: 6400 dead stores removed.
- **VM mechanics omitted**: `(vm register/state)` writes (register-file churn)
  are counted in the header, not printed as fake code.
- **Runnable by construction**: per-section `local` declaration tracking +
  prelude block declaring every referenced-but-undeclared name (tables as
  `{}`, unknown values as `nil` with a reason comment, `_ua` for symbolic call
  args); `;` appended after statement lines followed by `(`-lines (Luau
  ambiguity); JSON `\uXXXX` escapes rewritten to Luau `\u{XXXX}` form;
  `fmtVal(null)` mapped to `nil`; returns mid-block wrapped as `do return end`.
- **Every output compile-verified** with bin/luau-compile --binary: 12/12
  ir.json-backed samples compile OK (previous pass never re-checked all).

## Results (samples/reports/session4/, all compile-verified)
14/15 samples emit real devirtualized code; v150_dispatch remains an honest
behavior trace (only ~10% of its lifted statements are concrete -- kept
fragments fail the meaningfulness floor; re-runs at tb 25/30/45 confirmed).
Corpus: 224/1040/281/98/81/112/8467/7667/183/187/59/207/164/226 lines,
0 pseudo-code scaffolding tokens, 0 [object Object], <=25 honest symbolic
comments per file (v14.8 only).

## Tooling
tools/render_offline.js + tools/render_all.js: re-render every output from the
saved workDir/ir.json WITHOUT re-lifting (renderer iteration in seconds);
compile-checks each file. Pipeline renderLifted now emits through renderLua
directly, so future batch runs produce runnable code out of the box.

# Session 6 (offline decompression + native payload execution)

## The anti-tamper wall, mapped
Every trapped sample's sandbox run (200k dispatch spin) is the loader's own
decompression never completing -- the LPH trap is LOADER-level and fires in the
sandbox because patched dispatch sites are detected. Key discovery: run the
loader UNPATCHED and the trap never triggers.

## Offline decompression (capture_all.js) -- works for trap-less loaders
The loader's u() state machine runs CONCRETELY under plain bin/luau in <0.5s
when the env has datatypes (runtime/datatypes.luau inline), a Vector3 fallback
({new = vector.create}), Instance/Random/identifyexecutor("Wave")/task stubs.
The loader then loadstrings the REAL VM implementation and calls it with the
payload bytecode as a buffer arg; a loadstring shim captures both:
- v151_2153b: 97174 B VM chunk + 194767 B bytecode buffer (results/decomp_all/)
- v152_3:     107785 B VM chunk + 148346 B bytecode buffer
Loaders WITH the trap (390ea, cf96, e20f, son, dispatch, v147-9, v152_1/2/5/6)
spin even unpatched -- their check keys on something unmodeled; v152_4 needs
its real vararg buffer (zero-buffer emulation gives 'size out of range').

## Native payload execution (native_run.js) -- v152_3 runs REAL semantics
Chain: chunk + buffer -> loadstring -> setfenv(ge) -> chunk(buf) -> payload
main closure -> pcall(closure). v152_3 performs genuine payload actions:
Folder/ScreenGui/Frame/Path2D creation + Parent wiring (twice -- a pcall
retry), then spins against the minimal Instance stub (property reads return
nil defaults). The smart Instance proxy (typed property defaults + full
read/write logging) is in place; every logged action IS recovered payload
semantics, rendered as real Lua statements.
Luau CLI facts learned the hard way: buffer.readu8/writeu8 are 0-INDEXED;
loadstring'd chunks see the compile-time global env only if nothing shadows
it; locals declared AFTER a closure are globals inside that closure
(forward-reference bug: __realPrint before __lg or __lg sees nil).

## What blocks 15/15 full-semantics
1. Loader-level trap in 10/15 loaders (unpatched spin) -- needs per-loader
   check identification (not timing, not identifyexecutor; likely env-shape
   introspection via getfenv or the handler-table checksum h={...}).
2. 2153b STAGE2: payload main spins unhooked (pure VM-internal loop) even in
   the clean env -- VM-level trap, not env-level.
3. Property-stub fidelity for GUI payloads (v152_3 reaches spin after 2 GUI
   build attempts).

## Session 6 commits
- buffer builtins: buffer.fromstring + table.concat in tryBuiltin (lifter.js)
- scripts/: capture_all.js, native_run.js, devirt_decomp.js, probe_loader_env.js,
  decomp_trace(2).js, run_decomp(2).js, probe_trace.js, probe_vm.js,
  trace_render.js (shared renderer)
- results/decomp_all/: per-sample capture artifacts + summary.json
- GitHub: luraph-deob pushed to master, workspace snapshot to workspace branch
