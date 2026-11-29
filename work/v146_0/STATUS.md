# v14.6.0 Round Status

Corpus: 1 sample (`38efd642c16bd672.lua`, 946722B, sha-verified).

| stem | entry | deob artifact | run evidence |
|------|-------|---------------|--------------|
| 38efd642c16bd672 | `:Iw` | banner-stripped 946643B | deferred-entry BOOT=PASS: VM-FINISHED ok=true ret=function (<1s) |

Same v14.x table-literal VM family as v14.6.2 (numeric-literal obfuscated
handlers, no loadstring refs, no data blobs). The quiet full run boots,
deserializes and starts the program; the program phase stops at
`attempt to index nil with 'GetService'` (the program calls
`game:GetService(...)` — a Roblox global absent in the CLI env). Boot
evidence = PASS; program phase needs Roblox runtime globals.

Integrity R1-R8: 1/1 PASS (`integrity_report.md`). Pretty render:
946643 -> 1175308B, SYNTAX-OK.
