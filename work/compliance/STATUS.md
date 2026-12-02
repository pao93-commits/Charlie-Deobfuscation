# Anti-tamper defeat (v15.x battery) — session status

## Result: the user-supplied anti-tamper reconstruction passes END-TO-END

`node scripts/rat_final.js` runs the attached reconstruction
(`anti_tamper_reconstruction.txt`, the `rAT` battery) VERBATIM inside the
compliance sandbox: `rAT(buffer.create(64), 64)` RETURNS the decrypted
payload (`RAT-PASS type=buffer len=64`). Every check class passes:

- five frozen libraries as locked tables (spoofed `getmetatable`/`setmetatable`)
- ~90 GLOBAL_FUNCTION_CHECKS entries as C closures (marked-wrapper registry +
  `iscclosure`/`islclosure`/`debug.info`/`setfenv` spoofs, native-name sweep)
- zero-argument `expectError` battery (xpcall-context rule: the wrapper's
  debug.info level-2 caller is the C xpcall frame exactly then)
- `hashCheck` member-name sets (utf8 nfcnormalize/graphemes/nfdnormalize,
  math isinf/isnan/isfinite, task synchronize/desynchronize, debug synthetic
  preimages)
- the API fingerprint battery (native vector methods patched into the CLI
  build, PCG32-exact Random, CFrame/UDim/Enum/Path2D models)
- the 198-deep stack probe (LUAI_MAXCCALLS 200 -> 1000 in the rebuilt luau)
- the environment scan: 2897 string keys hashed, 0 hits on the 32-entry
  blacklist (hidden harness state renamed __PID->Qa, __ENT->Qb, ...)

## Key findings

1. **The battery's environment scan blacklists the harness's own state
   names.** Eight of the 32 blacklisted FNV-1a hashes crack to
   `__PID __ENT __PA __PF __PK __PLAST __SKIPP __SPIN` — instrumentation
   globals. All hidden state now lives under safe names; the walk test
   (in compliance.luau) proves zero blacklist hits.
2. **The reconstruction's `fnv1a` is internally inconsistent**: it computes
   the hash in float64 (multiply drifts above 2^53) while its embedded
   constants are exact FNV-1a — several constants are EVEN, which no drifted
   chain can ever produce, so `hashCheck` is unpassable as written in ANY
   Luau. The test's "corrected" variant restores the author's evident intent
   (exact 16-bit-limb multiply). Real batteries are self-consistent
   (constants calibrated to the same arithmetic they run under) and pass
   with real member names.
3. **Luau debug.info levels skip C frames non-uniformly**: through `xpcall`
   the wrapper's level-2 caller IS the C frame ("[C]"), through direct and
   pcall'd calls it is a Lua frame. This is the discriminator for the
   zero-arg battery (error only in the xpcall context; VM boot probes and
   the battery's own `getfenv()` scan keep working).
4. **`coroutine.yield` inside xpcall escapes as fatal** ("thread yielded
   unexpectedly") — `expectError(coroutine.yield)` needs the guard to error
   before the C boundary.

## Artifacts
- `compliance.luau` — the compliance surface (spoofs, guards, Enum/Random/
  Path2D/vector support, walk self-test); layered onto envlog by runner.js
  as `__COMPLIANCE(ENV, T)` when `CFG.compliance ~= false` (default on)
- `unicode_norm.luau` — generated Unicode 14 canonical normalization tables
  (13k decompositions, 12k composition pairs incl. Hangul) for the pure-Luau
  utf8.nfcnormalize/nfdnormalize
- `envlog.luau.patched` / `runner.js.patched` / `instrument.js.patched` —
  the integration diffs (safe state names, compliance call, drainDeferred
  tripwire skip)
- `scripts/rat_final.js` — the verbatim + corrected battery runner
- `scripts/gen_unicode_norm.py`, `scripts/fnv_drift_solve.c`,
  `scripts/fnv_byte.c`, `scripts/crack_fnv_names.py` — the tooling

## Next
Run the real v15.2/v15.1/v15.0 payloads through the pipeline with
compliance on and verify the storm is gone (protos dump instead of
SPIN_STALL), then devirt.

## Session 2 (deobf-engine port, in progress)

Porting the compliance surface onto the deobf-engine harness
(scripts/rat_deobf.py runs the corrected reconstruction through
harness.build_harness + bin/luau). Check progress after each fix:

1. checkLibraryTable:70 (type ~= "table") FIXED — the five battery
   libraries are wrapped as plain locked tables inside antiTamperCopy
   (E keeps working; the wrap's member functions still return traced
   proxies). The substitution must land in E itself: the payload's own
   chunk reads its globals from ENV, not from the worker-thread globals.
2. `vec.vmt_ok` (a latent bug: memoizing on a FUNCTION) FIXED — memoize
   on the CFUNCS registry.
3. missing namespace members FIXED — fromRotationBetweenVectors added to
   the CFrame NS_MEMBERS list; the rebuilt luau CLI (native vector
   methods) installed as deobf-engine/bin/luau.
4. CFrame model gaps FIXED — Orthonormalize (Gram-Schmidt, column-vector
   internal format), FuzzyEq, AngleBetween, ToEulerAngles(order) added to
   datatypes.luau; Vector2 FuzzyEq added to V2METHODS.
5. CURRENT WALL: "Attempting to use Path2D with invalid parent" — the
   battery's measurePath.Parent = measureFrame is not seen as a proxy
   parent by the Path2D method guard (envlog.luau ~line 1664,
   `not isP(sinfo.props.Parent)`). Next: check whether the locked-wrap
   substitution changed which object the battery assigns through, and
   make the Path2D guard accept the wrapped-chain parents.

After the wall: the battery reaches its exact-value stage (Random/
normalization/Path2D pushes feed the RC4 key); once the key derivation
matches the real client the captured cipher decrypts and the REAL
program (not the probe sequence) becomes recoverable for every v15.2
family-B sample.
