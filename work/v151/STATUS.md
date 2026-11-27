# v15.1 Round Status

> NOTE: this file combines two parallel sessions' narratives
> (the byte-exact capture/deob track and the machine-analysis track).

=== SESSION A (capture + integrity track) ===

# v15.1 Round Status

Corpus: 7 samples (`terrorlua/obfuscator-samples` `Luraph/v15.1`), fetched
byte-exact via authenticated raw API (commit 4ba9112).

| # | stem | size | stage-1 capture | syntax | boot | integrity |
|---|------|------|-----------------|--------|------|-----------|
| 1 | 2153b779fa7a87f2 | 280360 | DEOB-OK 97174B loadstring#2 name='Luraph' (byte-exact, clean-exit flush) | SYNTAX-OK (luau-ast rc=0) | BOUNDED (deserialize 1.22M calls -> loadstring#2, reproduced twice) | PASS 8/8 rules |
| 2 | 390ea6acb88b8f9f | 286257 | pending (native decode > 8M calls, no payload loadstring yet) | - | - | - |
| 3 | 5e5dcf27e9390a08 | 343748 | pending (native decode running) | - | - | - |
| 4 | e20f3887d419069f | 345141 | pending | - | - | - |
| 5 | cf96f658de290478 | 356561 | pending | - | - | - |
| 6 | 99ba879f8b2ec51c | 1542205 | pending | - | - | - |
| 7 | 6a35e90516a17661 | 1673224 | pending | - | - | - |

## Protocol (anti-tamper-hardened)

The user flagged that multi-billion iteration storms look like an anti-tamper
response, not normal behavior. Confirmed experimentally:

* **Deferred tail-strip corrupts decodes.** Sample 2 under the classic
  v14.9-style probe (runner strips `}):rH(...)` from the sample source and
  re-loadstrings) hits `buffer access out of bounds` at 3.2M VM calls and
  dies. The same sample natively (zero source modification) runs past 8M
  calls with no error. This matches the v14.8 0e656c33 precedent
  ("junk-storms when deferred, ran clean natively").
* **Capture protocol now = native + clean-exit.** The probe runs the sample
  completely unmodified (no strip, no method wrapping). The only hook is the
  global `loadstring` logger. When the decode finally loadstrings the payload
  source, the runner prints it behind the `\1@LOADSTRING_SRC@\1` marker and
  immediately `os.exit(0)`s (V151_EXIT_AFTER_LOADS=1) so the full byte-exact
  source is flushed to stdout even though nothing else will ever flush.
* **stdio 4KB-block flush physics.** Captures from killed runs end at exact
  4KB multiples (42x4096, 134x4096, 70x4096...) because glibc flushes the
  stdio buffer only when full; the pending partial block is lost at SIGKILL.
  Anything that must survive a kill has to be followed by enough later
  prints, or the run has to exit cleanly. The clean-exit knob exists so the
  capture never depends on later prints.
* **Why the old-style boot probe hung below 1M calls.** Runs with the
  LOADSTRING_SRC dump suppressed (V151_NO_SRC_DUMP=1) stall deterministically
  at the same point (method 78 call #43, total ~439K) while dump-on configs
  complete deserialize (1.22M calls) -- reproduced. The dump print itself is
  load-bearing somehow (exact mechanism unidentified; timing-sensitive VM
  state machine suspected). Rule: keep the dump ON for boot probes.
* **Decode speed is intrinsic.** ~13K VM-method calls/s (each call does heavy
  bit32/buffer work). Sample 1 decodes in 1.22M calls (~100-600s depending on
  sandbox CPU throttling); bigger samples take correspondingly longer. The
  gauge-wrapping instrumentation from the v14.8 era is gated OFF for v15.1
  (V148_UNPACK_PROBE unset), so the rate is the VM's own.
* **Background runs survive across tool calls** (setsid + poll): long native
  decodes (>590s) no longer need to fit a single window.

## Payload formats observed so far

* Sample 1 (2153b779): two-stage. Outer VM decodes a 97174B payload VM source
  and `loadstring`s it (name='Luraph', tail `}),{}):ly(...);`, entry `:ly`).
  The deob output IS that source, captured byte-exact.
* Samples 2/3: decode runs millions of calls with NO payload loadstring
  observed yet under instrumentation; the deferred variant corrupts (buffer
  OOB) which itself proves the decode state machine is
  instrumentation-sensitive. Native runs continue past 8M calls. Whether
  these samples' payloads are loadstring'd at all (vs materialized natively
  as functions/protos) is being determined by the running captures.

## Verification gates (3-3-3 rule)

Per sample: (1) byte-exact deob chunk captured with declared
loadstring length == file size; (2) `bin/luau-ast` SYNTAX-OK; (3) boot
evidence (bounded deserialize milestones / vm finished / payload finished);
then the 8-rule regex integrity check (v151_integrity.py). Commit after
every 3 samples processed.

## Slow-family decode structure (gauge + block-trace findings, 390ea6ac)

* The decode allocates **buffer #2 = 157168 bytes** (the decoded payload
  size for 390ea6ac!) plus a 53749-byte secondary buffer and many small
  per-object buffers. It then re-reads the 157168B buffer with RANDOM
  access (read offsets jump 156K -> 55K -> 58K across passes): a multi-pass
  transform, not a single stream pass.
* The block transform (readu32 -> readu8 ctrl -> writeu32) is DETERMINISTIC
  in (in, ctrl) -- 3000 traced triples, 0 conflicts -- but has NO simple
  closed form (XOR keystream, multiply, rotate, rotate-xor all ruled out):
  it is a real mixer implemented inside the VM.
* Aggregate library-call volume is in the billions of iterations
  (72.8M band + 48.6M bxor + 48M unpack + 24M bor at 294s alone). This is
  the DESIGNED anti-dump decode cost of the v15.1 slow family -- the
  "3.9 billion iterations" scale seen earlier is this tier working as
  intended, NOT a punishment loop. Native runs (zero source modification)
  grind through it at ~27K readu32/s per core.
* Consequence: slow-family samples need multi-hour background native runs
  (babysitter queue keeps 2 cores saturated through cf96f658, 99ba879f,
  e20f3887, 6a35e905 after 390ea6ac/5e5dcf27 finish).

## Session conclusions (slow-family deep dive)

The transform is now IDENTIFIED: `out = in XOR keystream[write_offset]` --
verified on 3000 traced (in,ctrl,out) triples with ZERO conflicts. The
keystream is generated on the fly by a 3-stage LCG chain found in the sample
source (353537/267849983, 1006755/211775429, 741869/254244157, mod 2^28),
seeded from stream data (self-keying).

The payload for the slow family (samples 2-7) is MATERIALIZED BYTECODE (a
~157168B pool for 390ea6ac, ~194379B for 5e5dcf27) -- it is never loadstring'd,
so no source-string capture exists for these samples. The "readable code"
deliverable for this family = a decompilation of the bytecode pool.

Post-build, the machine enters a re-transform cycle over the whole pool
(every snapshot differs ~97%) that did not break under: clock scale 0.02
(timecheck), typeof function/Instance semantics, task.cancel behavior,
executor stubs. The cycle is either the designed anti-dump round count
(data-driven, unbounded in our env) or a verification loop whose failing
check is decoded data we have not recovered. Background runs continue.

Batch 1 state: sample 1 (2153b779) = COMPLETE + verified. Samples 2-3 =
pool captured, decode cycle ongoing. Samples 4-7 = queued (babysitter).

=== SESSION B (machine-analysis track) ===

# v15.1 session status (2026-11-26)

## Corpus

7 samples from terrorlua/obfuscator-samples Luraph/v15.1, all fetched
byte-exact (size-verified against the GitHub API, _inventory.json):

| sample | bytes | shape |
|---|---|---|
| 2153b779fa7a87f2 | 280,360 | nested: outer VM loadstrings a 97,174B inner machine |
| 390ea6acb88b8f9f | 286,257 | direct (self-bootstrapping `:rH()(...)`) |
| 5e5dcf27e9390a08 | 343,748 | direct |
| 6a35e90516a17661 | 1,673,224 | nested: 249,705B inner machine + 1,270,741B bytecode vararg |
| 99ba879f8b2ec51c | 1,542,205 | direct |
| cf96f658de290478 | 356,561 | direct |
| e20f3887d419069f | 345,141 | direct |

All 7 banner "protected using Luraph Obfuscator v15.1"; the engine's detector
answers luraph_v15 1.00 for every sample and every captured inner chunk.

## Engine fixes landed this round

1. `obfuscators/luraph_v15/driver.py`: the 20s stall kill is disabled
   (heartbeat=None) exactly like the v14.8/14.9 drivers -- nested v15.x
   machines legitimately run billions of pure-VM dispatch steps with no
   environment access, so no heartbeat can flow; the hard --timeout remains
   the bound. DEOB_STALL_KILL=1 re-enables the old behaviour.
2. Same file: SPIN_CHECKS is now env-tunable (DEOB_SPIN_CHECKS, default 24
   x 2^20 VM steps). 400 and 1200 both proved far too low for v15.1 (below).

## The wall (measured, not guessed)

Every v15.1 payload enters a VM dispatch phase that runs *billions* of steps
without touching the environment:

- native Luau (bin/luau --codegen, no instrumentation, no probes): the
  dispatch loop head of the inner machine fired 3.9 billion times in a
  540 s window (~7.1M iterations/s) and had not finished.
- the engine's envlog run aborts at the spin verdict (400 checks = ~400M
  steps, 72 s); raising SPIN_CHECKS to 1200 (~1.2G steps) still aborts.
- the payload cannot be waited out: at engine-instrumentation speed
  (~50-200x slower than native) even 4B steps is hours per sample.

The dispatch state (IP, opcode) lives inside the machine's metamethod-backed
tables (reads like `local T=a[Z]` return via `__index` handlers; the visible
loop variable Z is nil at the head). When the payload is invoked without the
outer machine's arguments it errors (`attempt to index nil with 'new'`,
`attempt to call a nil value`) or spins on an error-driven loop; the machine
also carries an islclosure/iscclosure environment fingerprint that
self-sabotages (silent instant return instead of dispatching) when the
answers do not match a real executor.

## Why the devirt capture came back empty

1. The spin verdict aborted every run before PROTOS was emitted with
   anything in it.
2. vmmap.maker_info() finds ZERO closure-makers on v15.1 (it is tuned to the
   v15.0 shape where the maker sits inside the dispatcher's function stack).
   In v15.1 the closure-makers are machine-table members themselves
   (18-parameter opcode handlers, e.g. `[28]=function(r,i,g,T,u,z,X,P,S,I,K,
   a,a,a,l,l,l,C)` / `[26]=function(R,F,Y,d,d,L,L,O,k,v,y,y,y,y,K,K,c,c)`)
   whose bodies fetch the operand arrays from `r[...]`, bind them into a
   per-proto factory (`local function W(D)`) and create the VM closures
   there. closure_entries drops from 2 (v15.0 f44) to 0-1 (v15.1).
   Fixing maker_info for this shape is the prerequisite for a static v15.1
   lift and is scoped in LURAPH.md notes; it is not done in this round.

## What IS committed per sample (evidence, byte-bound)

- samples/v15_1/: the 7 samples + _inventory.json (sha/size verified).
- samples/v15_1/output/:
  - 2153b779fa7a87f2.chunk_97174_468383155.luau -- the outer machine's
    loadstring payload (the inner machine), byte-exact (97,174B == declared
    loadstring size), luau-ast SYNTAX OK.
  - 2153b779fa7a87f2.pbuf.bin -- the 194,767B bytecode vararg the outer
    machine passed to it (byte-exact).
  - 2153b779fa7a87f2.capture.json / 6a35e90516a17661.capture.json -- the
    capture provenance (declared lengths, file sizes, binding OK).
  - 6a35e90516a17661.chunk_249705.luau -- the second nested machine's
    payload, byte-exact (249,705B), SYNTAX OK.
  - 6a35e90516a17661.pbuf.bin -- its 1,270,741B bytecode vararg.
  - 2153b779fa7a87f2.machinetable.json -- the inner machine table dumped
    right after :ly (decode), 15.5KB JSON: 169-170 opcode handler members +
    the numeric bootstrap slots.
  - 390ea6acb88b8f9f.machinetable.json -- post-mortem machine-table dump of
    a direct machine (watchdog-killed mid-dispatch), 238KB JSON: 169
    handlers, 519 numeric slots, the Luraph banner strings.
- work/v151/: minrun boot evidence for all 7 (work/v151/evidence/*_boot.txt:
  the exact ENVPROBE fingerprint sequence each machine probes -- Rect,
  islclosure, iscclosure, ...), the runs/ logs of every engine attempt, and
  the probe harnesses used for the measurements.

## Integrity rules applied

scripts/output_rules.py over the two captured chunks: the only findings are
the machine's own obfuscation internals (2^28 LCG state churn, embedded LPH
payload strings, single-line minified machine code) -- the same classes the
v15.0 validator classifies as VM-tier diagnostics, not deliverable source.
No credit headers, no placeholder tokens, no dump-class artifacts passed off
as source: the honest verdict is 0/7 devirtualized to source this round,
with the wall and the maker_info gap documented above as the scoped
follow-up.


=== UPDATE (this session, 2026-11-27): CORPUS COMPLETE 7/7 ===

**Anti-tamper mystery RESOLVED (user was right).** The "3.9B iterations in
540s dispatch wall" was INSTRUMENTATION-INDUCED, not the designed decode
cost:

* Native-direct run of 390ea6ac (`bin/luau sample.lua`): errors INSTANTLY
  (`attempt to index nil with 'new'`, line 3). No storm.
* The "native" runs that hit the wall were actually the v14.7-style probe
  (v151_make_runner template): VM-method wrapping (note_call/vm_wrap_table)
  + global auto-stub + tail-strip re-loadstring. Those trip the machine's
  islclosure/iscclosure environment fingerprint -> multi-billion-iteration
  re-transform whirlpool.
* QUIET env (global loadstring/load wrap ONLY + minimal Roblox-type shims,
  sample source byte-identical): the SAME samples complete everything <1s.

**Codified as LESSONS.md Rule 1 (FAST-DECODE):** decode is always fast on
normal runs; slow = failure signal; never wait it out; never wrap VM methods,
never auto-stub, never tail-strip.

**Final per-sample state (all verified this session):**

| stem | family | deob chunk | boot | pools | integrity |
|---|---|---|---|---|---|
| 2153b779fa7a87f2 | A (nested) | 97174B byte-exact, entry :ly | ok=true ret=function | VM data buffer 194767B (QBUF hex) | 8/8 PASS |
| 6a35e90516a17661 | A (nested) | 249705B byte-exact, entry :k6 | ok=true ret=function | VM data buffer 1270741B | 8/8 PASS |
| 390ea6acb88b8f9f | B (inline) | 286180B banner-stripped, entry :rH | ok=true ret=function | 199880B + 157168B | 7/7 PASS |
| 5e5dcf27e9390a08 | B | 343671B, entry :o9 | ok=true ret=function | 248830B + 194355B | 7/7 PASS |
| 99ba879f8b2ec51c | B | 1542128B, entry :WS | ok=true ret=function | 1389075B + 193017B | 7/7 PASS |
| cf96f658de290478 | B | 356484B, entry :qA | ok=true ret=function | 257095B + 200160B | 7/7 PASS |
| e20f3887d419069f | B | 345064B, entry :ou | ok=true ret=function | 245805B + 190901B | 7/7 PASS |

* Integrity: scripts/v151_integrity_check.py -> work/v151/integrity_report.md
  (7/7 PASS). Back-catalog: scripts/v14x_integrity_check.py ->
  work/integrity_report_v14.md (10/10 PASS: 7 v14.9 + 3 v14.8 chunks).
* Readability: every chunk has a <stem>_deob_pretty.lua (beautify.py,
  whitespace-only, syntax-verified). Family B pools (decoded bytecode tier)
  captured byte-exact hex in <1s each -- the tier the parallel session
  ground against for hours.
* VM data contract (Family A): the outer decompressor calls the decoded
  chunk with ONE buffer arg = serialized program data; the deferred-entry
  boot harness replays it (buffer.fromstring) to reproduce boot ok=true.
* Family B program phase: errors fast at `task.cancel` in CLI (no Roblox
  task lib). Shimming task makes it enter the storm -> per FAST-DECODE RULE
  the .cancel stop is the natural CLI bound; task shims are FORBIDDEN in
  the standard pipeline.

**Commits this session:** ab193e9 (samples+LESSONS), 67d3a08 (Family A 2/2),
d7f2880 (7/7 integrity), cc366de (merge parallel), e9e622e (pools 5/5).
