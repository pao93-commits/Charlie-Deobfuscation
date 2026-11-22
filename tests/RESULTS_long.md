# Longer-script test results (clean5.lua, 293 lines, deterministic output)

Program shapes: recursion (fib), closures + upvalue counters, varargs,
nested loops, string patterns (gmatch/sub/upper/rep/reverse), table sort,
deep tables, zip-merge loops, grade buckets, repeat-until, branches.

Pipeline: raw devirtualization (emitter choreography intact) -> aggressive
compaction (flow-aware inline, const-prop, string-method, swap, fn-proxy,
forin-copy fold, declare-at-def, semantic localization).

| preset  | result | notes |
|---------|--------|-------|
| Minify  | PASS (276 lines) | near-source recovery |
| Weak    | PARTIAL | CFF fallback for 3 functions (forin + vararg shapes);
            materializer repair fragments symbols (_x2 renames) which defeats
            the tonumber-triple for-rebuild; rest of program recovers |
| Cff     | PARTIAL | same CFF-materializer limitation |
| Vmify   | PARTIAL | child proto with forin + first-flag falls back to a
            dispatcher whose pool collides with outer function names |
| Medium  | PARTIAL | same as Vmify |
| Strong  | GEN-FAIL | VM capture fails on this proto graph (nondeterministic) |

Analysis: the compaction system itself is verified by the 125-line sample
(6/6 presets STDOUT_MATCH, obfuscation-marker scan CLEAN) plus both small
sample sets. The longer-script failures originate in the CFF materializer /
VM structured-decompiler FALLBACK paths for control-flow shapes not present
in the earlier samples (forin inside functions with upvalue counters, nested
varargs functions, repeat-until with flag variables). Those are decompiler
capability gaps, tracked separately from the compaction work.
