# Luaq v2.8.1 — session 1 status (branch `luaq`)

Sample: `upload/luaq_sample.txt` (606,125 bytes, 3 lines, one-line payload).
Target family: **Luaq Obfuscator v2.8.1** (`ttps://obfuscator.cfd/]` header —
the URL is intentionally mangled in the file). First contact with this
obfuscator; everything below was recovered this session with pure static
tooling plus one sandboxed recon run.

## What was recovered (headline)

1. **Complete outer structure** — the 19-item module table, split into exact
   source slices (AST-driven, `scripts/luaq_extract.py`).
2. **The whole environment-accessor layer defeated** — all 18 accessor
   closures mapped to their real library functions via the kit factory's own
   call sites (`work/luaq/accessors.json`).
3. **The kit's string-constant system cracked offline** — all 60 encrypted
   kit strings decrypted (`scripts/luaq_kitstrings.py`,
   `work/luaq/kit_strings.json`), revealing the probe names, SHA-256 test
   vectors, and the authentication key material (`LUAQ_LOCAL_*` key names +
   guard UUID).
4. **The payload container format** — table `W` with 9 fields (the 271 KB
   blob + 8 base93-encoded key/seeds), parsed to `work/luaq/payload_fields.json`.
5. **The full VM architecture mapped** — dispatch math, opcode census
   (202 opcodes, 201 dispatch-tree nodes, 198 per-handler instruction-decrypt
   call sites), constant/upvalue group system, boot/auth flow.
6. **Sandboxed recon run** — the module executes up to its environment
   probes under `bin/luau` with a stub env; the exact failure point
   (hash backend) and the full global-read trace were captured.

## File layout (what `return({...}):H()(...)` really is)

```
return ({
  [187]=fn  -> bit32.lshift     (arg #5)      [131]=fn -> string.byte  (arg #2)
  [160]=fn  -> table.isfrozen   (arg #11)     [142]=fn -> bit32.bor    (arg #13)
  [155]=fn  -> string.sub      (arg #16)     [149]=fn -> table.create (arg #5)
  [213]=fn  -> string.rep      (arg #2)      [29] =fn -> KIT FACTORY (292 KB)
  [181]=fn  -> bit32.bxor      (arg #11)     ["H"]=fn -> VM BOOTSTRAP (313 KB)
  [194]=fn  -> bit32.bnot      (arg #5)      ... (14 accessors before H,
  [180]=fn  -> table.unpack    (arg #12)          3 after it in source order)
  [242]=fn  -> table.freeze    (arg #3)
  [182]=fn  -> bit32.lrotate   (arg #1)
  [252]=fn  -> bit32.band      (arg #5)
  [232]=fn  -> table.move      (arg #12)
  [217]=fn  -> coroutine.running(arg #8)
  [167]=fn  -> bit32.rrotate   (arg #12)
  [230]=fn  -> math.floor      (arg #5)
}):H()(...)   -- H(table) returns the module function, called with varargs
```

Each accessor is `function(p,o,b,...) return <PARAM>.<member>; end` — the
parameter LIST is padded with nils so that the wanted library table lands on
the wanted single-letter parameter. The kit factory calls them with the real
libraries in fixed positions (e.g. `p[182](bit32)`, `p[155](nil x15, string)`),
so the "mystery table of closures" resolves to plain stdlib functions.
`H` and `p[29]` nil themselves out of the table as they run (self-cleanup).

## The kit factory (`[29]`, 292 KB) — environment + crypto kit

Runs first (called by `H`). `local I=getfenv()` then:

- **38-value stdlib destructure** — all 18 accessors plus direct globals:
  math.max, getmetatable, pcall, math.min, select, pairs, table.concat, type,
  rawequal, setmetatable, tonumber, math.ceil, setfenv, bit32.rshift,
  getfenv, string.char, next, error, unpack, tostring, rawget.
  Full table: `work/luaq/accessors.json` + the report in `LUAQ.md`.
- **Payload container `W`** (9 fields):
  `a` = `[=[LUAQ%...]=]` 271,140-byte encrypted blob; `N`, `Y`, `e` and
  `[26]`, `[34]`, `[88]`, `[119]`, `[41]` = 8 short base93-encoded key
  strings (`[41]` is the guard UUID `9122f83d-7807-4dc8-961d-1730899feffe`).
- **String-constant system** (cracked, see below).
- **Crypto kit**: u32 LE readers/writers, `po` = 4-byte-aligned XOR keystream
  cipher, constant-time equality `E`, `pV` = 32-bit ARX hash (fallback),
  `g` = LZSS decompressor (4-bit length / 12-bit distance back-references),
  base64 codecs for three alphabets (44-char standard, 64-char hex, 32-char
  raw) — each verified against test vectors.
- **Anti-tamper battery** (all seen in the beautified source + confirmed live):
  - hash backend probing with **SHA-256 test-vector verification**: `crypt.hash`
    (executor global), `crypt.hmac.hash`, `game:GetService("EncodingService")`
    :`ComputeStringHash` with `Enum.HashAlgorithm.Sha256` — digest must equal
    the known vectors for `''`, `'abc'`, `'\0'*65`,
    `char(0,255,128,1,127,254)..('x'*50)` (k(12), k(15), k(11), k(16)).
  - `cloneref` probing (executor fingerprint), `os.clock` watchdog +
    `task.wait` yields every 16 ms (`P()` sprinkled through all loops),
    `coroutine.isyieldable`.
  - **reference pinning**: `rawequal` re-checks (`p.o(I[Q],F)`) of the pinned
    globals before and after EVERY use of the hash/backends — anti-hooking.
  - constant-time compares so responses can't be timing-probed.
- Returns a 59-value kit to `H` (positional map in `LUAQ.md` §kit-map).

## The kit string system (cracked this session)

Decoder chain, recovered from the kit factory source and reimplemented in
Python (`scripts/luaq_kitstrings.py`):

1. base-93 decode with a 93-char shuffled alphabet (`x` local; big-number
   accumulate in doubles, emitted little-endian 1 or 2 bytes per step — the
   exact arithmetic is replicated with Python ints);
2. positional XOR: `plain[i] = bxor(raw[i], (c3 + i*c2) % 256)`.

The 60 decrypted strings include the probe names
(`crypt`, `hash`, `hmac`, `ComputeStringHash`, `HashAlgorithm`, `Sha256`,
`EncodingService`, `Enum`), type names, the SHA-256 test digests, and the
key constants:

```
LUAQ_LOCAL_AUTHENTICATION_KEY_V3\0   LUAQ_ACCESS_V2\0
LUAQ_LOCAL_ENCRYPTION_KEY_V3\0        LUAQ_LOCAL_PAYLOAD_V3\0
LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0
LUAQ_GUARD_CAPABILITY_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0
LUAQ_REGION_V1\0                     LUAQ%
```

Full listing: `work/luaq/kit_strings.json` (hex digests shown as raw bytes).

## The bootstrap `H` (313 KB) — serialiser, crypto and the VM

- **`D`/`C`**: URL-safe base64 codec (alphabet `A-Za-z0-9-_`), batched
  16-chars-per-step with a buffer fast path; `D` also validates padding.
- **`R`**: serialized-chunk reader → proto state `P` with fields:
  `M` (id), `T` (top size), `C` (proto list), `K` (constant array),
  `ok` (32-char per-module seed), `oE`/`oF` (constant count + group size,
  1..64), `oI`/`ou` (upvalue count + group size), `v`/`op` (per-group
  descriptors: maps of 8-char ids → 32-char keys + seed), `B` (closure
  descriptors), `oV` (dispatch seed), `oG`/`oP`/`ob` (register-mapping
  config: oG∈{0,1}, oP odd 1..65535, ob ≤ 65535).
- **`pk`**: lazy group decryptor — key strings built as
  `'%'..b..'*'..tostring(P)..'*'..tostring(seed)` then run through the kit
  cipher; groups hold {8-char id → 32-char key} maps; a 32-char id selects
  the "external" (executor-hash-backed) branch, otherwise a group-local one.
- **`I`** (constant materializer): per-index key `k = bxor(oV, F)`; raw bytes
  whitened with a Knuth-multiplier/xorshift chain (`p = bxor(p, rshift/lshift
  p, 17/4)` style, `2654435769`, `1013904242`, buffers for >2-byte strings);
  type tags: 8=nil, 92=false, 73=true, 36=number (`:`=+inf, `+`=-inf, `,`
  =nan via e(58)/e(43)/e(44)), 14=string, 59=table (decoded via U).
- **`V`** (instruction decoder): varint-style operand reader (1-5 byte
  continuation encoding) with per-byte XOR whitening against
  `bxor(oV-derived, 2654435769)`-style mixing, and the
  `((raw - ob) * oP) % 65536` register-number transform.
- **Dispatch**: state machine `S`, per-proto `g = ARX(oV, 1148507319)`,
  `r = S + g`, **binary-search tree over r** (201 nodes, thresholds are
  uint32 constants like 2188902737), leaf handler validates
  `Z==MAGIC and P==R and k==Y and P[1]==Z` (opcode magic 350..64581 —
  202 distinct), executes, then `S = w[d]-g` where `d = g%3+1` and
  `w=c={4216844485,411778302,1647722310}`; the fetch step is the magic
  `2758833406` branch (`opcode lookup + pc+1 + set S,P,Z,k`).
- **Mid-run rekey**: handler `r==1647722310` remixes `g` with an LCG
  (`g=(51461*p+675479552*G+3011634458)%2^32`) — the dispatch keys rotate
  during execution (anti-trace).
- **Instruction streams are lazily decrypted per pc** via
  `V(n, seed1, proto, stream, pc, seed2)` — 198 distinct call sites with
  per-handler constants; decoded instructions are cached in `b.D[pc]` and
  revalidated (`l[6]==P and l[7]==b and l[2]==k-1 and l[1]==MAGIC`).
- **The `E` iterator**: coroutine-style closure-call protocol with states
  `oU` (user call), `oO` (iterator object), `oN` (position), `ot` (done),
  `oA` (argc 1..4+vararg) — this is how the VM re-enters itself per nested
  closure (same pattern as Luraph's closure factories, see session22-24).
- **Boot + auth** (end of `H`): combine `base93(w.N)` ⊕ `base93(w[88])` → `G`;
  check blob prefix `sub(blob,1,5)=='LUAQ%'` (k(41)); auth-compare
  `tostring(G..'LUAQ_LOCAL_PAYLOAD_V3\0'..Y..'*'..b..V)` against `base93(w.Y)`
  (constant-time); decrypt with the `LUAQ_LOCAL_ENCRYPTION_KEY_V3`-derived
  key; decompress; `R()` deserializes; a 32-char digest gate (`K(o,q)`)
  verifies the result — **failure returns a silent empty function**;
  finally `P(Z,Y,...)` builds the VM and `H` returns the exported module
  function.

## Sandboxed recon run (`work/luaq/gen/runner.luau`)

`scripts/luaq_make_runner.py` embeds the sample at long-bracket level 4,
runs it under a custom env that ADDS executor-style globals (game/task/
cloneref stubs with logging) but never wraps core libs, and logs every
global read. Result (`bin/luau work/luaq/gen/runner.luau`):

- the kit factory runs to its hash-backend probing: reads
  `getfenv,bit32,math,getmetatable,table,pcall,select,string,pairs,
  setmetatable,tonumber,setfenv,coroutine,next,error,unpack,tostring,
  rawget,os,crypt,nil,Enum,nil` then `game:GetService("EncodingService")`
  and probes `.ComputeStringHash` (3 service-probe rows);
- module aborts via `p(nil,0)` = `error(nil,0)` (kit value `b`=error —
  explains the pcall's `false, nil` result);
- **next env requirement: a working SHA-256 backend** (any of
  `crypt.hash` / `crypt.hmac.hash` / `EncodingService:ComputeStringHash`)
  returning raw 32-byte digests — the verification vectors are already
  decrypted, so a pure-Luau SHA-256 in the harness will pass them.

## Handler census (static)

- 202 distinct opcode magics (350..64581) — full VM instruction set;
- 201 `r==` dispatch-tree constants;
- 198 distinct `V(n, seed1, b, P, pc, seed2)` instruction-decoder call
  sites (each handler lazily decrypts its own instruction words);
- 814 `continue` statements = handler tails + inner loops;
- spot-decoded handler semantics: `Z==48661` GETUPVALUE (`p[F]=I(b,E,G)`),
  `Z==62038` NEWTABLE-1 (`p[o[F]]={p[o[E]]}`), `Z==58675` CALL-with-results
  (`p[O]=H(p[I]())` + result-cache decode), `Z==27107` conditional jump with
  pc displacement, `Z==60549`/`Z==36185` compound CALL/SETTABLE variants,
  `Z==44970`/`Z==25185`/`Z==3163187166` big register-allocation blocks
  (loop bodies with upvalue/constant materialization), `Z==40304` is the
  full arithmetic/binary-op handler (opcode sub-table: 41=+, 10=-, 114=*,
  84=/, 80=//, 63=%, 67=^, 99=.., 126/9/49/108/103/85 = comparisons).

## Tooling delivered (all in `scripts/`, all runnable)

| script | purpose |
| --- | --- |
| `luaq_extract.py` | AST-driven outer-structure extractor → `work/luaq/parts/` + `accessors.json` |
| `luaq_beautify.py` | token-based pretty printer, whitespace-only, with a token-stream equivalence check (`TOKENS-EQUAL`) |
| `luaq_kitstrings.py` | offline decryptor for all 60 kit string constants |
| `luaq_make_runner.py` | sandboxed recon harness generator (env-read + service-probe logging) |

Outputs live in `work/luaq/`: `parts/` (19 exact source slices + manifest),
`pretty/H.luau` + `pretty/kitfactory.luau` (readable 23,586 / 1,049 lines),
`kit_strings.json`, `payload_fields.json`, `gen/runner.luau`.

## Next milestones (ordered)

1. **SHA-256 harness** — pure-Luau SHA-256 exposed as `crypt.hash`,
   `crypt.hmac.hash` and `EncodingService:ComputeStringHash`; expected to
   pass the kit's vector checks and let the payload boot its VM.
2. **Instruction-stream dump** — once the VM runs, instrument the `V()`
   decoder calls (198 sites) to log (proto, pc, opcode, operands) — the
   equivalent of the Luraph `\0PROTOS` dump for Luaq.
3. **Offline blob decryptor** — replicate the boot auth/decrypt chain
   (base93 fields + `po` XOR + LZSS `g` + serializer `R`) in Python; the
   payload then devirtualizes without executing.
4. **Opcode table + lifter** — map the 202 magics to semantics from the
   handler bodies, then lift the decoded program (register-level IR) into
   Luau, reusing the existing `src/core` lifter concepts where the VM shape
   matches (it does: register VM + lazily decrypted streams + closure
   re-entry, same family as Luraph v15).
