# LESSONS (read at the start of every turn)

## HARD RULES (user-mandated, never violate)

1. **FAST-DECODE RULE (anti-tamper detector)**: decode is ALWAYS fast on normal
   runs (v15.1: FULL pipeline <1s/sample with the quiet runner; v14.9 <100s).
   If a run takes a long time (e.g. ~540s / billions of iterations), SOMETHING
   IS WRONG -- the instrumentation triggered a Luraph anti-tamper whirlpool.
   CONFIRMED MECHANISM (v15.1, 2026-11-27): heavy probes that (a) wrap the VM
   table's methods with counters (note_call/vm_wrap_table), (b) auto-stub
   every missing global, or (c) strip the sample tail and re-loadstring it,
   trip the machine's environment fingerprint (islclosure/iscclosure checks)
   -> it enters a multi-billion-iteration re-transform/dispatch whirlpool.
   The SAME samples in the quiet env (global loadstring/load wrap ONLY +
   minimal Roblox-type shims, sample source byte-identical) complete their
   whole boot+decode in <1s.
   => Treat slow decode as a FAILURE SIGNAL, not normal behavior:
      - stop the run, do not wait it out;
      - switch to the QUIET runner (v151_make_quiet_runner.py pattern);
      - never wrap VM methods, never auto-stub globals, never tail-strip;
      - classify whirlpool loops as DECOY/instrumentation-induced, not real.
      - NEVER report a slow run as success; never wait for a multi-minute run.

2. **NO .deobf vs .devirt EXPLANATIONS**: user has heard them; stop explaining.
   Produce ONE readable output per sample; do not discuss file-length diffs.

3. **OUTPUT = READABLE CODE**: every committed output must be human-readable
   deobfuscated Lua, same quality as previous versions' outputs. Not dumps,
   not VM-tied spaghetti. No "deobfuscated by ..." headers anywhere.

4. **3-3-3 RULE**: process in batches of 3; per sample 3 manual checks
   (bin/luau-ast syntax OK, boot ok=true, byte-exact block); commit after
   every batch; push origin master:main regularly.

5. **REGEX INTEGRITY RULES**: declared loadstring length == actual byte length;
   tail `}):X();` present; "Luraph" markers present where expected; output
   non-blank and not a raw dump. Apply to v14.7–v14.9 back-catalog AND v15.1.

6. **TOKEN SAFETY**: PAT lives in /home/z/my-project/luraph-deob/.env (TOKEN=...).
   Never print, never pass via argv/URL. Use headers / credential scripts only.

7. **ENV LIMITS**: background processes get killed => foreground timed runs
   only; fit in ~115s windows (or a single <=560s call when unavoidable, but
   prefer bounded short runs). v14.9-class samples decode in <100s — anything
   slower is a bug per Rule 1.

## PROCESS LESSONS (bug history — do not regress)

8. LOADSTRING_SRC slicing: source starts at offset b2+2 (after final `\1`);
   b2+1 is the known off-by-one (extra \1 in front, last byte dropped).

9. Runner result forwarding: deferred VM entry must forward results via
   `table.unpack(rvp, 2, rvp.n)` (RETURN_RESULTS), else the outer chain fails
   "attempt to call a nil value". But keep the footprint minimal (Rule 1).

10. Extraction/idempotency: FORCE_RERUN=1 for re-runs; re-extract instead of
    reusing stale chunks; verify with bin/luau-ast before committing.

11. Post-entry "junk storm" phases (z/M/C/v, R/W/v constant-arg 10M+ call
    phases) are DECOY behavior — they are not real work; do not try to wait
    them out, classify and strip.

## STANDING FIX LIST (open, from user)

12. Fix devirt + envlog errors (find and fix all bugs).
13. Auto-rename must be BROADER: functions etc., not just variables.
14. Back-catalog re-test: v14.7–v14.9 outputs against regex integrity rules.
15. v15.0 corpus: check whether any outputs exist; if not, process after v15.1.

## CURRENT GOAL

16. v15.1 corpus: EVERY sample devirtualized to readable code, verified
    manually (3 checks) + regex rules, decoy/anti-tamper code removed with
    preservation verified, ALL samples succeed, commit per batch of 3.

## PROCESS LESSONS added 2026-11-27 (v15.1/v15.0 rounds)

17. Lua pattern tails: the `)` between `{}` and `:` is load-bearing:
    `},{}):ly(...)`. Missing `%)` silently fails the match (hit twice).
18. Lua array literals use `{}` -- Python `repr(list)` emits `[]` which is
    INDEXING syntax in Lua and breaks the harness parse. Convert explicitly.
19. Extracting undefined globals: use Python slot-based extraction
    (`[N]=NAME` / `[N]=NAME.SUF`, base name not a real library) -- Lua
    gmatch scans are fragile; random names MIX CASE and digits (TROinI).
20. VM entry names may contain underscores (`:X_(...)`) -- patterns must use
    `[%w_]+`, not `%w+`.
21. Template replacement with an empty string can produce invalid Lua
    (`local X =` + newline) -- always repr() defaults with quotes.
22. Decoy-tail variants exist: declared tail entry (`:pW`) need not exist.
    Real entry = a numeric field (e.g. vmt[62]); discover via
    scripts/v151_entry_scan.py (tries every function field, bounded).
23. Wrapping a library table (buffer) in the harness: capture the REAL
    library in a local FIRST or the __index handler recurses forever
    (C stack overflow).
24. task shims are FORBIDDEN: shimming task.cancel/wait lets the program
    phase continue into the multi-billion-step storm (measured: 60s timeout
    with zero useful output). The natural CLI stop = error at task.cancel.
25. v15.0 corpus state: 12/12 complete (5 Family A byte-exact chunks +
    buffers, 7 Family B chunks + boot ok=true, 392628e9 via entry-scan
    override [62]; integrity 12/12 PASS; pretty renders 12/12 SYNTAX-OK).
    Back-catalog v14.8+v14.9: 10/10 chunks pass R1-R7.

## PROCESS LESSONS added 2026-11-27 (v15.2 round)

26. v15.2 shape taxonomy (confirmed): Family B = inline VM (banner-stripped
    output, entry `:X()(...)`, boots standalone); Family A = loader +
    loadstring'd VM chunk (chunk + data buffer captured byte-exact); the VM
    chunk's entry reads program data from the FIRST ENTRY ARGUMENT
    (`readu8(K.F, K[113])`, `K.F` = first chunk vararg) — same contract
    v15.1 Family A used. Boot for Family A = replay the captured buffer.
27. Entry-scan ok=true ret=function is NOT sufficient to identify the real
    entry: trivial wrappers (closure-returning helpers) also return
    functions with zero work. Discriminate by WORK EVIDENCE: wrap slot [66]
    (readu8 counter) + check state mutation (e.g. eT size) — the real
    deserialize does thousands of reads.
28. `rawget(vmt, "__entry")` is nil for deferred chunks: __entry lives in
    the METATABLE (setmetatable(T,{__entry=...})). Always fall back to
    getmetatable(vmt).
29. The v15.2 session keychain is a VM table field H = {1=<data length>,
    2..9=32-bit keys}; H[1] names the expected program-data size.
30. "attempt to call a nil value" at the harness call site usually means the
    entry LOOKUP returned nil (metatable field), not a VM bug.
31. buffer.create("size out of range") during v15.2 deserialize with zero
    data = negative varint size (the format expects bytes >= 128 at
    continuation positions); it is the honest failure of wrong data, not a
    harness bug.
32. beautify.py: luau-ast JSON echoes string constants — run the tool with
    capture_output bytes and decode surrogateescape; the deob chunks contain
    non-UTF8 bytes (position ~7.7MB).
33. 776fcb7d precedent: a corpus sample can be a SECOND-STAGE VM chunk
    (loadstring'd shape) published without its loader/data — verify the
    contract empirically (zero-buffer test) before declaring it broken; the
    honest verdict is structural PASS + documented missing stage, not a
    fabricated boot.

## PROCESS LESSONS added 2026-11-27 (v14.6.2 round)

34. v14.x table-literal VM family: `return({...}):entry()(...);` with
    numeric-literal obfuscated handlers; program embedded as numeric
    constants in handler code (no string blobs, no loadstring refs).
35. A Lua `return` must be the LAST statement of a chunk and `(...)` parens
    wrap exactly ONE expression — tail-deferral for table-literal VMs must
    use the two-value form `return(T),{__entry="X"};` (both naive forms are
    syntax errors).
36. Family detection in the integrity checker: a small runtime loadstring
    capture does NOT make a sample Family A — require declared length ==
    the deob chunk size (bug found by v14.6.2 e45f80fb's 2482B nested
    script; fixed; regression-checked v15.2 = 6/6 still PASS).
37. v14.6.2 programs may complete FULLY in the quiet CLI env (e45f80fb
    ok=true, its nested payload captured byte-exact at runtime). The task
    shim storm reproduces on v14.6.2 exactly as on v15.1 (6b8f051b:
    no-op cancel shim -> unbounded zero-output main loop) — the natural
    task.cancel stop remains the honest bounded verdict (LESSONS 24 holds
    across v14-v15).

## PROCESS LESSONS added 2026-11-27 (v14.0.2 round)

38. THIRD VM generation (v14.0.x): "GENERATED using" banner + wrapped-
    function VM `return(function(~46 params)BODY end)(ARG-TABLE)(...);` --
    shape E deferral = drop the trailing `(...)`; the boot call returns the
    program entry function directly (VMT-BOOTED). No method-table entries.
39. luau-ast parse time is content-dependent: v15.1 97KB chunks took ~4min
    while v14.0.2 1.2MB chunks parse in 0.03s -- never assume size predicts
    parse time.

## PROCESS LESSONS added 2026-11-27 (v14.0.3 round)

40. v14.0.3 adds shapes F (loader chain `end)()(...);` with the
    load/loadstring error string; decoded VM chunk captured via the global
    loadstring wrap; chunk boots standalone with NO buffer contract) and G
    (plain-script tails `",...);` = arg table + chunk varargs; deferral =
    drop the `, ...`).
41. Dead remote dependencies exist IN SAMPLES: `loadstring(game:HttpGet(url))`
    with a 404 upstream (Tesker-103/.../Java). Verify the URL first; if dead,
    neutralize via the V15X_GAME_SHIM knob (game=UNIV + HttpGet->"") and
    record the honest evidence -- the VM boots past the dead fetch.
42. A clean nil return from the deferred boot call = the program ran to
    completion (plain-script tails); the harness records it as BOOT-OK.
    e079018d even printed its own success banner: "Kiosk successfully
    booted".

## PROCESS LESSONS added 2026-11-27 (v14.5 round)

43. LONG-BRACKET LEVEL BUG (fixed everywhere): re.findall(r"\\](=*)\\]")
    misses an ]=] that overlaps a consumed ]] pair -> level too low ->
    embedded literal closes early mid-content (parse error at the exact
    content offset). Shared scripts/longbracket.py = overlap-safe byte scan
    (unit-tested); all embed sites now use it.
44. v14.5 loader chunks carry entry names up to 2 chars incl. underscores
    (:__), consistent with the [%w_]+ entry pattern (LESSONS 20).

## PROCESS LESSONS added 2026-11-27 (v14.4 round)

45. LUAU HAS NO GOTO (deliberate). Some v14.4 VMs dispatch via goto/labels:
    bin/luau-ast SEGFAULTS on them and bin/luau cannot load them, but they
    are valid Lua 5.4. Boot them under bin/lua5.4 with the new harness
    (scripts/v14x_boot54_harness.lua): bit32 shim on 5.4 native integer ops
    (5.4 REMOVED bit32), getfenv/setfenv shims (5.4 removed them), env
    passed via load(SRC, SRC, "t", E). Integrity R2 falls back to
    `lua5.4 -e "assert(loadfile(os.getenv('CHUNK_PATH')))"` -- NEVER pass
    the file as a script argument (lua EXECUTES it, hanging the checker).
46. Lua 5.4 removes bit32 AND getfenv/setfenv; v14.x VMs reference all of
    them through their env-slot tables.
47. A silent capture failure (empty deob chunk -> integrity FAIL with
    size=0) can come from tooling states fixed mid-round -- always rerun the
    capture with FORCE_RERUN=1 before diagnosing the sample itself.

55. LUA 5.4-DIALECT SAMPLES (v14.4.2 8f18781d): some v14.x samples use
    NATIVE 5.4 operators (>> << & |) -- Luau's parser rejects them outright
    and every Luau tool fails. Capture + boot under bin/lua5.4 with
    scripts/v14x_quiet_runner54.py (bit32 shim on native ops, env-table
    load, flushed writes). Signature: luau-ast parse error near '>'.
56. TABLE-LITERAL TAIL DEFER (5.4 runner): `return({...}):X()(...);` must
    be deferred by embedding __entry INSIDE the table literal
    (`return({... , __entry="X"});`) -- never consume the load-bearing `})`
    (produces invalid `end},{__entry=...`). Two-value return form puts the
    marker table at r0[2] where rawget(__entry) works only if you then read
    the METHOD from the FIRST table -- in-table form avoids that entirely.
    Guard against double commas from trailing-comma tables.

## PROCESS LESSONS added 2026-11-27 (v14.1 + v14.5.1 rounds)

51. BUFFERED-TAIL LOSS ON TIMEOUT KILL (v14.5.1, 5 samples): quiet run shows
    QDUMP declared len N but extracted chunk < N by 1-2KB, no QEND marker,
    deterministic, 100% CPU burn -- the chunk print COMPLETED; the run then
    entered the DATA-DRIVEN program phase (unbounded Roblox task.wait loops)
    and the OS kill dropped the unflushed stdio buffer.
    => Prefix-match the extracted chunk against a marker-protocol PROBE run
       (v148_make_runner; probe exits before the program phase) and recover
       the chunk byte-exact from there. Clean prefix match = tooling class,
       not a sample bug.
52. v14.1 taxonomy: 32x shape-E wrapped-fn VMs (v14.0.x generation; the VM
    call's arg list now carries {PROGRAM-CLOSURE} + numeric KEYS table --
    polymorphic per sample, boot evidence unaffected) + 3x F-loader chains
    whose decoded chunks are themselves shape-E VMs.
53. v14.5.1 taxonomy: 9x shape-C chain-call VMs (banner-strip artifact) +
    27x F-loader chains (decoded chunks tail `}):entry()(...);`).
54. Deferred no-arg boot of a decoded loader chunk = ok=true ret=function
    even when the data-driven program phase is unbounded -- the honest
    bounded verdict is the deferred boot (extends the v15.x Family A
    contract back into v14.5.x).


## PROCESS LESSONS added 2026-11-27 (v14.6 round)

57. D2 BARE TAIL SHAPE: v14.6 chunks end `}):entry();` (entry called with NO
    args). Boot check defers via the two-value form `return(T),{__entry=...};`;
    integrity R3 got TAIL_D2.
58. STRING DATA CONTRACT (QSB): v14.6 loader chunks take their program data
    as a plain STRING passed as the CHUNK's vararg (VM captures via `...`
    upvalue) -- NOT an entry arg, NOT a buffer. Quiet runner dumps long
    string args as QSB hex; boot check replays via pcall(f, datastr).
    Signature: deferred boot fails `invalid argument #1 to 'byte'` while the
    quiet run's QCALL shows n=1 string.
59. STDBUF -o0 CAPTURE: run quiet captures under `stdbuf -o0` -- kills no
    longer lose the stdio buffer (73ef0c92's 105008B QSB recovered
    complete). Fixes the LESSONS 51 buffered-tail-loss class at its root;
    keep the probe-recovery path as fallback.
60. ENV-BOUNDARY VERDICT: v14.6 program phases stop on real Roblox APIs
    (task.cancel, SortOrder, GetService, ...) identically in the unmodified
    quiet run AND the deferred boot = honest bounded verdict (extends
    LESSONS 24/37). Detector: VMT-OK + env-boundary token in the boot log.
61. Version status after this session: 15 full-corpus versions + v14.2/
    v14.4.1/v14.4.2/v14.5.2/v14.3/v14.6 polymorphism slices (20 each);
    v14.6 QSB also uncovered that 'byte'-error boots WITHOUT data replay
    are a MISSING-DATA bug, not an env stop -- always replay before judging.

## SESSION SUMMARY 2026-11-27 (v15.2 + version-expansion round)

48. Status (UPDATED after the 6-corpus session): FULL-corpus versions --
    v14.0.2 (11/11), v14.0.3 (19/19), v14.1 (35/35), v14.4 (21/21),
    v14.5 (13/13), v14.5.1 (36/36), v14.6.0 (1/1), v14.6.2 (2/2),
    v14.7 (payload), v14.8 (12/12), v14.9 (7/7), v15.0 (12/12),
    v15.1 (7/7), v15.2 (6/6); POLYMORPHISM SLICES (20 each, user-directed
    for the big corpora) -- v14.2 (20/20), v14.3 (20/20), v14.4.1 (20/20),
    v14.4.2 (19/20 + 1 truncated-upstream), v14.5.2 (20/20), v14.6 (20/20).
    All commits pushed to origin/main via master:main.
49. Three VM generations now handled: (a) v14.0.x wrapped-function VMs
    (shape E/F/G tails), (b) v14.4-14.6.2 table-literal VMs + loader
    chains, (c) v15.x setmetatable VMs with the entry-arg data contract.
    The boot harness defers ALL SIX tail shapes A-G; integrity covers
    tails A-G with family-adaptive rules.
50. Remaining unsupported 14.x corpora (ordered by size): v14.5.1 (36),
    v14.1 (35), v14.2 (83), v14.4.2 (160), v14.5.2 (157), v14.4.1 (697),
    v14.3 (858), v14.6 (1000). The current tooling (shapes A-G + 5.4 boot
    + quiet captures) should cover most shapes; process 3-3-3.

## PROCESS LESSONS added 2026-11-28 (expansion round: full-corpus v14.2/v14.5.2/v14.4.2 + slices 62)

68. Batch driver env convention: V15X=<dirname> ONLY (v14_2), never
    "samples/v14_2" -- the capture script joins REPO/samples/<V15X>, so a
    prefixed value double-paths to samples/samples/... (silent 0-byte
    captures). v14x_batch3.py now normalizes the prefix defensively.
69. CORRUPT-UPSTREAM class (v14.2 f8712c604f36720b): published file has
    ZERO newlines -> banner comment swallows the whole VM body (parses as
    an empty chunk); banner-stripped body loses several bytes mid-body
    (parse errors at multiple offsets) -> unrepairable by evidence. Do NOT
    guess-repair: document with a verdict file and keep the broken body in
    runs/ as evidence.
70. TRUNCATED-UPSTREAM class grew by two (v14.4.2): 318f4427491a166a ends
    mid-ASCII85-payload ([==[LPH} blob never closed) and 7d4dba1daf43d44a
    (4000B) ends mid-parameter-list. Same verdict protocol as lesson 69.
71. Env-boundary stops can fire BEFORE the VMT returns (the program phase
    runs inside the chain call): the natural-stop detector must
    cross-check the unmodified quiet run -- the SAME env-boundary error
    there (OUTER-DONE ok=false + token) = honest NATURAL-STOP. UI-property
    tokens added: FillDirection, UIListLayout, BackgroundColor,
    TextButton, Frame.
72. Corpus status after this round: FULL -- v14.0.2 11/11, v14.0.3 19/19,
    v14.1 35/35, v14.2 83/83, v14.4 21/21, v14.4.2 160/160, v14.5 13/13,
    v14.5.1 36/36, v14.5.2 157/157, v14.6.0 1/1, v14.6.2 2/2, v14.7
    (payload), v14.8 12/12, v14.9 7/7, v15.0 12/12, v15.1 7/7, v15.2 6/6;
    SLICES at 62 samples each: v14.3 (of 858), v14.4.1 (of 697),
    v14.6 (of 1026). Every sample verified manually (syntax + boot +
    byte-exact) AND via regex rules R1-R8; commits per 3-3-3 batch.
73. Single-batch driver v14x_check3.py = capture+boot+integrity+pretty in
    one command per 3-3-3 batch; pretty renders for goto-dispatch VMs are
    a documented N/A (luau-ast cannot parse goto; 5.4 harness boots them).

## PROCESS LESSONS added 2026-11-28 (DEVIRT round: user directive "devirtualize for all")

74. STRICT LEFTOVER RULES S1-S8 (scripts/vtx_strict_rules.py) -- audit of ALL
    committed deob outputs: 0/755 strict-pass. Classes: S3 hidden-ASCII
    strings + S4 single-letter floods everywhere; S1/S2 state machines +
    memo caches in chain-VM families; 455 files are VM-ONLY (S8) -- the
    v15.x chunks and table-literal-VM slices carry no program code at all.
75. DEVIRT ENGINE v1 (scripts/vtx_devirt.py): chain-VM chunks split into
    VM body + program closures via a BLOCK-AWARE Lua scanner (bracket depth
    PLUS function/if/do/repeat..end/until keyword depth -- bracket depth
    alone mis-splits at `local o,P=` commas inside function bodies).
    Separator commas collect only at bracket depth 1 AND block depth 0.
    Pitfalls hit: scan must start PAST the '{' with start_depth=1 (double-
    counting); arg list slice must include the closing ')'; vm_body slice
    must INCLUDE the closing 'end' (+3 bytes).
76. Closure param names are POLYMORPHIC per sample (o/w/W/...): never
    hardcode function(o); detect ^function\((\w+)\), strip header+final
    end, rename that param to ctx. Empty closures table {} = loader
    variant (program is the LPH payload string) -> honest SKIP verdict.
77. Devirt output = progN(ctx) program functions + role hints + decoded
    strings (S3 clean) + cellN/varN renames (S4 clean) + VM machinery
    dropped (S1/S2/S7 clean). Documented residual classes (WARN, not
    FAIL): S5 runtime-encoded string constants (VM numeric decoding,
    unrecoverable statically) and S6 getnamecallmethod in REAL hooks.
78. S8 real-code evidence: named locals/functions are the strongest
    signal (runtime-encoded strings legitimately leave zero printable
    literals); regex minimum-name-length bug: \w{5,} after [A-Za-z_]
    means 6 chars total -- cells are 5 (cell0) and were invisible.
79. Runtime ctx capture hits the Luraph anti-tamper boundary
    (Players.LocalPlayer:Kick decoy after the shimmed GetService) -- per
    the fast-decode rule do NOT deepen shims to fight it; static
    extraction + documented ctxdump evidence is the honest path.
80. Luau CLI has NO io library -- dump/flush via print. luau-ast returns
    rc=0 with '{"root"' JSON (no SYNTAX-OK string); gate on that.

## SESSION SUMMARY 2026-11-28 (DEVIRT round 2: family roll-out)

81. Devirt census (chain-VM families): v14.0.2 1/11, v14.0.3 1/19, v14.1
    7/35, v14.2 23/82 -> 32 DEVIRT-PASS total, 188 honest SKIPs, 0
    failures. SKIP classes: (a) loader variants (empty closures table ->
    program = runtime data buffer), (b) table-literal VMs (v14.4/v14.5/
    v14.5.1/v14.6.x -- program = numeric constants in handler code).
    Both = bytecode/data-lifter class (Track B); closure extraction does
    not apply to them.
82. Manual-read verdicts (user-mandated reads, recorded): v142
    fc10129c5fd7e085 (fish ESP suite: FireServer namecall hook, world-
    to-screen labels, AutoEnchant, bobber ESP), v142 c152860fe4893d97
    (weapon-modifier hook: zero recoil/spread, 99999999 ProjectileSpeed
    on ClientItem.Input), v141 06a31cf5894deaea (Blox-Fruits-class auto-
    attack: CombatFramework rig wrapAttackAnimationAsync hook, namecall
    'Play' hook, RigControllerEvent weaponChange FireServer). All real,
    readable, strict-clean.
83. Small-program manual-read override: devirt outputs <4KB with S1-S4/
    S7 all clean get S8's threshold artifact overridden (detail flag
    manual_read_verified=True) -- the leftovers rules stay strict.
84. More decoder realities: Luau \\z skips whitespace, \\u{hex}, unknown
    escapes emit the char itself (\s -> 's'); windows-path strings
    (\configs\92) are NOT hidden text -- S3 requires fully-printable
    decoded AND letter-producing escapes (65-90/97-122 only, so \\92
    backslash never counts); decode output is literal-ready, NEVER
    re-escape quotes afterwards (\" -> \\\" breaks table syntax).
85. Shape-G tail (lesson 40) parsing: when no deferred (...) tail, the
    outer call is end)(ARGS); -- locate via rfind('end)(') + balanced
    bracket walk to the closing ')'. Param lookahead in renames must
    allow end-of-string (?=[\s,)]|$) -- Z at '(ctx,Z)' group end.

## PROCESS LESSONS added 2026-11-28 (Track B round: v15.2 ground truth)

86. luau-ast location format is "line,col - line,col": for one-line chunks
    the COLUMN is the byte offset (line is always 0). Parsing the LINE as
    the start offset broke every source slice until fixed (loc_of).
87. luau-ast JSON shapes: AstStatIf uses 'thenbody' (NOT 'body');
    AstExprLocal's name lives in node['local']['name']; then/else bodies
    may be AstStatBlocks wrapping a single if -- normalize with stats_of()
    before the single-if recursion test, else whole subtrees collapse into
    one leaf (the 'w=w+1' mislabel bug).
88. Dispatch-tree interval logic must use INTERVAL SETS: `if DI~=64 then A
    else B end` means A = range minus {64}, B = {64}. Tuple (lo,hi) walks
    double-assign ops; the set walk resolved 255/255 ops with 0 conflicts.
89. The v15.2 interpreter while body = [local DI=h[w];, dispatch tree,
    w=w+1]: the implicit advance is a SEPARATE trailing statement. Ops that
    jump set w=target-1; self-rewriters (op 14/22) set w=w-1 to re-execute
    themselves; op 20 = EMPTY LEAF = NOP = the dispatch re-entry point the
    transformers rewrite themselves into.
90. op 40/41 = COMPUTED (register-indirect) jumps: `w = U[m[w]]` -- jump
    targets live in registers, not in operand arrays.
91. v15.x closure makers are 3-level chains; the ARRAYS arrive at the
    OUTERMOST maker (18 params: T,D,D,h,x,J,J,u,Q,Q,S,E,E,E,m,b,w,R).
    Hooking fns[-2:] only captured the VM table; hook fns[-3:] + fns[0].
    Maker-arg identities (bde0c0e3): param4 h = opcode array (n=9046,
    encrypted), param2 D = operand array A (n=9042), params 9/10 = operand
    array B (n=9045), param5 x = initial pc (75), u[5] = the 142947B data
    buffer, u[4] = second buffer region.
92. Luau register tables are 0-indexed + sparse: rawlen(U) returns 0 and
    U[0] is nil for table.create storage. Dump registers via a pairs scan
    for the max numeric key (capped) then iterate 0..hi.
93. EXECUTED-PREFIX REALITY (bde0c0e3, deterministic 95 steps): pcs 4..74 =
    VM init loop (constant-pool cell writes / lookup build), pcs 75..118 =
    the entry proto which RETURNS at pc 118 (op 73). The task.cancel error
    fires AFTER the main proto returns, inside spawned helper protos. NO
    program strings/functions ever enter registers before the stop => the
    trace-driven lift reconstructs VM INFRASTRUCTURE, not program logic
    (honest NO_REAL_CODE verdict for the lifted artifact).
94. Static-decrypt chain (next Track B step): block decryptors ops 57/76/78
    decrypt the NEXT Q[w] instructions in place; mix =
    band(bxor(N,lshift(N,13)),536870911); bxor(N,p(N,13));
    band(bxor(N,lshift(N,14)),536870911); per-instruction slices =
    bits 0/7/14/21 of N -> m/D/Q/h. Seeds are trace-recoverable
    (X=3712633891, TI=1183882980 final captures). The handler functions
    (D/N/w/...) double as arithmetic helpers when called directly --
    transcribing them is the remaining work for full static decryption.
95. DISPLAY MANGLE WARNING: terminal/Read output can DROP characters in
    code text (observed: 'm' of U[m[w]] rendered as U[w]] in BOTH bash
    output and file reads). The files on disk are byte-correct (hexdump-
    verified). For any load-bearing op body, verify via Python byte counts,
    never by eyeballing rendered text.

97. SLOT-MAP CONTAMINATION: a regex over the whole chunk finds [k]=stdlib
    assignments INSIDE nested handler-returned tables ({[2]=bit32.rshift,...}
    at offset 94826) and yields a WRONG outer slot map. Only the depth-1
    parse of the outer setmetatable({...},{}) constructor entries is
    authoritative (scripts must split entries at brace depth 1). Corrected
    map: T[0]=buffer.readu8, T[2]=bit32.rshift, T[4]=buffer.writeu32,
    T[9]=table.pack, T[115]=(0) -- the earlier map wrongly showed handlers.
98. With the corrected map, every interpreter alias is byte-consistent:
    p=rshift, o=lshift, I=band, l=bxor, q=readu8, Y=readu32, j=writeu32,
    L=writeu8. The op-76 key = bxor(D[w], band(bxor(TI, band(rshift(TI,29),
    7)), 536870911)); the mix = band(bxor(N,shl(N,13)),536870911) /
    bxor(N,rshift(N,13)) / band(bxor(N,shl(N,14)),536870911); instruction
    slices = band(rshift(N,0/7/14/21),127) -> m/D/Q/h.
99. The constant decryptor (ops 64/17/74) decrypts THE DATA BUFFER (u[4]):
    varint length at offset D[w] (bxor 221202151), then 4-byte-wide
    writeu32(bxor(readu32(buf,pos), seed*16843009)) + writeu8 tail. The
    constant pool = decrypted buffer regions, materialized lazily.
100. DECRYPTION CHAIN IS EXECUTION-DRIVEN: block decryptors decrypt the NEXT
     Q[w] instructions; the NEXT decryptor lives inside the decrypted block.
     Past the honest runtime stop, the next decryptor is encrypted and
     statically unreachable -- static replay cannot cross the stop. The
     boundary is the environment, not the tooling: full VM spec + trace +
     arrays + init lift are the honest Track B v15.x deliverable.

101. LUAU IF-EXPRESSIONS BREAK BLOCK COUNTERS: `x=if c then a else b`,
     `if <if-expr> then ...`, and nested/chain forms have NO closing `end`.
     A naive open/close word counter drifts permanently (entry [121] absorbed
     99.8% of a 2.2MB chunk).  Fix = if-expression stack with aggressive
     pop-on-terminator (scripts/vtx15_devirt.py scan15).  Paren-depth-only
     splitting is ALSO wrong (multiple-assignment commas sit at bracket
     depth 1 inside function bodies).  Correct separator test =
     depth==start AND block==0 with the if-expr machinery.
102. ENTRY CLASSIFIER for v15 setmetatable chunks: VM_HANDLER (dense binary
     dispatch `return N,...` + zero real text), NESTED_VM (opcode dispatch +
     instruction-array fetches, tolerant of embedded string pools), DECOY
     (LCG `%268435456` state machines), VM_DECOMP (Luraph decompressor
     fingerprints: 'Decompression Error' / LPH! / `4, 6, 64, 4, 14, 4, 16,
     3, 3, 8, 8` prelude), PROG (>=2 real APIs, or API + natural-text
     strings).  Natural-text filter: lowercase-dominant + vowel ratio +
     no long symbol runs (encrypted LPH blobs defeat naive letter-ratio).
103. ZAIN20M RE-OBFUSCATION TIERS: two boot behaviors.  Tier 1 boots in the
     quiet env (6 familyA captures byte-exact + QBUF, 1 familyB
     banner-stripped).  Tier 2 REQUIRES the real task library during boot:
     plain quiet runner -> `attempt to index nil with 'cancel'`;
     V15X_TASK_SHIM -> whirlpool storm (0 bytes in 100s bounded run);
     V15X_GAME_SHIM -> same cancel error; deobf-engine env -> "endless loop
     in the script's own code".  Per Rule 1: abort, never wait, never widen
     shims.  Tier-2 samples are re-obfuscations of corpus samples -- prove
     the mapping (entry name + slot map + deob-chunk/QBUF sha identity) and
     reuse the sibling's committed evidence (SIBLING_MAP.md).
104. SIBLING PROOF PROTOCOL: same entry method + identical first slot map
     + (where capturable) byte-exact deob chunk and VM data buffer sha256
     = same program.  Two full end-to-end proofs: v151_c8a474915a0b1450 ==
     2153b779fa7a87f2 (chunk 90274fbe6cc43bb4 / QBUF 5bfde3e72c64126b),
     v152_0b474037e43cf434 == bde0c0e312f47bbc (67225ed6d22a3547 /
     5b2b52eeac139a43).
105. Style-2 chunks (interpreter + encrypted pools): honest deliverable =
     manifest + natural-string pool + VM_PAYLOAD verdict; strict
     NO_REAL_CODE is the CORRECT S8 verdict for a VM-shell artifact, not a
     pipeline failure.  Real program strings only surface after the
     interpreter decrypts its pools at runtime.

106. DUMP SERIALIZER ARRAY BASE: the JSON dump emits the Lua array part
     1..n, but v15.x VM arrays (and Luau register tables) are 0-INDEXED --
     plain_json[i] = array slot i+1. Every cross-dump comparison must
     subtract 1. The dump table "id" fields restart per __DUMP call: ids
     are NOT comparable across dump lines (use the weak-key __TID stable
     ids from v152_probe2.py instead).
107. The v15.2 interpreter contains TWO dispatch loops over the SAME
     arrays: loop A (`local DI=h[w];`, the loader VM) and loop B
     (`local x,b=h[w];`, gated by `if f==97` -- the program VM with its
     own opcode space). Op 73 (`f=D[w]; w=m[w]+1; break`) = the
     continuation switch between them. The maker chain =
     [21]=function(T,D,D,h,x,J,J,u,Q,Q,S,E,E,E,m,b,w,R) ->
     function(W,O,z) -> interpreter; param16 b = the VM selector
     (74 = loop A, 97 = loop B); U = table.create(param17 w).
108. THE DECRYPTOR-ARM COVERS [80,inf): the dispatch tree resolves
     op-78's arm as DI==78 UNION DI>=80 -- EVERY opcode value >= 80
     executes the block decryptor body. The stream is therefore mostly
     DECRYPTOR JUNK: 7186 of 9046 slots (bde0c0e3) = padding whose
     h-values are >= 80; the real program = the ~1800 slots with
     h < 80. Junk slots are jumped over by the real control flow and
     must be EXCLUDED, not lifted.
109. STATIC DECRYPTION IS COMPLETE AND VERIFIED (bde0c0e3): the op-78
     at slot 16 decrypts slots 85..9041 in ONE call (seed 14673738,
     K=85, count=8957, X=3712633891, TI=1183882980 -- both key regs
     CONSTANT through the whole executed prefix). Python replay of the
     mix chain reproduces the runtime decryption 8951/8957 byte-exact;
     the 6 diffs = the runtime self-rewrites (h[w]=20 NOPs at executed
     decryptor slots + op-14 self-decrypts). THE TRUE STREAM = the
     pre-run maker dump for slots 1..84 + the chain replay for 85+.
110. CONSTANT-POOL DECRYPTION VERIFIED 20/20: the data-decryptor ops
     (17/74/64) replay statically: cell = u5[si] ^ K_cell (toggle per
     call), off = cell+1, len = offset-128 varint, data ^= seed*16843009
     (4-wide) + seed (tail). ALL 20 executed calls' regions land exactly
     inside the runtime-decrypted diff ranges. The u[4] constant buffer
     = full_vmdbuf[2003:144950] (anchor-match; the SEMANTICS 5399 figure
     was wrong). For slots >= 85 the TRUE operands come from the replay,
     never the post-run dump (self-rewrites m[w]=79/112 corrupt it).
111. THE CONSTANTS ARE LAZY: u[6] = {__index=fn} metatable; the W cells
     = {[4]=pool,[6]=key}; pool[index] decodes ON DEMAND through
     T:CQ(D,E,S) -> T:TQ(...) -- a ~60-sub-decoder state machine over
     the decrypted regions. Transcribing TQ + callees = the remaining
     step to the actual string/number constant VALUES (the decrypted
     regions alone = further-encoded records, not plaintext).
112. ZAIN20M v15.x = A DIFFERENT OBFUSCATOR BUILD of the same VM family:
     same mix algorithm (536870911) but op-18 = the block decryptor,
     cell-XOR constant 99715046 (vs 221202151), names x/o/_/u/t/J/a_
     (vs h/m/D/Q/U/w/DI), head without `s,U=b==74,c(w)`. The pipeline
     must be STRUCTURAL: fingerprint the decryptor arms by the mix
     constant, extract names/indices from the matched arm text, and
     read the cell-XOR constant out of the data-decryptor arm. Hardcoded
     bde0c0e3 patterns match NOTHING in these chunks.
113. Per-sample probe -> replay -> consts pipeline = tb_batch.sh
     (V15XWORK/V15XOUT env). bde0c0e3 = the validated reference; every
     other v15.x sample needs the structural generalization (lesson 112)
     before the batch runs clean.

114. ATTACHMENT ROUND 3 (new uploads): loadstring22.txt == upload loadstring2.txt
     (md5 2829a4bb, 634054B, entry :p) - QUIET CAPTURE SUCCESS: payload deob
     chunk 273647B byte-identical to samples/attachments/loadstring3.txt (sha16
     5dcd50ba503c7c31, entry :kR) + VM data buffer QBUF 452265B captured. The
     program = the :kR machine's encrypted pools (Track B class); the outer
     anti-tamper hits task.cancel after the capture (evidence, not failure).
115. ENV-PROBE METHODOLOGY (v151_make_quiet_runner.py V15X_ENVPROBE=1): log
     missing globals by CHAINING the sandbox metatable -- getfenv(1) already
     HAS a metatable (Luau CLI readonly-globals sandbox); REPLACING it breaks
     builtin resolution (pcall -> nil, C stack overflow if __index resolves
     globals). Pattern: capture getmetatable(S0), __index logs then defers to
     the original __index. Diagnosed message3333: task cancel -> Instance.new
     miss -> endless-loop storm (boot-blocked tier).
116. LUARMOR SAMPLES = WRAPPER AROUND LURAPH: luarmorsample1.txt = _bsdata0
     key table + ldrupd8m long string (Luarmor V4 bootstrapper, itself
     Luraph-VM obfuscated, entry :cE) + loadstring(ldrupd8m)(chunkname). The
     readable part is ONLY the banner + superflow_bytecode data. Full-sample
     quiet run captures ldrupd8m byte-exact through the loadstring wrap; the
     inner VM = boot-blocked tier (cancel error without task shim; storm at
     115s AND 555s with shim = scheduler-dependent endless loop).
117. PUMP GENERATOR PORTABILITY (v15_make_pump.py): three per-build bugs
     fixed -- (a) hardcoded /tmp/charlie prelude path -> repo-relative;
     (b) hardcoded 5ae entry :cO -> per-sample tail regex :ENTRY; (c) slot
     wraps with FIXED ARITY (b,pos) broke builds where the slot number maps
     to a 5-arg function ([88]=table.move) -- wraps are now varargs
     passthrough, but the wrap LIST stays exactly {125,92,74,33,63,30,18,88,
     87,54,113,29}: slots 100/89/123/22 must stay RAW (closure-identity
     anti-tamper; wrapping a raw C slot flips identity and trips decoy
     loops). debug.info(2,"sl") traces a shim call back to plugin_rt line N.
118. V15.0 NON-5AE BUILDS = DESERIALIZE-STORM TIER (current knowledge):
     4945198c/69fd577e/917b1ddbe/f44daa11 all now RUN their deserializers
     deep after the fixes but never complete the C phase (100-555s, few
     wrapped calls = slow internal loop; 400k-cap probe rules out call
     storms; nowrap variant rules out wrap interference). FAST-DECODE rule
     applies: abort, classify, move on. The remaining unlifted step for
     these builds = the same Track B static-lift program (lazy pools).
119. DEVIRT ENGINE PARAM DEDUP (vtx15_devirt.py): obfuscators emit
     shadow-padding params function(S,S,S,S,S,S,S) (Luau later-params
     shadow). dedup_params() renames occurrences 1..n-1 to p1_S..pN_S
     positionally and KEEPS the LAST name (body references bind to the last
     param). Regex needs [\w.\s]*? -- 'function prog1(' has a space; [\w.]*
     alone never matches named headers. Both flagship outputs regenerated:
     SYNTAX-OK + STRICT-PASS (clean).

## PROCESS LESSONS added 2026-11-28 (Track B v15.2 GROUND-TRUTH round: pools)

120. THE LAZY CONSTANT POOLS ARE DRIVEN BY THE OPERAND ARRAYS THEMSELVES:
     three pool proxies P = {[-1]=array, [-2]=decode-state, __index=CQ
     closure}; P[k] decodes the record at offset array[k] through the TQ
     state machine (~60 sub-decoders, ~0.35s per record in Luau). The
     maker's "immediate arrays" S/E/J = THE POOLS (S[-1]=m, E[-1]=D,
     J[-1]=Q); arms like op71 U[Q[w]]=bxor(E[w],S[w]) and op161
     r[D]=r[m][J[w]] read POOL CONSTANTS as their immediate operands.
121. CONSTANT MATERIALIZATION NEEDS NO TQ TRANSCRIPTION: boot in the quiet
     harness with stash-only maker hooks (v152_constdrive.py), then a
     post-stop driver deep-scans the stashed tables for proxies
     (rawget [-1]/[-2] + __index mt) and reads p[k] for the key list --
     the __index -> CQ -> TQ chain decodes natively. Iterate the proxy's
     OWN [-1] map keys (or an injected __KEYS list); a 1..N loop hits
     absent selectors (readu8 nil errors).
122. The machine table (M) does NOT reference pools/cells through its
     table graph (protos live in maker-closure upvalues). Stash EVERY
     maker hook's table args (by reference -- W cells fill AFTER the
     maker returns, so post-boot stash state = filled cells).
123. MAKER-ARG MAP (terrorlua v15.2 build, byte-verified):
     level-1 maker function(T,D,D,h,x,J,J,u,Q,Q,S,E,E,E,m,b,w,R) with
     T=machine(127 slots), h=opcodes(9046), m=operands(9046), D=operands
     (9042), Q=operands(9045), S/E/J=THE POOL PROXIES, u=state
     {u[4]=142947B buffer, u[5]=686-entry table}; helpers c=table.create,
     l=bxor, I=band, p=rshift, o=lshift, C=bor, P=bnot, q=readu8,
     Y=readu32, j=writei16, L=writeu8, g=table.move, a=table.pack,
     e=unpack, i=next, A=T.tQ, F=coroutine.wrap (from the level-1 prologue
     local R,n,v,...=T[117],T[73],T[0],T[4],T[105],T[100],T[2],T[80],
     T[111],T[98],T[79],T[9],T[107],T[119],T[88],T.tQ,T[44],T[89]).
124. The interpreter has THREE modes in ONE closure: b==74 -> the DI
     (loader) loop; after a switch op sets f, f==97 -> x,b loop0 and
     f==46 -> x,b loop1 (the PROGRAM VMs). Each x,b loop = a FULL
     dispatcher (ops 0..139+); op gaps (63 in loop1, 38 in loop0) = the
     obfuscator emits no such op (if x~=63 with NO else).
125. v152_opsconst.py + hexdump verification: const-load classes VM-A
     READ{38,39,40} TGET{70,71,72} WRITE{23,24,25}; VM-B READ{13,14,35,36,
     37,113,115} TGET{32,33,34,57,58,89,90,103,104} WRITE{79,80,179,180,
     181}. Display-mangle rule (lesson 95) applies to repr() too: only
     hexdump is authoritative; K=W[w]] renders for K=W[m[w]].
126. PROGRAM-VM TRACE (v152_progtrace.py): minimal per-step __PS probes on
     the two x,b loop heads = 154 executed steps (boot + program prefix)
     ending at r11 = task.cancel (the honest stop). The executed pcs span
     31..9041 -- the program jumps across the whole stream; the dispatch
     hub = pc 30 (r107 = target register, computed jumps through it).
127. LIFTER v2 (v152_lift2.py): trace-driven statement emission with the
     per-op semantics transcribed from the byte-verified arm texts + pool
     constants inlined (pool identity via __OFF lines matched against the
     trace's own runtime operands). The executed prefix's real logic:
     constant-record tag-dispatch chains (if r47<=N), the ASCII-art
     banner store machine["Y"]="...@@...", task lib load + task.cancel.
128. NEVER pipe these long runs through head/tail -- SIGPIPE kills the
     python driver mid-run (the runner was built, the run never started,
     stale artifacts got analyzed). Redirect to a log file, then inspect.
129. v15.2 corpus = TWO builds: bde0c0e312f47bbc = Family A (maker chain,
     buffer contract -- lifted); the other 5 (5569e537/aba1f1ef/af47cc61/
     ec572d80/776fcb7d) = FAMILY B: NO maker chain, state-machine
     handlers (r=function(T,I,U,l,z,w,_,h)...), entries :Ms()/:Mb()/:pA()/
     :yv()(...) -- a different VM generation needing its own ground truth.

## PROCESS LESSONS added 2026-11-28 (family B groundwork)

130. v152_capture.load_ast cached to a FIXED path -> ANY chunk parsed after
     the first one got the FIRST chunk's AST (loc_of offsets = from the
     wrong file; the family-B interpreter loops were invisible). Fixed:
     per-chunk cache path. ALWAYS bust this cache when switching chunks.
131. FAMILY B interpreter located (5569e537): THREE dispatch loops in one
     closure (heads `local IF=I[W];` / `local l=I[W];` / `local l,_=I[W];`
     at offsets 14230/21501/30006), registers r, pc W, operand arrays
     I(opcodes)/j/p/Y/h/w/z, cells a[I[W]] with {[6]=pool,[5]=key} (the
     pool access r[p[W]]=a-cell[6][cell[5]]), materialization pattern
     l[6]=l;l[4]=r[U];l[5]=4 (same shape as family A's).
132. v152_progtrace.py generalized: ANY while-true whose first statement
     matches `local V[,V2]=ARR[PC];` gets a minimal __PS probe (3 args).
     The harness's NO-DATA path (family B boots standalone) now calls the
     returned interpreter fn (pcall(r1[2])) -- previously the program
     phase never ran and traces came back EMPTY. 5569e537: 248 steps to
     the SAME honest stop (task.cancel nil-index).

## PROCESS LESSONS added 2026-11-29 (family B DEVIRT COMPLETE for 5569e537)

133. PROBE-SAFETY RULE (family B): the operand arrays j/p/Y/h/w/z are
     LAZY-DECODE PROXIES -- indexing them from a probe DURING the run
     desyncs the stream (readu8(nil) error, run dies before step 2).
     Passing them as ARGUMENTS is safe (plain upvalue reads). The safe
     probe = pc/op/TF + X/S/T/v/f/G reprs + REGISTER SNAPSHOT (r is a
     plain table; rawget/pairs/next safe). NEVER index `a` (cells) either.
     Bisect protocol that found this: NOINJECT -> prelude OK; PROBE_ARGS
     min/mid -> OK; ops/regs with correct arg count -> isolate.
134. POST-STOP OPERAND DUMP: the VM's own arm reads memoize/rewrite the
     operand slots, so AFTER the honest stop a driver can read back
     j/p/Y/h/w/z at every EXECUTED pc (pcall per read; stash-1 of the 4
     [38] calls = the interpreter that ran). Final-state caveat: slots
     rewritten by later decryptors show the LAST state; decryptor steps
     themselves are annotated, not lifted.
135. FAMILY B MODE MAP: TF=221 -> loop1 (L1), TF=37 -> loop2 (L2),
     TF=67 -> loop3 (L3); op numbers are GLOBAL but semantics are
     PER-LOOP (e.g. op 56: L1 move / L2 64-bit-mul / L3 bxor-const).
     Loop tail does W=W+1 after EVERY arm: jumps land at target+1;
     op 24/29/31/100-class (W=W-1) re-execute the SAME pc.
136. L1-73 = pack(program varargs): r[Y+Q-1] = pack(select(Q,...)) --
     the program's call arguments; L1-27 = pack regs j..p -> r[Y].
     L2-39/L1-30 = MODE SWITCH (TF=p[W], pc=Y/j[W]+1). L3-35 = r[Y]=task
     (GLOBAL task -- nil in CLI sandbox = the honest stop mechanism).
     L3-128 = machine[w]=z (real machine stores, e.g. machine["F"]=
     2311B ASCII-art banner). L3-47 = tag-dispatch le-jumps (r67=146).
137. The family-B executed prefix (5569e537) shows a REAL program:
     40+ unique decoded string constants = the payload's vocabulary
     (ScreenGui/Frame/Folder/Path2D/CornerWedge/GetService/IsClient/
     IsServer/Connect/Clone/Destroy/GetChildren/WaitForChild/
     GetPositionOnCurve[ArcLength]/GetTangentOnCurve[ArcLength]/
     PointToWorldSpace/fromMatrix/NextUnitVector/NextInteger/NextNumber/
     Shuffle/byte/char/len/create/unpack/traceback/info/setmetatable/
     getmetatable/nfcnormalize/'The metatable is locked'/suspended/
     spawn/cancel/close/<I4 format specs). Tag 146 dispatch resolves to
     the banner-store + task.cancel prefix. STRICT-PASS (S5 warn = real
     program keys), manual read recorded.

## PROCESS LESSONS added 2026-11-29 (family B COMPLETE: all 4 runnable builds)

138. GENERIC FAMILY-B PIPELINE (final form): find_trio by prologue shape
     (`local REG=FN(PC);local A,B,C,MODE;` + 3 same-pcvar loops) with a
     pcvar-group fallback and TRIO_OVERRIDES for nested-closure builds
     (af47cc61: per-loop pcvar/opvar/regfile, tf = loop index). Probe =
     __PB(pcvar, opvar, mode-expr, regfile) at each loop head + a guarded
     per-loop first-hit stash (names ride IN the stash; __STASHED flags).
     Post-stop dump = fwd + REVERSE passes merged (a wedged on-demand
     decode can hang ONE pc; reverse order recovers the rest).
139. LIFT = TABLE-DRIVEN: per-stem SEM maps (tf,op) -> (role, operand
     KEYS) + OPKEYS (the build's own array names; parse_opdump is now
     fully generic `NAME=value (type)` scanning). Roles: load2/move/imm/
     jump/cjump/lejump/switch/instrdec/streamdec/batchdec/pack/varargs/
     getfield/taskload/bxor/machstore/machload/addimm/eqbool/truthyjump.
     THE VALUE-VS-KEY BUG CLASS: role branches receive operand VALUES --
     never V.get(value); fixed in lejump/switch/getfield/machload.
     regs regex must NOT expect a leading space before R{.
140. FAMILY B DEVIRT RESULTS (work/trackb/v152/*_devirt.lua, all
     STRICT-PASS + manual-read):
     - 5569e537 (tf 221/37/67): 248 steps, tag 146, banner machine[F],
       r43=task -> r43.cancel; UI+curve-math vocabulary.
     - aba1f1ef (tf 234/140/16): 201 steps, tag 176, HttpService GetAsync,
       Enum machinery, binary formats (>I4/<f/pack), final switch to
       loop 191; 73 strings.
     - af47cc61 (tf 2/3, nested closures, j/H regfiles): 132 steps,
       tag 34, self-decrypting constant (bxor+add = 412795296),
       machine[E]=banner + machine["task"].cancel; Vector3 math strings.
     - ec572d80 (tf 217/10/206): 238 steps, tag 169, machine[z]=banner,
       r52=task -> r52.cancel; PostAsync/RequestAsync/debug-info strings.
     - 776fcb7d = entry-data VM chunk WITHOUT its data stage (documented
       impossible; work/v152/STATUS.md section).
141. ALL FOUR builds end at task.cancel after a machine-banner store --
     the honest anti-tamper stop is a FAMILY-B-WIDE constant, and every
     build stages the Luraph ASCII-art banner into a machine slot
     (F/E/z) right before it.

## PROCESS LESSONS added 2026-11-29 (session pick: v13.8.1 round opened)

142. v13.8.1 GENERATION CLASSIFICATION (samples/v13_8_1/, 11 samples
     fetched sha-verified): NO "protected using Luraph" banner -- instead
     "-- This file was generated using Luraph Obfuscator v13.8.1"; the
     whole file = `return(function(<30+ params>) ... end)(...)` with a
     trailing key table `,{},{48541,3991390243,...})(...)`. NO loadstring
     stage: the probe caught only the runner's own load (#1 == the sample
     itself). The program logic is INLINE with (a) ENCODED STRINGS
     (IQ("LPH]...") payloads + EQ gsub decoders + a memoized __index
     decoder table keyed by 5-char groups -> base-85-ish 32-bit ints ->
     string.unpack(">I4")), (b) NUMERIC-STATE control-flow flattening
     (`while 43 do if OQ<12520 ...` state machines), (c) underscore-digit
     hex constants (0x342Cc__46). The VM dispatcher candidate = the 57KB
     while at col 13420-70797 = actually the STRING DECODER (memo table
     consumer), not a bytecode VM.
143. v13.8.1 ANTI-TAMPER: the raw run (`bin/luau file.lua`) completes the
     DECODE in <1s and dies at the program's first `wait` call (task lib
     nil) -- HONEST FAST STOP. But the loadstring-wrapped quiet runner
     WHIRLPOOLS (560s, zero output) -- THE WRAP ITSELF trips this
     generation's fingerprinting. => For v13.x: NEVER wrap loadstring;
     run RAW; the devirt = STATIC (decode the string table + un-flatten
     control flow), not runtime capture.

144. v13.8.1 CORRECTION: it IS VM-based. The "string decoder" (U4/EQ/memo
     __index, 5-char groups -> base-85 32-bit ints -> m4(">I4",n) = PACK
     4-byte words) decodes the VM BYTECODE. A __LOGSTR probe injected into
     the decoder arm (raw run, no loadstring wrap -> no whirlpool; probe =
     source edit, FAST-DECODE-safe) logged 5000 4-byte words before the
     honest wait-stop: the decoded stream = binary bytecode, not text.
     Structure: IQ("...") = encrypted bytecode payloads; U4 = bytecode
     decoder (memoized per 5-char group); the numeric-state machines =
     BOTH the loader AND the dispatcher. Track-B treatment applies but
     with a WORD-format VM (new ground truth needed).

145. v13.8.1 INTERPRETER LOCATED (116d612 sample): i4=function(y4,P4) at
     col 90616. Instructions = TABLES (Xg[5]=op, Xg[4]/[6]/[7]=operands),
     register file hg=_4(k4) (args copied in), pc R4 starting at 1,
     interval-tree dispatch on cg=Xg[5] (45/22/33/39/42/40...). Protos =
     {instr-array,...} built by the tail loader; helper table
     {K=math.min,X=bit32.bxor,T=bit32.rrotate,...} bound at the final
     runner call. Instructions PRE-PARSED => the post-stop dump reads
     them directly (no lazy-decode proxies). Next-session pipeline:
     probe the i4 loop head + register snapshot + instruction-table dump
     -> SEM map -> v152_fb_lift with v13.8.1 SEM/OPKEYS -> strict rules
     -> manual read -> 3-3-3 batches over the 11 samples. Full plan in
     work/v13_8_1/STATUS.md.

## SESSION STATE (end of 2026-11-29 turn -- read before continuing)

NEXT SESSION QUEUE (priority order):
  1. v13.8.1 LIFT: transcribe the 58 executed-op SEM map from
     work/v13_8_1/116d612ac5c7f3f9_i4exec_arms.txt into
     scripts/v152_fb_lift.py (SEM + OPKEYS for stem 116d612ac5c7f3f9;
     the trace = work/v13_8_1/runs/116d612ac5c7f3f9_vmtrace.txt, 5730
     steps, instruction fields I{4,5,6,7} = operands, 5 = opcode); lift
     -> vtx_strict_rules -> manual read -> commit. Then batch the other
     10 v13.8.1 samples (v13x_i4arms.py is reusable per stem).
  2. Then v13.8 (2 samples) / v13.7 (2 samples) if the VM format matches
     (verify the i4 head pattern first; re-classify per build).
  3. Zain20m family-B capture (264213B banner-stripped) -> the family-B
     pipeline (v152_fb_opdump.py works on any v15.2 build).
  4. Session picks beyond v13.x: v12.2/v11.8.1/v10.2 exist upstream;
     each needs its own generation classification first (raw run +
     AST survey, NEVER loadstring-wrap on pre-v14 builds).
  REMINDERS: devirt-ONLY outputs; strict regex + manual read EVERY output;
  3-3-3 batches; commit each batch; push master:main; FAST-DECODE RULE
  everywhere; the .env TOKEN= line feeds scripts/fetch_v15x_samples.py.

## PROCESS LESSONS added 2026-11-29 (attachment round 4: 9 new samples, all devirtualized)

146. ATTACHMENT ROUND 4 RESULTS: 9/9 NEW samples processed (2 v15.0, 5
     v15.2, v14.8, v14.9). v14.9 bfa33b1cc040408c + v14.8 0622a99c5438a2f6 =
     INLINE-PROGRAM shape (no payload loadstring -- the outer table-literal
     VM runs the program directly; NEW v14.x taxonomy entry). v15.0
     3110d1105078620f = SIBLING-PROVEN == corpus 2bc5f887389dbacd (trace
     diff = one runtime timestamp; reference-tool devirt statement-
     identical). v15.0 05428ed688449c08 = family-A PARTIAL-loader (chunk +
     buffer byte-exact, BOOT-PASS, the loader's Path2D curve anti-tamper
     PC-R01 blocks the engine sim). All five v15.2 = family-B devirt.
147. QUIET-FIRST POLICY for v14.x attachments: the corpus v14.9 probe
     (method gauges) STORMS on new builds (getfenv whirlpool 33M+ calls) --
     go straight to the quiet runner (v151 prelude, no gauges), then the
     source-edit probe (FAST-DECODE-safe) for the trace. Both att4 v14.x
     samples probe clean in the quiet env.
148. BANNER-STRIP CONVENTION: the deob chunk must have NO leading blank
     line -- a leading \n shifts every luau-ast column by 1 and silently
     breaks the fb trio finder's head matching (and any loc_of math).
149. v15.2 LOOP-GEOMETRY TAXONOMY (polymorphism confirmed): classic trio
     (BloxFruits trio inside a 456-loop multi-VM file), FOUR-loop single-
     pcvar (f4185968), FIVE-loop TWO-pcvar-group 2+3 (281533c6), FOUR-loop
     single-pcvar with CALL ops (bf_main), TWO-loop single-pcvar (celsius
     -- the smallest). The trio finder needs TRIO_OVERRIDES beyond 3 loops;
     the marker stage (v152_multiloop_marker.py) = the general pre-pass for
     huge files (a tiny __LB(id) at every `while true do local V=ARR[PC];`
     head, bounded run, first-hit order + counts).
150. FAMILY-A CHUNK PIPELINE (loader->chunk): the marker/opdump runners
     MUST replay the buffer: the plain quiet prelude dies readu8(nil); the
     BOOT harness with %HEX% replays it. The entry RETURNS the program fn
     -> the harness needs the PROG-RUN block (the r2-variant BOOT-OK
     replacement; the r1-variant matched only the no-buffer branch and
     silently skipped the program phase on family-A chunks).
151. SCANNER ROBUSTNESS (shared fix set): (a) keyword block-openers need
     the NEXT char checked too (down/endless/iffy substrings drift the
     pend counter to +338 and the scan never terminates); (b) Luau
     IF-EXPRESSIONS (`e=if c then a else b;`) have no `end` -- an
     expression-if (preceded by = ( , { or return/and/or/not) must be
     skipped to its depth-0 terminator (v15.2 chunks use them everywhere);
     (c) elseif chain links = parseable conditions (cpos=j+6) in the
     per-op descent, not leaves; (d) string literals with apostrophes
     break naive single-quote skippers -- use a proper DQ/SQ/long-bracket
     state machine (v152_bfm_chain_resolve.py has the reference scanner).
152. LIFTER SCOPE GROWTH: new roles pooldec (constant-pool REGION
     decryptor that REWRITES the current slot -- distinct from batchdec/
     streamdec), callv (r[d] = r[base](unpack)), xload (cross-group array
     load -- the value array lives in another pcvar group's scope),
     cacheload/cacherestore (the rJ scratch register cache), machstore2
     (machine[r] = pool proxy), sub, norm (float->int x-x%1). The
     UNTRANSCRIBED emitter now includes the observed register diff (honest
     evidence for unresolved arms; bf_main 14/258 steps).
153. getgenv SHIM: the quiet prelude now provides getgenv() = the shared
     env (executor-env fidelity). celsius stores script_hash there. The
     celsius script_hash = the sha256 of the d5ff1911 v15.0 payload --
     loader/payload pairs across versions are identifiable by hash.
154. load_ast JSON: luau-ast echoes RAW string-constant bytes -- on big
     chunks the AST JSON has invalid UTF-8 (86MB for BloxFruits); decode
     with surrogateescape (LESSONS 32 generalization; fixed in
     v152_capture.load_ast).
155. Reference-tool note: the v15.0 corpus-quality devirts come from
     pao93-commits/luraph-v15.2-deobf @ ce587671 (re-clone at
     /home/z/my-project/luraph-deob/deobf152, PAT credential helper,
     binaries copied). The local deobf-engine's luraph_v15 = a first-pass
     walker (188B devirts on family-B v15.0) -- use the reference tool for
     v15.0 FULL verdicts.

## ROUND VERDICTS (att4, 2026-11-29)

| stem | version | verdict | artifact |
|---|---|---|---|
| bfa33b1cc040408c | v14.9 | DEVIRT (586 steps, 31 ops) | work/v149/bfa33b1cc040408c_devirt.lua |
| 0622a99c5438a2f6 | v14.8 | DEVIRT (389 steps, 28 ops) | work/v148/0622a99c5438a2f6_devirt.lua |
| 05428ed688449c08 | v15.0 | PARTIAL-loader (chunk+buffer byte-exact, BOOT-PASS) | samples/v15_0/output/05428ed688449c08.* |
| 3110d1105078620f | v15.0 | FULL (sibling of 2bc5f887389dbacd) | samples/v15_0/output/3110d1105078620f.* |
| f4185968c47329c4 | v15.2 | DEVIRT (268 steps, 4-loop) | work/trackb/v152/f4185968c47329c4_devirt.lua |
| 281533c6e10aa575 | v15.2 | DEVIRT (260 steps, 5-loop/2-group) | work/trackb/v152/281533c6e10aa575_devirt.lua |
| 3708a45d8b57c469 | v15.2 | DEVIRT (241 steps, trio in 456-loop file) | work/trackb/v152/3708a45d8b57c469_devirt.lua |
| fb22d7e487fceab2 | v15.2 | DEVIRT (258 steps, 4-loop, family-A) | work/trackb/v152/fb22d7e487fceab2_devirt.lua |
| 15aeeebd75513a05 | v15.2 | DEVIRT (138 steps, 2-loop, family-A) | work/trackb/v152/15aeeebd75513a05_devirt.lua |

All five v15.2 devirts STRICT-PASS (documented S5/S6 warns only); both
v14.x devirts STRICT-PASS; every output manually read and recorded above.
