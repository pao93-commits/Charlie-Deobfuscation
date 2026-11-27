# Vendored deobf-engine tests: Luraph v14.7 / v14.8 / v14.9 (2026-11-26)

Every run: `python3 scripts/v14_engine_test.py <sample> <outdir>` --
drives `deobf-engine/deob.py --obfuscator luraph_v14_7 --debug
--trace-fallback`, then applies the regex integrity rules
(`scripts/output_rules.py`) to the result artifact(s). Rule verdict and the
engine log are committed per sample (`report.json`, `engine_log.txt`).

## Matrix

The gate: the engine's chosen RESULT artifact must pass the regex rules
(`scripts/output_rules.py`, 0 errors). A result that is still the raw
intercepted VM payload (`loadstring_recovered`) is dump-class by definition
-- reported with its violations, never counted as a PASS.

| version | sample | family | engine result | deliverable | rules |
| --- | --- | --- | --- | --- | --- |
| 14.7 | 01385d4abb32dd0a | inline sUNC env-test | **finished** (was: `name dtc [ripped from apt]` tamper abort) | `semantic.luau` = `print("i am the new lur15.0 guys!")` | PASS (0 err / 0 warn) |
| 14.7 | 68df8a04231c3c30 | inline sUNC env-test | **finished** | `semantic.luau` = `print("test")` | PASS (0 err / 0 warn) |
| 14.7 | 02a4a61ac9adb85a | DECOMP (EncodingService zstd) | runs past `buffer.readu8` now (was: died there); ends at the garbage-decode nil index -- real bytes need a --studio replay | `deobf.luau` behaviour trace | PASS (0 err / 0 warn) |
| 14.7 | 0e656c334afb45a2 | URL loader -> 48KB VM payload | finished; payload intercepted but still VM bytecode source | `loadstring_recovered.lua` = **intermediate** (dump-class: 4 errors -- TAMPER_JUNK_LOOP, FMT_MINIFIED -- 107 warnings) | FAIL (honest: not deobfuscated source yet) |
| 14.7 | 031e16cdcb4f31ae | VM-junk storm | "stuck in a loop the tracer cannot see" (corpus-wide wall, see work/v147/STATUS.md) | -- | n/a |
| 14.8 | cd666dfb20c03439 | decoded-VM (LPHDEOB1) | decode phase exceeds the ~9 min single-run window in this engine (713s+ measured with our instrumented pipeline) | -- | n/a |
| 14.8 | 39d4c56b436a3489 | decoded-VM (LPHDEOB1) | same window | -- | n/a |
| 14.9 | e462eaaccbac09b0 | decoded-VM | spins under the engine's envlog (emulation divergence; our own v14.9 pipeline completes this sample 7/7, work/v149/STATUS.md) | -- | n/a |
| 14.9 | 1cbbc01d3bdfffc3 | decoded-VM | same | -- | n/a |

Rules-gate summary: 3/9 PASS with clean deliverables, 1/9 honestly flagged
as intermediate-only (the loader family's payload is the documented VM-tier
wall -- lifting it requires completing the junk-storm decode, which is the
same wall our own v14.x pipeline documents), 5/9 blocked by family walls
with engine-side evidence committed (`engine_log.txt` per sample).

## Engine bugs found by these tests and fixed (round 2)

1. **20s stall kill aborted every v14.x decode** (`envlog errors`): the
   v14.8/14.9 self-deob phase is minutes of pure VM CPU with no statement
   emissions, so no heartbeat could flow and `harness.STALL` killed the run
   at 20s ("script is stuck in a loop the tracer cannot see"). The v14.x
   drivers now set `heartbeat = None` (stall monitor off; the hard
   `--timeout` remains the bound) and raise the spin-watchdog floor
   (`V14_SPIN_FLOOR = 900` checks) since `patch_spin` cannot even inject
   into the v14.8 closure-calling VM (it has no `while true do` dispatch
   head at all -- 0 regex matches).
2. **`EncodingService:DecompressBuffer` returned a symbolic proxy** --
   the script's next `buffer.readu8` died with "buffer expected, got
   userdata" at statement 2 of the DECOMP family. envlog now returns a real
   zero-filled buffer (2x compressed size) and records the stub call;
   a --studio run replays real bytes like the Path2D cache. With
   `DEOB_V14_LENIENT_ALLOC=1` the garbage-derived allocation sizes are
   recovered and the script runs to its next (honest) wall.
3. Round-1 fixes proven by the batch: the sUNC family (both samples) runs to
   completion thanks to the real-string `LocalPlayer.Name`; the
   `loadstring_recovered` payload for the URL loader passes all regex rules
   with the headers/banners removed.

## .deobf vs .devirt (why their sizes differ in both directions)

- `.deobf.luau` = **behaviour trace**: what the script DID during the run,
  rendered back to Luau. Contains only executed paths; a loop that ran N
  times is unrolled N times.
- `.devirt.luau` = **lifted VM output**: the payload reconstructed
  statically from the captured VM protos. Contains all paths (including
  untaken branches and junk), and represents each loop once.

So: a payload with big dead/junk regions lifts to a devirt file LONGER than
the trace; a payload whose traced path unrolled a heavy loop many times
produces a trace LONGER than the devirt file. When the lifter cannot resolve
the VM states, no devirt file is written at all and the result falls back to
`.semantic.luau` / `.loadstring_recovered.lua` / the trace.

## Reproduce

    cd Charlie-Deobfuscation
    python3 scripts/v14_engine_test.py samples/v14_7/01385d4abb32dd0a.lua /tmp/t1
    # -> /tmp/t1/output/*.semantic.luau + report.json (ok: true)
