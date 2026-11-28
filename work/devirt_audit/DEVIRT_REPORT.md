# STRICT LEFTOVER AUDIT (rules S1-S8, user directive 2026-11-28)

Legacy deob outputs: 0/755 strict-pass (the audit that triggered the devirt engine).
DEVIRTUALIZED outputs (`work/devirt/*/`): audited with the same rules;

| family | devirt files | strict-pass | notes |
|---|---|---|---|
| v140_2 | 1 | 1 | runtime-encoded constants (S5) + real hooks (S6) = documented residual classes |
| v140_3 | 1 | 1 | runtime-encoded constants (S5) + real hooks (S6) = documented residual classes |
| v141 | 7 | 7 | runtime-encoded constants (S5) + real hooks (S6) = documented residual classes |
| v142 | 23 | 23 | runtime-encoded constants (S5) + real hooks (S6) = documented residual classes |
| **TOTAL** | **32** | **32** | |

SKIP classes (honest verdicts, awaiting the bytecode/data lifter):
- loader variants (empty closures table; program = runtime data buffer)
- table-literal VMs v14.4/v14.5/v14.5.1/v14.6.x (program = numeric constants in handler code)
Both require Track B (VM-state lifter) -- closure extraction does not apply.
