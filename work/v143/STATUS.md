# v14.3 Round Status

Corpus: 858 samples (`Luraph/v14.3`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 43rd sample).

RESULT: 20/20 slice samples integrity R1-R8 PASS; 19/20 pretty renders
SYNTAX-OK (81d2a526 is 5.4-dialect -- luau-ast cannot parse; boot verified
under lua5.4). v14.3 marked COVERED.

## Slice family map (20 samples)

Shape mix: 18x E wrapped-fn VMs (v14.0.x generation) + 2x F loader chains.

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 0c289e649cdeed02 | E | banner-strip 52082B | ok=true ret=function |
| 19c11a329dbd0924 | E | 184956B | ok=true ret=function |
| 28b8c7f2e9b1fe69 | E | 111253B | ok=true ret=function |
| 3502f27d5f2706c5 | E | 560233B | ok=true ret=function |
| 3eb666ccd3867f2f | E | 560131B | ok=true ret=function |
| 4e70916549c6432f | E | 81580B | ok=true ret=function |
| 5ab02fe49bf3bf1a | E | 70596B | ok=true ret=function |
| 67d1c85ea45fa4a7 | E | 101176B | ok=true ret=function |
| 81d2a5269c5ba896 | E **5.4-DIALECT** | 59741B | ok=true ret=function (lua5.4) |
| 8c48829d68b3a6b4 | E | 145821B | ok=true ret=function |
| 9a9a5857c8d11e2e | E | 335981B | ok=true ret=function |
| a82e64c76b1cd48e | E | 134692B | ok=true ret=function |
| b7de8cbe31af60fc | E | 279828B | ok=true ret=function |
| c2368edb3832610a | E | 112469B | ok=true ret=function |
| cd5ffd70e6b29a01 | E | 365655B | ok=true ret=function |
| dd8a482d0f6f9a7a | E | 79199B | ok=true ret=function |
| ea15546d37b0c5bf | E | 500381B | ok=true ret=function |
| f44eb353c71f9d3d | E | 486415B | ok=true ret=function |
| 003974056e992206 | F | decoded chunk 167411B | ok=true ret=function |
| 752648eff2f686fc | F | decoded chunk 266111B | ok=true ret=function |

## Notes

- 81d2a526 extends the 5.4-dialect class first seen in v14.4.2 (8f18781d):
  C99 hexfloat literals (`0X1.6cP6`) + native `<< & ~` operators. The
  v14x_quiet_runner54 boot path handled it unchanged.
- Quiet decode FAST everywhere; the 5.4-dialect sample's whole quiet run
  even completed ok=true (program phase exited cleanly in the CLI env).

## SLICE EXPANSION (user-directed, 2026-11-28)

Polymorphism-coverage slice expanded 20 -> 62 samples (14 batches of 3).
RESULT: 62/62 integrity R1-R8 PASS, pretty renders all SYNTAX-OK.
Mix per expansion batches: shape-E wrapped-fn VMs + F loader chains,
matching the corpus mix. Quiet decode FAST everywhere (Rule 1).
v14.3 corpus = 858 samples; slice = 62 (7.2%).
