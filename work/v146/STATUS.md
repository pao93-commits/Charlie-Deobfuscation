# v14.6 Round Status

Corpus: 1000 samples (`Luraph/v14.6`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 50th sample).

RESULT: 20/20 slice samples integrity R1-R8 PASS, 20/20 pretty renders
SYNTAX-OK. v14.6 marked COVERED.

## Slice family map (20 samples)

Shape mix: 10x C chain-call VMs (banner-strip) + 10x F loader chains
(decoded chunks byte-exact) -- matches the corpus mix (548 C / 443 F).

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 00395f17071ab843 | C (:v) | banner-strip 94046B | NATURAL-STOP (task.cancel) |
| 0c6daf6e9deb8d6c | C (:R) | 82315B | NATURAL-STOP (task.cancel) |
| 4ff34ac9c2dcbe67 | C (:R) | 113279B | NATURAL-STOP (task.cancel) |
| 5b5ac885e94e5d1d | C | 210060B | ok=true ret=function |
| 67b8c2c521f8fa58 | C | 501699B | ok=true ret=function |
| 80b0e6416beb82bd | C | 407839B | NATURAL-STOP (task.cancel) |
| b06878ae4f20d525 | C | 929766B | NATURAL-STOP (task.cancel) |
| beda061dbfdef281 | C | 279352B | ok=true ret=function |
| c7bbe13baa6cfd9f | C | 264531B | NATURAL-STOP (task.cancel) |
| d6a5c56b38ef8319 | C | 344977B | ok=true ret=function |
| 1cda987f2b9522ca | F (:v) | decoded chunk 73660B + VMSTR 448602B | NATURAL-STOP (task.cancel) |
| 2c731b8548512848 | F (:g) | 76482B + VMSTR 1850426B | NATURAL-STOP (task.cancel) |
| 392a127151cb6f10 | F (:m) | 74630B | NATURAL-STOP (task.cancel) |
| 44af692ef29fde82 | F (:D) | 80385B | NATURAL-STOP (task.cancel) |
| 73ef0c9210416e3e | F (:w) | 61528B + VMSTR 105008B | ok=true ret=function |
| 8b9deda9d943caae | F (:P) | 89738B | NATURAL-STOP (task.cancel) |
| 94f164084d67933a | F (:_ ) | 75690B | NATURAL-STOP (task.cancel) |
| a3ab1c091855b83f | F (:x) | 94209B | NATURAL-STOP (task.cancel) |
| e49a47bdc311e29e | F (:B) | 72111B | NATURAL-STOP (SortOrder) |
| ee6ff404dda868b0 | F (:C) | 71685B | NATURAL-STOP (task.cancel) |

## NEW CAPABILITIES this round

1. **D2 bare tail shape** `return({...}):entry();` (entry called with NO
   args) -- boot check defers via the two-value form; integrity R3 got
   TAIL_D2.
2. **STRING data contract (QSB)**: v14.6 loader chunks take their program
   data as a plain STRING passed as the CHUNK's vararg (the VM captures it
   via `...`), NOT an entry argument and NOT a buffer. The quiet runner now
   dumps long string args byte-exact (QSB hex); the boot check replays it
   as the chunk vararg -> deserialize completes -> program phase runs.
3. **stdbuf -o0 unbuffered capture**: kills no longer lose the stdio buffer
   (73ef0c92's 105008B QSB recovered COMPLETE; the LESSONS 51
   buffered-tail-loss class is fixed at the root for future rounds).
4. **Env-boundary verdict class**: v14.6's program phases stop on real
   Roblox APIs (task.cancel, SortOrder) in BOTH the unmodified quiet run
   and the deferred boot -- the honest bounded verdict (extends LESSONS
   24/37; detector broadened in both batch drivers).

Every program-phase stop was confirmed identical in the unmodified quiet
run and the deferred boot -- no deferral artifacts, no anti-tamper (Rule 1).

## SLICE EXPANSION (user-directed, 2026-11-28)

Polymorphism-coverage slice expanded 20 -> 62 samples (14 batches of 3).
RESULT: 62/62 integrity R1-R8 PASS, pretty renders all SYNTAX-OK.
Mix per expansion batches: shape-C chain-call VMs + F loader chains
(F-loaders mostly NATURAL-STOP env-boundary boots: task.cancel /
FillDirection class, error identical in unmodified quiet runs = honest
bounded verdict, LESSONS 24/60). Batch driver natural-stop detector
extended accordingly (quiet-run cross-evidence + UI-property tokens).
v14.6 corpus = 1026 samples; slice = 62 (6.0%).
