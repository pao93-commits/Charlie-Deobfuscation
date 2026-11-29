# v14.1 Round Status

Corpus: 35 samples (`Luraph/v14.1`), fetched byte-exact (sha-verified,
92805B-571274B).

NEW SUPPORT: v14.1 COMPLETE -- 35/35 integrity R1-R8 PASS, 35/35 pretty
renders SYNTAX-OK, every boot bounded fast. 14 versions now supported.

## Family map

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 06a31cf5894deaea | E wrapped-fn VM | banner-strip 571195B | ok=true ret=function |
| 071b015730d3536d | E | 260691B | ok=true ret=function |
| 0ad20a7701f08ffc | E | 549981B | ok=true ret=function |
| 0d0fd5e68d8a29ba | E | 198250B | ok=true ret=function |
| 198ac21beca516ac | E | 149984B | ok=true ret=function |
| 1d8a7866c02db5ab | E | 95169B | ok=true ret=function |
| 2cf72cc00f8fb2e9 | E | 148912B | ok=true ret=function |
| 31ba8202e1882c00 | E | 518074B | ok=true ret=function |
| 348efa891d664b87 | E | 259641B | ok=true ret=function |
| 35fe8deeb6b9ce79 | E | 222287B | ok=true ret=function |
| 5758dfffdf896d1d | E | 151335B | ok=true ret=function |
| 5ed728bd19bcb167 | E | 436735B | ok=true ret=function |
| 60a369ce7f332492 | E | 518073B (twin of 31ba8202) | ok=true ret=function |
| 715faf71fb7de46f | E | 175654B | ok=true ret=function |
| 76e9819ce80b20a9 | E | 53856B | ok=true ret=function |
| 875b3d9be0954038 | E | 53057B | ok=true ret=function |
| 8c0e1803d10668ce | E | 203964B | ok=true ret=function |
| 813b3012b56a0e9e | F loader | decoded chunk 188773B | ok=true ret=function |
| 94ae512bb717f7a6 | E | 303725B | ok=true ret=function |
| 9a4c66c7ee3c6e2f | E | 100819B | ok=true ret=function |
| 9be8d4da107f496c | E | 428651B | ok=true ret=function |
| 9cd5f4f0dc51a835 | E | 70387B | ok=true ret=function |
| 9e5ec28e78ad78e5 | F loader | decoded chunk 197759B (+2926B nested payload) | ok=true ret=function |
| ade2ae077057da93 | E | 468611B | ok=true ret=function |
| c18b03a9e471028e | E | 279161B | ok=true ret=function |
| c212d22c38175be6 | E | 422334B | ok=true ret=function |
| c2ac475cde6566ba | E | 151334B | ok=true ret=function |
| c42f98d6f5336e88 | E | 468612B | ok=true ret=function |
| cc8ad83efc369765 | F loader | decoded chunk 149217B | ok=true ret=function |
| d3020c215866ae67 | E | 100045B | ok=true ret=function |
| ea0cbcd1c5aedb98 | E | 168710B | ok=true ret=function |
| ee05ffed3a416c34 | E | 311823B | ok=true ret=function |
| f2e831690ad42347 | E | 107251B | ok=true ret=function |
| f6836f56143e8ebd | E | 169275B | ok=true ret=function |
| f7ae9b716f667d5b | E | 158252B | ok=true ret=function |

## Notes

- v14.1 continues the v14.0.x THIRD VM generation: "generated using Luraph"
  banner + wrapped-function VM `return(function(~34 params)BODY end)(ARGS)(...)`.
  Shape E deferral (drop the trailing `(...)`) returns the program entry
  function -- all 32 E-VMs boot ok=true.
- NEW for v14.1 vs v14.0.2: the arg list of the VM call now carries the
  program-closure table `{function(b)...end}` IN THE ARGS (v14.0.2 carried
  `{}` there) and a numeric KEYS table `,{0X185,...}` -- the keychain is
  polymorphic per sample; boot evidence unaffected (shape E rule covers it).
- 3 F-loader chains (813b3012/9e5ec28e/cc8ad83e) decode via the quiet
  loadstring wrap; the decoded chunks are themselves shape-E wrapped-fn VMs
  that boot standalone ok=true. 9e5ec28e carries a nested 2926B payload.
- Quiet decode FAST everywhere (rc=0, seconds); program-phase stops are the
  honest Roblox-globals stop (game:GetService / hookfunction / getgenv) --
  no anti-tamper whirlpools observed (LESSONS Rule 1 holds).
- Program content: Roblox combat/utility scripts (Blox Fruits-class:
  AttackFunction, getgenv().ClickM1, hookfunction on activeController etc.).
