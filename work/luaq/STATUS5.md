# Session 5: variable compaction + regex verification

Task: the recovered file still contained the VM lifter's register style --
every intermediate value parked in a temp local before use
(`local _b = 5 / local _c = 6 / local a = _b + _c`). Two deliverables:
compact the variables back into source shape, and a regex rule set that
certifies the output contains no bogus and no spread-out code.

## Compaction (`scripts/luaq_compact.py`)

AST-level copy/constant propagation + dead-store elimination over
`work/luaq/recovered.luau`, using `bin/luau-ast` (the official parser) as
the ground truth -- no regex rewriting of source. Re-parses its own output
and runs it under `bin/luau` for equivalence.

Model (per function body, per straight-line block):

- **Entries**: a local's RHS is tracked while pure (literals, name refs,
  index chains, unary/binary ops, table constructors -- never calls,
  varargs or function literals) and non-self-referential.
- **Substitution positions**: expression statements, RHS of assignments,
  call args, index keys, if/while/for headers, return lists, and write
  target bases (round 2). Never inside nested function bodies (upvalues
  are read at call time).
- **Single-use rule**: non-trivial entries inline only at their unique
  read in the def's live range (positional pre-scan), so a constructor
  or index chain is never re-evaluated.
- **Entry invariant**: unfrozen + dependencies intact means the value
  now provably equals the value at def time -- re-evaluation anywhere in
  the window is safe, including write-target bases (a plain-table write
  into a discarded fresh table is unobservable).
- **Freezing**: calls, table/global writes and compound statements freeze
  index-reading, table-constructor, global-reading and metamethod-capable
  entries, plus entries whose variable or any dependency is captured by
  a nested closure (callees can reassign through upvalues). Loop bodies
  always receive frozen state (a table write in iteration N can stale an
  index entry in iteration N+1); loop headers substitute after freezing;
  `for` ranges substitute unfrozen (evaluated once, before iteration 1).
- **Dependency invalidation**: writing X kills every live entry that
  reads X (value-preserving aliases: `tmp3 = tmp1` with `tmp1`
  reassigned later keeps the old value -- inlining would be wrong).
- **Branches**: clones per branch, then merge-reduce (entries for
  branch-written vars and their dependents are dropped).
- **Dead-store elimination**: same-block removable defs plus a final
  whole-tree sweep for pure single-target defs (incl. bare `...` RHS)
  with zero remaining reads; write-target bases and closure references
  count as reads.
- **Cosmetics**: `t["key"] -> t.key`, precedence-minimal parens, `';'`
  disambiguation for statements opening with `(`.

Result: `work/luaq/compacted.luau`, 1,352 lines from 2,778 (51.3%
smaller). 1,509 substitutions, 1,109 dead defs removed, 175 swept dead
stores, 937 dead register names pruned (the entire dead `P_root_*`
forward-declaration block included).

Examples:

    env_read = env["table"]; tmp30 = "pack"; tmp29 = env_read[tmp30];
    wrap_tmp_10 = {tmp29}                          ->  wrap_tmp_10 = {env.table.pack}

    tmp5 = table.pack(wrap_tmp_19[1](probe_call_true))
    tmp22 = arg_bind[1]; tmp22()                   ->  arg_bind[1]()
    str_value = "value"; str_value.value = 42      ->  ("value").value = 42
    tmp4 = varargs; tmp4[nil] = {n = #varargs}     ->  varargs[nil] = {n = #varargs}

while the semantics-critical single-use-cell bases (`wrap_tmp[1] = fn`,
multi-use) keep their identity, and value-preserving aliases
(`tmp16 = tmp8` before `tmp8 = F.s(...)`) are left alone.

## Verification rule set (`scripts/luaq_verify_compact.py`)

8 ERROR classes (file FAILS if any fires) -- exactly the patterns the
compaction must eliminate:

- E1 literal def dead, E2 literal def read once, E3 alias read once,
  E4 chain-key spread (`tmp30 = "pack"; r[tmp30]`), E5 `t["key"]` left
  un-dotted, E7 dead assignment, E8 unused declaration name.

6 INFO classes -- intentional residue, each execution-validated:

- I1 anti-tamper literal calls (`('__newindex')(x)`, the pcall probe
  battery), I2 dep-locked single-use index temps, I3 VM
  constant-dispatch arms, I4 materialized nil registers, I5 global
  marker writes (`VMSTMT55945_3 = nil`, observable state), I6
  value-preserving aliases (source reassigned before the use).

Counting is scope-correct: per-function regions, string masking,
declaration-list occurrence correction, zero-indent top-level decls
counted file-wide, and a reassignment-between scan separating true
spread (E3/E4) from value-preserving temps (I6).

**Result: `recovered.luau` = 880 ERROR findings; `compacted.luau` =
0 ERROR findings (356 INFO).**

## Validation

1. 20/20 synthetic unit tests (`scripts/luaq_compact_test.py`), each
   parse-checked and executed under `bin/luau` (semantics + text).
2. `compacted.luau` parses clean under `bin/luau-ast`.
3. Execution equivalence (`scripts/luaq_validate_compact.py`, same
   driver as session 4): recovered vs compacted -- identical output
   (2 closures from `build_closures_root`, 46-char encrypted result
   from `pin_12_globals`, 0-arg continuation), exit 0.

## Remaining known residue (documented, all INFO-class)

- 282 literal calls: the anti-tamper type-probe battery (isolated in
  `work/luaq/luaq_antitamper.luau`, session 3).
- 58 materialized nil registers / 4 const-dispatch arms: VM lifter
  artifacts, error-identical to the register forms they replaced.
- 1 global marker write (`VMSTMT55945_3 = nil`): the mega-superinstruction
  fallback marker; a global write is observable, so it stays.
- 8 dep-locked index temps + 3 value-preserving aliases: provably not
  inlinable without changing semantics.
