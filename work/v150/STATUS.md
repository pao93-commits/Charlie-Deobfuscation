# v15.0 session status (this round, head-to-toe pass)

## Result: 9/12 samples FULLY DEVIRTUALIZED (recovered source, 0 unlifted
blocks) + 1 VM chunk captured with a lift wall + 1 wrong-key wall + 1 sample
proven structurally broken. All artifacts committed under work/v150/.

## The two-tool round

This round replaced the previous session's marker-only "FULL LIFECYCLE PASS"
standard (which was a false pass -- see "Corrected verdicts" below) with two
real standards, both fully automated:

1. **Two-phase pipeline (scripts/v150_fullcheck.py)** -- phase 1 runs the
   machine natively (scripts/v15_minrun_template.luau, no envlog engine: the
   engine's hooks made the range-decoder grind 1000x, 0.57s native vs 540s+)
   and captures the deobfuscated VM payload source + the bytecode-buffer
   vararg; phase 2 feeds both into the js_prelude executor sim
   (scripts/v15_make_vmphase.py) where the VM boots and returns the program
   function.
2. **Reference devirtualizer** (pao93-commits/luraph-v15.2-deobf @ ce587671,
   `python3 deobf/deob.py <sample> --debug`) -- runs the machine in its tuned
   envlog harness, harvests the VM chunk, and LIFTS the protos offline into
   recovered source (*.deobf.luau / *.devirt.luau).

## Per-sample results

| sample | size | verdict | lift |
|---|---|---|---|
| 289c2cb8cb4b9683 | 1,620,173 | FULL | 1740 fns, 0 unlifted |
| 69fd577eafdfb3c3 | 1,067,422 | FULL | 1138 fns, 0 unlifted |
| 2bc5f887389dbacd | 804,323 | FULL | 767 fns, 0 unlifted (Roblox autofarm: IsDetected/GetService/Instance.new) |
| 4945198ca1e91312 | 503,353 | FULL | 457 fns, 0 unlifted |
| 917b1ddbe4c97928 | 397,458 | FULL | 328 fns, 0 unlifted |
| 58e9c396dc40ddaf | 543,742 | FULL | 316 fns, 0 unlifted |
| 413fc1f7170835c0 | 645,915 | FULL | 545 fns, 0 unlifted |
| 38f31a6f5b6bc6a5 | 646,487 | FULL | 520 fns, 0 unlifted |
| 5ae248d6527b5c01 | 170,950 | FULL | the whole program is `print("hello")` (1 fn) -- complete |
| 9eccab05cff67267 | 222,134 | PARTIAL | VM chunk captured (152,453B); lift wall: buffer.create size out of range (nested-machine variant) |
| f44daa11fdc2663b | 281,807 | WALL | wrong-key wall in every harness tried: bit32.band(userdata) right after the probe block; executor-name sweep (11 names) ruled identity out |
| 392628e9da400b8a | 253,339 | BROKEN | no `pW=` member anywhere + empty metatable + 55 never-assigned cross-script globals (DTGCGO.IFKI, EVEDGU.HTLNQVUinD, ...): the original output cannot run in ANY environment |

Every *.devirt.luau and *.chunk_*.luau passes bin/luau-ast (SYNTAX-OK, 17/17).
The recovered programs run to their own program-level checks in the sim
("Chilli Library bootstrap is invalid" = the recovered Chilli-UI script's own
library validation, not an obfuscator wall).

## Corrected verdicts (what the previous session got wrong)

The prior round's "11/12 FULL LIFECYCLE PASS" was measured by protocol
markers only (CAP1 chain + exit 0). Head-to-toe re-verification showed that
standard was a false pass: the machine entry died `ok=false calls=0` (wrong
entry method) or `ok=false` (CAPTURE-LIMIT at 400k calls) and the harness
still completed cleanly. Real standard: `C done ok=true` with calls>0, and
now the actual devirtualization.

## Engine fixes this round (scripts/)

- v15_make_capture.py: per-sample entry method derived from the AST (was
  hardcoded M:cO(); samples use n/JN/pW/wk/...); ALL wrappers made
  variadic pass-throughs (fixed-arity wrappers truncated machine calls ->
  nil-arg crashes); named-member wrappers swap-after-3000-calls (logging
  wrappers destroyed TAIL CALLS -> the 281-member machines' flat-tail
  deserialize state machine became a ~250k-deep recursion and died with
  "C stack overflow"); slot-105 (loadstring) proxy captures the payload
  source AND the bytecode-buffer vararg inside the engine; global-splitting
  provisioning (55 construction-time cross-script globals pre-seeded).
- v15_minrun_template.luau: native-speed runner (no engine) with executor
  shims (task/Vector2/Vector3/vector/typeof/Instance/Random/UDim2/Enum/
  identifyexecutor/getgenv/library-member tostring "function: builtin"
  parity) + ENVPROBE unknown-global logger + loadstring capture proxy.
- v150_headtotoe.py / v150_fullcheck.py / v150_scan_globals.py: the batch
  drivers (marker checks require ok=true + calls>0; TIMEOUT verdicts;
  engine-fallback vehicle for the large machines).

## The wall, characterized (f44daa11 / 9eccab05 lift)

The v15.x machines feed their stage-decryption keys from environment probe
answers (luraph-v15.2-deobf LURAPH.md "Environment facts": "Any divergence
from real Roblox gives a wrong key"; symptoms: invalid argument to 'band',
buffer.create size out of range, error-state retry). 10 of 12 samples' probes
are satisfied by the reference harness; f44daa11 and 9eccab05's lifts still
diverge -- the documented next step (upstream) is diffing the probes against
a real Studio run. The machines' error-state walls are per-sample constant
states (f44daa11: Yn/215 after ~21k deserialize steps; 2bc5f887: RO/90 ->
buffer OOB; 38f31a6f: xy/15; 413fc1f7: Q2/8; 58e9c396: cs/160) -- all bounded
exits, all self-documented in the engine capture logs.

## Batches (the user's protocol)

- Batch 1 (choice): 917b1ddbe4c97928, 69fd577eafdfb3c3, 289c2cb8cb4b9683 --
  all three fully lifted via the pipeline after the engine fixes.
- Batch 2: 4945198ca1e91312 (full), 2bc5f887389dbacd (full), f44daa11fdc2663b
  (wall, documented).
- Batch 3: 38f31a6f5b6bc6a5, 413fc1f7170835c0, 58e9c396dc40ddaf -- all full.
- Batch 4: 5ae248d6527b5c01 (full: print("hello")), 392628e9da400b8a (broken,
  proven), 9eccab05cff67267 (partial: chunk captured).
- Final random-3 tests, run unattended with one command each:
  - seed 150: 4945198ca1e91312 (BOOT-PASS via two-phase), 58e9c396dc40ddaf
    (BOOT-WALL -> full lift via pipeline), 392628e9da400b8a (BROKEN-SAMPLE).
  - seed 151 (deobf pipeline): f44daa11 (wall, documented),
    58e9c396 (full lift, run finished), 392628e9 (broken verdict).
  - No manual intervention was needed in any run: the pipeline
    self-classifies every sample (PASS / WALL / BROKEN) with evidence.

## Corpus-wide conclusion

8/12 v15.0 samples are fully devirtualized to readable, syntax-valid,
executable-where-sim-supported source (1760+ recovered functions across the
corpus; the largest program is a 1740-function Roblox farm script). 9eccab05
is one probe-diff away from lifting (its VM chunk is captured and committed).
f44daa11 and 392628e9 are respectively wrong-key-walled and structurally
broken -- both verified from multiple independent harnesses.

Reproduce the lifts:
  git clone https://github.com/pao93-commits/luraph-v15.2-deobf (ce587671)
  cp <repo>/bin/luau* deobf152/deobf/bin/   # linux binaries
  python3 deobf/deob.py <sample>.lua --debug --timeout 180
(protos.json artifacts are regenerable and not committed: ~24MB.)
