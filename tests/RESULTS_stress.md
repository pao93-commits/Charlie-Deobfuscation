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

## Bugs found by the stress run and FIXED in this session

| # | Bug | Fix |
|---|-----|-----|
| 1 | Truncation paren `return (s:gsub(...))` lost at PARSE->unparse round-trip: the parser marks `Q:gsub(...)` as `PassSelfFunctionCallExpression`, and the unparser's paren-preservation only covered `FunctionCallExpression`/`VarargExpression` -> extra multiple-return value leaked into callers (camelToSnake printed 2 values) | prometheus-src `unparser.lua`: preserve recorded parens around `PassSelfFunctionCallExpression` too (both `emitChild` and `unparseExpression`) |
| 2 | Unsound inline across table writes: `tmp = t[i]; t[i] = t[j]; t[j] = tmp` had `tmp` inlined across the write `t[i] = t[j]` (the def RHS reads a table field; intervening table writes invalidate it) -> quicksort produced unsorted output | compact.lua: new `collectHazardsIn`/`hasVolatileRead` walkers; volatile-RHS inlines refuse across index/global writes and calls (`volatile-read-hazard`), and refuse when the value flows into continuation frames (`volatile-read-frames`) |
| 3 | Same unsoundness lost compactness: swap triples stayed as 3 statements | compact.lua `passSwap`: generalized swap-triple rewrite `tmp = E1; X = E2; Y = tmp  =>  Y, X = E1, E2` (multi-assign keeps read-before-write order; X/Y may be index targets; structural `sameExpr` with symbol identity) |
| 4 | Const-prop substituted a literal into CLOSURE bodies: `local pos = 1` folded `tokens[pos]` -> `tokens[1]` inside `peek()` while sibling closures mutated `pos` | compact.lua: closure-body reads are never substituted (full-vs-linear read split in passConstProp, `hasClosureRead` keeps the def); `replaceSymIn` no longer walks LocalFunctionDeclaration bodies |
| 5 | Single-use inline targeted a closure-body read; purity analysis treated closures reading MUTATED upvalues as pure (evaluator `peek()` inlined across `pos = pos + 1`) | compact.lua: single-use inline requires the use to be linear; `analyzePurity` records `upvalReads` and marks a function impure when it reads an upvalue that is assigned anywhere in the analyzed tree |
| 6 | CFF structurer: `unclassified loop at header` on loops whose header condition branches INSIDE the body (classic `while true do ... if not s then ... break end ... end` shape) -> Weak/Cff crashed, no raw output at all | cffstruct.lua: classify both-targets-in-body conds as an infinite loop carrying the internal branch (`{t = "loop"}`); cffmat.lua materializes it as `while true do ... end` with the branch inside |

## Performance work (explicit goal: less resources, faster)

Profiling (hook-based sampler, `work/stress/perf_sample.lua`):

- `vmdecomp.lua` on 948 KB Medium input: 2.28 s -> **1.26 s (-45 %)**
  - parser `is()`: inline token-index resolution (was: `peek()` call + extra branches per check; 35 % of samples)
  - parser span-production wrapper: skipped unless `SourceSpans = true` (22 % of samples; SourceMap output is never used by the deobfuscator pipeline)
- `compactfile.lua` on 27 KB Medium raw: 1.19 s -> **0.74 s (-38 %)**, byte-identical output
  - `collectReads`: iterative explicit-stack walker (no per-call closure allocation; 20 % of samples)
  - `collectAssignsIn` / `eachChildExpr`: module-level expression scanner, hoisted field-list constant, compound-kind lookup table
- No output changes from the optimization (diff-verified identical).

## Remaining capability gaps (documented, not regressions)

- **VM opcode-map nondeterminism**: when several templates share one
  skeleton, `sem[1]` varies per process (LuaJIT hash seed) and a dispatcher
  may decompile differently run-to-run (`void call inside expression region`
  in `vm/vmemit.lua` ~37 % of runs on stress inputs). Handled by retries
  (same pattern as regen2.sh, which needed 7 attempts for Medium). A proper
  fix needs positional leaf-to-template matching, tracked separately.
- **VM while-head register choreography**: the structured decompiler
  misassigns peek/op registers for nested closure protocols (the expression
  evaluator shape) -> nil arithmetic in the raw output. Affects
  Vmify/Medium/Strong on all three stress sources.
- **CFF forin creator-slot aliasing**: `for w in s:gmatch("%a+")` with the
  creator-table setup materializes a mangled iterator expression
  (`{gmatch(s,p)}(s,p)`) -> Weak/Cff raw does not parse. The call-arg
  resolution works; the call-base slot aliasing remains.

## Scoreboard (stress1, this session)

| preset  | before session | after session |
|---------|----------------|---------------|
| Minify  | STDOUT_DIFF (wrong sort + extra return value) | STDOUT_MATCH (404 lines, scan CLEAN) |
| Weak    | GEN-FAIL (crash in cffstruct)                  | raw produced; COMPACT-FAIL on the forin gap |
| Cff     | GEN-FAIL (same crash)                          | raw produced; COMPACT-FAIL on the forin gap |
| Vmify   | RUN_ERROR (nil arithmetic in raw output)       | raw produced (retries); RUN_ERROR (same gap) |
| Medium  | GEN-FAIL (nondeterministic)                    | raw produced (retries); RUN_ERROR (same gap) |
| Strong  | GEN-FAIL                                       | GEN-FAIL (raw VM stage, same family) |

The standard 125-line big sample: all six presets regenerate and verify
STDOUT_MATCH, artifact scan CLEAN.
