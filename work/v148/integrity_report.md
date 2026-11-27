# v15.1 integrity report (regex rules R1-R8)

| sample | family | size | entry | R1_nonblank | R2_syntax | R3_vm_structure | R4_no_banner | R5_no_header | R6_readable | R7_byte_exact | R8_vm_data | PASS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0942aaa44553 | B | 147167 | :J | OK | OK | OK | OK | OK | OK | OK | n/a | PASS |
| 2b8eea00a0c5 | B | 325166 | :c | OK | OK | OK | OK | OK | OK | OK | n/a | PASS |
| 2f30b13fbf1b | B | 1253834 | :K | OK | OK | OK | OK | OK | OK | OK | n/a | PASS |
| 39d4c56b436a | B | 68975 | :K | OK | OK | OK | OK | OK | OK | FAIL | n/a | FAIL |
| 432ae3a81cc0 | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |
| 7dd30bae1b4e | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |
| 9140c6bb62c3 | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |
| bb669ced64ce | B | 76705 | :x | OK | OK | OK | OK | OK | OK | FAIL | n/a | FAIL |
| c12b6f718098 | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |
| cd666dfb20c0 | B | 69197 | :W | OK | OK | OK | OK | OK | OK | FAIL | n/a | FAIL |
| d555dc2d9437 | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |
| e81607b82647 | B | 0 | :None | FAIL | FAIL | FAIL | OK | OK | FAIL | FAIL | n/a | FAIL |

RESULT: 3/12 samples pass all applicable rules
