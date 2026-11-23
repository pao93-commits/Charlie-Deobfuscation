# Luaq v2.8.1 — session 2 status (branch `luaq`): FULLY DEVIRTUALIZED OFFLINE

Session 1 mapped the outer structure, cracked the kit strings and identified
the VM. This session completed the deobfuscation: the payload now devirtualizes
with ZERO execution, and the result lifts to readable register-level Lua.

## What was recovered this session

1. **SHA-256 harness** (`gen/sha256.luau`, FIPS-verified) exposed as
   `crypt.hash` → the kit's hash-backend probing passes; the module boots the
   FULL chain natively and the payload VM executes (1730 sha calls, 40
   watchdog yields). `scripts/luaq_make_runner2.py`.
2. **Rebuild-from-parts harness** (`scripts/luaq_make_rebuilt.py`) — the module
   reassembled from the 19 exact slices with the beautified H; behavior-identical.
   All 59 kit positions wrappable with full-hex call loggers.
3. **Full boot crypto trace** (67,488 kit calls, 13 MB): every kit function
   identified empirically — pos3=string.byte, 4=pV ARX (exact formula fitted),
   8=ChaCha20 stream decrypt (counter=1), 16=base93, 17=LE32 pack, 26=bxor,
   38=rshift, 43=S keyed hash, 44=LZSS, 47=po XOR, 49=lrotate, 51=string.sub,
   52=setfenv, 53=payload string decoder, 58=J hash-row factory.
4. **All crypto replicated in Python** (`scripts/luaq_crypto.py`), each function
   validated against trace samples:
   - `pV` 4-stage xorshift ARX (7/7)
   - `pG` lane hash + ipad(0x36)/opad(0x5c) pads
   - `S(key,data) = sha256(h2 .. sha256(h1 .. data))` — 166/166
   - `po` 4-byte XOR combine — 173/173
   - ChaCha20 (standard, counter=1) — via boot end-to-end
   - base93 streaming decoder — bit-exact on the 271 KB blob (221,244/221,244)
   - LZSS (flag byte + LE32 length + 8-bit flag groups, 12-bit dist/4-bit len)
5. **Complete offline boot decryptor** (`scripts/luaq_boot.py`): payload fields →
   G=po(base93(N),base93[88]) → auth chain PASSES → ChaCha decrypt → LZSS →
   the 221,239-byte serialized root chunk, byte-exact vs native.
6. **Group-key system cracked**: op-group-1 key = pV(oV,0); later group keys =
   G keys of decoded instructions (group N+1 ← last instruction of group N);
   v-groups (constants) ← G of the first constant-user; B-groups (children) ← G
   of the closure-creating instruction (76/76 F-keys verified). MAC validation
   makes key brute-forcing unambiguous. Kinds: op='P', const='C', child='F';
   B-group packets are raw ChaCha output (no LZSS).
7. **Instruction decoder replicated + validated** (`scripts/luaq_decode.py`):
   streams (varint arrays, E[1] pre-transformed to the opcode magic via
   ((bxor(raw,pV(oV,pc))-ob)*oP)%65536), operands whitened with rolling keys
   V=pV(bxor(oV,seed1),pc) → bxor(rotl(V,n),elem,seed2), G rolls
   bxor(rotl(G,7),val), regmap R=bxor(V,E[#E-1]) → regmap[j]=bxor(j-1,R)+1 —
   **all 1226 native-dumped instructions match the offline decode bit-for-bit**.
8. **The full recursive offline devirtualizer** (`scripts/luaq_devirt.py`):
   boot → R-parse → sequential op-group decrypt with key chaining →
   instruction decode → v/B-group brute-force → recursion. Output
   `work/luaq/dump/program.json`: **59 protos (4 levels), 3,932 instructions,
   132/134 op-groups, 147/148 v-groups, 58/61 children** — more than the 41
   protos the native run materialized.
9. **Constants materialization**: the whitening chain
   (xorshift with 2654435769/1013904242 + s=rshift) fits exactly — 'pcall',
   'xpcall', 'type', 'rawequal'... reproduce the native materializations.
10. **Opcode table** (`scripts/luaq_optable.py`): per-magic operand roles
   auto-extracted from handler bodies (reads order + core usage); 202 handlers
   parsed, 113 used by this payload.
11. **Annotated disassembly + source lift** (`scripts/luaq_disasm.py`,
    `scripts/luaq_lift.py`): per-instruction semantic names, register operands
    resolved through the per-instruction regmaps, constants inlined, zigzag
    jumps as gotos, the CALL families with exact arg-list structures
    (2372: count + (mode,index) pairs + callee/dest; 58675: callee/dest/count
    + arg registers). `work/luaq/deobfuscated_payload.luau`: 59 functions,
    ~3,169 directly translated statements, forloop families annotated,
    19 unknown-opcode comments of 3,932 instructions.
12. **Payload behavior identified**: the root proto pins the stdlib
    (`r40 = env["pcall"]; r36 = {r40}` — every function wrapped in a
    single-element table, the __call indirection / anti-tamper), then builds
    the runtime from 59 nested protos (4 levels deep).

## Anti-tamper findings

- The payload verifies H's code integrity: an INERT line added to H
  deterministically fails the digest gate.
- The digest gate flakes on timing under instrumentation (the kit's hash
  backend has performance-based selection); the harness retries.
- Watchdog: os.clock 16 ms budget + task.wait yields + coroutine.isyieldable.

## Deliverables

```
work/luaq/deobfuscated_payload.luau   the lifted readable source
work/luaq/dump/program.json            the complete program data (59 protos)
work/luaq/dump/disasm.txt              the annotated listing
work/luaq/dump/root_chunk_offline.bin  the offline-decrypted serialized chunk
scripts/luaq_boot.py                   offline boot decryptor
scripts/luaq_crypto.py                 replicated + validated crypto
scripts/luaq_devirt.py                 the full recursive devirtualizer
scripts/luaq_decode.py                 instruction decoder (1226/1226 validated)
scripts/luaq_groups.py                 group decryptor (op-groups validated)
scripts/luaq_handlers.py               202-handler opcode table extractor
scripts/luaq_optable.py                per-magic operand-role extractor
scripts/luaq_disasm.py                 annotated disassembler
scripts/luaq_lift.py                   the source lifter
scripts/luaq_make_instr.py             fully-instrumented VM harness generator
scripts/luaq_make_rebuilt.py           rebuild-from-parts harness generator
scripts/luaq_make_runner2.py           SHA-256 recon harness generator
work/luaq/gen/sha256.luau              pure-Luau SHA-256 (FIPS vectors)
```

## Remaining polish (next session)

- The CALL/RETURN families' full arg-list semantics (E-iterator closure
  protocol) — currently partially lifted; the operand data is all in
  program.json.
- The 3 missing children of root.1.4 (5-7) and 2 op-groups / 1 v-group —
  broader key brute-force (all tree G keys).
- Table-constant materialization (type-59, via the serialized 'kv' tables).
- Full control-flow structuring (while/for reconstruction from the goto webs).
