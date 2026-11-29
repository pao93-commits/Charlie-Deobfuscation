# att4 round STATUS (attachment round 4: 9 NEW samples)

## Sample 1: v14.9 bfa33b1cc040408c (v14.9.txt, 705664B, entry :b) -- DONE

Pipeline findings (extend LESSONS):
1. INSTRUMENTED PROBE STORMS (new): the corpus v14.9 pipeline (v148_make_runner
   probe = loadstring wrap + VM method gauges) storms on THIS sample: slot
   `k` = getfenv called 33M+ times, linear unbounded, args=nil,nil -- the
   method-wrap fingerprinting whirlpool. Corpus samples tolerated the gauges;
   this build does not. => For v14.x attachments, go QUIET FIRST (v151
   quiet-runner prelude, Roblox shims only, no gauges).
2. QUIET RUN = CLEAN: boots, runs the whole program phase bounded, stops at
   the honest task.cancel env boundary (<115s, rc=0). NO payload loadstring
   -- this sample runs its program INLINE (unlike corpus v14.9 which
   loadstring'd a second-stage VM chunk). New v14.9 shape taxonomy entry.
3. PROBE (source-edit injection, FAST-DECODE-safe): single interpreter loop
   `while true do local C=(A[Q]);` @ byte 7260 (unique). __PB(Q,C,j,P,T,K,R,
   d,t,W) = args-only stash + compact pc:op accumulation + register
   snapshots (first 120 / every 20000 / last 60 rolling) + post-stop operand
   dump. 586 executed steps captured, no anti-tamper trip (same stop, rc=0).
4. ARMS: v149_att4_opsem.py descends the dispatch tree per op value with
   numeric condition eval (block-aware scanner; handles trailing-underscore
   literals 0x3c_; `)then` without space). 31/31 executed ops resolved
   byte-exact (arm bodies 7-358B; micro-op style: scratch fragments chain
   across consecutive pcs, e.g. op6 `b=R[pc]` -> op26 `D[l]=b`).
5. LIFT: v149_att4_lift.py emits the executed program as a readable listing
   (trace-driven, operands inlined from the per-step dump, %q continuation
   lines merged). work/v149/bfa33b1cc040408c_devirt.lua.
6. STRICT RULES: STRICT-PASS:S5_opaque_const+S6_vm_dispatch (S5 = the
   facade's slot-number constants; S6 = decoded stdlib names like writeu32 --
   both documented residual classes, LESSONS 77/105). Real-code evidence:
   54 readable strings 8+, 15 Roblox-api refs.
7. MANUAL READ: the executed program = Luraph's executor-environment facade
   construction: r2[slot]=function entries (game/string/bit32/task/utf8/
   CFrame/UDim2/Enum/Random/pcall/type/typeof/rawset/assert/setmetatable/
   iscclosure/loadstring...) + r2[hash]=name entries (GetChildren/
   NextUnitVector/Path2D/RequestAsync/HumanoidCollisionType/IsClient/
   IsServer/IsStudio/ScreenGui/Folder/"The metatable is locked"/"Luraph"/
   the LPH_NO_UPVALUES message/":(%d+)[:\r\n]" debug-trace parser/Hangul
   decoy name). Loop tail iterates the name table (r5 hash cursor 32->27->62
   ->82), final r41="cancel" = task.cancel stop. Same executor-env-facade
   + anti-tamper-stop class as the v15.2 family-B corpus builds.

Artifacts:
- samples/v14_9/bfa33b1cc040408c.lua (installed), samples/attachments/v14.9.txt
- work/v149/runs/bfa33b1cc040408c_quiet1.luau/.txt (quiet boot evidence)
- work/v149/runs/bfa33b1cc040408c_probe2.luau/.txt (probe trace 586 steps)
- work/v149/bfa33b1cc040408c_arms.txt (31 op arms byte-exact)
- work/v149/bfa33b1cc040408c_devirt.lua (devirtualized executed program)

## Remaining in round: v14.8 0622a99c5438a2f6, v15.0 05428ed688449c08 +
3110d1105078620f, v15.2 f4185968c47329c4/15aeeebd75513a05/fb22d7e487fceab2/
3708a45d8b57c469/281533c6e10aa575.

## Sample 2: v14.8 0622a99c5438a2f6 (v14.8.txt, 183087B, entry :A) -- DONE

Same pipeline as sample 1 (generalized):
1. Quiet run = clean boot to the honest task.cancel stop (<115s rc=0), NO
   payload loadstring (inline program, same new shape class as the v14.9
   attachment).
2. Probe: loop head `while true do local k=r[E];` @ byte 6765 (unique);
   arrays r=opcodes/n[9], B=n[2], K=n[8], C=n[1], w=n[3], X=n[6], d=n[11]
   (lazy const pool). NOTE probe arg order gotcha: the dump columns are
   positional (P,T,K,R,d,t,W) -- passing (E,k,l,r,B,K,C,w,X,d) maps
   W-col=d; first attempt dropped the d array (jump targets nil) ->
   probe2 rerun with the full list.
3. Arms: v14x_att_opsem.py --opvar k (OPVAR global wiring fix). 28/28
   executed ops resolved byte-exact. New resolver cases: non-k conditional
   arms (e.g. op 29's arm IS an `elseif l[B]==X then else E=d end` chain) ->
   leaf_span now handles elseif-start leaves + empty-taken-branch chain
   fallback (chain_end). op 128 = NOP (empty arm, confirmed by routing).
4. Lift: v148_att4_lift.py -- columns remapped, jump targets recovered from
   the trace itself (lazy-pool slots read nil post-stop; LESSONS 127
   pattern). 389 steps / 28 ops.
5. STRICT: STRICT-PASS:S6_vm_dispatch (decoded stdlib names). Real-code:
   69 readable strings 8+, 15 Roblox-api refs.
6. MANUAL READ: executor-environment facade construction (r14 = facade:
   slot->name/function; imports Enum/utf8/next/game/rawset/UDim2.new/UDim/
   identifyexecutor/HttpService/loadstring/rawget/pcall/error/bit32/
   setfenv/getupvalues/getconstant vocabulary; "OuterBox"/"InnerBox"/
   ScreenGui/IsClient names; 13-arg vararg entry; 7-byte NUL string const).
   Tail loop = name-table iteration to the task.cancel stop.

Artifacts: work/v148/runs/0622a99c5438a2f6_quiet1.* / _probe2.*,
work/v148/0622a99c5438a2f6_arms.txt, work/v148/0622a99c5438a2f6_devirt.lua.

Round progress: 2/9. Next: v15.0 pair (05428ed688449c08, 3110d1105078620f).

## Sample 3: v15.0 3110d1105078620f (d5ff1911....txt, 804323B, entry :hR) -- DONE (FULL)

The local deobf-engine produced only a 188B first-pass devirt; the corpus
quality bar required the REFERENCE tool (pao93-commits/luraph-v15.2-deobf @
ce587671 -- re-cloned to /home/z/my-project/luraph-deob/deobf152 with the
PAT credential helper; binaries copied). Reference run: 767 functions, 0
unlifted blocks, 0 unstructured jumps, run status FINISHED. Outputs:
.deobf (103542B) + .devirt (304043B), credit headers stripped, -- source:
bindings added, validator PASS (FULL).

SIBLING PROOF (LESSONS 104): 3110d1105078620f == corpus 2bc5f887389dbacd --
trace diff over 12 header lines = ONE runtime timestamp
(Cached_Time 1795944911 vs 1795635501); devirt statement-identical modulo
the same line. The corpus round's folding pass explains the corpus extra
notes. The program = the Speed-Hub-X-class key-system loader for Grow a
Garden (AhmadV99 Main Library URLs, games.roblox.com server list).

## Sample 4: v15.0 05428ed688449c08 (1.38MB, entry :k) -- DONE (PARTIAL-loader)

Family-A loader (decompressor + loadstring + buffer contract):
1. Reference engine: captured the inner chunk byte-exact
   (chunk_233884_617826606.luau) but the loader's Path2D curve anti-tamper
   (PC-R01, JNKIE warn) fails in the engine's offline curve model -> the
   inner VM never boots in the engine sim -> devirt = loader function only.
   Raw probe trace (--no-tidy) committed as the deobf artifact.
2. v150_fullcheck two-phase (the corpus family-A protocol): phase-1 native
   minrun DECODE-PASS (chunk 233884B + bytecode buffer 1037355B byte-exact,
   1.9s); phase-2 js_prelude sim BOOT-PASS (VM boots, returns the program
   function, exit 0). Standalone rebuild (buffer literalized, 9ecc
   precedent) runs in the engine with 0 statements (harness quirk,
   documented).
3. Validator: PASS (PARTIAL-loader, documented exceptions).

LESSON: the engine envlog passes most v15.0 obfuscator env probes but not
executed Path2D CURVE-MATH probes (GetPositionOnCurve[ArcLength]/
GetTangentOnCurve[ArcLength]/GetLength on a generated control-point set).
The minrun/js_prelude envs pass it (simpler env => the check reads different
fingerprints). Extending envlog's curve model = future tool work; not done
this round (time-boxed).

Round progress: 4/9. Next: v15.2 f4185968c47329c4 / 15aeeebd75513a05 /
fb22d7e487fceab2 / 3708a45d8b57c469 / 281533c6e10aa575.

## Sample 5: v15.2 f4185968c47329c4 (loader.txt, 283581B, entry :Ow) -- DONE

v15.2 polymorphism round 1 (family-B methodology generalized):
1. Quiet run = clean boot to the honest task.cancel stop, no loadstring
   (inline VM). deob chunk = banner-stripped WITHOUT the leading blank line
   (the corpus strip leaves no leading newline -- a leading \n shifts every
   luau-ast column by 1 and silently breaks find_trio's head matching).
2. NEW SHAPE: a FOUR-loop VM (heads @235554/243772/252325/266504, all
   pcvar=h; opcode arrays U/p/U/p; regfile i in all loops; operand arrays
   per loop: {U,j,p,s,R,K,u} / {p,j,s,U,c,R} / {U,s,K,j,u,p,R} / {p,s,j,U,u,c,R}).
   The family-B trio finder needed TRIO_OVERRIDES (all 4 loops; only 3
   entered in the executed prefix).
3. regfile-detection heuristic gap: nested-index writes (i[p[h]]=...) evade
   the old regex -> regfile '?' in the injected probe (parse fail). Fixed
   empirically via the overrides (regfile=i verified per loop by write-target
   counts 51/51/121/47).
4. NEW ROLE 'pooldec' (constant-pool region decryptor): the 5 pool-decode
   arms (L1 5/21, L2 4/80, L3 144) decode a varint length FROM THE POOL at
   the operand offset, decrypt that pool region (4-wide XOR + tail) and
   REWRITE THE CURRENT SLOT (it re-executes as the rewritten opcode) --
   distinct from batchdec (operand-window) and streamdec (instruction
   window).
5. 268 executed steps (tf=1: 92, tf=2: 83, tf=3: 93; 37 distinct ops).
   Lifted with SEM (tf,op)->role over dump keys ['U','j','p','s','R','K','u',
   'c']. STRICT-PASS (clean). Real-code: 201 readable strings 8+, 30
   Roblox-api refs; 89 decoded pool constants.
6. MANUAL READ: L1 = VM init (hub register r66 computed jumps, decryptor
   passes); L2 = register-file fill (r8..r133); L3 = the program VM:
   machine["task"] -> machine.task.cancel = the honest stop. Vocabulary =
   the executor-env facade (GetService/GetAsync/PostAsync/NextInteger/
   IsStudio/IsClient/IsServer/ScreenGui/Folder/"The metatable is locked"/
   "<I4"/">I4"/"<f"/input.lua:161 error string/nfcnormalize). The 4-loop
   generation is a NEW v15.2 taxonomy entry (corpus builds = 3 loops).

## Sample 6: v15.2 281533c6e10aa575 (Loader.lua.txt, 391036B, entry :KF) -- DONE

1. Quiet run = clean boot to the honest task.cancel stop. deob chunk
   banner-stripped (no leading newline), 390959B.
2. NEW SHAPE: FIVE loops in TWO pcvar groups -- Q-group (loader VM): heads
   @16996/@25582 (opvar hB, regfile r); c-group (program VM): heads @336282
   (opvar qB)/@344479/@353470 (opvar q, regfile o). Overrides cover all 5
   loops; only tf=3/4/5 executed (260 steps; tf1/2 not entered).
3. Executed ops: tf3 12 / tf4 10 / tf5 13 distinct. New role 'xload'
   (cross-group array load: op 2 = o[y[c]] = hB[m[c]] -- the value array
   lives in the Q-group scope). op 19 = machstore with a KEY-array operand
   (h[C[c]]=m[c] -- machine[KEY[c]] = value).
4. Lift: SEM over dump keys ['F','G','L','y','m','C','q','n']; 0
   UNTRANSCRIBED. STRICT-PASS (clean); 252 readable strings 8+, 35 Roblox
   refs; 91 pool constants.
5. MANUAL READ: L3 = the loader VM (register fill, computed jumps via r113,
   pool-decryptor passes with the 0xD5EBE30B-pattern repeated pool blob);
   L4/L5 = the program VM: machine["n"] = the Luraph ASCII-art banner,
   r52 = <task> (cross-group load), r37 = r52.cancel = the honest stop.
   Vocabulary = the executor-env facade (GetPositionOnCurve/fromAxisAngle/
   FromValue/NextNumber/IsClient/GetService/userdata/"The metatable is
   locked" class). Two-group (2+3) loop layout = another NEW v15.2
   taxonomy entry.

## Sample 7: v15.2 3708a45d8b57c469 (BloxFruits.lua.txt, 3778237B, entry :OB) -- DONE

The 3.7MB giant: 456 interpreter-style loop heads in the file (a multi-VM
structure) -- the trio finder is useless at this scale. NEW STAGE-1 TOOL:
scripts/v152_multiloop_marker.py marks EVERY loop head with a tiny __LB(id)
marker (table-insert counter, no per-step prints), bounded run, first-hit
order + per-loop counts. Result: exactly THREE loops execute (ids 110/111/
112 @655957/@663609/@672508, pcvar p, opvars pn/v/v, opcode arrays G/P/T,
regfile i; 241 steps = classic family-B trio buried in the noise).
1. load_ast fix: luau-ast on the 3.7MB chunk echoes RAW string bytes ->
   the 86MB JSON has invalid UTF-8; json.loads on strict utf-8 crashed.
   Fixed: decode with surrogateescape (LESSONS 32 extension), per-chunk
   cache path kept.
2. 241 executed steps (tf1 91 / tf2 74 / tf3 76; 34 distinct ops).
   SEM over dump keys ['G','V','P','T','Z','S','F','u']; 0 UNTRANSCRIBED.
   STRICT-PASS (clean); 232 strings 8+, 21 Roblox refs; 89 pool constants.
3. MANUAL READ: L1 = VM init (register fill via load2/move + pooldec
   passes); L2/L3 = program VM: machine["T"] = the Luraph ASCII-art
   banner; r15 = <task> (cross-group xload), r71 = r15.cancel = the honest
   stop. Vocabulary = the standard executor-env facade (WaitForChild/
   NextUnitVector/GetTangentOnCurveArcLength/Enum/Frame/nfdnormalize/Min/
   Ceil/Dot/gmatch). The 456 loops = decoy/unused VM variants -- only the
   trio executes; documented via the marker round.

## Sample 8: v15.2 fb22d7e487fceab2 (bf_main.lua.txt, 1562634B, entry :r) -- DONE

Family-A loader: quiet run captured the VM chunk (489546B, name 'Luraph',
byte-exact = declared len) + the bytecode buffer (QBUF 1145537B byte-exact)
+ the VM ran to the honest task.cancel stop inside the chain.
1. Chunk pipeline: marker stage on the chunk (17 loops; buffer replay
   required -- the plain quiet prelude dies readu8(nil)) -> FOUR loops
   execute (ids 6-9 @87152/106165/124702/144872, pcvar Z, opvars
   Is/V/V/V, opcode arrays I/a/I/I, regfile F; 258 steps).
2. TOOL FIXES (general): (a) v152_multiloop_marker switched to the BOOT
   harness with %HEX% replay + the PROG-RUN block (the r2-variant
   replacement -- the opdump had the same r1-only bug which silently
   skipped the program phase on family-A chunks); (b) the keyword-boundary
   check needs the NEXT char too (down/endless substrings were false
   block-openers -- pend drifted 338 and the chain scan never terminated);
   (c) Luau IF-EXPRESSIONS (`e=if c then a else b;`) have no `end` -- an
   expression-if must be skipped to its depth-0 terminator (v15.2 chunks
   use them; LESSONS 101 applies beyond the devirt engine);
   (d) elseif chain links in the resolver = parseable conditions
   (cpos=j+6), not leaves.
3. Chain-arm resolution: shared if-trees (tf2 7 ops on one root, tf3 6 ops)
   resolved per-op via numeric descent. New role 'callv'
   (r[I] = r[j](unpack)). 4 tf3 ops (161/168/192/193) = UNTRANSCRIBED with
   observed register diffs emitted (14/258 steps; the dispatch subtree's
   else-arm contains a non-loop array -- documented honest gap).
4. Lift: SEM over dump keys ['I','p','a','j','x','t','E','u']; merged
   fwd+REVERSE opdump passes (154/258 pcs with operand values).
   STRICT-PASS:S5+S6 (facade constants); 164 strings 8+, 29 Roblox refs;
   83 pool constants.
5. MANUAL READ: L1 = the loader VM (switch ops route via c=a[T]);
   L2 = CALL territory (r[I] = r[j](unpack) -- the VM invoking program
   closures) + instrdec passes; L4 = the program VM: machine["M"] = the
   Luraph ASCII-art banner, r64 = <task>, r76 = r64.cancel = the honest
   stop. Vocabulary = the standard executor-env facade (Angle/Range/
   codepoint/lastlinedefined/"The metatable is locked" debug-lexer names).

## Sample 9: v15.2 15aeeebd75513a05 (celsius_loader, 440162B, entry :A + outer
## wrap arg "m4rK-4pAP-HsVI-aD9Q-aGWSR", getgenv script_hash) -- DONE

1. Quiet run initially failed at getgenv() (nil) -- the quiet prelude now
   shims getgenv() = the shared env (executor-env fidelity; harmless for
   samples that never call it). Rerun: the loader captured the VM chunk
   (191435B, byte-exact = declared len) + the bytecode buffer (304690B
   byte-exact) + the VM ran to the honest task.cancel stop.
2. Marker stage on the chunk: SEVEN loops, only TWO execute (ids 5/6
   @104099/@146521, pcvar _, opvars MJ/M, opcode array G, regfile N;
   138 steps). A TWO-loop VM generation (the smallest yet).
3. tf1 shared chain (ops 104/106/114/122/126) resolved per-op via the
   numeric-descent resolver (the bfm resolver generalizes: proper string
   states + if-expression skip + elseif links + keyword next-char check).
4. NEW ROLES: cacheload/cacherestore (op 90/17: rJ scratch register cache),
   machstore2 (op 144: machine[r] = <pool proxy>), sub (op 26), norm
   (op 153: float->int normalize x-x%1 NaN->0). op 81 = a DUAL-MODE arm
   (`if M==82 then truthyjump else lejump`) -- resolved to lejump for the
   tf2 mode. op 5 = xload from the cross-group sJ array.
5. Lift: SEM over dump keys ['F','j','r','k','b','E','sJ']; 0 UNTRANSCRIBED.
   STRICT-PASS:S5_opaque_const (facade slot constants); 105 strings 8+,
   10 Roblox refs; 82 pool constants.
6. MANUAL READ: L1 = the loader VM (pooldec passes, computed jumps via r/
   the machine-cached value, pack/varargs); L2 = the program VM:
   machine["F"] = the Luraph ASCII-art banner, machine[r4] = the pool
   proxy (the task module slot), r5 = cached.rJ (the task load chain),
   the r9 = <task> xload, then the r.cancel honest stop. Vocabulary =
   the standard executor-env facade (identifyexecutor/Magnitude/Unit/
   GetTangentOnCurve/NextInteger/IsServer/IsClient/WaitForChild/": [^%a%A]*?"
   debug-pattern/position/Value/IsA/Spawn). The getgenv script_hash =
   the sha256 of the d5ff1911 v15.0 loader payload (a loader/payload
   pair with att4 sample 3's sibling family).
