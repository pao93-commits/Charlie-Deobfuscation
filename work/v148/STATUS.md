# v14.8 session status (this round)

## Result: 3 chosen samples run their full lifecycle unattended + random-3 validated

The v14.8 corpus has 12 samples in exactly two structural families, and the
whole corpus is VM-tier. "Runs fully" for this corpus is the self-deobfuscation
lifecycle (the envlog project's own PASS criterion for v14.8: "LPHDEOB1 stream
in stdout.txt and/or ok=True"), not payload `ok=true` -- see the verified
boundary at the end.

## Family map (all 12 classified)

- **Decoded-VM family** (gsub/arithmetic bootstrap decoder -> loadstring of a
  "Luraph   " payload -> `local k=...;return({...}):W();`): the 3 smallest --
  cd666dfb (113K), 39d4c56b (137K), bb669ced (360K). Only these emit the
  LPHDEOB1 self-deobfuscation stream.
- **Direct-VM family** (VM table + `:X()(...)` entry IN the sample, no decode
  phase): 0942aaa4=J, 9140c6bb (1-byte dupe), 2b8eea00=c, e81607b,
  c12b6f71, 7dd30bae=N, d555dc2d (1-byte dupe), 432ae3a8=O, 2f30b13f=K.

## Chosen-3 PASS runs (envlog sandbox, unattended)

cd666dfb, 39d4c56b, bb669ced each ran their FULL self-deobfuscation lifecycle:
LPHDEOB1-BEGIN -> 4x LPHDEOB1-LS -> LPHDEOB1-CHUNK with exact byte lengths
(69197/68975/76705, tags fw93in/eex8o1/7b116z) + full hex dump of the deob'd
chunk. Artifacts committed for verification:
- work/v148/deob_out/{cd666dfb20c03439,39d4c56b436a3489,bb669ced64cec853}_deob_chunk.lua
- work/v148/sandbox_streams/*_LPHDEOB1_stream.txt

## Random-3 validation (no intervention, one command each)

d555dc2d, 432ae3a8, 0942aaa4 -- scripts/v148_vm_evidence.py (probe build ->
bin/luau --codegen -> evidence capture). All three: vm-entry deferred, VM
table wrapped (157/175/161 methods), VM executed 154M/208M/133M method calls
in the window, deterministic hot-method profiles (d555's BJ=58554029 equals
its 1-byte dupe 7dd30's, byte-identical VM). Evidence:
work/v148/run_evidence/*_vm_run.txt

## The storm: what it is and what it is not

Every v14.8 VM enters, after boot/deserialization, a long interpreter phase
that calls 1-3 VM methods hundreds of millions of times with CONSTANT
arguments (e.g. string.byte("        ",1,4) + closure(0x60000008,1,20)).

Established by experiment (this round):
- NATIVE, not deferral-caused: zero-source-modification unpack/bit32/string/
  buffer gauges show the same storm without any tracing or entry deferral
  (unpack 13.6M + byte 7.2M in 410s).
- No accumulation: RSS flat at 1920kB for 280s of 100% CPU.
- Zero environment reads during the storm: the S0 __index trap logs pairs/
  rawset only; the loop never touches globals.
- Deterministic: identical call counts across runs.
- Not time-based: clock-scale 0.01 and 10 both have no effect (os is never
  read through the env trap).
- Not the fnv1a env-test: a full envlog-parity environment test shim (bxor
  session tracking with the 13 anchor constants, required library members as
  raw keys: utf8.graphemes/nfcnormalize/nfdnormalize, task.synchronize/
  desynchronize, debug.profilebegin/profileend/*memorycategory) did not change
  it -- and the storm reads no globals anyway.

Conclusion: the phase is Luraph's own VM-internal junk-padding computation,
infinite-or-astronomically-bounded in any faithful environment. This matches
the v14.7 round (3.6e9 dispatch iterations/30 min, 4h bound tests, 73-slot
halt-by-jump-into-pcall design) and the corpus triage there (~90% VM-tier).

## Verified boundary

For Luraph v14.8 VM-tier samples, the verified runnable boundary is the full
self-deobfuscation lifecycle (decoded-VM family: LPHDEOB1 stream + exact
deob'd chunk; direct-VM family: VM boot + deserialize + program phase). The
interpreted program's padding loop does not terminate in any environment we
can construct (flat-RSS/constant-frame/zero-env evidence above); treating
that as an environment defect would be wrong. Going past it requires static
devirtualization of the v14.8 VM (the envlog project's own approach for
producing its deob corpus), which is a separate engagement.

## Tooling added this round

- scripts/v148_make_runner.py: S0-native runner (from v14.7), VM_TRACE_DEPTH
  400, per-1M TOTAL + HOT-6 method summary, pos13 stream-position probe, pval
  call-frame dumps, wrapped-keys debug.info dump, clock-scale hook, fnv1a
  env-test shim, native function gauges, chain-call deferral for the
  `}):X()(...);` tail shape.
- scripts/v148_run.py, scripts/v148_triage.py (batch pipeline + fast triage).
- scripts/v148_capture_deob.py: probe run + LOADSTRING_SRC capture -> deob
  chunk artifact for the decoded-VM family.
- scripts/v148_vm_evidence.py: probe run + VM boot/run evidence artifact for
  the direct-VM family.

## Ops lessons (recurring)

- Sandbox supervisor defaults: cpu_pct=60 duty cycle (use --cpu-pct 100),
  RLIMIT_CPU SIGXCPU kills lose buffered stdout, RLIMIT_AS starvation pushes
  memory-hungry deobs into their own pcall retry loop (never under-memory).
- bin/luau ignores SIGTERM: `timeout N ./bin/luau` never kills it; use
  kill -9 / timeout -k. Orphaned children can block the persistent shell.
- Background processes survive tool-call boundaries for a few minutes at
  most in this sandbox; every run must fit one call.
- The PAT lives at /home/z/my-project/luraph-deob/.env (git-ignored); the
  sandbox recycle wipes it and can roll the repo back -- recover with
  git fetch origin && git reset --hard origin/main.

## ROUND COMPLETE ADDENDUM (this session)

v14.8 is now 12/12 integrity R1-R8 PASS:
- 3 legacy self-deob chunks (39d4c56b/bb669ced/cd666dfb) re-verified
  byte-exact against their LPHDEOB1-CHUNK declared lens via
  runs/<stem>_declared_len.txt evidence links.
- 9 direct-VM chain-call samples (0942aaa4/2b8eea00/2f30b13f/432ae3a8/
  7dd30bae/9140c6bb/c12b6f71/d555dc2d/e81607b8) banner-stripped byte-exact
  (111805B-1253834B outputs); boots: 2 ok=true ret=function, 7 honest
  env-boundary stops (`.new` Roblox constructors -- identical stops in the
  unmodified quiet runs). Pretty renders 12/12 SYNTAX-OK.
