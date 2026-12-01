# SESSION REPORT — devirt-only corpus extension (2026-11-28)

Directive: "from now on i want only devirtualizations, not deobfuscations" +
process https://github.com/Zain20m/Samples/tree/main/Luraph (all V15+) and
the 9 attached files, with manual output checks and strict regex rules.

## Corpus ingested

* 23 Zain20m V15+ samples (7 v15.0, 7 v15.1, 9 v15.2) -> samples/zain20m/
* 9 attachment files -> samples/attachments/ (8 deob chunks + 3 raw samples
  + 1 old reconstruction doc; message (4).txt is v14.8 raw)
* Inventory committed with sha16 names; SIBLING_MAP.md documents the mapping.

## Devirt outputs (real program code, STRICT-PASS, manual-read PASS)

| output | content |
|---|---|
| work/devirt15/attachments/loadstring2_devirt.lua | 11 program closures: VirtualInput/VirtualUser gate, TopSpeed/SteerDegreesPerSecond turn-speed math, RedLightBypass freeze loop (os.clock window + CFrame pin + zero velocity), low-generation part lowering (GetDescendants + task.wait every 400), dead-thread cleanup (getallthreads/isourthread/getscriptfromthread), Humanoid finder, LowOriginals material/Decal lowering (Enum.Material.SmoothPlastic), NoClip part disabler, race marker ESP (Splats/Kraken/Drilla + RaceBots scan), air-time gravity boost, speed-safe boost clamp |
| work/devirt15/attachments/messages_devirt.lua | [12409] child-watcher ESP helper (GetChildren + ChildAdded:Connect) |

Both: bin/luau-ast SYNTAX-OK, vtx_strict_rules STRICT-PASS (clean), manually
read end-to-end (real program logic, zero VM leftovers).

## Honest VM_PAYLOAD verdicts (style-2: interpreter + encrypted bytecode pools)

The remaining chunks (all v15.1/v15.2 corpus chunks, 6 captured Zain20m
chunks, 7 attachment chunks) have NO direct program closures: the program
lives inside encrypted VM data pools that only the running interpreter
decrypts.  Static extraction cannot cross that boundary (Track B lesson).
Emitted per chunk: _manifest.json (entry census + classification + string
pool), _strings.txt (natural-text program evidence), _devirt.lua (verdict
document).  Strict verdict NO_REAL_CODE is the CORRECT honest result for a
VM-shell artifact (S8vm_only_real_code), NOT a pipeline failure.

## Zain20m mapping + captures

* 13 of 23 Zain20m files are re-obfuscations of already-processed corpus
  samples (entry name + slot map + [where captured] byte-exact deob chunk
  AND VM data buffer sha identity).  Two are proven byte-identical
  end-to-end: v151_c8a474915a0b1450 == 2153b779fa7a87f2 (deob chunk
  90274fbe6cc43bb4, QBUF 5bfde3e72c64126b) and v152_0b474037e43cf434 ==
  bde0c0e312f47bbc (67225ed6d22a3547 / 5b2b52eeac139a43).
* 6 familyA captures byte-exact + VM data buffers hex byte-exact
  (183817B/1889695B, 239478B/1522189B, 97174B/194767B, 107785B/148346B,
  96417B/136000B, 237770B/1001210B) + 1 familyB banner-stripped (264213B).
* 7 boot-blocked samples + loadstring8 attachment: this obfuscation config
  requires the real task library during boot; under every quiet env variant
  it either errors (`attempt to index nil with 'cancel'`) or STORMS
  (task-shim run: 0 bytes in a bounded 100s).  FAST-DECODE RULE: abort,
  never wait.  Full evidence in samples/zain20m/SIBLING_MAP.md.

## Engine notes (new tooling)

* scripts/vtx15_devirt.py: setmetatable-chunk devirt engine.  Splitter uses
  block tracking with a Luau if-expression stack (the plain block counter
  drifted permanently on `x=if c then a else b` and `if <if-expr> then` —
  made entry [121] absorb 99.8% of a 2.2MB chunk; the paren-only splitter
  over-split on multiple-assignment commas).  Classifier: PROG /
  VM_HANDLER / NESTED_VM (opcode dispatch + instruction arrays) / DECOY
  (LCG state machines) / VM_DECOMP (Luraph decompressor fingerprints) with
  a natural-text string filter (lowercase-dominant + vowel ratio + no long
  symbol runs).
* scripts/zain20m_batch.py: capture/devirt batch driver (quiet runner with
  the new V15X_GAME_SHIM option in v151_make_quiet_runner.py).

## Manual checks performed

* 2 devirt outputs read line-by-line (verdicts above).
* All string pools re-read after the filter fix (messages pool = clean
  program vocabulary: Square/Humanoid/Circle/Health/Downed/toggle/
  toggleClass.new/sliderClass.new/buttonClass.new/labelClass.new/
  ViewmodelController/present+crate item names).
* 6 deob chunks: tail shape verified (`},{}):ENTRY(...);`), byte-exact vs
  declared length; QBUF hex lengths verified = declared*2.

## Nested-VM engine round (2026-11-30, continued)

* v152_1da2 pilot: capture pipeline COMPLETE (boot ok, 91 executed fetch
  quads, 17463 decode events, 127-opcode dispatch map, helper identity
  table).  All artifacts in work/zain20m/runs/.
* Execution extension: permissive global/instance shims let the program run
  deep into the UI interpreter (~43000 VM steps) before the VM state machine
  gets corrupted by shim values (k=shim) -- the hang is inside the
  deserialize stepper Q:iI (unpack(a,1,a.n)) reached with shim state.
* NEXT ROUND: replace permissive shims with PRECISE Roblox stubs (iterate:
  run -> first nil-field error -> add the exact stub), keep the step caps
  (FETCHCAP/OUTERCAP/STRCAP/TMOVECAP -- all committed), then lift the
  executed traces via the dispatch map to structured Luau.
* Same engine applies to v150_b88d (3 nested VMs) and the other zain20m
  chunks (Lura_v15_1 x2, 3a12 x2, 0b47 x1, a57b x3 = 12 nested VMs total).

## Next-cycle round 3 (2026-12-01): v152_1da2 executed-program lift + script7 capture

* v152_1da2 devirt REWRITTEN from the stub to the lifted executed program
  (work/zain20m/devirt/v152_1da214294f01db61_devirt.lua, 106 lines,
  bin/luau-ast SYNTAX-OK, devirt_gate PASS).  Architecture: s==94 loop
  (dispatch z=u[J], tree if z>=88 + else-arms 0..87) runs the 751-slot
  stream; dispatch = op 70 (J=t[o[J]]) with r28 as the selector register;
  dense 2M-step window = exact executed CFG (99 slots, 32 blocks, 16-target
  dispatch table).  Grounded ops: vararg-call, moves, bor/band/bxor/rshift/
  lshift (imm+reg), add/mod, le-branch, jump, Q-pool load, call2,
  move-pair, LOADI.  Core algorithm visible: hash-mix (bxor chains, +74,
  band 255, lshift 3), modulo index cycling ((r+1)%r34), byte extract
  (rshift 8 + bxor).  Remaining: the 5 encoded-op slots (5/80/257/262/560)
  decode with runtime keys -- next iteration solves T.
* NEW sample ingested: samples/zain20m/script7_v152_20261201.lua
  (attached "script (7).lua", Luraph v15.2, 1769049B, sha16 3a7c09d67fe13dfd).
  Quiet-runner capture: 2.7s (FAST-DECODE PASS), deob chunk 238338B
  byte-exact (familyA s#1, entry Fp).  vtx15 first-pass verdict
  NO_REAL_CODE (style-2: program inside encrypted VM pools) -- the
  instrumented nested-capture chain (1da2 engine) is the next cycle;
  its dispatch heads use different locals (while p do if e<=110) and need
  a per-chunk cap/dump/window adaptation pass.
* devirt_gate.py extended to _devirt.lua/_deobf.lua suffixes (the zain20m
  naming was silently skipped before).  Full work/zain20m/devirt/ scan:
  v152_1da2 PASS; 5 older stub verdict-files FAIL on comment headers --
  they are the cycle queue (b88d, 3a12, 0b47, a57b, Lura_v15_1: 12 nested
  VMs total per the 2026-11-30 note).
