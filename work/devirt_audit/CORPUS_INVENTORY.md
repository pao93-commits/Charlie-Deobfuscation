# CORPUS INVENTORY (devirtualization status per sample group)

Generated this session. devirt-PASS = real devirtualized program output (strict S1-S8 audited); skip/other = honest non-pass tiers (loader variants / VM_PAYLOAD / boot-blocked / sibling-mapped).

| samples dir | files | devirt-PASS | skip/other tier |
|---|---|---|---|
| attachments | 17 | 9 | 0 |
| v14_0_2 | 11 | 0 | 0 |
| v14_0_3 | 19 | 0 | 0 |
| v14_1 | 35 | 7 | 28 |
| v14_2 | 83 | 23 | 59 |
| v14_3 | 858 | 0 | 0 |
| v14_4 | 21 | 0 | 21 |
| v14_4_1 | 697 | 0 | 0 |
| v14_4_2 | 160 | 0 | 0 |
| v14_5 | 13 | 0 | 13 |
| v14_5_1 | 36 | 0 | 0 |
| v14_5_2 | 157 | 0 | 0 |
| v14_6 | 1000 | 0 | 0 |
| v14_6_0 | 1 | 0 | 0 |
| v14_6_2 | 2 | 0 | 0 |
| v14_7 | 74 | 0 | 0 |
| v14_8 | 12 | 0 | 0 |
| v14_9 | 7 | 0 | 0 |
| v15_0 | 12 | 0 | 0 |
| v15_1 | 7 | 0 | 0 |
| v15_2 | 6 | 0 | 0 |
| zain20m | 23 | 0 | 23 |

TOTAL samples: 3251 | devirt-PASS: 39 | skip/other-tier: 144

Tiers:
- devirt-PASS: engine extracted real program closures, luau-ast SYNTAX-OK, strict S1-S8 clean (S5/S6 residuals documented).
- SKIP:no-closures-table: loader variants - the program lives in the runtime data buffer (bytecode-lifter class, Track B).
- VM_PAYLOAD: v15.x style-2 machines (program = encrypted pools; Track B static decryption pipeline is the path).
- boot-blocked: anti-tamper env fingerprint (task/Instance probes) - endless-loop decoys, FAST-DECODE aborts.
- sibling-mapped (zain20m): 13 re-obfuscations of already-processed corpus samples; sibling evidence applies.
