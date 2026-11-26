# v14.9 session status (this round)

## Result: 7/7 corpus deobfuscated + boot-validated + constant pools extracted; ALL 7 unattended PASS

The v14.9 corpus has 7 samples, all in ONE structural family (decoded-VM:
gsub/ASCII-85-ish bootstrap decoder -> buffer.fromstring -> loadstring of a
"Luraph   " payload -> VM table with `:X()` entry -> outer chain
`end)()(...);`). Every sample ran its full self-deobfuscation lifecycle
unattended, and every VM boot + deserialization completed BOUNDED -- one full
stage past the v14.8 verified boundary. Head-to-toe completion (this session)
added: 7/7 single-command unattended validation, per-sample lifecycle records,
the deserialized program's constant pool for all 7 samples, and byte-exact
storm determinism proof.

## Per-sample results (all unattended, bin/luau --codegen)

| sample | size | deob chunk (bytes) | entry | boot |
|---|---|---|---|---|
| e462eaaccbac09b0 | 212,717 | 73,772 | :C() | ok=true |
| 2358f7701ef122a8 | 1,746,886 | 92,415 | :l() | ok=true |
| bd874ba30272d915 | 2,037,637 | 100,455 | :F() | ok=true |
| 1cbbc01d3bdfffc3 | 2,073,892 | 102,946 | :s() | ok=true |
| 77dca39661a9917e | 2,179,399 | 99,836 | :l() | ok=true |
| ab0cc948f848bf0c | 2,244,873 | 100,755 | :Z() | ok=true |
| 1d15a018dc5c5b9f | 2,418,666 | 102,346 | :i() | ok=true |

- Deob artifacts (byte-exact loadstring#4 sources, name "Luraph"):
  work/v149/deob_out/<stem>_deob_chunk.lua
- ALL 7 chunks pass bin/luau-ast syntax check (SYNTAX-OK), and each file's
  length equals the declared loadstring length exactly.
- Extraction note: the LOADSTRING_SRC marker protocol is
  `\1@LOADSTRING_SRC@\1<n>@<len>@\1<src>` -- the source starts at offset +2
  after the final '@' (one \1 separator byte). An earlier off-by-one capture
  (leading \1 included, final byte dropped) was caught by the luau-ast check
  and re-extracted correctly; all committed chunks are the corrected ones.
- Lifecycle records: work/v149/sandbox_streams/e462eaaccbac09b0_deob_lifecycle.txt
- Boot evidence: work/v149/run_evidence/<stem>_vm_run.txt (+ _unattended.txt)
- loadstring protocol per sample: #1 = sample, #2 len=5 (env test), #3 len=28,
  #4 = the deobfuscated VM payload (ok=true, name "Luraph  ")

## Random-3 validation (seed 148, zero intervention)

`python3 scripts/v149_unattended_check.py <stem>` -- one command per sample,
PASS = deob chunk captured + vm finished ok=true:
- 1cbbc01d3bdfffc3: PASS (deob 102,946B + boot ok)
- ab0cc948f848bf0c: PASS (deob 100,755B + boot ok)
- e462eaaccbac09b0: PASS (deob 73,772B + boot ok)

Extended head-to-toe: the SAME single-command validation was then run on the
remaining four samples (2358f770, bd874ba3, 77dca396, 1d15a018) -- 7/7 PASS.
Evidence: work/v149/run_evidence/<stem>_unattended.txt; per-sample lifecycle
records: work/v149/sandbox_streams/<stem>_deob_lifecycle.txt.

## The runner fix that unlocked v14.9 (vs v14.8)

v148_make_runner.py's deferred-entry path ended with `return nil`, which
discarded the entry method's results. In v14.9 the entry method (`:C()` etc.)
RUNS the whole VM boot+deserialize phase (bounded!) and RETURNS the program's
next phase as a function; the sample's outer chain `end)()(...);` then calls
that function. Returning nil broke the chain with
`sample:3: attempt to call a nil value`. The fix (V149_RETURN_RESULTS=1,
default off to preserve v14.8 evidence semantics) forwards the entry call's
results through the deferred wrapper: the outer chain receives the program
entry and calls it -- the run advances one stage further than v14.8 ever did.

## The post-entry program phase: same junk-storm class as v14.8

After boot completes and the entry returns, the program phase runs
multi-10M-call constant-arg storms (e462eaac: R=51M/W=43.9M/v=43.6M in 450s;
bd874ba3: J=31M/X=31M; 2358f770: z/M 9M each). Four-signal discrimination
says this is the documented junk-padding livelock, not real program work:
- constant frames (args=nil,nil / number,number repeated identically)
- RSS flat (e462eaac: 23036 -> 23052 kB over a 95s window, 16 kB drift)
- zero environment reads during the phase (missing-globals: pairs*/rawset*
  only, all pre-storm)
- deterministic hot-method profiles across runs -- PROVEN byte-exact: two
  independent 560s runs both reached TOTAL #279000000 with IDENTICAL counts
  (R=51060396 W=43908448 v=43579208, equal to the last digit);
  work/v149/run_evidence/e462eaaccbac09b0_storm_determinism.txt
Matches work/v148/STATUS.md "The storm" and the skills/deobf §13
bounded-vs-infinite discrimination. Treating it as an environment defect
would be wrong; going past it requires static devirtualization of the v14.9
VM (separate engagement).

## Deserialized program content: constant pools (head-to-toe addition)

The boot deserializer reads the program's string constant pool through the
VM's top-level methods (e.g. iC/J_/q_/fC returning string). With the new
V149_DUMP_VMSTATE=1 knob, vm_traced logs every string return (capped, escaped)
and the runner walks the VM table after boot. Findings:

- work/v149/vm_constants/<stem>_constants.txt: 176-186 unique strings per
  sample, in deserialize order, with utf8 decoding + hex for encoded blobs.
- Content is REAL program vocabulary: Roblox APIs (WaitForChild, Instance,
  Clone, Destroy, Folder, UIPadding, StarterPlayer, PostAsync,
  DescendantAdded/Removing, HumanoidRigType, MouseBehavior, PartType...),
  Lua stdlib names (string, gsub, next, getmetatable, buffer, bxor...),
  debug-info keys (source, linedefined, isvararg), and Luraph's own
  hook-wrapper template literal:
  ` --[[%s]] return setfenv(function(...) return %s(...) end, setmetatable({ ["%s"] = ... }, { __index ...`.
- 164 constants are COMMON to all 7 samples (shared program core); each
  sample adds 7-15 unique constants -- its own API surface plus Luraph's
  ENCODED strings: bit-packed Hangul-range sequences (e.g.
  '데먼녤륩팜쑼웂') that the VM decodes at runtime, and random-looking
  generated identifiers (JsUeec, PGerbdyMh, CuqJJxAI, tnsqRj).
- Anti-tamper: 43 nested tables in the VM table are READONLY (assignment
  raises 'attempt to modify a readonly table'); the capture pcall-skips them.
- Runner fix during this work: esc_bytes had to be forward-declared -- the
  read-capture inside vm_traced referenced it before definition, which raised
  'attempt to call a nil value' mid-boot and aborted the deserialize.

## v14.9 vs v14.8 at a glance

- v14.8: 12 samples, 2 families; deob phase 713s (envlog sandbox); only the
  3 smallest decoded-VM samples completed deob (3/12); direct-VM family never
  returned from boot storms.
- v14.9: 7 samples, 1 family; decode <100s in plain bin/luau (no sandbox
  needed); 7/7 deob complete; 7/7 boot+deserialize bounded and completed;
  entry returns; post-entry junk storm documented.

## Tooling added this round

- scripts/v149_family_scan.py: raw head/tail family fingerprinting (no exec)
- scripts/v149_capture_deob.py: probe + last-chunk extraction (v148 logic)
- scripts/v149_process_sample.py: one-shot run+extract per sample
- scripts/v149_boot_check.py: boot-completion evidence capture
- scripts/v149_unattended_check.py: single-command PASS/FAIL validation
- scripts/v149_extract_constants.py: constant-pool extraction from vmstate runs
- scripts/storm_monitor.sh: RSS sampling during a run
- scripts/v148_make_runner.py: + __RETURN_RESULTS__ (V149_RETURN_RESULTS=1),
  + __DUMP_VMSTATE__ (V149_DUMP_VMSTATE=1: nested-table function capture with
  readonly-skip + top-level string-return capture + post-boot VM-table walk),
  esc_bytes forward declaration fix
