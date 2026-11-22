# Stress-test results (433/354/431-line sources, six presets each)

Corpus: three NEW deterministic sources, structurally wider than the earlier
125-line `big` sample and the 293-line `clean5` sample:

- `work/stress/stress1.lua` (433 lines): string/table utilities, quicksort,
  binary search, matrix multiply, expression tokenizer + recursive-descent
  evaluator (closures sharing a mutable `pos` upvalue), nested control flow.
- `work/stress/stress2.lua` (354 lines): closure factories, counters,
  memoization, compose/partial, map/filter/reduce, custom iterators,
  stack/queue ADTs, state machine, deepEqual/flatten.
- `work/stress/stress3.lua` (431 lines): cellular automaton on a 14x10 grid,
  event processor, RLE, config parser, classification, collatz, insertion
  sort, histogram, nested control-flow ladder.

Each source was obfuscated with upstream Prometheus (seed 42) at all six
presets (Strong = 1.08 MB from 433 lines) and driven through the two-phase
pipeline (raw devirtualization -> compactfile).

## Session 3 (current): bugs found by the stress runs and FIXED

| # | Bug | Fix |
|---|-----|-----|
| 1 | For-in creator-slot aliasing: the iterator/argument registers of the creator call were resolved by the materializer at END-of-block register values, producing `{gmatch(s,p)}(s,"%a+")` (raw did not parse) and `10 - 4 / 2({...})` | cffstruct.lua `buildForIn`: positional resolution — locate the creator-call statement, snapshot the pre block's defs before each statement index, resolve every register read inside the call at its defining position (value-shaped defs only: literals, index reads, arithmetic, tables — no calls/closures) |
| 2 | Break-path statement loss: the first block outside a loop body on a break path emitted only `{t="break"}`; its own statements (e.g. `parts[#parts+1] = s:sub(start)` right before the break jump) were dropped — strsplit lost the final segment AND its return | cffstruct.lua `buildTree`: emit `{t="block"}` + `{t="break"}` (or `{t="return"}` for machine-exit blocks) and mark the block visited |
| 3 | `findPackDef` treated ANY table constructor as a machine pack: `return parts` (a table built incrementally) resolved to the empty `{}` -> zero-entry returnInfo -> `return` vanished (strsplit returned nil) | cffmat.lua `findPackDef`: a machine pack is count-entry-FIRST (KeyedTableEntry) followed by positional entries; plain tables return nil so the `{TableEntry(arg)}` fallback emits `return <table>` |
| 4 | Numeric-for recovery failed when the limit register resolves through a closure PARAMETER (`defBefore` -> "param" marker was chased as a register and returned nil) — strrepeat/reverse fell back to `while 2122303 do` garbage | cffstruct.lua `resolveAt`: stop at "param" (and other markers) returning the parameter variable |
| 5 | `visitast` crashed on materializer-built IfStatements with nil `elseifs` (ipairs(nil)); `analyzePurity`'s pcall swallowed the crash mid-visit — `visitBlock`'s remove/reinsert loop left the statement list HALF-REBUILT and whole closures (the tokenizer) vanished from the output | visitast.lua: `ipairs(statement.elseifs or {})`; cffmat.lua: guard IfStatements carry `{}`; the crash source is gone so the pcall no longer corrupts |
| 6 | Continuation wrap-scan ordering: `framesTouch` scanned the whole loop body BEFORE the condition, so a body redefinition (e.g. `len = (c == " ")` earlier in the body) masked the condition read and killed the loop-tail `len = #s` re-evaluation — while loops compared against a stale boolean | compact.lua `framesTouch`: positional wrap scan — statements AFTER the def, then the condition, then the next-iteration prefix |
| 7 | Infinite-loop internal-branch shape nested the shared JOIN block inside the THEN arm (empty stop sets): the or-diamond's false arm skipped the join's check entirely — the evaluator's `while peek() == "*" or peek() == "/" do` hung forever | cffstruct.lua: the internal-branch path now builds both arms with reach-based stop sets and materializes the join block ONCE after the branch |
| 8 | The `t="loop"` node emitted the header block's statements only ONCE (before the loop) — the machine re-runs them every iteration; the evaluator's re-comparisons went stale | cffmat.lua: clone the header statements at the end of every iteration (like the while node) |
| 9 | Machine-exit blocks reached from inside a loop body materialized as `break` (mid-loop `return v` became a loop exit) | cffstruct.lua: exit-edge blocks emit `{t="return"}` regardless of the loop's exitId (the infinite internal-branch loop has exitId = nil) |
| 10 | `collectAssignsIn`'s expression scanner lost its sink argument through `eachChildExpr` (the callback receives the child only) — crashed on the first assignment inside a closure nested in an EXPRESSION (stress2) | compact.lua: bind `out` explicitly in the callback |
| 11 | Upvalue WRITES without in-body reads (a `reset` closure assigning `sum = 0; count = 0`) were dropped as dead stores — the accumulator stopped resetting | compact.lua `scanUpvals`: track symbols DECLARED anywhere in the closure; writes to non-declared symbols are upvalue writes and are live |
| 12 | `unpack(pack(CALL))` / `unpack({CALL})` as a call argument materialized as element 1 only — multi-return spreads truncated (`print("E", bounds(...))` printed one value) | cffmat.lua: inline the wrapped/creator call resolved in the DEF's block context and consume the pack def |
| 13 | matReturn iterated the pack table's count slot (KeyedTableEntry) -> "unexpected return entry" crash (stress3) | cffmat.lua `matReturn`: skip KeyedTableEntry bookkeeping slots |

## Performance work (explicit goal: less resources, faster)

Profiling (hook-based sampler, `work/stress/perf_sample.lua`):

- `vmdecomp.lua` on 948 KB Medium input: 2.28 s -> **1.26 s (-45 %)**
  - parser `is()`: inline token-index resolution (was: `peek()` call + extra branches per check; 35 % of samples)
  - parser span-production wrapper: skipped unless `SourceSpans = true` (22 % of samples; SourceMap output is never used by the deobfuscator pipeline)
- `compactfile.lua` on 27 KB Medium raw: 1.19 s -> **0.74 s (-38 %)**, byte-identical output
  - `collectReads`: iterative explicit-stack walker (no per-call closure allocation; 20 % of samples)
  - `collectAssignsIn` / `eachChildExpr`: module-level expression scanner, hoisted field-list constant, compound-kind lookup table
- No output changes from the optimization (diff-verified identical).

## Scoreboard (standard 125-line big sample)

All six presets regenerate and verify STDOUT_MATCH, artifact scan CLEAN
(Weak/Cff recovered this session — they were RUN_ERROR after session 2).

## Scoreboard (stress corpus, current)

| preset  | stress1 | stress2 | stress3 |
|---------|---------|---------|---------|
| Minify  | STDOUT_MATCH | STDOUT_MATCH | STDOUT_MATCH |
| Weak    | full output; last `while` division arg reads a stale register (loop-carried copy propagation) | closures returning closures lose their return statement | full output until `math.min` register clobber (same stale-register family) |
| Cff     | same as Weak | same as Weak | same as Weak |
| Vmify   | hangs in the evaluator (VM while-head register choreography) | hangs in the evaluator | raw stage fails |
| Medium  | hangs in the evaluator | hangs in the evaluator | raw stage fails |
| Strong  | raw VM stage fails | raw VM stage fails | raw stage fails |

The CFF-path gaps above are narrowed but not closed: the loop-carried copy
propagation needs the continuation frames to model "the def feeds the NEXT
iteration" distinctly from same-iteration uses; the closure-return loss needs
the machine's shared-epilogue returns attributed per closure.

The VM-path gaps remain the documented ones: the opcode-map template sharing
needs positional leaf-to-template matching, and the while-head register
choreography misassigns peek/op registers for nested closure protocols.

## Debug switches added this session

`DEOB_FORIN_DBG` (for-in struct/materialize dumps), `DEOB_FOR_DBG` /
`DEOB_FOR_DEFALL` / `DEOB_FOR_HARNESS` (numeric-for recovery), `DEOB_MACH_DBG`
(machinery symbol table), `DEOB_CC_DBG` (closure creations), `DEOB_COMPACT_PROBE`
(compaction stage probes incl. loop-tail soundness counter), and pass gates
`DEOB_NO_PURITY`, `DEOB_NO_NUMFOR`, `DEOB_NO_WCOND`, `DEOB_NO_LREP`, `DEOB_NO_RCOND`,
`DEOB_NO_CP`, `DEOB_NO_CF`, `DEOB_NO_CPROP`, `DEOB_NO_FNP`, `DEOB_NO_SWAP`,
`DEOB_NO_FIC`, `DEOB_NO_JOIN`, `DEOB_NO_RENAME`.
