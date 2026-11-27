# v14.5 Round Status

Corpus: 13 samples (`Luraph/v14.5`), fetched byte-exact (sha-verified).

NEW SUPPORT: v14.5 complete -- 13/13 integrity R1-R8 PASS, 13/13 pretty
SYNTAX-OK, every boot bounded <1s. 12 versions now supported.

## Family map

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| b5ae2738b1f7d672 | B table-literal VM (:ok) | banner-strip 73148B | ok=true ret=function |
| 632a5450705555f2 | B (:B1) | 88004B | ok=true ret=function |
| beb5233a335fd537 | B (:tu) | 97517B | ok=true ret=function |
| b3a5a9ff5d62b2e1 | B (:je) | 111582B | ok=true ret=function |
| c975ca3fe5e45e18 | B (:Ad) | 331667B | ok=true ret=function |
| f9a3400dd7a05240 | B (:Ci) | 356280B | ok=true ret=function |
| e414cc5860a0f731 | F loader | decoded chunk 282698B (:ni) | ok=true ret=function |
| f751477e2b499301 | F loader | 517878B (:__) | ok=true ret=function |
| 68077c25e72a6928 | F loader | 506474B (:rL) | ok=true ret=function |
| dd0fc3e82a78b88d | F loader | 613199B (:Ge) | ok=true ret=function |
| ea735d155f10a2eb | F loader | 717253B (:pK) | ok=true ret=function |
| 8ba58b5f26fef5df | F loader | 745926B (:HR) | ok=true ret=function |
| 16cb79897a7184f3 | F loader | 905156B (:Qd) | ok=true ret=function |

All 7 loader samples captured their decoded VM chunks byte-exact via the
global loadstring wrap (chunkname "Luraph    "/etc.), each with a small
nested runtime payload (~2.5KB) captured alongside. No buffer contract
(R8 n/a); the decoded chunks boot standalone.

## BUG FIXED THIS ROUND: long-bracket level computation

`re.findall(rb"\](=*)\]", data)` skips an `]=]` that overlaps a consumed
`]]` pair -- the bracket level came out TOO LOW for chunks containing
`]]=]-style` runs and the embedded literal closed early (e414cc58 parse
error at the exact content offset). New shared `scripts/longbracket.py`
(overlap-safe byte scan, unit-tested) now backs the boot harness, the quiet
runner, the v14.7/v14.8 makers, entry-scan, pool-capture, program-probe and
v147_decode_payload.
