# ENGINE ROUND INVENTORY (auto-generated)

| corpus | samples | deob chunks | source artifacts | verified |
|---|---|---|---|---|
| v14_0_2 | 11 | 0 | 11 | 11 |
| v14_0_3 | 19 | 17 | 2 | 19 |
| v14_1 | 20 | 16 | 4 | 20 |
| v14_2 | 20 | 20 | 0 | 20 |
| v14_3 | 20 | 19 | 1 | 20 |
| v14_4_1 | 20 | 5 | 15 | 20 |
| v14_4_2 | 20 | 15 | 5 | 20 |
| v14_4 | 20 | 8 | 12 | 20 |
| v14_5_1 | 20 | 15 | 5 | 20 |
| v14_5_2 | 20 | 20 | 0 | 20 |
| v14_5 | 13 | 7 | 6 | 13 |
| v14_6 | 20 | 8 | 12 | 20 |
| v14_7 | 20 | 11 | 9 | 20 |
| v14_8 | 12 | 3 | 9 | 12 |
| v14_9 | 7 | 7 | 0 | 7 |
| v14x | 2 | 0 | 2 | 2 |
| v15_0 | 12 | 5 | 7 | 12 |
| v15_1 | 7 | 2 | 5 | 7 |
| v15_2 | 6 | 1 | 5 | 6 |
| zain_root | 0 | 0 | 0 | 0 |
| zain_v150 | 7 | 0 | 7 | 7 |
| zain_v151 | 7 | 2 | 5 | 7 |
| zain_v152 | 9 | 3 | 6 | 9 |
| attach (fetched*.lua.txt) | 10 | 4 | 6 | 10 |
| **TOTAL** | **322** | **188** | **134** | **322** |

Notes:
- v14.x terrorlua: 20 samples/version (or full corpus when smaller: v14.0.2=11, v14.0.3=19, v14.5=13, v14.6.0=1, v14.6.2=2, v14.8=12, v14.9=7).
- Zain20m root fetched30/31/73 = Centurion v6.2 (non-Luraph), out of scope, artifacts kept for reference.
- Verified = byte-exact chunk or beautified source artifact + bin/luau-ast SYNTAX-OK + strict rules PASS (vm modes for VM-inherent constructs).