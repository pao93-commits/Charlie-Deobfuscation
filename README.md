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
| Reconstruction | `scripts/luaq_reconstruct.py` | structured, comment-free source |
| Auto-rename | `scripts/luaq_rename.py` | semantic variable/function names |
| Final output | `work/luaq/reconstructed.luau` | the reconstructed payload |

See `LUAQ.md` for the full technical reference and `work/luaq/STATUS*.md`
for per-session progress reports.

## Native validation harnesses (need `bin/luau`)

- `scripts/luaq_make_runner2.py` — SHA-256 harness, boots the module natively
- `scripts/luaq_make_instr.py` — fully-instrumented VM dump
- `scripts/luaq_make_rebuilt.py` — rebuild-from-parts equivalence check
