# Luaq Obfuscator v2.8.1 — architecture notes (branch `luaq`)

Companion to `work/luaq/STATUS.md` (session 1 report). This file is the
reference layer: exact mappings, formats and constants recovered from
`upload/luaq_sample.txt` (606 KB). Everything here is static-analysis ground
truth unless marked "live-confirmed" (observed in the sandboxed recon run).

## 1. Module shape

```lua
return ({ [N]=accessor..., ["H"]=bootstrap, [29]=kitFactory }):H()(  ...varargs... )
```

- 18 numeric slots: env accessor closures (`function(p,o,b,...) return PARAM.MEMBER; end`).
- `H` (313 KB): serialiser + crypto + VM bootstrap.
- `[29]` (292 KB): the "kit factory" — builds the 59-value runtime kit
  (stdlib functions + crypto + anti-tamper probes + the payload container).
- `H(table)` returns the module function; it is called with the chunk varargs.
- `H` and `[29]` delete themselves from the table while running;
  `function()M=nil end` (kit value) is the finalizer.

## 2. Accessor map (18 slots)

| slot | arg# | library | member | runtime call in kit factory |
| ---: | ---: | --- | --- | --- |
| 182 | 1 | bit32 | lrotate | `p[182](bit32)` |
| 213 | 2 | string | rep | `p[213](nil, string)` |
| 131 | 2 | string | byte | `p[131](nil, string)` |
| 242 | 3 | table | freeze | `p[242](nil, nil, table)` |
| 187 | 5 | bit32 | lshift | `p[187](nil×4, bit32)` |
| 194 | 5 | bit32 | bnot | `p[194](nil×4, bit32)` |
| 252 | 5 | bit32 | band | `p[252](nil×4, bit32)` |
| 230 | 5 | math | floor | `p[230](nil×4, math)` |
| 149 | 5 | table | create | `p[149](nil×4, table)` |
| 217 | 8 | coroutine | running | `p[217](nil×7, coroutine)` |
| 160 | 11 | table | isfrozen | `p[160](nil×10, table)` |
| 181 | 11 | bit32 | bxor | `p[181](nil×10, bit32)` |
| 180 | 12 | table | unpack | `p[180](nil×11, table)` |
| 232 | 12 | table | move | `p[232](nil×11, table)` |
| 167 | 12 | bit32 | rrotate | `p[167](nil×11, bit32)` |
| 155 | 16 | string | sub | `p[155](nil×15, string)` |
| 142 | 13 | bit32 | bor | `p[142](nil×12, bit32)` |

Plain globals complete the kit (38 values): math.max, getmetatable, pcall,
math.min, select, pairs, table.concat, type, rawequal, setmetatable,
tonumber, math.ceil, setfenv, bit32.rshift, getfenv, string.char, next,
error, unpack, tostring, rawget.

## 3. Kit map (59 values, positional)

`H`'s destructure `local q,pE,G,...,w = I(p)` aligns 1:1 with the kit
factory's return `return z,R,V,...,W`:

```
 1 q←z(coroutine.running)   31 pE←R(select)          61 (59 values total; see
 2 pE...                                                           kitfactory.luau
                                                                  return stmt)
```

Key identities used by the bootstrap `H` (position → H-local → identity):

| H-local | kit value | identity | role in H |
| --- | --- | --- | --- |
| p | b | error | `p(nil,0)` = fail everywhere |
| e | k | kit string decoder | `e(N)` = decrypted string (k(N)) |
| E | a | table.move | arg shuffle |
| l | pV | (kit) | key deriv |
| w | W | payload table {a, N, Y, e, [26],[34],[88],[119],[41]} | VM boot |
| P | O | (watchdog) | called in all loops |
| G | V | (base93 decoder) | `r(...)` in boot |
| d | po | 4-byte XOR cipher | payload combine |
| H | X | kit cipher | group decrypt |
| K | e | pcall | digest gate |
| J | Y | constant-time-equal | auth compare |
| U | g | LZSS/decompress | payload expansion |
| A,Q | pu,pF | coroutine adapters | VM re-entry |
| R | n | unpack | result spread |
| N | p | table.unpack | module return |
| pp | Z | (sentinel) | `pp(po)` = {n=0} marker |

(The full 59-name alignment is in `work/luaq/parts/manifest.json` +
`pretty/kitfactory.luau` tail; names shadow per scope, so per-scope
resolution is required when reading — the table above lists the verified
call-level identities.)

## 4. Kit string constants (60, all decrypted)

Scheme: `plain = xor(base93decode(entry[1]), (entry[3] + i*entry[2]) % 256)`
with the 93-char alphabet `"8wW'du`3~U4yh?a-<Los/:iN^>\\7]X!OS2Gr#ZF{9PVY6qMI|e%@.+kBnRg0H$},=j1cbETpQlC5;_f*DKJ)z&vAt(x"`.
Full listing: `work/luaq/kit_strings.json`. Highlights:

```
k(2)='crypt'            k(4)='hash'            k(3)='hmac'
k(5)='ComputeStringHash' k(6)='HashAlgorithm'  k(8)='Sha256'
k(20)='EncodingService' k(7)='Enum'            k(21)='sha256' k(26)='SHA256'
k(12)=SHA256('')        k(15)=SHA256('abc')     (raw 32-byte digests)
k(33)='LUAQ_LOCAL_AUTHENTICATION_KEY_V3\0'     k(47)='LUAQ_LOCAL_ENCRYPTION_KEY_V3\0'
k(60)='LUAQ_LOCAL_PAYLOAD_V3\0'                 k(35)='LUAQ_ACCESS_V2\0'
k(55)='LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0'
k(59)='LUAQ_GUARD_CAPABILITY_V1\09122f83d-...    k(57)='LUAQ_REGION_V1\0'
k(41)='LUAQ%'           k(38)='invalid numeric for bounds'
k(40)='__iter' k(48)='__call' k(56)='__metatable' k(53)='kv'
k(43/44/58) = '-Infinity'/'NaN'/'Infinity'
```

## 5. Payload container `W`

| field | content |
| --- | --- |
| `a` | `[=[LUAQ%...]=]` — 271,140-byte encrypted blob (prefix `LUAQ%`, char 6 = base93 seed) |
| `N`, `[88]` | base93 keys, XOR-combined (`d`) into boot key `G` |
| `[34]` | base93 key `b` (auth + decrypt) |
| `Y` | base93 auth signature (constant-time compared at boot) |
| `e`, `[26]` | base93 pair, XOR-combined into key 1 |
| `[119]` | base93 value, combined with a digest-derived string into key 2 |
| `[41]` | `9122f83d-7807-4dc8-961d-1730899feffe` (guard UUID) |

## 6. Anti-tamper battery (kit factory)

- **Hash backends** tried in order: `crypt.hash`, `crypt.hmac.hash`,
  `EncodingService:ComputeStringHash(data, Enum.HashAlgorithm.Sha256)`;
  each verified against SHA-256 raw-digest test vectors; constant-time compare.
- **Reference pinning**: pinned global/member references re-checked with
  `rawequal` before AND after every use (anti-hooking); any mismatch → `error(nil,0)`.
- **Watchdog**: `os.clock` + 16 ms budget + `task.wait` yield + `coroutine.isyieldable` — `P()` sprinkled in every loop.
- **cloneref** probing (executor fingerprint).
- Silent-failure design: the digest gate at boot returns an EMPTY FUNCTION on
  mismatch (no error surface for the caller).

## 7. VM (in `H`)

- Register machine `p[1..]`, per-proto state in `b` with decoded-instruction
  cache `b.D[pc]`, protos `b.C`, constants `b.K` (+ `a` flags + `pc` pairs),
  groups `v` (constants, ≤64/group) and `op` (upvalues, ≤64/group) with
  per-group `{8-char id → 32-char key}` maps + seeds, closure descriptors
  `B`, dispatch seed `oV`, register map config `oG/oP/ob`.
- Dispatch: `g = ARX(oV, 1148507319)`, `r = S + g`, binary tree (201 nodes),
  leaf guards `Z==MAGIC and P==R and k==Y and P[1]==Z`; advance
  `S = w[d]-g`, `d = g%3+1`, `w = {4216844485, 411778302, 1647722310}`;
  fetch state `3692194423-g`; **rekey handler** `1647722310` remixes `g`
  mid-run (`(51461*p+675479552*G+3011634458) % 2^32`).
- **202 opcodes** (magic 350..64581); instructions lazily decrypted per pc
  via `V(n, seed1, proto, stream, pc, seed2)` — 198 distinct call sites.
- Arithmetic opcode sub-table (handler `Z==40304`): 41 `+`, 10 `-`, 114 `*`,
  84 `/`, 80 `//`, 63 `%`, 67 `^`, 99 `..`, 126 `==`, 9 `~=`, 49 `<`,
  108 `<=`, 103 `>`, 85 `>=`.
- Closure calls re-enter the VM through the `E` iterator protocol
  (`oU/oO/oN/ot/oA` states), same family as Luraph's closure factories.

## 8. Repo layout for this family

```
upload/luaq_sample.txt            the sample
work/luaq/parts/                 19 exact source slices + manifest.json
work/luaq/pretty/H.luau          bootstrap, beautified (23,586 lines)
work/luaq/pretty/kitfactory.luau kit factory, beautified (1,049 lines)
work/luaq/kit_strings.json       60 decrypted kit strings
work/luaq/payload_fields.json    the W container fields
work/luaq/gen/runner.luau        sandboxed recon harness (generated)
scripts/luaq_extract.py          structure extractor
scripts/luaq_beautify.py         whitespace-only beautifier + token check
scripts/luaq_kitstrings.py       offline kit-string decryptor
scripts/luaq_make_runner.py      harness generator
```

See `work/luaq/STATUS.md` for the session narrative, sandbox-run transcript
and the ordered milestone list (SHA-256 harness → instruction dump → offline
blob decryptor → opcode table + lifter).


## 9. Session 2: the complete offline devirtualization (branch `luaq`)

See `work/luaq/STATUS2.md` for the full narrative. Highlights:

- **All kit crypto replicated in Python** (`scripts/luaq_crypto.py`), every
  primitive validated against the native kit-call trace:
  `pV` ARX, `pG` lane-hash with ipad/opad pads,
  `S(key,data)=sha256(h2..sha256(h1..data))` (166/166), `po` XOR (173/173),
  ChaCha20 (counter=1), base93 (bit-exact over the 271 KB blob), LZSS.
- **Boot chain offline** (`scripts/luaq_boot.py`): auth verify PASSES, the
  decrypted + decompressed 221,239-byte serialized chunk is byte-exact.
- **Group decryption** (`scripts/luaq_groups.py` + `luaq_devirt.py`):
  `E_str='LUAQ_ACCESS_V2\0'+kind+'\0'+str(g)+'\0'+LE32(key)` →
  `map_id=S(ok,E_str+'\0')[:8]` → map lookup → `derived=po(V,S(ok,E_str+'\x01'))`
  → region string → MAC (verified) → ChaCha → (LZSS for op/v; raw for B).
  Keys: op-group-1 = `pV(oV,0)`; later groups = instruction G keys (group N+1
  ← last instruction of group N); constants ← first constant-user's G;
  children ← closure-creating instruction's G (76/76 verified).
- **Instruction decoder** (`scripts/luaq_decode.py`) — 1226/1226 native-dump
  bit-exact: streams are per-pc varint sources; E[1] transforms to the opcode
  magic via `((bxor(raw,pV(oV,pc))-ob)*oP)%65536`; operands whiten with
  rolling keys `V=pV(bxor(oV,seed1),pc)`, `V=bxor(rotl(V,n),elem,seed2)`,
  `G=bxor(rotl(G,7),val)`; regmap selector `R=bxor(V,E[#E-1])`.
- **Program tree** (`work/luaq/dump/program.json`): 59 protos, 3,932
  instructions, 132/134 op-groups, 147/148 constant groups, 58/61 children.
- **Lifted source** (`work/luaq/deobfuscated_payload.luau`): 59 functions with
  resolved registers, inlined constants, goto control flow — the payload is a
  stdlib-pinning + wrapped-function runtime (single-element tables as the
  __call indirection layer).
- The kit-string table in section 4 remains valid; kinds: op='P',
  const='C', child='F' (kit strings 52/51/36).

## 10. Session 3 (3b-3f): complete reconstruction

See `work/luaq/STATUS3.md`. Reference-level additions:

- **Proto C map**: the VM reads `P.C[o] = b() + 1` (H.luau:151-157);
  the serialized value needs +1 to become the register index. Params
  bind `r{c+1}` in the reconstruction.
- **Wrapped-constant cells**: the constants array O is per-proto and
  every constant is boxed in a one-element table; `O[i][1]` reads a
  constant, `O[i][1] = v` REPLACES it (the `__call` indirection layer
  and persistent state cells). 13 write sites (magics 15803/26425/51566).
- **Conditional jumps**: the jump family (`if not p[F] then k=k+E`)
  numbers 244 instructions across 15 magics; the mega 59993/34953/39660
  forms carry a register MOVE before the conditional jump.
- **Payload**: a Luaq remote licensing/session client
  (`https://lol.sillyfa.de:5959`, `/v4/session/open`, `/v4/session/read`,
  `challenge_expired`, `context_rejected`, "Luaq stream transport"
  messages) over a stdlib-pinning `{fn}`-wrapper runtime.
- **Anti-tamper**: isolated in `work/luaq/luaq_antitamper.luau` with
  the full battery: silent error(nil,0), constant-time compare, the
  watchdog (coroutine-identity pinning + 16 ms budget + task.wait),
  crypt.hash / EncodingService backend probes (FIPS vectors, cloneref
  fingerprint, performance-based selection, rawequal re-pinning before
  and after every use), format/auth/digest gates (silent empty-function
  failure).
- **Final outputs**: `work/luaq/restructured.luau` (goto-free structured
  source) and `work/luaq/renamed.luau` (semantic names, execution-
  validated).

## 11. Session 4: CFF inversion (de-flattening)

See `work/luaq/STATUS4.md`. The 21 state-machine dispatchers left by the
session-3 structurer are inverted to natural control flow by
`scripts/luaq_deflatten.py`:

- **Transition grammar** of the flattened blocks: `[uncond N]`,
  `[uncond F, cond C -> T]`, `[uncond F, cond C -> return]`,
  `[return]`; body statements may sit between the fallthrough write and
  the conditional override, so blocks are partitioned by top-level
  statement kind, not by contiguous tails.
- **Join selection** for 2-way branches is a BFS-meet (closest common
  state by path distance) that expands through enclosing merge states;
  a topological minimum picks wrong joins around short-circuit `or`
  regions (`pack_result or tmp5 >= 3` compiled as two states that both
  feed the join state).
- **Loops**: test-only headers become `while (cond) do` (both branch
  orientations); loop exits become `break` to the after-loop
  continuation or inlined straight-line return chains; conditional
  edges to the header become `if C then continue end`.
- **Decoys**: 12 unreachable states dropped.
- Output `work/luaq/deflattened.luau`: 2,818 lines (from 6,508), zero
  dispatchers, zero comments, parse-clean; 139 ifs / 2 whiles / 1 break.
- **Proofs**: execution equivalence under `bin/luau` (identical
  46-char encrypted result from `pin_12_globals`, identical closure
  shapes from `build_closures_root`) plus per-machine bisimulation of
  the dispatcher semantics against the parsed-back structured code
  (21/21 equivalent) -- `scripts/luaq_validate_equiv.py`,
  `scripts/luaq_deflat_verify.py`.

### Session 4b: expression recovery

`scripts/luaq_postfuse.py` -> `work/luaq/recovered.luau`: short-circuit
re-fusion (12 `and`/`or` sites, exact single-evaluation semantics) and
numeric-for reconstruction (the attempt loop; guarded by a
no-perturbation write check). Execution equivalence holds for all three
artifacts (`renamed` / `deflattened` / `recovered`).

## 12. Session 5: variable compaction + regex verification

The CFF-inverted file still carried the VM lifter's register style:
every intermediate value parked in a single-use temp local
(`env_read = env["table"]; tmp30 = "pack"; tmp29 = env_read[tmp30]`).

`scripts/luaq_compact.py` (AST-level, `bin/luau-ast` as parser) performs
copy/constant propagation + dead-store elimination with a per-block
dataflow model: pure-RHS entries, single-use inlining from a positional
pre-scan, side-effect freezing (calls / table & global writes / compound
statements; captured-variable and metamethod-capable entries), dependency
invalidation for value-preserving aliases, branch merge-reduce, frozen
state for loop bodies, write-target-base substitution under the entry
invariant, and a final whole-tree dead sweep (bare `...` included).
Cosmetics: dot-keys, minimal parens, `;` disambiguation.

Output `work/luaq/compacted.luau`: 1,352 lines (from 2,778), 1,509
substitutions, 1,109 dead defs removed, 937 dead names pruned. The
single-element `{fn}` cell bases keep identity; value-preserving aliases
stay.

`scripts/luaq_verify_compact.py` certifies the artifact with a regex
rule set: 8 ERROR classes (literal/alias/chain-key spread, dead assigns,
unused decls, un-dotted keys) and 6 INFO classes for intentional residue
(anti-tamper literal calls, dep-locked temps, const-dispatch arms,
nil registers, the `VMSTMT55945_3` global marker, value-preserving
aliases). Scope-correct counting (regions, string masking, decl-list
correction, file-wide top-level scope, reassignment-between scan).
`recovered.luau` = 880 ERROR findings; `compacted.luau` = 0.

Validated by `scripts/luaq_compact_test.py` (20/20 synthetic cases,
parse + execution checked per case) and `scripts/luaq_validate_compact.py`
(execution equivalence: identical output and exit code).

## 13. Session 7: live-backend validation + regular stream tracking

The replicated signal was validated against the **live** backend
(`https://lol.sillyfa.de:5959`, the base URL baked into the sample):

* `POST /v4/session/challenge` with the exact client bytes
  (`{"buildId":"9122f83d-…","capability":"QPVnoEhb-…jb4"}`) and the full
  captured session header set — all six: `Host: localhost:8000`,
  `Accept: */*`, `Accept-Encoding: deflate, gzip`,
  `Roblox-Game-Id: b0809356-…`, `Roblox-Session-Id: {"GameId": …}`,
  `User-Agent: Roblox/WinInet` — is **accepted (200)** and returns a live
  challenge. The backend ignores the `Host` override.
* Live challenge shape (differs from the offline mock in encoding only):
  `buildId` echoed, `nonce` 32-char base64url (not hex), `challengeTag`
  43-char base64url (not 64-char hex), `issuedAt`/`expiresAt` exactly the
  mapped 30 s freshness window, `revision` 1.
* `POST /v4/session/open` with the replica's proof construction returns
  **403 `{"error":"proof_rejected"}`** — confirming the session-6 finding:
  the proof HMAC requires the sealed license material
  (`LUAQ_SEAL_RESOLVE` hook return + `licenseKey`) that lives in the
  embedding script, not in the sample. That is the exact boundary of the
  replica: challenge leg replicates cleanly; the streamed code itself
  cannot be pulled without the sealed material.

The code that the stream client returns and that runs on the client is the
**body of the `LUAQ_RAW_V1` envelope** assembled from the 44 authenticated
region reads (magic + scale-flag length + header/region table + body), fed
to the sealed loader (loadstring re-entry) of the already-deobfuscated
runtime. Against the local server the full chain completes:
challenge → open → 44 reads → 1,841-byte envelope
(`stream_tracking/latest_envelope.bin`), decoded body in
`stream_tracking/latest_body.bin` (local server currently serves the
`MOCK-STREAMED-CODE` marker payload).

`stream_tracking/` tracks the fetched state over time;
`scripts/luaq_fetch_commit.sh` re-fetches (local full exchange + one-shot
real-backend probe) and commits/pushes any change to
`pao93-commits/Charlie-Deobfuscation` on a schedule.
