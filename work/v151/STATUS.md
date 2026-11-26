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
