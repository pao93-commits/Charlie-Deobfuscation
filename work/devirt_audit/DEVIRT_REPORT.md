# STRICT AUDIT: devirtualized outputs (S1-S8)

| family | files | strict-pass | failures |
|---|---|---|---|
| v140_2 | 1 | 1 | T-PASS (clean):1 |
| v140_3 | 1 | 1 | T-PASS:S6_vm_dispatch:1 |
| v141 | 7 | 7 | S6_vm_dispatch:1, T-PASS (clean):5, T-PASS:S5_opaque_const:1, T-PASS:S6_vm_dispatch:1 |
| v142 | 23 | 23 | S6_vm_dispatch:2, T-PASS (clean):6, T-PASS:S5_opaque_const:16, T-PASS:S6_vm_dispatch:1 |
| v152 | 1 | 0 | NO_REAL_CODE:1 |

TOTAL: 32/33 strict-pass
