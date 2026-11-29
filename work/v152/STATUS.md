# v15.2 Round Status

Corpus: 6 samples (`terrorlua/obfuscator-samples` `Luraph/v15.2`), fetched
byte-exact via authenticated API (sha-verified). All 6 processed, all 6 pass
the regex integrity rules R1-R8 (`integrity_report.md`), all 6 have pretty
renders that pass `bin/luau-ast`.

## Family map (v15.2 shape taxonomy, confirmed empirically)

| # | stem | size | shape | deob artifact | boot evidence |
|---|------|------|-------|---------------|---------------|
| 1 | 5569e537fd1553ef | 279929 | B inline VM (entry `:Ms()(...)`) | banner-stripped 279852B | VM-FINISHED ok=true ret=function |
| 2 | 776fcb7df2cee0f9 | 185739 | B* entry-data VM chunk (`:mT(...)`) | banner-stripped 185662B | structural (see below) |
| 3 | aba1f1ef5b0cf302 | 439881 | B inline VM (entry `:Mb()(...)`) | banner-stripped 439804B | VM-FINISHED ok=true ret=function |
| 4 | af47cc614d349e10 | 278043 | B inline VM (entry `:pA()(...)`) | banner-stripped 277966B | VM-FINISHED ok=true ret=function |
| 5 | bde0c0e312f47bbc | 220522 | A loader + loadstring'd chunk | chunk 107785B byte-exact + VM data buffer 148346B hex | VM-FINISHED ok=true ret=function (buffer replay) |
| 6 | ec572d807889632c | 287279 | B inline VM (entry `:yv()(...)`) | banner-stripped 287202B | VM-FINISHED ok=true ret=function |

## The v15.2 VM data contract (empirically confirmed, bde0c0e3)

The loader's decode phase loadstrings the VM chunk (captured via the global
loadstring wrap, byte-exact 107785B, chunkname "Luraph") and then calls it
with ONE buffer argument = the serialized program data (captured via the
QBUF hex dump, 148346B). The VM chunk's entry (`:hQ`) reads that buffer via
`readu8(K.F, K[113])` where `K.F` = the first entry argument (verified by
trace: with noargs the first read is `readu8(nil, 0)`; with a buffer arg the
deserialize consumes the stream). This is the same contract v15.1's Family A
used for its decoded chunks.

Boot verification for Family A = replay the captured buffer into the entry
(deferred-entry harness): VM-FINISHED ok=true ret=function.

## 776fcb7d: entry-data VM chunk without its data stage

Static + dynamic evidence that the published sample cannot run its program:

* The sample is PURE VM code: 87 bytes of string literals total, no data
  blob, no loader stage, no loadstring reference.
* The declared entry `:mT(...)` receives the program data via the chunk's
  varargs (trace: after the 256-entry lookup-table build, state 15 = DT
  reads `readu8(K.F, K[113]=0)`, `K.F` = first entry argument).
* With a zero buffer the deserialize advances then fails on a negative
  varint size (`buffer.create` size out of range) — the stream is
  data-driven, not generated.
* The VM table's H keychain `{1=58287, 2..9=32-bit keys}` names the expected
  program-data length (58287B) — no 58287B (or larger) data region exists
  anywhere in the 185739B sample.
* All other function-valued fields are trivial wrappers (0 readu8 calls, no
  state mutation when called) — no alternate real entry (entry-scan 199
  fields).

Verdict: the published sample = the loadstring'd VM-chunk shape (the second
stage of a v15.2 output) whose loader/data stage was not included in the
corpus. The chunk is structurally verified (VMT-OK, lookup build completes,
contract identified) and the readable output is committed; the program
cannot be reconstructed from the sample alone.

## Runs

All runs bounded, FAST-DECODE RULE holds: quiet runs complete in <1s
(boot+deserialize+entry start, natural CLI stop at `task.cancel` in the
program phase — the task library is absent in the Luau CLI, per v15.1
lesson 24 the error is the expected bounded stop). No anti-tamper storms.

## Tooling

* `scripts/fetch_v15x_samples.py` — generalized fetcher (V15XDIR/V15XOUT).
* v151 pipeline scripts are corpus-agnostic via V15X/V15XWORK env vars.
* `scripts/beautify.py` — now binary-safe (surrogateescape) + luau-ast
  timeout raised to 600s (big single-line chunks parse slowly).
* `scripts/v151_integrity_check.py` — R1-R8, corpus-agnostic via env.

## SESSION 2026-11-28 (Track B ground truth + first real-code v15.x devirt)

PIPELINE BUILT (scripts, all committed):
  v152_progtrace.py  -- quiet per-step trace of the program VM's two x,b
                        loops (f=97/f=46 modes); 154 executed steps.
  v152_constdrive.py -- boot + stash-only maker hooks + post-stop driver
                        that drives the LIVE pool proxies (__index->CQ->TQ)
                        to materialize constants with NO TQ transcription.
  v152_opsconst.py   -- byte-verified const-load op classes (both trees).
  v152_lift2.py      -- trace-driven devirt: readable Lua statements with
                        real pool constants inlined (S=m-pool, E=D-pool,
                        J=Q-pool; identities byte-verified via __OFF).

FLAGSHIP OUTPUT: work/trackb/v152/bde0c0e312f47bbc_lifted2.lua
  154 statements = the executed prefix 1:1; strict S-rules S1-S4/S6-S7
  CLEAN (S5 = magic keys inside -- annotations = documented).

MANUAL READ VERDICT (recorded per the user mandate, full file read):
  1. The program VM's dispatch = a HUB pattern: pc 30 = the hub, register
     r107 = the next target, computed jumps `pc = r107` (op 97/60).
  2. The constant machinery = the tag-dispatch chains `if r47 <= N` over
     the constant-record decoders (op 131/6/70 = the u[5] region readers,
     key = operand ^ mix(TI/X), the 221202151 cell XOR confirmed live).
  3. REAL PROGRAM LOGIC decoded: `machine["Y"] = "<2311B @@ ASCII-art
     banner>"` (J-pool constant), `r15 = task` (Roblox task library),
     `r11 = task.cancel` = the FINAL executed op = the honest env stop
     (the anti-tamper boundary; LESSONS 24).
  4. The pools' contents = real strings (getupvalues/getstack/suspended =
     the VM's executor-env facade; GetService/IsClient/IsStudio/Clone/
     Parent = the program's game API surface) + 32-bit magic keys.
  5. The banner string = the Luraph logo art -> the sample = a
     banner-printing executor-style payload; the lift documents every
     layer honestly (self-decryptors annotated in place).

CORPUS STATE: v15.2 = 1/6 lifted (bde0c0e3 = Family A). The other 5 =
FAMILY B (no maker chain, state-machine handlers, entries :Ms()/:Mb()/
:pA()/:yv()) = a different VM generation -> its own ground-truth round
(the interpreter loop lives inside the :Ms boot's closures; 0
find_interp_loops hits -> the loop-pattern set needs the Family B
analogues). v15.1/v15.0/zain20m chunks carry neither signature = separate
builds; the pipeline structure (trace -> const-drive -> lift) transfers,
the per-build tables (maker signature, op numbering, pool wiring) do not.

## SESSION 2026-11-29 (FAMILY B DEVIRT COMPLETE)

All 4 runnable family-B builds devirtualized (work/trackb/v152/*_devirt.lua;
STRICT-PASS + manual read recorded for each):

| stem | modes | steps | tag | honest stop | strings |
|---|---|---|---|---|---|
| 5569e537fd1553ef | 221/37/67 | 248 | r67=146 | machine[F]=banner -> r43=task.cancel | 40+ |
| aba1f1ef5b0cf302 | 234/140/16 | 201 | r46=176 | HttpService GetAsync phase, final switch to loop 191 | 73 |
| af47cc614d349e10 | 2/3 (nested) | 132 | r58=34 | machine[E]=banner -> machine["task"].cancel | 64 |
| ec572d807889632c | 217/10/206 | 238 | r64=169 | machine[z]=banner -> r52=task.cancel | 96 |
| 776fcb7df2cee0f9 | -- | -- | -- | entry-data chunk without its data stage (impossible, section above) | -- |

Pipeline (all committed, generic across builds):
  v152_fb_opdump.py  -- trio finder (prologue shape / pcvar-group fallback /
                        TRIO_OVERRIDES) + guarded per-loop stashes + fwd/rev
                        post-stop operand dump (merge on wedged pcs)
  v152_fb_opsem2.py  -- per-loop op->arm-text extraction (override-aware)
  v152_fb_lift.py    -- table-driven lift: per-stem SEM maps (tf,op)->role,
                        OPKEYS per build, 19 roles; strict-rules clean.

Corpus state: v15.2 = 6/6 (1 family A lifted2 + 4 family B devirt +
1 impossible). The devirt outputs carry the executed prefixes with real
program constants (banner ASCII art, machine stores, task.cancel boundary,
the payload's full Roblox API vocabulary).
