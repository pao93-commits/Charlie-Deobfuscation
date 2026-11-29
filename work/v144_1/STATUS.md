# v14.4.1 Round Status

Corpus: 697 samples (`Luraph/v14.4.1`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 35th sample).

RESULT: 20/20 slice samples integrity R1-R8 PASS, 20/20 pretty renders
SYNTAX-OK (f1fbf68f's 2.3MB chunk beautified at 10.5MB), all boots bounded
fast. v14.4.1 marked COVERED.

## Slice family map (20 samples)

Shape mix: 17x C chain-call VMs (banner-strip, `):entry()(...)` tails) +
3x F loader chains (decoded chunks byte-exact).

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 00518bc2f666e950 | C | banner-strip 306139B | ok=true ret=function |
| 0c3b1330d7735bab | C | 109451B | ok=true ret=function |
| 1b00b7ab0c79cedd | C | 283992B | ok=true ret=function |
| 2829b0245aed9d93 | C | 117245B | ok=true ret=function |
| 372ae2526031c5c1 | C | 517139B | ok=true ret=function |
| 423e73115f81332e | C | 68803B | ok=true ret=function |
| 4d0272c3fa36c28c | C | 210269B | ok=true ret=function |
| 5a52f835a5c7d8f8 | C | 93455B | ok=true ret=function |
| 6690cd309b1d15c4 | C | 87041B | ok=true ret=function |
| 7412fb606bd58162 | C | 63128B | ok=true ret=function |
| 8102030d2e92e711 | C | 605991B | ok=true ret=function |
| 8d302b97f2b49f59 | C | 75273B | ok=true ret=function |
| a6b82f8e74fbd69b | C | 74678B | ok=true ret=function |
| b389ef934d94bcb1 | C | 1074117B | ok=true ret=function |
| bf663d0824af4292 | C | 150633B | ok=true ret=function |
| ca673642da0ff800 | C | 681361B | ok=true ret=function |
| f1fbf68fabaf808a | C | 2325884B | ok=true ret=function |
| 98b6b83df0581301 | F | decoded chunk 289230B (:wF) | ok=true ret=function |
| d673b5a16d46508c | F | decoded chunk 84286B | ok=true ret=function |
| e3bf6e69fd78721b | F | decoded chunk 651886B | ok=true ret=function |

## Notes

- Same v14.4 generation as v14.4.2: B2 table-literal chain-call VMs +
  F loader chains; every quiet decode FAST (Rule 1 held), no
  buffered-tail-loss cases in this slice.
- The 5 remaining corpus "?" shapes (06cfff87/4c86ddc1/8bec67e7/9fe96b13/
  f679bec3) include data-blob tails and a B2 VM with trailing `%` garbage
  and one mid-expression truncation -- candidates for a follow-up slice.

## SLICE EXPANSION (user-directed, 2026-11-28)

Polymorphism-coverage slice expanded 20 -> 62 samples (14 batches of 3).
RESULT: 62/62 integrity R1-R8 PASS, pretty renders all SYNTAX-OK.
Mix per expansion batches: shape-C chain-call VMs + F loader chains,
matching the corpus mix. Quiet decode FAST everywhere (Rule 1).
v14.4.1 corpus = 697 samples; slice = 62 (8.9%).
