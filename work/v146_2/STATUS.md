# v14.6.2 Round Status

Corpus: 2 samples (`terrorlua/obfuscator-samples` `Luraph/v14.6.2`), fetched
byte-exact via authenticated API (sha-verified). Both processed, both pass
regex integrity R1-R8, both have pretty renders that pass `bin/luau-ast`.

NEW SUPPORT: v14.6.2 added to the supported-version set
(previous: v14.7, v14.8, v14.9, v15.0, v15.1, v15.2).

## Family map

v14.6.2 = the v14.x table-literal VM family: `return({...}):entry()(...);`
with numeric-literal obfuscated handlers (0B1001 / 0X2A / 0x1D__ binary/hex
literals with underscores). No loadstring references, no embedded data blobs
— the VM's program is embedded as numeric constants inside the handler code
(different from v15.x's string-blob + deserialize design).

| # | stem | size | entry | deob artifact | run evidence |
|---|------|------|-------|---------------|--------------|
| 1 | 6b8f051bc76c3b06 | 161338 | `:j` | banner-stripped 161259B | VM boots (VMT-OK entry=:j), deserialize completes, program phase starts; natural CLI stop = `task.cancel` (program-level; see below) |
| 2 | e45f80fbe0bad64c | 95484 | `:_m` | banner-stripped 95405B | FULL RUN ok=true (the whole protected program executed to completion in the quiet CLI env); its program's own nested payload loadstring'd at runtime = captured 2482B (`evidence/e45f80fbe0bad64c_runtime_payload.lua`, SYNTAX-OK) |

## Boot verification (deferred-entry harness, shapes C/D added)

The harness now defers FOUR tail shapes: the v15.x setmetatable forms (A/B)
and the v14.x table-literal forms (C = `:X(...);`, D = `:X()(...);`). The
C/D deferral appends `,{__entry="X"}` as a SECOND return value (a `return`
must stay the last statement, and `(...)` parens wrap one expression, so
both earlier attempts were syntax errors — fixed by returning
`return(T),{__entry="X"};`).

## 6b8f051b: task.cancel natural stop + the shim experiment

The program phase of 6b8f051b calls `task.cancel` (task = nil in the Luau
CLI -> "attempt to index nil with 'cancel'"). Per LESSONS 24, a task shim is
FORBIDDEN; the FAST-DECODE experiment confirmed it again for v14.6.2:

* opt-in minimal shim `task = { cancel = function() end }` -> the run goes
  UNBOUNDED (110s timeout, ZERO stdout) = the program's own main loop
  spinning forever (the v14.7 "infinite game-loop script" class, where
  non-termination is correct behavior).

Verdict: the natural CLI stop at task.cancel is the honest bounded stop.
The VM boot + deserialize complete (deferred-entry VMT-OK, program starts);
with the shim the program runs its main loop unbounded by design.

## Integrity (regex rules R1-R8)

`integrity_report.md`: 2/2 PASS. The checker's family-detection bug found
by this round was fixed: a small runtime loadstring capture (2482B nested
script) no longer misclassifies a banner-strip artifact as Family A —
Family A now requires a captured loadstring whose declared length EQUALS
the deob chunk size. Regression-checked: v15.2 still 6/6 PASS.

## Tooling changes (shared)

* `scripts/v151_boot_check.py`: C/D tail shapes + entry via second return
  value; FAST-DECODE untouched.
* `scripts/v151_integrity_check.py`: family-adaptive tails (metatable part
  optional), R7 family detection by declared-length match.
* `scripts/v151_make_quiet_runner.py`: opt-in `V15X_TASK_SHIM=1` knob for
  bounded shim experiments (default off per LESSONS 24).
* `scripts/fetch_v15x_samples.py`: reused for v14.6.2 (V15XDIR/V15XOUT).
