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
