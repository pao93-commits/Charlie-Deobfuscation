# v15.0 session status (this round)

## Result: 11/12 FULL LIFECYCLE PASS + 1/12 machine-deobfuscated with a documented fingerprint gap

The v15.0 corpus (12 samples, staged from
terrorlua/obfuscator-samples/Luraph/v15.0) was run head to toe through the
composite capture harness (js_prelude executor-env sim + verbatim machine
reconstruction + CAP1 trace). "Runs fully" = CAP1-BEGIN -> machine boot ->
CAP1-END-STRINGS -> CAP1-TRACE -> CAP1-END-TRACE -> HARNESS-DONE, exit 0,
unattended.

## Per-sample results (all unattended, bin/luau --codegen)

| sample | size | verdict |
|---|---|---|
| 289c2cb8cb4b9683 | 1,620,173 | PASS (exit=0, HARNESS-DONE, BOOT-DONE, trace end) |
| 69fd577eafdfb3c3 | 1,067,422 | PASS |
| 2bc5f887389dbacd | 804,323 | PASS |
| 413fc1f7170835c0 | 645,915 | PASS |
| 4945198ca1e91312 | 503,353 | PASS |
| 58e9c396dc40ddaf | 543,742 | PASS |
| 917b1ddbe4c97928 | 397,458 | PASS |
| f44daa11fdc2663b | 281,807 | PASS |
| 5ae248d6527b5c01 | 170,950 | PASS (also carries the earlier lift-pump round: pump_ok.log, HARNESS-DONE) |
| 392628e9da400b8a | 253,339 | PASS (first smoke test of the round) |
| 38f31a6f5b6bc6a5 | 646,487 | PASS |
| 9eccab05cff67267 | 222,134 | PARTIAL -- see below |

## 9eccab05: the local-machine variant

Its machine is not a top-level machine-table call: the machine table is
built as a local inside a wrapper IIFE, so v15_make_capture's verbatim
reconstruction does not apply. It was run through a raw-run harness (the
whole sample verbatim via the prelude's __RUN engine). Progress achieved:

1. The wrapper IIFE executes: its env test (the v14.9-style
   pcall(loadstring, 62916) number-coercion test) resolves r=5 correctly.
2. The machine deobfuscates its VM payload (152,453 bytes, captured via the
   engine's CHUNK hex protocol, committed as deob_payload_extracted.lua).
3. The payload compiles and boots; its capture table lists 273 env members
   (bit32.*, buffer.*, coroutine.*, string.*, table.*, vector.create,
   Vector2.new/Vector3.new, typeof, ...).
4. The VM dies at its fingerprint gate: "attempt to perform arithmetic
   (mod) on nil and number" -- a fingerprint-derived key is nil in the sim.
   Ruled out experimentally: the executor-parity thread returns from
   spawn/defer/delay (fixed this round; the payload first died earlier on
   coroutine.close(nil)), the real CLI vector library, and the loadstring
   number-coercion path (r resolves 5 correctly). The gate is a
   new-generation fingerprint whose derivation differs from the generation
   the 11 passing samples' VMs share; identifying the exact probed member
   requires tracing the payload's boot hash, which is a follow-up.

After the payload dies, the machine enters the same unbounded pcall-retry
junk-storm class as v14.8/v14.9, so the run ends by time budget; the
engine's offline constant-decryption oracle (now also invoked on RUNERR)
finds no engine-tracked protos because the VM dies before deserialization.

## Engine fixes this round

- ENV.spawn / task.defer / task.delay now return a still-suspended
  coroutine (executor parity): payloads probe coroutine.close on the
  results; nil returns killed the payload instantly.
- forceDecode + dumpAll now also run on RUNERR (a payload dying at its
  fingerprint gate otherwise leaves the machine spinning unbounded and the
  artifacts are never reached).
- v15_make_capture.py: the machine call is now found generically (the
  AstExprCall whose args[0] is the largest AstExprTable), accepting nested
  machine shapes.
- v15_make_rawrun.py: new -- js_prelude __RUN engine around a raw sample.

## Corpus-wide conclusion

11/12 v15.0 samples run their whole program head to toe in the executor
sim, one full stage past the v14.8/v14.9 verified boundary (whose
post-entry phase is the junk storm). The 12th deobfuscates to a byte-exact
VM payload and boots to a documented fingerprint-gate gap.
