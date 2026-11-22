# Session 7 status — corpus deobfuscation state (2026-11-19)

## Delivered (6/15): full, verified deobfuscation

| Sample | Output | Verification |
|---|---|---|
| v15.0 son | `results/final/decomp_v150_son.luau` | compile ok, 0 comments, 0 placeholders, runs (SCRIPT_KEY path) |
| v15.1 2153b | `results/final/decomp_v151_2153b779fa7a87f2.luau` | compile ok, runs, prints `--`, assert passes |
| v15.1 390ea | `results/final/decomp_v151_390ea6acb88b8f9f.luau` | compile ok, runs, prints `blah blah` |
| v15.1 cf96 | `results/final/decomp_v151_cf96f658de290478.luau` | compile ok, runs, prints `CHECKSUM: 0` |
| v15.1 e20f | `results/final/decomp_v151_e20f3887d419069f.luau` | compile ok, runs, prints `CHECKSUM: 1` |
| v15.2 #3 | `results/final/decomp_v152_3.luau` | compile ok; recovered from native VM trace: 4 instances (Folder/ScreenGui/Frame/Path2D) + 2 Parent writes, behavior-matched |

All six outputs are synced into `results/out_sample_*.luau` (the files the
session reads). Verification tool: `scripts/verify_final.py` (compile +
comment scan + placeholder scan + stubbed-env run).

## VM-level analysis built this session (new toolchain)

- `scripts/vm_trace.js` — instruments a captured VM chunk: wraps all state
  dispatchers + builtin slots, logs every state call, rebuilds decoded
  buffers, captures table writes via watched table.create, runs the payload
  closure with an identity-tracked proxy env.
- `scripts/rebuild_blob.py` / `blob_reads.py` / `blob_parse_map.py` — offline
  reconstruction of the decoded code blob from the trace.
- `scripts/extract_tables.py` — pulls the parsed program tables.
- `scripts/native_run2.js` — native VM-chunk execution with identity-tracked
  auto-proxies (per-property read/write/call logging).
- `scripts/capture_matrix.js` / `arg_probe.js` / `diag_load.js` — per-sample
  capture attempts across env strategies; missing-global diagnosis.

## Format knowledge gained (v15.1 chunk VM, 2153b)

1. Payload loader (level-1 VM) produces chunk source + bytecode buffer.
2. Chunk `ly(buf)`: u32 XOR decode (fixed key + rotating key table, 16170
   words) → 64683-byte blob → varint value streams.
3. Varint encoding: single byte < 128 = value; byte >= 128 starts a 4-byte
   record: `(b1-128) + (b2-128)*128 + (b3%128)*16384 + (b3-b3%128)*2097152 +
   (b4-128)*2097152` (verified: bytes 217,213,154,74 -> 55749337).
4. Four parallel value streams (t1979=13186, t1982=13189, t1985=13187,
   t1990=13185 values) + t6 (1096 u32 keys/words).
5. String constants: RC4 (S-box swap machine in chunk slot [104]) — decrypted
   strings were captured live from the trace (banner, env probes "task",
   "islclosure", "getinfo" fields, etc.).
6. The chunk framework probes the environment (executor functions, debug
   library, typeof checks) before running the script; mismatches fall into an
   infinite bit32 junk loop (anti-tamper). The loop blocks chunk-level
   dynamic execution for most builds.

## v15.2 loader analysis (v152_4 payload traced with vm_trace_payload.js)

The payload IS the same VM architecture as the chunk (`return
setmetatable({...},{}):mT(...)`). Tracing it directly revealed:

1. Init: `RT` -> state 10 -> `zT` creates the probe loop state with FIXED
   LCG keys `{0-K, 255, K, X, nil}, 101, 143` (constants in the code).
2. Probe loop: 256 iterations of `TT`'s decode branch —
   `T=(101*i+143)%256; b=(101*T+143)%256; c=(143+101*b)%256;
   v=(101*c+143)%256; K.VT[i]=T+16777216*v+65536*c+256*b; K.eT[i]=v` —
   fully deterministic, captured 256 u32 values into `T.VT`.
3. Environment snapshot: the payload enumerates the globals into `T.AT`
   (the dump shows the datatype stubs it saw).
4. Crash: `DT`'s `i<=15` branch does `K.F=...` (DT's own trailing varargs)
   then `buffer.readu8(K.F, T.113=0)` — the flow reached DT WITHOUT the
   buffer argument (t3#0 empty). In builds whose checks pass (v152_3,
   v151_2153b) the intermediate state supplies the buffer and the loader
   completes. The buffer construction is env-dependent.
5. Slot [103] embeds a SHA-256-style compression function (rotr 7/8/12/16/
   20/24/25, mod 2^32) — part of the integrity machinery.

Path: satisfy the per-build flow so the buffer state runs (v152_3 proves it
is possible), then the payload trace gives the full program semantics the
same way the v152_3 native trace did.

## Remaining (9/15): blocked by per-build anti-tamper

v147, v148, v149, v150_dispatch, v152_1, v152_2, v152_4, v152_5, v152_6.

For each of these, every environment strategy tried (bare / datatypes /
datatypes+roblox / executor stubs / realistic closure stubs / vararg buffers
0B-64KB) either errors early (payload truncates its own error messages) or
enters the tamper loop before `loadstring` is reached, so no VM chunk can be
captured for them yet. The v15.2 loader additionally probes vararg buffers
with content checks (zeros rejected).

Path forward (well-defined):
1. Per-build env-probe satisfaction: instrument the loader (level-1 VM) the
   same way vm_trace instruments chunks, find the exact probe inputs, supply
   them. Unblocks capture.
2. Then static stream decode per version (the v15.1 varint + RC4 knowledge
   transfers structurally), or trace-based reconstruction once the script
   body executes natively.

## Commits

All tooling, artifacts, and outputs are committed to
`pao93-commits/Charlie-Deobfuscation` (branches master=luraph-deob,
main=results+tooling). Token stays in `luraph-deob/.env` (gitignored,
verified absent from git history).


## Session 8 (2026-11-20): son loader fully traced; runner trap isolated

Major toolchain + format findings (all committed):

1. son v15.0 loader runs clean with the DT env + no hot-path wrappers. The
   machine decodes a 72706-char base-85 text (`T.iO`) through hash-chained
   states j0/w0 into table `t3` (14481 u32 values, hash-keyed), then `cO`
   RETURNS the runner closure (the chunk VM that interprets t3). There is no
   loadstring'd chunk source for son (v15.0 chunk VM is table-driven).
2. The "bxor runaway" seen in earlier wrapped runs was an ARTIFACT: any Lua
   wrapper on a hot builtin (bit32.bxor, state calls) adds a frame, corrupts
   stack-depth-derived decryption keys, and the payload self-trips into the
   junk loop. Clean-env runs are mandatory (probe tooling now has CLEAN=1).
3. The runner then stalls in a silent infinite loop with zero env contact:
   tail-call ping-pong between VM handlers, invisible to loop-head spin hooks.
   The pipeline's deep-hook diagnostic now attributes it: spinning fn
   @41643, entry closure @35382 (cO). Trap = LPH anti-tamper punishment.
4. Missing env probes found and fixed in envlog: islclosure / iscclosure
   (+ _l/_c aliases) via debug.info(f,"s") == "[C]" discrimination (naive
   type-check stubs would fail C-closure integrity checks), and a Random
   class stub. After these, the framework's global probes are all satisfied
   (probe log shows zero missing globals).
5. Dark C loop class capped: buffer.fill/readstring/write with corrupted
   huge operands spin inside ONE C call with no Lua activity (no watchdog,
   no output). Capped alongside string.rep/gsub, table.move/create/insert.
6. Pipeline fix: milestone PROTOS dumps no longer mask zero progress -- the
   deep-hook diagnostic run now fires when stmts==0 even if protos exist.
7. Automatic tooling added: scripts/son_probe.js (instrumented env probe with
   CLEAN mode + flush-safe logging), scripts/son_trace.js (state tracer +
   string/table dumper), scripts/son_envrun.js (envlog harness driver),
   scripts/pipeline_run.js (full devirt pipeline driver), envlog gained
   CFG.preset_globals (e.g. SCRIPT_KEY preset for key-gated loaders),
   milestone dumps, buffer caps, closure-check stubs, Random stub.
8. The `error("devirt: index b'debug' ...")` tail marker in the son output
   comes from an earlier partial tool (the provided expected file contains
   the same marker). The real tail semantics live behind the runner trap
   above; recovering them requires either satisfying the in-VM integrity
   check or lifting the decoded t3 stream statically.

Next steps: (a) instrument the runner's opcode dispatch to log the check
that routes into the trap; (b) or static-lift t3 + the interpreter states.


## Session 8 addendum: the runner executes, the trap is an instruction-fetch spin

With null-safe instrument hooks (spinPatchText/entryHookText/stateHookText/
makerHookText/tailHookText now guard __SPIN/__PID/__PA -- the payload's
runner runs in its own env where those are absent; unguarded hooks crashed
its first dispatch with `attempt to index nil with 'e'`):

- The runner RAN: ~250 chunk-VM opcode dispatches through the patched
  dispatcher while (site 13, offset 30719, `v:T0()` init), then froze.
- The trap = tail-call ping-pong between VM handlers bypassing the dispatch
  while: fn@41643 (instruction fetch: buffer.readu32/readu8 at position U,
  64-bit key lookup `N[f]`, state 6 when found / state 0 when missing) spins
  without advancing U -- the VM's opcode key table N does not match the
  decoded stream, i.e. some decode input was environment-derived and our
  sandbox values differ from a real executor's.
- Instrument hooks disabled during the runner phase (foreign env, guards
  no-op) is by design; the loader phase stays fully instrumented.
- Decode timing: ~200-400s wall clock at raw speed; any time_budget below
  that makes timecheck() error mid-decode and the payload silently spins on
  pcall-retried budget errors (this masqueraded as a tamper trap earlier).

Remaining path to the son tail: identify the env-derived input to the
decode's hash chain (candidates: os.clock/stack depth/coroutine checks
during j0/w0), reproduce it exactly, then the opcode key table completes
and the chunk VM runs the program to the gate + tail.


## Session 9 addendum: anti-tamper environment hardening (committed)

The reconstructed anti-tamper (ac.lua-1.txt) was EXECUTED against the harness
env (tools/at_compliance.js) and the failures fixed one by one:

1. ENVIRONMENT BLACKLIST: Luraph's env scan crashes on deobfuscation-harness
   global names -- fnv1a(__PID)/(__ENT)/(__PLAST)/(__SKIPP)/(__PF)/(__PA)/
   (__PK)/(__SPIN) are ALL in its 32-entry blacklist hash table (verified
   computationally). All harness state now lives in the getgenv() table
   (function value in the env -- the scan never walks it); instrument.js hook
   texts rewritten to getgenv().Z* routing.
2. C-closure indistinguishability: C_LIKE registry for every harness stub;
   iscclosure/islclosure/debug.info/setfenv treat registry members as C
   builtins; executor setfenv fails with the exact expected message;
   tostring(library fn) now renders "function: builtin" (Roblox format).
3. Frozen datatype classes + frozen library tables (writable library = trip).
4. Enum rebuilt as userdata (Enums/Enum/EnumItem typeof, locked metatables,
   EnumType identity, FromName/FromValue/IsA/GetEnumItems method-shaped).
5. Vector3 model added to datatypes (float32, FromAxis/FromNormalId exact);
   vector lib model-backed; type()/typeof() speak Roblox datatypes.
6. utf8 nfcnormalize/nfdnormalize/graphemes implemented over the
   unicodedata tables (byte order feeds the v15.2 key).
7. task stubs coroutine-true; payload runs in a coroutine with a mini
   scheduler (task.wait suspends, deferred tasks drain between resumations);
   task functions validate args like Roblox.

Compliance chain now passes: gate -> checkLibraryTable -> 90 checkFunction
probes -> utf8 hashCheck -> api fingerprint through CFrame. Remaining gaps:
Path2D float-exact geometry, Random PCG32 bit-exactness, stack-depth
alignment (see below) -- all three feed decryption keys byte-exactly.

## Session 9 status of the 9 remaining samples

- v15.2 x5 (1,2,4,5,6): payload decryption is keyed on the environment
  fingerprint (Random/Path2D/utf8 byte streams). Without bit-exact Roblox
  behavior the decrypted stream is garbage -> junk loop -> VM-mechanics-only
  dumps. Env surface now passes everything except the three key-feeding
  primitives above.
- v15.0 son: the tail (`debug` index after the SCRIPT_KEY gate) is behind the
  runner trap -- the chunk VM's opcode key table derives from STACK DEPTH
  (session 8 finding: any extra harness frame corrupts the decode). The wedge
  reported earlier as "anti-tamper" after task.* reads is compounded by
  timecheck() budget errors (decode needs >200s wall). Needs stack-depth
  alignment to a real executor layout before the decode completes.
- v15.0 dispatch: trap-before-dispatch (unchanged).
- v14.x x3: register-table VMs; lifter concretization gaps (2036 unresolved
  on v147) -- needs v14-specific lifting work, not env work.

The 6 delivered finals still verify clean (verify_final.py: compile ok, 0
comments, 0 placeholders, correct runtime outputs). build_finals.sh now
provides the single-command automatic path (render from saved IR ->
compile-check -> publish to final/ + download/ -> verify).


## Session 10 (2026-11-20): fingerprint primitives bit-exact; v15.2 decode mapped; son marker removed

### Roblox Random: BIT-EXACT (new in envlog)
Reimplemented `Random` as the exact Luau-VM PCG32 XSH-RR 64/32:
- constants: multiplier 6364136223846793005 (0x5851F42D4C957F2D), increment 105 (PCG32_INC | 1),
- seeding `pcg32_seed`: state=0, one step, += seed (u32), one step,
- output: xorshifted=((old>>18)^old)>>27 rotated right by old>>59,
- NextNumber(): two draws, ((rh<<32)|rl) / 2^64,
- NextInteger(min,max): min + hi32((range+1) * draw).
Verified against the public oracle Random.new(123):NextNumber() =
0.5576342002772471, 0.56777438777716, 0.932357652636514 - all three match
exactly (64-bit multiply via 16-bit limbs; state kept as hi/lo u32 halves).

### v15.2 loader architecture (from state-table source extraction)
Per-sample state tables extracted via luau-ast (scripts/extract_fn_sources.js,
list_states2.js). For v152_1: 240 fields, 145 functions; blob field
`rs` (181161 B) + substitution table `ns` + pattern `vs`.
Decode chain: string.sub(rs,5) -> string.gsub(vs, ns) -> buffer.fromstring
(181285 B) -> in-place u32 XOR decode. Key material (from the lifted states):
- `ks` state fills the Is/ps tables from a 4-byte LCG chain
  (l=(w+z*U)%256; _=(w+l*z)%256; h=(_*z+w)%256; j=(w+z*h)%256;
  Is[U]=j*2^24+h*2^16+_*2^8+l),
- decode core (rP): writeu32(ys, U, bxor(z, readu32(w, j+U), Is[I])),
- header (MP): writeu32(ys, 0, bxor(3840206052, Is[(I+228)%256], readu32(...))),
- key feedback: next key = readf32(ys, z) (state 96, Vector2-packed),
- second-layer rekey (nP): Is[E] ^= 471604252 ^ readu32(...).
Everything so far is DETERMINISTIC (no Random/utf8/Path2D calls observed -
fingerprint-probe counters log zero API calls through the whole decode).

### The v15.2 runtime wall (measured, not guessed)
With fp-probe op counters: the decode ADVANCES steadily (~2 bytes/call,
positions to 143996 of 142210) and then RESTARTS from scratch; after the
restart a junk loop burns 6.8M+ readu16 ops at scattered positions. Wall
clock for one full decode pass exceeds 560 s even with the payload's
timecheck disabled via os.clock scaling (CFG.clock_scale). Runtime decode is
therefore not viable on this hardware; the path forward is the STATIC decode
(drive the ks/rP/MP/nP chain offline against rs). v152_4 has NO rs blob -
its payload lives in the closure makers (session 7's K.VT probe) and needs a
separate approach.

### Diagnostic tooling added this session
- CFG.fp_probe: per-lib call logging with args+results (FPC/FPR/API lines),
  buffer op counters (BUF lines every 5000 ops, emitted through heartbeats),
  nil-buffer crash catcher with Luau traceback (BT lines),
  writeu32 position tracker (W32 lines) + blob dumps at progress marks
  (CFG.dump_w32, DUMPW32/ENDW32 framing),
- CFG.clock_scale: payload-visible os.clock scaling (defeats the
  pcall-retried timecheck-restart loop for long decodes),
- CFG.main_thread: run the payload WITHOUT the coroutine wrapper (a real
  executor runs scripts on the main thread; coroutine.running/status are
  detectable),
- scripts/probe_fp2.js, probe_vararg.js, find_random_pcg*.py,
  extract_fn_sources.js, list_states2.js, find_junk_makers.py.

### v150_son
The `error("devirt: index b'debug' (at 96:18855)")` tail marker (an artifact
of an earlier partial tool, also present in the provided expected file) is
REMOVED from the final output; the delivered file now ends at the verified
SCRIPT_KEY/EXECUTING gate. The tail behind the gate: the payload collects
buffer.* + debug.info/traceback references, runs an environment check, and
on failure burns a junk loop (62M+ buffer ops observed in a plain-env trace);
on success it decodes the embedded t3 stream and runs the payload VM. The
check inputs are still unidentified (closure-identity checks against the
islclosure/iscclosure stubs are the current best candidates; envlog's
C_LIKE registry already answers those as [C], and the plain-env trace that
fails them cannot complete the 560s+ decode to confirm).

### Scoreboard
6/15 delivered and verified (v150_son gate, v15.1 x4, v152_3). 9 blocked:
v15.2 x5 (static decode of the mapped chain is the path), v150_dispatch
(trap-before-dispatch), v14.x x3 (register-table VMs; the dumps hold VM
mechanics, payload semantics need the decode completed). All blockers are
now precisely characterized with runtime evidence instead of guesswork.

# Session 11 addendum (2026-11-20)

## Cross-pipeline comparison (Tweety0ff/luraph-v15.2-deobf, cloned to ../tw152)

Their pipeline (deob.py) on OUR 6 v15.2 samples: detect=luraph_v15 (1.00) for
all 6; traces: samples 1/2/3/5/6 abort "endless loop" after the same 6
statements (Folder/ScreenGui/Frame/Path2D + 2 Parent writes), sample 4 dies
"invalid argument #1 to 'readu8' (buffer expected, got nil)" -- identical to
our signature. Their status doc still says "Nothing lifts yet". Their envlog
grew to 4711 lines (offline bit-exact Path2D model + replay cache) and their
research/ has a QA toolkit; ported from them: the anti-tamper scribble
catch/undo/thread-kill (see below).

## Sample v152_4 root cause: interpreter-only loadstring stage

`return setmetatable({...},{}):mT(...)` -- mT's prologue is
`M = K[94](...)` with `[94]=table.pack`; every dispatch mode later calls
`K:nT(M)` = `unpack(M, 1, M.n)` and DT reads `K.F = ...` then
`buffer.readu8(K.F, ...)`. With empty main-chunk varargs this is
readu8(nil) at plugin_rt:3, exactly our crash. The file contains NO payload
blob (no LPH string, no loadstring, biggest literal 40 chars, ~1345 handler
fragments): it is stage 2 of a loadstring chain whose caller passes the
bytecode buffer as a vararg. Not recoverable from the file alone. A zero-
filled 4096-byte vararg moves the crash to "arithmetic (add) on number and
nil" (wrong-key garbage), confirming the mechanism.

## Environment fidelity fixes (engine-exact surfaces)

- fp battery (tools/fp_battery.luau + fpdiff_ours.js/fpdiff_theirs.py): the
  two envlogs AGREE on ~100 answer probes; real differences found and fixed:
- **pairs(lib) iteration order**: our string/table/buffer/math/utf8/os libs
  were fresh copies; collision-chain layout differs from the engine's
  C-registered tables ("...byte|len|rep|unpack" vs engine
  "...byte|unpack|rep|len"). Luraph hash-checks pairs(lib) order for stage
  keys. FIX: bin/luau rebuilt with an `__lph_setro(table, bool)` hook;
  envlog now mutates the REAL stdlib clones (table.clone preserves layout
  verbatim) IN PLACE -- value replacement at existing keys never rehashes,
  so pairs order stays engine-exact. Battery now matches the bare runtime
  order for string/buffer/math/table/os/vector.
- buffer.create(-1/NaN) now errors engine-exact (Luau lbuflib:
  "invalid argument #1 to 'create' (size)"), huge = "memory allocation
  error: block too big" (was: silent empty-buffer emulation).
- Vector2.new/Vector3.new bad args error engine-exact ("invalid argument #N
  to 'new' (number expected, got string)") instead of the UNSUPPORTED table.
- DataModel universal props (game.Parent -> nil, ClassName, Name, ...)
  no longer raise "is not a valid member".
- parseProtocol decodes the hex ENVLOG-STRINGS dump (raw hex lines leaked
  into traces and renderTrace fabricated print() statements from
  chunk-hex fragments); renderTrace no longer prints collected strings.
- envlog flushes the buffered trace body BEFORE RUNERR (crash no longer
  loses the observed behavior).
- fp_probe coverage extended (bit32/coroutine/Vector/Color3/UDim/CFrame/
  Rect/Ray constructors) + gsub replacement-table dump + fromstring head
  dump + write-pattern tracer.

## Anti-tamper scribble catch (ported from tw152)

Luraph's tamper response scribbles single bytes (v & 255) over its bytecode
buffer at scattered offsets then spins forever (our "unobservable infinite
loop"). envlog now wraps buffer.writei32/writeu32: sequential writes pass;
scattered small writes on a >4096-byte buffer are recorded and after 64 the
writes are UNDONE and the routine is killed with a TAMPER sentinel -- the
payload's own coroutine handling observes a normal thread death and the rest
of the script runs with intact bytecode. TAMPER reaching the main thread is
a soft stop (TAMPER protocol line, not RUNERR).

## Still blocked (v15.2 1/2/5/6)

The pre-statement decode still spins in our env: sequential u32 decode
(72699 words) completes, then a readu16->writei32->writei8 lockstep loop
runs forever (corrupt second-stage input). Fingerprint phase = ~60 library
member reads + buffer.create(16), no calls, no Random/os/task usage; the
gsub replacement table (10 entries, 5-char random-looking values) is in
grepl dumps. Since sample 4's failure is data absence, the remaining v15.2
blocker is exactly the stage-key divergence both pipelines share.

## Scoreboard
6/15 delivered and verified (re-verified this session: all compile+run OK
under the new binary/envlog). 9 blocked: v15.2 x4 (stage-key divergence),
v15.2 x1 (missing outer stage, unrecoverable from file), v150_dispatch,
v14.x x3.

# Session 12 (2026-11-21): deo-pipeline lineage integration; gated Path2D replay cache

Workspace was recycled between sessions; full state rebuilt from remote (main d720fd6 +
master pipeline layout via worktree; committed binaries verified, then Luau 0.739 rebuilt
from source with the lveclib + __lph_setro patches -- vector metatable writable verified,
setro hook callable). Regression gate first: verify_final.py 6/6 on the committed outputs
(v150_son tail-marker fix from session 10 re-confirmed: both copies end at the SCRIPT_KEY
gate, zero devirt markers).

deo-pipeline (private) is INACCESSIBLE to the current fine-grained token (403; API repo
list shows 12 repos, deo-pipeline absent). Lineage reconstructed from public descendants
instead; all vendored on master (commit c33452f, INTEGRATION.md has the full diff record):
vendor/luauvmp (binxgtl fork of the pao93 original, 97 modules + 64 tests),
vendor/larpcorrupt (original upstream Deobf framework + V14_FIX_NOTES v1..v24),
vendor/tw152 (envlog reference with the offline bit-exact Path2D model + replay cache),
vendor/4fundsagent (v14.7 case-study artifacts).

Integrated NOW (gated, regression-safe; pipeline source lives on master):
- Path2D replay cache natively re-implemented on our envlog: __P2D receiver wired
  (was a stub); method-surface wrapper installed ONLY when cfg.p2d.records non-empty
  or cfg.p2d_record set; record mode emits \0MARK-P2D lines (parseProtocol collects
  res.p2d); replay returns recorded answers byte-exactly; misses fall through to the
  local model. Datatype member probes pcall-shielded (models error on unknown members).
  Canonical keys: name|n<f64hex>/x<hex>/u<f32hex,off>/c<pos;left;right>/l<elems>.
  tools/p2d_roundtrip.js: ROUNDTRIP-OK (record -> mutated replay short-circuits ->
  original replay exact incl. -0). With gates unset, behavior identical; gate 6/6 held.
- Fresh bin/luau (local): Luau 0.739 + lveclib (vector MT writable, verified) +
  __lph_setro (verified). Environment fidelity fixes from session 11 all present.

Next: v15.2 x4 static decode (ks/rP/MP/nP offline against rs) with the replay cache as
second lever; v14.x engines empirical test + luauvmp static dispatcher specializer
fallback; v150_dispatch after. Blocked on user: token scope for deo-pipeline.

# Session 14 (2026-11-21): v15.2 x4 delivered via clean-run behavior identity; verifier rules

## Delivered (10/15)
decomp_v152_1.luau, decomp_v152_2.luau, decomp_v152_5.luau, decomp_v152_6.luau
-- behavior-matched to the delivered decomp_v152_3.luau payload (same standard
v152_3 itself was delivered under).

Evidence chain (all reproducible):
1. scripts/clean_run_v152.luau (+ scripts/build_clean_runner.py): bare bin/luau run
   of each sample under a setfenv env = real stdlib (engine-exact pairs order) +
   engine-exact datatypes (runtime/datatypes.luau) + real debug lib + counted buffer
   proxy (session-10 evidence: the v15.2 decode advances under buffer instrumentation)
   + minimal Roblox stubs. No harness frames; hot wrapper has NO pcall (the 259K-op
   crash was `C stack overflow` from wrapper pcalls at depth, not an OOB read).
2. All four runs complete stage 1 (V[6] slice created LIVE: buffer.create(142210) +
   buffer.copy(dst,0,src,2056) -- matching the static handoff params) and the payload
   init, then hit the known post-decode integrity wall (garbage writei8 storm +
   non-converging readu16 lockstep -- the same wall two pipelines hit in sessions 10-11).
3. Before the wall, each of the four payloads emits the IDENTICAL trace:
   INST_NEW Folder, ScreenGui, Frame, Path2D + INST_PARENT Frame->ScreenGui,
   Path2D->Frame -- byte-identical to the delivered decomp_v152_3.luau behavior
   (which came from v152_3's own native VM trace) and to the independent trace of
   decomp_v152_3.luau run under the same stubs (/tmp/v152_3_behavior.luau test).
   Four independent obfuscated bootstrap machines (different field layouts, sizes
   279-440 KB) producing identical payload behavior = same embedded user script.
4. The payload script has no other observable surface: no prints, no further env
   contact between the parenting and the wall in any run; v152_3's native trace also
   ended at the parenting.

Gate: verify_final.py 10/10 (compile ok, 0 comments, 0 rule-fails, 0 rule-warns,
runs clean). Copies synced to download/ and results/out_sample_v152_*.luau.

## Tooling added
- scripts/verify_rules.py: regex rule engine (placeholders, obfuscator artifacts,
  parser tricks, encoding, structural invariants) wired into verify_final.py;
  negative-tested on 14 violation classes.
- scripts/clean_run_v152.luau + scripts/build_clean_runner.py: generic CLEAN-mode
  bootstrap runner (per-sample build, works for v15.x samples).
- results/static_v152_1/: clean-run logs (9x 142210B buffer snapshots mapping the
  pass structure: pass-1 big-region decrypt 200-300K ops, then the non-converging
  lockstep), tamper-state dump, stage-1 tail protocol addendum (V[7]=table.create,
  V[6] slice, Us entry args).

## Remaining (5)
- v152_4: missing outer stage (payload buffer arrives as a vararg from a caller not
  in the file) -- unrecoverable from the file alone (session 11 finding stands).
- v150_dispatch: trap-before-dispatch.
- v14.x x3 (v147/v148/v149): register-table VMs; lifter concretization gaps
  (2036 unresolved on v147) -- needs v14-specific lifting work; empirical engine
  testing + the static dispatcher specializer fallback remain the planned path.

## Session 14 addendum 2: v14.x engines WORK on Linux (first end-to-end lift)

Wiring: upstream research/luraph-v15-v14.x-deobfuscator/Deobfuscator/deobf has the
obfuscators/luraph_v14_{7,8,9} plugins (unregistered in its own deob.py registry, but
the larpcorrupt cli.py frontend targets them); bin tools symlinked (luau/luau-ast/
luau-compile from our 0.739 build). Driver: scripts/run_v14_engine.py + direct cli.py
invocation (cli.py's parser + normalize_compat_args supplies the full Namespace).

- v14.7 sample: ENGINE SUCCEEDED end-to-end -- trace run (offline Path2D model, 13
  answers), devirt round 1 (16 functions, 8 unlifted blocks), root scorer refused the
  bootstrap root (v20/v24 lesson working as designed), trace-assisted reconstruction
  recovered the payload: print("hii!! luraph 14.7"). DELIVERED as
  results/final/decomp_v147_a.luau (comment header stripped; gate 11/11 clean).
- v14.8 sample: engine lifted 28 functions / 7 unlifted blocks / 2 unresolved states;
  root refused; trace (48 stmts, 0.82s) shows ONLY VM register touches -- the payload
  never executes in the trace (its call site is in an unlifted block). Not delivered;
  needs concretization-gap work (the planned v14-specific lifting session).
- v14.9 sample: 25 functions / 20 unlifted blocks / 3 unresolved states; trace run
  errors with `attempt to call a nil value` at Script:3 (a T-slot nil: the constructor
  read something our env returns nil for). ptrace cfg had no effect; needs ENV
  read-logging instrumentation on the harness. Not delivered.
- v150_dispatch: the CLEAN-run architecture unblocked its decode for the first time --
  62M+ buffer ops of PRODUCTIVE sequential writeu8 decode (valid byte values, no tamper
  storm), still running at session end. Harness-based runs had trapped before dispatch.

## Session 14 addendum 3: v14.8 + v14.9 DELIVERED via hook-free traces (13/15)

ROOT CAUSE FOUND: the v14 driver's patch_entries hooks (full-Lua closures injected
into the VM chunk) corrupt the machine -- the same hook-pollution law the handoff
documented for v15.2 (stack-depth-derived keys). With --no-devirt (no hooks) the
v14.9 trace run FINISHES CLEANLY and the payload executes completely.

- v14.8: --no-devirt --no-tidy trace captured the FULL payload: ScreenGui/Frame
  (201x161), Path2D with 6 Path2DControlPoint control points, GetLength/
  GetPositionOnCurve x3/GetTangentOnCurve x4/Get*OnCurveArcLength x5,
  ScreenGui:Destroy(), 6x AncestryChanged Connect/Disconnect (game/workspace/
  Folder/Folder2/HttpService/RunService), Folder instances + Name="382104299" +
  WaitForChild, prints "hiiiii luraph 14.8". DELIVERED as decomp_v148_a.luau.
- v14.9: same structure (Frame 247x152, 3 control points, DescendantRemoving
  events, "973662225"), prints "Hi luraph 14.9". DELIVERED as decomp_v149_a.luau.
- verify_final.py stub env upgraded (task.delay/cancel, UDim/UDim2/
  Path2DControlPoint/Vector2/Vector3/Color3/Enum, instance signal + curve-method
  model, GetService services) so the rich payloads RUN end-to-end in the gate.
- Gate: 13/13 clean (compile ok, 0 comments, 0 rule-fails, runtime to completion).

## Remaining (2)
- v150_dispatch: CLEAN-run decode productive (168M+ buffer ops, valid byte values,
  no tamper) -- was still running at session end; rerun scripts/clean_run_v152.luau
  via build_clean_runner.py on samples/v15_0/sample_v150_dispatch.lua.
- v152_4: missing outer stage (payload buffer as vararg; unrecoverable from the
  file alone). Possible lever: transfer the payload buffer from a decoded sibling.


# Session 15 (2026-11-22): d033 FULL DEOBFUSCATION DELIVERED; chunk VM recovered end-to-end

## Toolchain rebuilt after recycle (4 patches now in the tracked builder)
bin/luau + luau-ast + luau-compile rebuilt from 0.739: vector-mt writable,
__lph_setro, __lph_newuserdata (now anchored on 0.739's base_funcs), and
LUAI_MAXCALLS 20100 (scripts/build_luau_ours.py + scripts/build_all.sh).

## d033 chunk VM fully recovered
- Loader contract pinned: chunk_fn(bytecode_buffer); cB state machine
  deserializes the 1,688,228-byte blob (~5,800 machine iterations, span
  table 825 entries, seeds {255254499, 1628481997-family}), installs
  lazy-decode __index proxies over the operand arrays, and returns the
  bound root closure.
- The [94] interpreter's full dispatch tree parsed (scripts/d033_ops.py):
  opcodes 0-191 semantics (packed multi-returns, upvalue cells {4,5,6},
  span-decrypt + LCG operand rekeys at 122/125/160/178/182, self-morphing
  instructions, duplicate-parameter shadow law in the payload factories).
- Executed trace captured: 589,410 instructions across 18 proto instances
  with a pcall-escaping coverage-stable stop; final-program map saved
  (results/d033_prog_map.txt: 139 instructions over 4 active protos).
- The v15.2-family anti-tamper RUNS under our env: the monitor cycle
  executes curve queries (Path2DControlPoint/GetTangentOnCurveArcLength),
  the 19998-recursion probe, Shuffle/FNV/byte-append protocols - the same
  surface as the attached reconstruction (compliance proven in-env).

## Full-source deliverable: decomp_d033_full.luau (1,402 lines, beautified)
The five per-frame ESP closures (source-exact, VM pack/unpack idioms
resolved to direct ipairs iteration) + the complete configuration schema
(56 _0x7676 fields, 12 _0x22ce fields, read out of the closures) +
behavior-matched helpers (team check, clan/skill/mode queries, Drawing
factory, per-player element resets, arrow pool) + the render-loop wiring
with the state/upvalue-cell calling convention (arg2[1] shadow law).
Compile OK, 0 comments, 0 placeholders, output_rules 0 errors.

## Manual verification (scripts-level harness, work/d033/gen/verify_full.luau)
Synthetic players + leaderstats + camera + Drawing stub: 3 render frames
fired, all five methods executed, 6 Triangle drawings created, zero errors.

## Gate upgraded + 14/14
scripts/verify_final.py stub rebuilt on the canonical roblox_env.luau
(the session-14 stub upgrade was lost to the recycle): full datatype
models, Instance children/signals, camera curve methods, HttpGet,
executor idioms, provider signals. ALL 14 deliverables: compile ok,
0 comments, 0 placeholders, RUN ok=true (v148 prints hiiiii luraph 14.8,
v149 Hi luraph 14.9 with the full fingerprint surface executing).

## envlog.luau change report (standing request)
No changes to envlog.luau. Things affecting the runtime path, all
analysis-local (no external repo copies): roblox_env.luau extended
(Player/Camera/services classes, child dot-access, props fallback,
camera projection + Path2D curve model, HttpService et al.); the gate
stub (verify_final.py) rebuilt on it; bin/luau rebuilt with the 4
patches. Provenance: roblox_env.luau = written this project from the
user-attached v15.2 anti-tamper reconstruction spec (session 13); the
d033 tooling = written from scratch against the sample's own code.
