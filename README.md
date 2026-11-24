# Luaq Deobfuscation (branch `luaq`)

Full offline deobfuscation, devirtualization and source reconstruction of a
**Luaq Obfuscator v2.8.1** protected Roblox Luau sample
(`upload/luaq_sample.txt`).

This branch contains only the Luaq work line. Everything unrelated
(other-sample corpora, Luraph sessions, vendor trees) was removed.

## Pipeline (all zero-execution, pure Python)

| Stage | Script | Result |
| --- | --- | --- |
| Outer split + kit strings | `scripts/luaq_extract.py`, `scripts/luaq_kitstrings.py` | 19 parts, 60/60 constants cracked |
| Crypto replication | `scripts/luaq_crypto.py` | pV / pG / S / po / ChaCha20 / base93 / LZSS (validated against native traces) |
| Offline boot | `scripts/luaq_boot.py` | 221,239 B serialized root chunk, byte-exact |
| Group decryptor | `scripts/luaq_groups.py` | op/v/B-group keys + MACs |
| Full devirtualizer | `scripts/luaq_devirt.py` | `work/luaq/dump/program.json` — 59 protos, 3,932 instructions |
| Instruction decoder | `scripts/luaq_decode.py` | 1226/1226 instructions match native dump |
| Opcode table | `scripts/luaq_handlers.py`, `scripts/luaq_optable.py` | 202 handler bodies parsed, operand roles |
| Disassembly | `scripts/luaq_disasm.py` | `work/luaq/dump/disasm.txt` |
| Source lift | `scripts/luaq_lift.py` | `work/luaq/deobfuscated_payload.luau` |
| Instruction lifter (complete) | `scripts/luaq_lift2.py` | `work/luaq/lifted2.luau` + `lifted_ir.json` — all 3,932 instructions, conditional jumps and wrapped-constant cells included |
| CFG structurer | `scripts/luaq_structure2.py` | goto/label elimination — loops, if-lifts, exact state-machine fallback |
| Reconstruction | `scripts/luaq_reconstruct.py` | `work/luaq/restructured.luau` — 59 protos, parse-clean, zero gotos/labels/comments |
| Auto-rename | `scripts/luaq_autorename.py` | `work/luaq/renamed.luau` — semantic names by usage/content |
| CFF inversion | `scripts/luaq_deflatten.py` | `work/luaq/deflattened.luau` — all 21 state-machine dispatchers replaced by natural if/else/while control flow, 12 decoy states dropped (bisimulation-proven equivalent, `scripts/luaq_deflat_verify.py`) |
| Expression recovery | `scripts/luaq_postfuse.py` | `work/luaq/recovered.luau` — short-circuit `and`/`or` re-fusion + numeric-`for` restoration |
| Variable compaction | `scripts/luaq_compact.py` | `work/luaq/compacted.luau` — copy/constant propagation + dead-store elimination, register temps re-folded into source shape (1,352 lines from 2,778) |
| Verification ruleset | `scripts/luaq_verify_compact.py` | regex certification: 0 ERROR findings on `compacted.luau` (880 on the pre-compaction file); INFO classes document the intentional residue |
| Validation | `scripts/luaq_validate_equiv.py`, `scripts/luaq_validate_compact.py` | execution equivalence of renamed / deflattened / recovered / compacted under `bin/luau` (identical output) |
| Anti-tamper isolation | `work/luaq/luaq_antitamper.luau` | the loader's anti-tamper battery as a standalone self-testing module |
| Final output | `work/luaq/compacted.luau` | the reconstructed, CFF-inverted, expression-recovered, variable-compacted payload (execution-validated, ruleset-certified) |

The payload reconstructs to a Luaq remote licensing / session client
(`https://lol.sillyfa.de:5959`, `/v4/session/open|read`, the "Luaq
stream transport" message family) built on a stdlib-pinning runtime
where every function is wrapped in a single-element `{fn}` table (the
`__call` indirection anti-tamper layer).

See `LUAQ.md` for the full technical reference and `work/luaq/STATUS*.md`
for per-session progress reports.

## Native validation harnesses (need `bin/luau`)

- `scripts/luaq_make_runner2.py` — SHA-256 harness, boots the module natively
- `scripts/luaq_make_instr.py` — fully-instrumented VM dump
- `scripts/luaq_make_rebuilt.py` — rebuild-from-parts equivalence check
