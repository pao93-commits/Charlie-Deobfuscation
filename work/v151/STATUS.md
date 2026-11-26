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
