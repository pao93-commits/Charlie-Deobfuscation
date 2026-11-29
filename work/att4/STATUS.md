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
