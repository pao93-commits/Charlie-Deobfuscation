# v14.5.2 Round Status

Corpus: 157 samples (`Luraph/v14.5.2`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 7th sample,
shape mix matching the corpus: 5 C / 15 F vs corpus 39 C / 118 F).

RESULT: 20/20 slice samples integrity R1-R8 PASS, 20/20 pretty renders
SYNTAX-OK, all boots bounded fast. v14.5.2 marked COVERED.

## Slice family map (20 samples)

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 2a500ba963723df0 | C | banner-strip 806401B | ok=true ret=function |
| 3ea2f4d5fe43f700 | C | 123552B | ok=true ret=function |
| 5ba1b1dde8ccbc0d | C | 254518B | ok=true ret=function |
| 8a24c6bc77bb44a3 | C | 347776B | ok=true ret=function |
| d4514b90f9f68394 | C | 66429B | ok=true ret=function |
| 00154536f7013fe6 | F | decoded chunk 265253B | ok=true ret=function |
| 110a0405bddf63ef | F | 617960B | ok=true ret=function |
| 20a21719e1eeffd0 | F | 252846B | ok=true ret=function |
| 30eff9adb617c385 | F | 607550B (:D5, probe recovery; loader emitted 3 sources: 421228B stage + 607550B VM chunk + 2478B nested payload) | ok=true ret=function |
| 4518bb90c2df1ab8 | F | 249286B | ok=true ret=function |
| 5751e13b4b4a5de8 | F | 625488B | ok=true ret=function |
| 612c5bb820db58b4 | F | 260062B | ok=true ret=function |
| 6be11f0706c3a472 | F | 538875B | ok=true ret=function |
| 7e52c24eec8d4d88 | F | 824115B | ok=true ret=function |
| 95129c1c8afaa57a | F | 650978B | ok=true ret=function |
| a060c6d5047cbcdc | F | 632850B | ok=true ret=function |
| ae1884b3c198bdb7 | F | 738756B | ok=true ret=function |
| b256661b8e8deaa3 | F | 104003B | ok=true ret=function |
| ba8487df43c8084c | F | 445378B | ok=true ret=function |
| c9c9fb006589acfe | F | 588659B | ok=true ret=function |

## Notes

- Same generation as v14.5.1 (C chain-call VMs + F loader chains); the
  buffered-tail-loss class appeared once (30eff9ad) and the probe-recovery
  verdict rule (LESSONS 51) resolved it byte-exact.
- 30eff9ad's loader emitted THREE loadstring sources (421228B intermediate
  chain stage, 607550B VM chunk, 2478B nested payload) -- the multi-source
  loader variant is polymorphism worth noting; the correct VM chunk was
  selected by declared length (607550).

## FULL-CORPUS SWEEP COMPLETE (user-directed expansion, 2026-11-28)

The original 20-sample slice is now expanded to the FULL 157-sample corpus.
RESULT: 157/157 integrity R1-R8 PASS + pretty renders 157/157 SYNTAX-OK --
a perfect round, zero corrupt-upstream samples. Shape mix across all 157:
54x C chain-call VMs (banner-strip artifact) + 103x F loader chains
(decoded chunks boot standalone). Quiet decode FAST everywhere (Rule 1).
Processed in 3-3-3 batches (46 batches, one commit each).

v14.5.2 is now a FULL-CORPUS version (157/157 processed).
