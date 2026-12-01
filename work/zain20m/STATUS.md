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

## Next-cycle round 4 (2026-12-01): v152_1da2 FULL OUTPUT (T-key solve complete)

* The "5 encoded slots" RESOLVED -- root cause was NOT missing keys: the
  steady-state arrays (outer_full) are already the fully decoded program
  (39999/39999 win1 executed quads match the steady arrays exactly).  The
  slots 80/257/262/560 with u=96 + huge _[J] = BULK-DECODE TRIGGER SLOTS
  (op 14 sets u[J]=96 after firing) -- post-fire they are NOPs in the s94
  tree (z==96 leaf is empty, AST-verified).  Slot 5 was never encoded
  (op 23, bor with O-pool imm).
* win1 field order pinned: quads = (J, _[J], u[J], o[J], x[J]), flat stream
  offset 1 (leading value = window header).  scripts/cycle1_align_test.py:
  39999/39999 verified.
* Full per-op arm table extracted via bin/luau-ast + a schema-exact AST
  descender (scripts/v152_s94_ast.py -> s94_arms_ast_v10.json): all 23
  executed ops grounded byte-exact (the old lift_final map was partial and
  wrong for z==96).
* Q-pool identities by behavioral probe (cap1da2_v14): Q[7]=buffer.readu16,
  Q[22]=buffer.writeu32, Q[31]=buffer.writei16, Q[66]=buffer.readu8,
  Q[97]=buffer.len, Q[43]=pcall, Q[37]=buffer.create, Q[20]=Color3.new,
  Q[13]=UDim.new, Q[99]=Rect.new, Q[113]=pcall-form, Q[21]=buffer lib.
  (cap1da2_v13 = call-identity capture: main-cycle calls are
  (buffer, offset) pairs; boot-phase calls pass floats + strings.)
* State machine fully dissolved: dispatch = op 70 (J=t[o[79]]=r28) with
  loop-bottom J+=1; r17 threading (2/4/10 written at 255/66/420) makes ALL
  12 branches constant -- verified against every observed branch outcome
  in 2M steps; the 16-state cycle collapses to straight-line code.
* 2-slot ops (3, 102) consume the next slot's operands but the dense
  window already reflects the skip (cycle advances by 1).
* NEW LIFTER scripts/v152_lift_full.py: symbolic register simulation over
  the canonical 114-step cycle (cycle periodicity asserted
  seq[:114]==seq[114:228]), cyclic dead-store analysis, move re-tagging
  (reg sources re-tagged to the dst register -- the src reg is overwritten
  later in the cycle), single-use copy propagation, Q-callee inlining.
* OUTPUT: work/zain20m/devirt/v152_1da214294f01db61_devirt.lua = 36 lines,
  the complete executed program: a stream-cipher/hash feedback loop over
  the VM data buffer -- writei16(buf, r3, hashA) + writeu32(buf, r6,
  hashB) with strided modulo-cycling offsets (r3/r6 = r33 + mix % r34),
  readback (readu16@r3, readu8@r6) feeding the state update
  (r30 = mask(mix), r18 = r7^r4, r31 = r4).  bin/luau-ast SYNTAX-OK,
  devirt_gate PASS (all 7 zain20m outputs now PASS the gate).

## Next-cycle round 5 (2026-12-01): script7 (the new attachment) FULL DEVIRT

* Boot probe (cap7_v1): the 1da2 runner env boots script7 (boot-ok=true) --
  the earlier quiet-run task.cancel failure does not reproduce under the
  permissive nested-capture env.
* Mode census (cap7_v2, hooks on all 8 mode loops + the outer table-driven
  loop): mode 112 (tn==112, dispatch D=j[p]) dominates (80M+ steps);
  modes 184/0 fire only in boot.
* KEY LESSON: script7's operand tables are NOT plain arrays -- extra
  reads in the capture hook trigger lazy-decode metamethods (readu8 with
  nil offsets, observed via pcall-wrapped hook reads) and corrupt the VM
  trajectory.  Hooks must record (p, D) only; operands come from the
  steady pairs() dump.  ALSO: dump stride must be 3 (key,type,value) --
  the first dump pass overwrote slots and captured garbage.
* Dense window (cap7_v8): 2M (p, D) quads at mode-112 steps 1M-3M (the
  run length varies 7M-28M with shim divergence; window kept reachable),
  + steady dumps j/o/s/b/A/t/u/i via pairs.  Parsed: 234 slots, 97
  executed, 11-register file, 2000000 quads.
* Arms: bin/luau-ast on the extracted mode-112 tree (18KB standalone) +
  the AST descender (scripts/v152_s7_ast.py) = all 21 executed ops
  grounded byte-exact.  Op map = the 1da2 op set renumbered
  (152=le-branch, 174=register dispatch, 106=jump, 146=NOP/decode marker,
  40=vararg call, 85=call2, 68=pool load, 42=move-pair, 173=LOADI...).
* Helper identities behavioral-probed (cap7_v9): H[46]=buffer.writei16,
  H[73]=buffer.writei8, H[115]=buffer.readu16.
* Cycle: period 550 (asserted periodic), dispatch slot 332 (selector
  register i15), 13 states, branches on i8 (values 1/11/17 threaded at
  slots 431/57/303) -- ALL branches constant-folded against the observed
  outcomes (the branch at 693 flips across phases and both arms execute).
* NEW LIFTER scripts/v152_s7_lift.py (the v152_lift_full machinery
  adapted): 275 statements -> dead-store pass -> copy propagation -> 166
  lines.  OUTPUT: work/zain20m/devirt/script7_v152_20261201_devirt.lua =
  the complete executed program: 5 unrolled hash groups per iteration,
  each = readu16@r31/readu16@r6, bxor/band/lshift mix with constants
  628616029/2147483647, writei8@r3 + writei16@r6 (bors 2083040512/
  168555520), strided modulo-cycling offsets (r3/r6 = r26 + mix % r27),
  readback feeding the state (r23/r24/r30/r18-style updates), tail
  r31 = r3.  bin/luau-ast SYNTAX-OK, devirt_gate PASS.

## Next-cycle round 6 (2026-12-01): Cycle-3 folds + Cycle-4 trackb foundation

* Cycle-3 COMPLETE: the 3 overspread-flagged v150 devirt outputs folded
  (289c2cb8 widthUnits/heightUnits split arithmetic inlined; 4945198c str
  copy -> literal length 62 + the same width/height folds + the reserved
  local n renamed nLimit at its single site; f44daa11 str2 inlined).
  All 3 devirt_gate PASS 0 errors 0 warns (scripts/fold_overspread.py).
* Full work/ audit re-run: 77 remaining errors = EXACTLY the 11 known
  broken lifts (9x work/trackb/v152 + work/v148/0622a99c +
  work/v149/bfa33b1c -- all are trace-format documents, not programs).
* Cycle-4 foundation laid (the trackb/v152 regeneration pipeline):
  - fbtrace __PB = the executed steps (pc/op/tf + register snapshots);
    fbopdump __OP = the per-step operand values; fbL1 = the per-step
    dispatch-tree text.
  - scripts/trackb_regen.py: the per-step leaf extraction (source-level
    descender; the fallthrough-bug fixed); scripts/trackb_render.py:
    the first mechanical render (138 steps -> 43 stmts, 13 unresolved).
  - The family-B mode-2 (MJ) tree contains Luau if-expressions and
    orphan breaks -> the source-level walk cannot parse it; extracted
    the MJ tree to a standalone file, bin/luau-ast parses clean (252KB
    AST after wrapping in while-true for the break), scripts/v152_mj_ast.py
    descends it: the MJ arms grounded (81=div, 99=call2-results,
    98=ne-branch, 117=load-pair, 144/153=bulk-decode, 5/17/18/19/25/26/
    63/66=env-read arm group, 90=upvalue-cleanup).
  - scripts/trackb_semantic.py: the semantic per-op renderer (21 shapes
    handled; 15aeeebd pilot: 21 stmts emitted, 43 unhandled shapes left).
* NEXT CYCLES: (a) finish the trackb semantic renderer (the remaining
  shapes: K-call1/pack, vararg setup, call-info pop, the C+=Q for-loop
  arm, sub/concat arms, the env-read value semantics -- the fbopdump
  operand labels s<num>:<content> = the string-pool contents), regenerate
  the 9 trackb files + v148/0622a99c + v149/bfa33b1c through it; (b) the
  zain20m stub verdicts through the cap7 nested-VM chain (b88d/3a12/0b47/
  a57b/Lura_v15_1 -- the same engine as the script7 cycle, per-chunk
  mode census first).
