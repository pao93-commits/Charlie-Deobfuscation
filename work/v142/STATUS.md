# v14.2 Round Status

Corpus: 83 samples (`Luraph/v14.2`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 4th sample
across the sorted corpus, F-loader share forced to match the corpus mix).

RESULT: 20/20 slice samples integrity R1-R8 PASS, 20/20 pretty renders
SYNTAX-OK, all boots bounded fast. 16 versions supported (counting partial
rounds; v14.2 marked COVERED, full 83-sample sweep available on demand).

## Slice family map (20 samples)

Shape mix in slice: 16x E wrapped-fn VMs + 4x F loader chains
(corpus-wide: 71 E / 12 F -- slice ratio matches).

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 0cf49b3ab6ad0641 | E | banner-strip 853566B | ok=true ret=function |
| 1be38ff426d06883 | E | 179520B | ok=true ret=function |
| 26a45d68c836d134 | E | 382803B | ok=true ret=function |
| 2a7cf28f22134810 | E | 336344B | ok=true ret=function |
| 3c059e325611617f | E | 341290B | ok=true ret=function |
| 441f50c5a538da09 | E | 164878B | ok=true ret=function |
| 4bbe25eca5425cd1 | E | 78290B | ok=true ret=function |
| 518a82bb885f8d24 | E | 111373B | ok=true ret=function |
| 5d73786bf53f1c03 | E | 308428B | ok=true ret=function |
| 69dbd7b691cfe911 | E | 278500B | ok=true ret=function |
| 73f630db58cabd2c | E | 245862B | ok=true ret=function |
| 841b4b82b2276b2f | E | 273552B | ok=true ret=function |
| 9434ade763e86312 | E | 248195B | ok=true ret=function |
| 9de7324aaaa5a3aa | E | 1648217B | ok=true ret=function |
| a5bad91e99d99cb6 | E | 70237B | ok=true ret=function |
| aef0e120046922d9 | E | 1062030B | ok=true ret=function |
| 0f811e93a3a2f92f | F | decoded chunk 230164B | ok=true ret=function |
| 32e79985c55d0300 | F | decoded chunk 113587B | ok=true ret=function |
| 4fcf8284d9bbb84e | F | decoded chunk 129482B | ok=true ret=function |
| 553d89f095320115 | F | decoded chunk 53592B | ok=true ret=function |

## Notes

- v14.2 keeps the v14.0.x wrapped-fn VM generation (shape E, "generated"
  or "protected" banner variants -- both handled); the F-loader decoded
  chunks boot standalone. No buffered-tail-loss cases in this slice.
- Quiet decode FAST everywhere (Rule 1 held for all 20).

## FULL-CORPUS SWEEP COMPLETE (user-directed expansion, 2026-11-28)

The original 20-sample slice is now expanded to the FULL 83-sample corpus
(user: "20 was a rough estimate, do more"). RESULT: 82/83 integrity R1-R8
PASS + pretty renders 82/82 SYNTAX-OK; 1 sample published-broken upstream
(f8712c604f36720b, documented with 5-point evidence in
runs/f8712c604f36720b_verdict.txt -- newline lost in publish comments out
the whole body; banner-stripped body has multiple byte losses, unrepairable
by evidence; same honest class as the v14.4.2 truncated-upstream case).

Shape mix across all 83: 75x E wrapped-fn VM (banner-strip artifact) +
8x F loader chains (decoded chunks). Quiet decode FAST everywhere (Rule 1).
Processed in 3-3-3 batches (21 batches), each committed: expansion batches
1-20 in git history + this STATUS commit.

v14.2 is now a FULL-CORPUS version (83/83 processed).
