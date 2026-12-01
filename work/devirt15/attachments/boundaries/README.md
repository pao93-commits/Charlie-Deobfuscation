# Boundaries (not devirts)

These four samples produced no recoverable program in the engine harness:

| sample | evidence |
|---|---|
| loadstring3 | `readu8(buffer expected, got nil)` -- VM chunk without its program-data stage (same class as v15.2 776fcb7d); 0 statements |
| luarmor1_inner | 20s storm timeout -- the decode did not complete, so the environment is failing an anti-tamper check (20-second rule); 0 statements |
| luraph-032 | 90s storm timeout -- same class; 0 statements |
| message-74-032 | 20s storm timeout -- same class; 0 statements |

The 11-byte `return {}` files that used to sit here were stubs, not
devirtualizations. They are replaced by this record. Each sample stays in the
audit as a FAIL until a faithful environment is available.
