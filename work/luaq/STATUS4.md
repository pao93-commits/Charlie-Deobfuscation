# Luaq session 4 report: CFF inversion (control-flow de-flattening)

Session goal: invert the control-flow flattening applied to the luaq
refactored file (`work/luaq/renamed.luau`), i.e. eliminate every
`local st = 1; while true do if st == N then ... end end` dispatcher and
recover the natural structured control flow -- automatically, with proof
of semantic equivalence.

## What the flattening looked like

The session-3 pipeline left 21 functions as exact state machines (the
CFG structurer's fallback). Each was a dispatcher loop:

    local st = 1
    while true do
        if st == 1 then
            <stmts>
            st = <fallthrough>
            if <cond> then st = <override> end     -- optional
        elseif st == 2 then
            ...
        end
    end

Statement-level transition forms found in the data (all 2,023 blocks):

* `[uncond N]` -- 1,576 blocks (linear chains)
* `[uncond F, cond C -> T]` -- 135 blocks (2-way branches)
* `[uncond F, cond C -> return]` -- 1 block (conditional return guard)
* `[return ...]` -- 39 blocks (terminals)
* body statements can sit *between* the fallthrough write and the
  conditional override (`st = 4 / tmp5 = num__223 / if num__223 then
  st = 5 end`) -- the parser partitions top-level statements instead of
  assuming contiguous transition tails.
* 12 decoy states were unreachable from `st = 1` and are dropped.

## Graph shapes

* 20 of the 21 machines are DAGs at the state level (the VM's actual
  loops had already been lifted as genuine inner `while` loops inside
  state bodies -- e.g. the E-iterator in `vm_mega__13`).
* `msg__after_3_attempts_` contains the single real cycle: a numeric-for
  attempt loop (`for tmp27 = 1, 3`) whose header test survived as
  states 3 (init) / 4 (guard) / 15 (back edge).
* Largest machines: `probe_call_url` 351 states, `probe_call_Url`
  339, `build_closures_6` 130, `pin_12_globals` 127.

## The inverter (`scripts/luaq_deflatten.py`)

Per state machine, fully automated:

1. **Parse** the dispatcher into per-state blocks; partition each
   block's top-level statements into body statements and transitions
   (`st = N`, `if C then st = N end`, `if C then return end`,
   `return`). Execution-order faithful resolution: the last
   unconditional write is the fallthrough; a conditional override after
   it refines the branch; a conditional *return* dominates a trailing
   bare return; an unconditional write after a plain conditional kills
   it.
2. **Reachability** from state 1 (decoys die here).
3. **Dominators** -> back edges -> natural loops (the one real loop).
4. **Emission** (`emit_seq` walk with stop sets and loop contexts):
   * linear chains -> statement sequences
   * 2-way branches -> `if / else` with the join selected by
     **BFS-meet** (closest common state by path distance, expanding
     through enclosing stop states -- a plain topological minimum picks
     wrong joins around short-circuit `or` shapes like
     `pack_result or tmp5 >= 3`)
   * one-sided early exits -> guard clauses (`if C then return end`)
   * test-only loop headers -> `while (cond) do` (both branch
     orientations handled)
   * loop exits -> `break` to the after-loop continuation, or inlined
     straight-line return chains when the exit target is private
   * conditional edges to the loop header -> `if C then continue end`
   * unreachable decoy states -> dropped
   Statement text is preserved verbatim; only indentation changes.
   Any structure the emitter cannot prove is left as the original
   dispatcher (asserts loudly) -- in the event: 0 fallbacks, 21/21
   structured.

## Results

* `work/luaq/deflattened.luau`: 2,818 lines (from 6,508), **zero**
  `st` dispatchers, zero comments, 139 `if` statements, 2 `while`
  loops (the attempt loop + the genuine E-iterator), 1 `break`,
  85 returns. Parses clean under `bin/luau-ast`.
* 12 decoy states dropped; 2,023 state blocks restructured.

## Verification (three independent proofs)

1. **Parse**: `./bin/luau-ast work/luaq/deflattened.luau` -- clean.
2. **Execution equivalence** (`scripts/luaq_validate_equiv.py`): the
   flattened and deflattened files are run under `bin/luau` with an
   identical appended driver. Both produce byte-identical results:
   `build_closures_root(env)` returns its 2 closures;
   `pin_12_globals(env, continuation)` (127 states, the largest
   executed machine) pcalls the type probe, calls the continuation with
   0 args, and returns the same 46-character encrypted result string.
3. **Bisimulation** (`scripts/luaq_deflat_verify.py`): for every one of
   the 21 machines, the original dispatcher semantics and the parsed-back
   deflattened body are compiled to labeled transition systems over the
   same statement language (goto nodes for cyclic state entries;
   statement nodes must match verbatim; test nodes must ask the same
   condition, textually or negated with swapped edges; cycles handled
   co-inductively). **21/21 bisimulation-equivalent**, including the
   351-state `probe_call_url` and the loop-bearing
   `msg__after_3_attempts_`.

The bisimulation step caught two real emitter bugs during development
(the BFS join originally stopped at enclosing merge states, which made a
short-circuit-`or` region fall through into its sibling; and the loop
header orientation check only handled one branch polarity) -- both
fixed, both re-verified by all three proofs.

## Pipeline after this session

```
luaq_lift2.py       3932 instructions -> lifted_ir.json + lifted2.luau
luaq_reconstruct.py flat IR -> restructured.luau (goto elimination)
luaq_structure2.py  CFG structurer (loops, if-lifts, state-machine fallback)
luaq_autorename.py  semantic renamer -> renamed.luau
luaq_deflatten.py   CFF inversion -> deflattened.luau   <-- new
luaq_validate_equiv.py  execution equivalence vs renamed.luau
luaq_deflat_verify.py   bisimulation proof per machine
```

## Verification commands

```
python3 scripts/luaq_deflatten.py
./bin/luau-ast work/luaq/deflattened.luau
python3 scripts/luaq_validate_equiv.py
python3 scripts/luaq_deflat_verify.py
```

## Expression-level recovery (session 4b)

`scripts/luaq_postfuse.py` applies two provably-local rewrites to the
deflattened output, producing `work/luaq/recovered.luau` (2,778 lines):

1. **Short-circuit re-fusion** (12 sites): `X = A; if not A then X = B
   end` -> `X = A or B` and `X = A; if A then X = B end` ->
   `X = A and B`. Exact by Lua semantics: A evaluates once in both
   forms and a falsy A keeps its value in both forms. This restores the
   source-level idioms: `const__19 = r11 and " (after 3 attempts)"`,
   `tmp37 = tmp45 or "Luaq stream transport integrity"`,
   `tmp11 = tmp14 and tmp14[r7]` (nil-safe access), `tmp8 = tmp19 or ""`.
2. **Numeric-for reconstruction** (1 site): the canonical flattened
   for-protocol (var/limit/step init + `S > 0 and V <= L or not (S > 0)
   and V >= L` guard + trailing `V = V + S`) becomes
   `for tmp27 = F.s(num_x), F.s(num__1), F.s(num_x) do` -- the
   "after 3 attempts" retry loop. Only applied when the body writes
   neither V, L nor S outside the increment (the one semantic
   difference between the forms).

`luaq_validate_equiv.py` now checks all three artifacts (renamed /
deflattened / recovered) against the same driver: identical output,
exit 0.
