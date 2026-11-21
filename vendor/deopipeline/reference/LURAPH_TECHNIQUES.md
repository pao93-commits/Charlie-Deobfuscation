# LURAPH — Complete Technique Catalog
## Everything measured during the deobfuscation of Luraph v14.7 / v14.8 / v14.9 (Kronos / Luraph-family VM)

**Purpose.** This is a build-spec. The reader is implementing a Lua/Luau VM-based obfuscator and
wants to know, mechanically, what Luraph does: bit layouts, opcode maps, handler counts, dispatch
expressions, cipher constants, anti-tamper protocols, and the measured effect of each defense.
Everything here was extracted during a multi-session deobfuscation campaign over ~60 real samples.
Wherever a number appears, it was measured against a file on disk. Wherever a claim could not be
re-measured this session (because an environment reset destroyed the artifact), it is tagged
`[handoff]` — those facts come from the campaign's final working state and were user-verified at
the time. Speculation is explicitly tagged `SPECULATION`.

**Evidence legend**
- `(VM)` — read directly from a decompressed Luraph VM source file on disk
  (`luraph_work/extracted/*_vm.lua`, e.g. `Intercept_vm.lua` 709,920 bytes)
- `(DISP)` — read from an extracted dispatcher (`*_dispatcher.lua`, e.g. `Intercept_dispatcher.lua`,
  41,431 bytes, single line)
- `(BC)` — read from a decoded bytecode blob (`*_blob1.out`)
- `(HANDLERS)` — recovered opcode→handler map (`results/Intercept/handlers.json`, 253 entries;
  `opcode_clean.json` for cd66/39d4/bb66)
- `(TRACE)` — 300,000-line instrumented execution trace (`results/Intercept/trace2.txt`)
- `(PROTO)` — dumped proto tables (`results/Intercept/proto_dump.txt`, 965,636 bytes)
- `(STATE)` — dumped VM state table (`results/Intercept/state_dump.txt`)
- `(CONSTMAP)` — runtime constants tables (`results/Intercept/constmaps.txt`)
- `(WL)` — campaign worklog entry (Task ID given)
- `[handoff]` — verified in the final at_chain session; its artifacts were lost to an environment
  reset and are not re-measurable this session

**Sample base.** 12 v14.8 samples (3 two-blob + 9 single-blob) from the
`terrorlua/obfuscator-samples` corpus, ~44+ v14.7 field samples, the user's
`Intercept_dN1mVi2hUd.lua` (686,835 bytes, v14.7), two tagged v14.7a/b builds, and one v14.9
build. 95 decompressed VMs sit in `luraph_work/extracted/`.

---

## Table of contents
1. Overview
2. VM architecture
3. Opcode layer
4. Control-flow obfuscation
5. Constant & data layer
6. Dead code & junk
7. VM obscurity
8. Anti-tamper & anti-analysis
9. Structural mangling
10. Luau-specific behavior
11. Bootstrap & execution flow
12. Layering & composition
13. What resisted us — defenses that worked
14. Comparison to other Lua obfuscators
15. Design principles distilled
16. Known weaknesses
17. Appendix — raw data

---

# 1. Overview

## 1.1 What a shipped file looks like

Two deployment modes were measured across the corpus (WL Task 1, `luraph_deobfuscated/worklog.md`):

**Two-blob mode** (3 of 12 v14.8 samples: cd666dfb20c03439 113 KB, 39d4c56b436a3489 137 KB,
bb669ced64cec853 360 KB):

```lua
return(function()
  local t,y,R,A,Y,q,r,J,U = string.gsub, string.byte, {}, string.char, type,
                              string.sub, 5, unpack, tostring
  -- base85 decoder (t function, ~40 lines)
  -- LZMA decompressor (ported 1:1, ~700 lines)
  local y = x(blob1)   -- → VM source (Lua, ~69–77 KB decompressed)
  local t = x(blob2)   -- → bytecode (binary, 124–462 KB decompressed)
  t = buffer.fromstring(t)
  local A,q = z(P, y, "Luraph" .. string.rep(" ",3), nil)  -- loadstring(VM)
  return q(t)          -- VM(bytecode)
end)()
```

Both blobs are `R([=[LPH…]=])` long-bracket strings.

**Single-blob mode** (9 of 12 v14.8 + the v14.7 Intercept 686,835 bytes): the entire VM is a Lua
table with methods, and one LPH blob holds raw, **uncompressed** marker-separated bytecode:

```lua
return({RP=bit32.band, p2=function(...), ... , pU=function(m,D,c) ... end}):x()(...)
```

`(VM)` measured at the tail of `Intercept_vm.lua`:

```lua
... , pU = function ( m , D , c ) c = - 2781321018 + ( ( m . JU ( ( m . bU (
  D [ 1661 ] , D [ 7083 ] , D [ 11941 ] ) ) ) + D [ 11486 ] + m . o [ 9 ] ) ;
  D [ 10366 ] = c ; return c ; end } ) : x ( ) ( ... ) ;
```

`Intercept_dN1mVi2hUd.lua` specifics (WL Task 5): 686,835 bytes; line 1 is a comment; line 3 is a
single ~686 KB `return` statement; decompressed VM = 709,920 bytes; decoded bytecode = 508,012
bytes; 44 protos, 24 non-empty; 253 handlers; cc key 59; main proto 440 instructions, numparams 35.

## 1.2 Version family and sizes (measured)

| Build | VM file size (decompressed) | Opcodes | Dispatch loops | Notes |
|---|---|---|---|---|
| v14.7 field samples | 68–438 KB | ~253 (Intercept) | 1 main + N mini | LZMA1 presets, LZMA2, or zstd |
| v14.7a (`v147a_vm.lua`) | 72,951 B | — | 1 fetch `Y = A[s]` | 43 `repeat`, 32 `while true` |
| v14.7b (`v147b_vm.lua`) | 69,754 B | — | 1 | — |
| v14.8 two-blob | 69–77 KB | 172–174 handlers | 1 per program | standard LZMA1 raw |
| v14.8 single-blob | 134–542 KB | 122–173 handlers | 1 | base85 only, no compression |
| v14.9 (`v149a_vm.lua`) | 143,840 B | — | **5 fetch loops** | 60 `repeat`, 59 `while true` |

`(VM)` v14.9 fetch loops: `l = A[3]`, `q = i[p]`, `B = i[e]`, `N = i[t]`, `o = y[t]` — five separate
opcode arrays with five separate IP variables in one VM. The multi-dispatcher trend grows with
version.

## 1.3 The one-paragraph summary

Luraph compiles Lua/Luau to a **custom register VM with a per-build randomized ISA**, ships the VM
as (compressed) Lua source and the program as marker-separated parallel arrays, flattens all
control flow into irreducible state machines, encrypts the interesting strings, and — the part
that makes it categorically harder than every structural obfuscator we attacked — runs a
**self-modifying anti-tamper program before the payload** that fingerprints the host environment
(library iteration order, per-key hashes, packed constraint tables) and only materializes the game
constants if the world checks out. Defeating the format took an afternoon; defeating the
environment check took a 1,770-line byte-exact Roblox environment emulator and was still not fully
passed at campaign end `[handoff]`.

---

# 2. VM architecture

## 2.1 Interpreter loop design

**Dispatch: switch-in-while, implemented as a hand-balanced binary-search if-tree.** There is no
handler table and no computed goto; the dispatcher is a nested `if` tree comparing the opcode
against pivot constants, ~8 levels deep. `(DISP)` Intercept:

```lua
F = function ( ... )
  local p , Z , P = ( T [ 1 ] ( g ) ) ;
  local g , i = T [ 58 ] ( ... ) ;
  local j , I , r , H , E , a , R , L = 1 , 1 , ( T [ 46 ] ( ) ) , 0 , ( 1 ) ;
  local J , h , k , W = T [ 6 ] ( function ( )
    local O , X , C , y , S , A , l ;
    while true do
      local w = ( q [ E ] ) ;
      if w >= 112 then
        if not ( w >= 168 ) then
          if not ( w < 140 ) then
            if w >= 154 then
              if not ( w >= 161 ) then
                if w >= 157 then
                  if not ( w >= 159 ) then
                    if w == 158 then X = ( Y ) ; C = ( v [ E ] ) ; ...
```

Measured tree shape `(HANDLERS)`: 223 comparison pivots discriminate the 253 opcode IDs of
Intercept v14.7; only 48 leaf comparisons are `w == N` (the rest resolve through `>=`/`<` splits,
and a second dispatch loop covers the remaining leaf IDs — see 2.7).

Loop shells vary per build, purely cosmetically (WL Task 4/5):

| Build | Loop | Fetch |
|---|---|---|
| cd66 v14.8 | `repeat … until false` | `local y = (j[V])` |
| 39d4 v14.8 | `while true do` | `local r = (g[l])` |
| bb66 v14.8 | `repeat … until false` | `local G = (v[f])` |
| Intercept v14.7 | `while true do` | `local w = (q[E])` |
| v14.9 | five loops | `l=(A[3])`, `q=(i[p])`, `B=(i[e])`, `N=(i[t])`, `o=(y[t])` |

**Why a binary tree instead of a table?** It defeats "find the handler array" tooling, makes every
dispatch take O(log n) comparisons (so a trace shows 8 comparisons per opcode, not 1 — noise), and
lets the tree mix real leaves with dead range-splits that never execute.

## 2.2 Register file

- Registers are a plain Lua array `p` (v14.8 builds: `T` or `w`), addressed as `p[B[E]]`,
  `p[s[E]]`, `p[v[E]]` — the operand value is an index into `p`. `(DISP)`
- Register index space observed up to ~180 (the deobf tooling had to cap `nparam` at 180 to stay
  under Lua 5.1's 200-local limit; bb66 crashed with "more than 200 local variables" before the
  cap, WL Task 3). Main proto numparams: 35 (Intercept), 17 (cd66).
- Registers are **trimmed with nil-writes around calls** — the CALL handlers iterate the register
  file and nil everything above the call base, before and after:

```lua
j = ( B [ E ] ) ;
for z in __GI ( p ) do if not ( z > j ) then else p [ z ] = nil ; end ; end ;
p [ j ] = p [ j ] ( ) ;
for z in __GI ( p ) do if z > j then ( p ) [ z ] = ( nil ) ; end ; end
```

  with the register-file iterator shipped in the VM header `(VM)`:

```lua
local function __GI(x) if type(x) == "function" then return x end return pairs(x) end
```

  Range-nil opcodes also exist: op 105 `for e = B[E], v[E] do (p)[e] = nil` and op 148/187 which
  nil a span. These trim loops are why one broken `for`-statement parser truncated the entire
  CALL/SETLIST/CALLM handler bodies during extraction (WL V4-CORE-FIXES) — the loops are *inside*
  the handler text.

## 2.3 Instruction decode — there is no instruction word

This is the single most important structural difference from genuine Luau bytecode. **An
instruction is a column across parallel arrays**, all indexed by the same PC:

```lua
local o , v , B , K , q , s , N , F =
      e [ 10 ] , e [ 6 ] , e [ 3 ] , e [ 5 ] , e [ 2 ] , e [ 1 ] , ( e [ 4 ] ) ;
-- o: src/debug constant table     v: operand array (indices/jump targets)
-- B: operand array (indices)      K: numeric constant table
-- q: OPCODES                      s: operand array (indices/jump targets)
-- N: mixed constant table (strings/bools/numbers)
```

`(DISP)` proto unpack inside the closure creator `T[59]`, together with
`local g , f = e [ 8 ] , ( e [ 7 ] )` (g = numparams, f = upvalue refs).

So instruction #E is the tuple `(q[E], s[E], B[E], v[E], K[E], N[E], o[E])`. Consequences a
builder should internalize:

- There are no bit fields, no operand packing, no masks/shifts — operand *width* is unlimited
  because operands are array slots. Intercept's arrays: `s` values 0–1106, `q` (opcodes) 0–235
  in proto 1 while the global opcode space is 0–252, `B` 0–1139, `v` 0–1071, `N` 241 entries,
  `K` 157 entries, 440 instructions (WL Task 8, auto-detect on `Intercept_vm.lua`).
- The **same array is a register-index array in one opcode and a constant table in another** —
  role is per-opcode, determined by how the handler uses it: `p[b[V]]` → `b` holds a register
  index; `b[V]` bare → `b` holds a value; `z[b[V]]` → `b` holds a constant index (LURAPH_ANALYSIS
  §4). In Intercept terms: op 18 `p[B[E]] = o[E] + p[s[E]]` (o = constant, RK-mode) vs op 201
  `p[v[E]] = p[s[E]]` (both register). This polymorphism is why per-opcode field maps, not
  per-proto field maps, are required to decompile.
- The serialized form of these arrays in the bytecode blob is `MARKER V1 MARKER V2 MARKER V3 …`
  (see 5.1).

## 2.4 PC handling — post-increment with target−1 encoding

Every handler is followed by a PC post-increment. v14.8 `(WL Task 5/6)`: `V += 1.0` (float!). In
the v14.7 Intercept transpiled text `(DISP)` the loop ends:

```lua
E=E+(1) ; end
```

— the **only unspaced statement in a uniformly space-separated file** (it is the transpiler's
expansion of the Luau compound assignment `E += 1`; the extraction tooling's strip regex missed it
twice, once as "post-increment strip missed parens `V = V + ( 1.0 )`", WL Task 5-10). A builder
should randomize this formatting deliberately: regex tooling tuned to the dominant style skips the
one statement that matters most.

**Jump semantics**: jump handlers set the PC directly from an operand array, then the shared
post-increment fires: op 0 `(HANDLERS)` `E = B[E];` — so the *stored* operand is `target − 1`.
Trace-verified v14.8: op 5 at ip 1 with operand 1246 executes next at ip 1247 (WL Task 6-10,
"jump1247"). A naïve CFG builder that forgets the +1 corrupts every basic block boundary silently.

Jump arrays are **per-opcode randomized**: in Intercept, 17 jump-form E-writes read from three
different arrays — `E = (v[E])` ×5, `E = B[E]` ×4, `E = (s[E])` ×4 (+ paren variants) `(DISP)`. Plus three exotic PC writers: `E = (G)` (computed), `E = j % 8` (modular), `E = (T[35][f])`
(state-table function returning the next PC).

## 2.5 Handler table

- Handler count: **253 opcode IDs (0–252) → 218 unique handler bodies** in Intercept v14.7
  `(HANDLERS)`; v14.8: cd66 172, 39d4 174, bb66 173 handlers `(opcode_clean.json)`.
- Handlers are not individually addressable (no function table) — they are leaves of the binary
  tree. Junk range-splits in the tree mean some comparison pivots guard opcodes that never occur
  in any real proto.
- The dispatcher is itself wrapped in a state machine calling VM methods with 1–2-char randomized
  names `(DISP)`: `c = 53 ; repeat if c > 16 then c , u = m : Z5 ( c , b , u ) ; goto __cont20 ;
  else if not ( c < 53 ) then else m : d5 ( T ) ; break ; end ; end ; ::__cont20:: until false`.
  The file contains 52 `::__contN::` labels — i.e. the *interpreter loop wrapper* is CFF-flattened
  too.

## 2.6 Frames, upvalues, varargs

- **Call frames are linked-list nodes, not a frame stack.** Op 6/184 `(HANDLERS)`:
  `L = { [4]=a, [3]=L, [2]=Z, [5]=R }` (parent = field 3), unwound by op 164:
  `Z = L[2] ; R = L[5] ; a = L[4] ; L = L[3]`.
- **Upvalues are boxed**: the closure's upvalue table `Y` maps slot → `{[1]=index, [2]=box}` and
  the read/write handlers dereference through the box: op 85 `local e = Y[v[E]]; (p)[s[E]] =
  (e[2][e[1]])`, op 89 `e[2][e[1]] = (p[B[E]])`, op 45 `e[2][e[1]][K[E]]` (boxed upvalue holding a
  table, then a constant key — this is how the sandbox env is reached). Capture protocol at loop
  tail `(DISP)`: `(Y)[2] = (Y) ; (Y)[3] = (p[e]) ; (Y)[1] = (3) ; (P)[e] = nil` (close parent slot).
- **Varargs** are materialized into a table `i` and copied by range: op 125 `H = (B[E]) ; for z =
  1, H do (p)[z] = (i[z])`, op 93 with offset `I`, op 34 `for e = 1, v[E] do (p)[e] = i[e]`.
- **Return protocol** is a triple `(flag, base, count)`: op 69 `return true, B[E], 1`; op 97
  `return false, B[E], j`; op 109 `return true, e, 2`; op 205 `return false, z, z`; op 214
  `return false, z, z + v[E] - 2`; op 79 `return` (bare).
- **SETLIST** uses a state-table function with the table.move signature: op 104
  `(T[54])(p, e+1, j, a+1, Z)` (T[54] = table.move in Intercept's state table).

## 2.7 Multiple dispatch loops in one VM

`(VM)` `Intercept_vm.lua` contains additional fetch patterns besides the main loop:
`local z = (s[E])` ×3, `local e = (v[E])` ×2, `local z = (K[E])` ×1 — separate mini-interpreters
that step the **same PC variable over different arrays**. These run the anti-tamper programs
(§8) whose protos are not part of the user-program opcode space. v14.9 formalizes this into five
full dispatch loops with five opcode arrays and five IP variables. This is why handler extraction
must be per-loop: a single "the dispatcher" does not exist in newer builds (WL REAL-EXEC-COMPLETE:
"real-executor handler extraction (two-dispatch-loop insight)").

## 2.8 Self-modification hooks reachable from bytecode

Two opcodes give the running program **direct read/write access to the VM's own state table**
`(HANDLERS)`:

```lua
op 88 :  T [ 5 ] [ v [ E ] ] = p [ s [ E ] ]      -- write register → VM state slot
op 180:  ( p ) [ v [ E ] ] = T [ 5 ] [ B [ E ] ]  -- read VM state slot → register
```

(T[5] is the state table; it has 150 references in `Intercept_vm.lua`.) This is the substrate the
anti-tamper program uses to reconfigure the VM at runtime — including rewriting opcodes
(lazy-decrypted LOADK entries, §8.6) and swapping handler behavior. A builder that wants
Luraph-grade self-modification needs exactly this pair: a state array the ISA can touch.

---

# 3. Opcode layer

## 3.1 Opcode ID space and per-build randomization

- v14.7 Intercept: **253 opcode IDs, 0–252** `(HANDLERS)`. v14.8: 172–174 IDs. The *ID space
  size itself* is a build parameter.
- **The opcode→semantics mapping is randomized per build.** Same operation, different ID in every
  sample: JUMP is op 5 in cd66, op 15 in 39d4, op 0 in Intercept `(opcode_semantics.json)`.
- Cross-build, the ID space is stable enough to be version-fingerprinted (253 vs 173 range), but
  no cross-sample opcode table can be reused — each build needs its own handler extraction.

## 3.2 Opcode duplication (semantic aliasing)

The same handler body is bound to multiple opcode IDs, deliberately, to break frequency analysis
and to make "one opcode = one operation" tooling miscount. Measured `(HANDLERS)`:

| Group | Opcodes | Shared handler |
|---|---|---|
| **30 of 31 consecutive IDs** | 222, 224–252 (223 is a different op!) | `p[B[E]] = Y[v[E]][p[s[E]]]` (upvalue-index read) |
| 2 | 48, 182 | `X = nil` |
| 2 | 59, 60 | `p[v[E]] = p[B[E]] == K[E]` (EQ RK) |
| 2 | 66, 99 | `l = nil` |
| 2 | 76, 120 | `y = (s[E])` |
| 2 | 110, 177 | `l = l[y]` (accumulator index) |

253 IDs → 218 unique bodies in Intercept. v14.8 goes further: ops 129–150 (22 IDs) are all the
same conditional jump, and ops 5/12/85 are all unconditional jumps (LURAPH_ANALYSIS §4). A
disassembler that assumes injectivity produces a 253-row table where a third of the rows are lies.
Dip-check: the run 222–252 *looks* like one alias block of 31, but opcode 223 inside it is a
distinct EQ-chain handler — off-by-one traps exist even inside the duplication itself.

## 3.3 The recovered opcode map (selection)

Full 253-entry table is in the Appendix (17.1). Representative entries, verbatim handler text
`(HANDLERS)` — `p` = register file, `Y` = upvalue table, `E` = PC, `q` = opcode array, `s/B/v` =
operand arrays, `N/K/o` = constant tables, `X/C/l/y` = accumulators, `i` = varargs table,
`T[5]` = VM state table:

| Op | Handler | Meaning |
|---|---|---|
| 0 | `E = B[E]` | JUMP (target stored −1) |
| 58 | `if p[B[E]] == o[E] then E = s[E]` | JUMP if reg == const |
| 82 | `if p[v[E]] ~= p[B[E]] then else E = (s[E])` | JUMP if equal (inverted) |
| 124 | `if not p[s[E]] then E = (B[E])` | JUMP if falsy |
| 217 | `if not (not (p[s[E]] < N[E])) then else E = (v[E])` | JUMP if not-less (double-negated) |
| 18 | `p[B[E]] = o[E] + p[s[E]]` | ADD K+R |
| 135 | `p[B[E]] = o[E] - p[s[E]]` | SUB K−R |
| 77 | `p[B[E]] = o[E] * p[s[E]]` | MUL K×R |
| 112 | `p[B[E]] = p[v[E]] / K[E]` | DIV R/K |
| 202 | `p[v[E]] = p[B[E]] % p[s[E]]` | MOD R/R |
| 136 | `p[B[E]] = __floordiv(p[v[E]], p[s[E]])` | IDIV (Luau `//`) |
| 156 | `p[B[E]] = o[E] ^ p[s[E]]` | POW K^R |
| 119 | `p[B[E]] = p[v[E]] .. p[s[E]]` | CONCAT |
| 1 | `p[v[E]] = p[s[E]] ~= N[E]` | NE R,K |
| 134 | `p[v[E]] = p[B[E]] == p[s[E]]` | EQ R,R |
| 108→v14.8 | `T[c] = T[o] * b` | MUL R,K (cd66 form) |
| 219 | `p[s[E]] = p[B[E]][o[E]]` | GETFIELD (fused) |
| 173 | `p[v[E]] = p[s[E]][p[B[E]]]` | GETTABLE (dynamic key) |
| 33 | `p[B[E]][p[v[E]]] = p[s[E]]` | SETTABLE (dynamic key) |
| 2 | `p[v[E]][p[s[E]]] = N[E]` | SETFIELD const (fused) |
| 21 | `Y[B[E]][K[E]] = o[E]` | upvalue-table field write |
| 12 | `p[B[E]] = Y[s[E]][o[E]]` | upvalue-table field read |
| 222–252 | `p[B[E]] = Y[v[E]][p[s[E]]]` | upvalue boxed read (31 aliases) |
| 16 | `p[B[E]] = ({})` | NEWTABLE |
| 197 | `p[s[E]] = #p[v[E]]` | LEN |
| 62 | `p[s[E]] = not p[B[E]]` | NOT |
| 198 | `p[v[E]] = (-p[B[E]])` | UNM |
| 91 | `p[B[E]] = (K[E] - o[E])` | **LOADK computed as K−o** (§5.4) |
| 139 | `p[s[E]] = (N[E])` | LOADK (mixed table) |
| 195 | `local z = K[E]; local Q = z[9]; local G = #Q; local U = G > 0 and {}; local V = T[59](z, U); T[12](V, r); p[B[E]] = V` | CLOSURE + setfenv |
| 23 | trim loop; `p[j] = p[j]()` ; trim loop | CALL0 with register hygiene |
| 121 | `local z = s[E]; j = z+1; for Q in __GI(p) …` | CALL1 |
| 6 | frame push `L = {[4]=a,[3]=L,[2]=Z,[5]=R}` + call | CALL (frames) |
| 47/104 | `(T[54])(p, e+1, j, a+1, Z)` | SETLIST (table.move) |
| 37/165 | `p[B[E]] = T[19](p[v[E]], K[E])` | state-func binary op (bit32-style) |
| 88 | `T[5][v[E]] = p[s[E]]` | write VM state slot |
| 180 | `p[v[E]] = T[5][B[E]]` | read VM state slot |
| 69/97/109/205/214 | `return true/false, base, count` | RETURN family |
| 79 | `return` | RETURN0 |
| 125/34/93 | vararg → register copies | VARARG family |
| 41/126/147/167/184/6/151 | embedded `while true do if z == …` machines | state-machine ops (§3.6) |

## 3.4 Accumulator system (register-file bypass)

Luraph duplicates a second, *hidden* register file made of interpreter-local variables
(`X, C, l, y, A, i, g, h` in Intercept; `i, h, g, x, J` in v14.8) that are invisible to any
register-level analysis. Multi-step expressions are built there, then flushed:

```lua
op 25/24/11/17: X = ( p ) ; C = ( B [ E ] ) ; l = ( o [ E ] )   -- set base, key, value
op 110/177    : l = l [ y ]                                    -- chain index
op 26/43/31   : y = o [ E ] ; l = l [ y ]                      -- chain const key
op 90/155     : l = l + ( y ) ; X [ C ] = ( l )                -- fused add + store
op 137        : l = l ^ ( y ) ; X [ C ] = ( l )                -- fused pow + store
op 83         : A = ( A [ X ] ) ; y = ( y [ A ] ) ; C [ l ] = ( y )
```

A single source-level expression like `game:GetService("Players")` compiles to 3+ VM instructions
through these accumulators (LURAPH_ANALYSIS §4). Register-level DCE/liveness passes can't see the
accumulator traffic, so naive "dead register" analysis misclassifies live chains.

## 3.5 Fused/superoperator-style handlers

Beyond the accumulator chains, several handlers do two source-level operations in one VM
instruction, which shrinks the instruction count a frequency analyzer sees and breaks
one-instruction-one-statement decompilers:

```lua
op 29: local e , Z = s [ E ] , p [ B [ E ] ] ;
       p [ e + 1 ] = ( Z ) ; ( p ) [ e ] = ( Z [ o [ E ] ] )    -- store copy AND indexed read
op 90: l = l + ( y ) ; X [ C ] = ( l )                          -- arithmetic + store
op 2 : ( p [ v [ E ] ] ) [ p [ s [ E ] ] ] = ( N [ E ] )        -- index + store const
op 219: p [ s [ E ] ] = p [ B [ E ] ] [ o [ E ] ]               -- two-level read
op 151/171/159: j-range computation + inline trailing statement + embedded local decl
```

## 3.6 State-machine opcodes

Some opcode IDs do not map to a register operation at all — their handler body is a full
flattened state machine with magic transition constants `(HANDLERS)`:

```lua
op 126: local z , Q , G , U , V = ( 111 ) ;
        while true do
          if z <= 4 then
            if not ( z < 4 ) then Q = T [ 5 ] ; break ;
            else Q = 4503599627370495 ; z = ( - 32212 ... ) ; ... end
op 147: local z , Q , G , U , V , _ = "\0\0\0\0\0\0\0\x10" , - 4294966926 , ( 37 ) ;
        while true do if G <= 37 then ... U = 0 ; G = - 429496 ...
op 167: local z , Q , G , U , V , _ , d = 7 , 72 ;
        while true do if Q > 7 and Q < 72 then d = ( 4503599627370495 ) ; break ;
        elseif Q > 58 then G = - 29863451 ...
```

Recurring magic numbers: **4503599627370495 = 2^52−1** (the double-precision integer boundary —
Luraph uses it as a "max sane integer" sentinel in state machines), and negatives like
`-4294966926`, `-4240441279`, `-4294967296` which are `2^32`-domain wraparounds: the transition
computes `z = -(2^32 − X) + <runtime value ≈ 2^32 + target>` so the *actual* next state is only
computable after you resolve the runtime value. bb66 wraps most of its 122 handlers in this style
one level deeper than other v14.8 builds (WL Task 6-10). And v14.7 handlers are quantitatively
heavier than v14.8's: the same per-instruction disassembly of a v14.7 sample yields ~1.4 MB /
24,971 lines (0b659cb, 106 protos) vs 441 KB / 18,414 lines for a v14.8 twin (0942, 109 protos)
— the obfuscated arithmetic inside handlers roughly tripled (WL Task 3-rebuild-disassembler).

## 3.7 Dead/junk opcodes and dead branches

- Dead branches inside handlers via opaque predicates (v14.8, LURAPH_ANALYSIS §5):
  `if y ~= 152 then T[o[V]] = T[c[V]] % T[q[V]]  -- never executes (y IS 152 here)`
  `else T[c[V]] = T[o[V]] - b[V]  -- actual handler end`
- Memoized branches: `if not (not b[1558]) then c = m:iU(c, b) else c = m:vU(b, c) end`
  `(DISP)` — first call computes and caches into state slot `b[1558]`, subsequent calls take the
  cached path. The branch direction is data-dependent on the first execution only.
- Junk range-splits in the binary tree (§2.5) and unreferenced/decoy constants (§6.2) complete the
  pattern: the opcode layer claims ~253 operations where ~218 exist, and ~15% of tree nodes guard
  nothing that ever executes.

---

# 4. Control-flow obfuscation

## 4.1 Control-flow flattening inside the bytecode

The user program is compiled with all structured control flow destroyed: every basic block ends in
a jump, state dispatch is threaded through computed jumps, and the resulting CFG is **irreducible**
(cycles with multiple entries that no dominator-based structurer can express as if/while/for
without duplication). After devirtualization this materializes as the canonical flattened form:

```lua
local __st = 0
while true do
  if __st == 0 then __st = 242
  elseif __st == 1 then __st = 865
  ... end
end
```

Measured scale (WL ST-ELIMINATION-1 / FINAL-CLEANUP-V2): **81,716 `__st` state bodies across the
51-file corpus**; single functions with 629 states (Intercept `F.fn_0`, the VM core),
253 states (12e8 `f_1`), 21,020 and 21,486 `__st` assignments in 12e8/13ef. State numbers are
non-sequential and interleaved with dead states.

## 4.2 Irreducibility as a deliberate weapon

The structurer (dominators + natural loops + region analysis, Yakdan-style condition synthesis,
duplication budget 14→200, total factor 22→60) still failed on (WL REAL-EXEC-COMPLETE-1):

- 12e8 `f_1`: a 238-state SCC = one 63-state pure-jump cycle (states 15..14) **entered mid-cycle**
  from cjump 21 (`if v_25 then 15 else 22`) plus 6 external chords (58→5, 89→38, 30→31, 29→95,
  160→161, 170→226). The walk re-emits a 50-state window 200×.
- 12e8/13ef "register-array SMs": dispatch through `Q[N]`/`M[N]` array cells with **runtime**
  transitions (`if not (Q[2] ~= nil) then __st = A else __st = B`) — the state variable itself is
  memory, not a register, so static analysis must know the value history.
- 359 condition-synthesis rejections (shared dispatch trees), 84 both-out divergent joins corpus-wide.

This is the single biggest cost multiplier of the whole campaign: ~28% of all worklog lines after
the pipeline worked were structurer engineering.

## 4.3 Binary-search dispatch inside user code

Even after state-machine elimination, live code kept binary-search dispatch loops — "state
machines in structured clothing" (WL YAKDAN-CLEANUP-1):

```lua
v_8 = 88
while true do
  if v_8 < 87 then ... __cd1 = false ... end   -- guard flags
  ...
end
```

46 such loops in the Intercept deliverable alone; each symbolically executes to straight-line code
only with an AST-level symbolic executor (`collapse_dispatch.py`).

## 4.4 Opaque predicates

- v14.8: `if d[40] == d[32] then …` — two state-table slots compared. **Type-mismatched by
  construction** (function vs number vs table), so the comparison's outcome is fixed for the whole
  run, deterministic, and *unresolvable statically until you dump the state table* (WL Task 5:
  predicates resolve exactly once `d[]` values are captured).
- State table comparison values measured `(STATE)`: slots 24 ≈ 2^52 (printed at 16 significant
  digits; the in-handler literal is 2^52−1 = 4503599627370495), 27 = 2147483648 (2^31),
  29 = 4294967296 (2^32), 34 = 142, 39 ≈ 2^53, 40 = false, 7 = 68670. Powers of two dominate —
  cheap to produce, annoying to reason about.
- User-code opaque predicates resolved by the same mechanism: `d[33] == d[9]`,
  `if f == 29 then` (LURAPH_ANALYSIS §5).

## 4.5 Inverted and double-negated branches

Handlers systematically invert conditions and empty the taken branch, putting the real action in
`else` `(HANDLERS)`:

```lua
op  9: if not ( not ( o [ E ] < p [ s [ E ] ] ) ) then else E = B [ E ] ; end
op 82: if p [ v [ E ] ] ~= p [ B [ E ] ] then else E = ( s [ E ] ) ; end
op 95: if p [ B [ E ] ] == p [ s [ E ] ] then else E = ( v [ E ] ) ; end
```

`if X then else JUMP end` = "jump if X". Every pattern-matching decompiler written against
`if cond then jump` shapes misparses these.

## 4.6 For-loop-as-state-machine

Even loop headers get flattened. `(VM)` the entry method `OU`:

```lua
OU = function ( m , m , D , c , x , b , T , u , e )
  x = nil ; T = nil ;
  for Y = 113 , 125 , 4 do
    if Y == 113 then m = e [ 52 ] ( ) ; goto __cont1 ;
    else if Y == 121 then x = e [ 52 ] ( )
    elseif Y == 125 then T = x % 8 ;
    else if Y == 117 then u = e [ 52 ] ( ) ; goto __cont1 ; end ; end ; end ;
    ::__cont1::
  end
  ...
```

A three-iteration loop over states 113/117/121/125 with `continue` labels — the original source
was almost certainly three sequential calls to `e[52]()`; the compiler flattened the sequence into
a loop. The step value (4) and start (113) are randomized per build.

---

# 5. Constant & data layer

## 5.1 Bytecode container: marker-separated parallel arrays

The decoded blob is a flat binary stream of `MARKER value MARKER value …` arrays, with a small
header (4 bytes in both blobs measured this session; 3–4 across the corpus per the earlier
analysis) and varint sizes (LURAPH_ANALYSIS §6):

```
[header: 4 bytes]
[marker byte: per-sample randomized]
array 1:  MARKER V1 MARKER V2 ... MARKER Vk
array 2:  MARKER V1 MARKER V2 ... MARKER Vk
...
array N   (243–3,734 arrays per sample)
```

`(BC)` measured heads:
- Intercept: `96 B7 02 00 | AC 2D AC 01 AC 7B AC 65 AC 12 AC 57 AC 10 …` → header
  `96 B7 02 00`, marker **0xAC** (132; 132 occurrences at even offsets in the first 400 bytes).
- cd66: `E9 90 05 00 | E2 26 E2 3D 30 E2 0C …` → marker **0xE2** (226).
- Other samples: 0942 = 0x8A, 2b8e = 0x3C, 2f30 = 0x85.

Marker detection recipe used against the corpus: the most common byte at every-other offset in
the first 400 bytes. Varint-encoded lengths appear in the header. The marker byte exists to
defeat cross-sample byte-pattern matching and to make "parse the bytecode" a per-sample
engineering task (12e8/13ef-class samples additionally use a *binary blob* proto format rather
than Lua arrays, WL Task 3-multi-sample). Blob payloads are wrapped in `LPH$…`/`LPH+…`
marker strings when they travel through the constant pools (WL 3-FULL-COVERAGE audit skip
rule — they are the obfuscated source itself, not user content).

## 5.2 Per-proto constant tables

Each proto carries its own constant arrays (§2.3): Intercept proto 1 has `N` = 241 mixed entries
(strings/bools/numbers), `K` = 157 numeric entries, plus `o` = e[10], an 11-entry src/debug table
holding bit32/utf8 method names (`"new"`, `"bnot"`, `"nfcnormalize"`, `"rshift"`, `"rrotate"`,
`"lrotate"`, `"countlz"`, `"countrz"` …) `(PROTO)`. v14.8 cd66 shares a 1,296-entry pool:
189 strings + 1,106 numbers + 2 booleans (LURAPH_ANALYSIS §8).

The numeric tables are **not** plain immediates: they mix genuine constants with hash/constraint
data (§8.3) and with arithmetic noise, e.g. `(PROTO)` Intercept: `[28] = -4294954211`,
`[73] = 2687`, `[402] = 392`, `[411] = 30509`, `[628] = -738188066` alongside junk-ASCII decoys
`[620] = "j<b><=I5>>"`, `[623] = "=> n >b LI3 = L"`.

## 5.3 Runtime constmap (the letter-encoded table)

Beyond the static K-tables, the VM passes a *runtime constants table* as the **first closure
argument** of dispatch-closure protos (WL Task 3-FULL-COVERAGE). Its keys are letter-encoded —
base letter plus optional suffix — recovered in `constmaps.txt` `(CONSTMAP)`:

```
1  A    FUNC  function: builtin#85
1  A5   FUNC  function: 0x7fa889654700
1  AU   FUNC  function: 0x7fa8896548c0
1  C    STR   readf32
1  F    TABLE_GLOBAL bit32
1  I    STR   readu16
...
```

Letter families: `X`, `X5`, `XU` (e.g. A/A5/AU, B/B5/BU, C/C5/CU…); the literal key `slnaf`
also appears (WL YAKDAN-CLEANUP-1: "'slnaf' = Luraph constmap key"). Values are FUNC
refs (dispatch closures, stdlib functions), STR (buffer names like `readf32`, `readu16`),
TABLE_GLOBAL (bit32), and BOOLs. Intercept: 315 entries across 2 constmaps (155 + 160) —
123 strings, 165 function refs, 24 tables, 3 bools, 0 numbers (WL Task 6). Because the keys are
generated per build, the table is invisible to string search and must be dumped at runtime.

## 5.4 Number obfuscation

- **Computed LOADK**: op 91 `p[B[E]] = (K[E] - o[E])` — a constant is materialized as the
  *difference of two table entries*; op 51 `p[B[E]] = o[E] + K[E]` (sum). Only the runtime
  subtraction reveals the value `(HANDLERS)`.
- **Memoized obfuscated constants**: whole functions exist only to compute a magic number once
  and cache it in a state slot. `(VM)` two verbatim examples:

```lua
q = function ( m , D , c , x , b )
  ( D ) [ 20 ] = ( c . readu32 ) ;
  if not ( not b [ 11671 ] ) then x = b [ 11671 ] ;
  else x = 2743486102 + ( m . o [ 6 ] + x + b [ 3352 ] - b [ 32374 ] - m . o [ 7 ] ) ;
       ( b ) [ 11671 ] = x ; end ;          -- cache slot 11671
  return x ; end

pU = function ( m , D , c )
  c = - 2781321018 + ( ( m . JU ( ( m . bU ( D [ 1661 ] , D [ 7083 ] , D [ 11941 ] ) ) ) )
    + D [ 11486 ] + m . o [ 9 ] ) ;
  D [ 10366 ] = c ;                          -- cache slot 10366
  return c ; end
```

  The formula pulls inputs from sparse state slots (1661, 7083, 11941, 11486, 3352, 32374,
  `m.o[6]`, `m.o[9]`) — you must know the state table to evaluate it. Result is cached so the
  arithmetic executes exactly once per run (timing side-channel-proof and cheap).
- **2^32-domain wraparound negatives**: `-4294967296`, `-4294954211`, `-4294966926`,
  `-2781321018` — printed as negatives, meaningful only after adding 2^32 (or 2^33) `(PROTO)`.
- Float coercion: the v14.8 PC increment is `V += 1.0` — numbers are kept in float form so
  integer-assumption tooling misformats them (WL Task 5/6).

## 5.5 String encryption

- XOR-obfuscated, runtime-decoded strings present as mojibake in the dumps: `"걅Ṻ췖삥쭌듟큝"`
  (cd66 proto 1), `"봢눋퉰켔딂찉뗧뛆"` and `"쳺섋č쏥쏅먧쮩뽢"` (Intercept) `[handoff]` — the last two
  are suspected decode keys/markers. Decryption flows through `string.char`/`bit32.bxor` at
  runtime; recovering them required extending the mock env to log those calls (WL Task 6-10
  "String decryption" remaining-work note).
- The **banner** is a plaintext decoy string with a deliberate typo, found verbatim in the
  decompressed VM `(VM)`:
  `-- This file was protected using Luraph Obfuscator v14.7 ttps://lura.ph/]`
  (note `ttps` — missing 'h' — and the trailing `]`). A signature-hunter keys on the wrong string.
- A 4 KB ASCII-art logo is a further decoy in the Intercept program itself (WL Task 8).
- Full plaintext constants DO exist for the anti-tamper layer (343 strings recovered from the
  forced dump, all infrastructure: Roblox API surface, stdlib names, error formats, bit32
  methods) `[handoff]` — the *game payload* strings never materialize (§8.7).

## 5.6 The setfenv sandbox wrapper

Recovered format string, verbatim `(WL Task 7 / inventory)`:

```lua
' --[[%s]] return setfenv(function(...) return %s(...) end,
  setmetatable({ ["%s"] = ... }, { __index = getfenv((...)) })) '
```

The program runs inside `setfenv` with a proxy table whose `__index` is the *caller's* `getfenv()`
— global access is funneled through one metamethod, which is simultaneously the isolation
mechanism and the instrumentation choke point (state[27] = getfenv in 39d4's state table, WL
Task 6-10). The upvalue table proxies globals the same way: "The Luraph upvalue table proxies
globals via __index=getfenv() (see the loadstring wrapper constant)" (WL REAL-EXEC-COMPLETE-1).

---

# 6. Dead code & junk

## 6.1 Where the junk lives

1. **In the VM source**: dead branches under opaque predicates (§3.7), memoized-else branches,
   unused VM-table members, the 2^52-sentinel state machines that break to `T[5]`.
2. **In the user bytecode**: dead states in every flattened SM; dead LOADK instructions
   (constants loaded into registers that are overwritten before any read — the #1 source of
   "missing strings" false alarms, DEOBFUSCATION_SAMPLES.md §Coverage).
3. **In the constant pools**: decoys — strings no instruction ever references. Measured decoy
   census: cd66 21, 39d4 20, bb66 2 (DEOBFUSCATION_SAMPLES.md). Junk-ASCII strings in numeric
   K-tables (§5.2).
4. **In the opcode space**: duplicate IDs and never-executed range-splits (§3.2, §3.7).
5. **The "VM-internal bookkeeping web"**: `v = arr` / `v = j` copies whose writes are never read
   (zero indexed reads corpus-wide — pure write-only anti-tamper state, WL YAKDAN-CLEANUP-1's
   `vm_web_clean.py` exists to strip it).

## 6.2 Why it was expensive

- Dead LOADK noise made every coverage audit ambiguous: "is this string missing because the
  decompiler failed, or because it was dead?" Resolving that required per-constant manifests with
  statuses (EMITTED / DEAD_LOAD_DROPPED / DECOY) — three audit tools (`audit3.py`,
  `used_consts.py`, `verify_dce_const.py`).
- Dead states were not distinguishable from live states statically (opaque predicates guard
  both). The final compromise: unreachable states preserved as `if false then` dead blocks so
  that **string coverage stays 100% even for junk** (WL YAKDAN-CLEANUP-1 — the user-approved
  `if false then local _ = "str" end` coverage-injection pattern).
- One sample (13ed184a) decompiled to 594 KB → 30 KB (94.9% dead) and another (0dce09ed) was
  5,748× a `h[arr[T]]` VM-dispatcher *transcription* — the whole "output" was trace-failure
  fallback junk (WL FINAL-CLEANUP-V2 / YAKDAN-CLEANUP-1).

---

# 7. VM obscurity

## 7.1 Identifier randomization

Every internal name is 1–2 characters and re-rolled per build. Measured inventory
(LURAPH_ANALYSIS §3.5, DEOBFUSCATION_REPORT §3.5, WL Task 8):

| Property | cd66 (v14.8) | 39d4 (v14.8) | bb66 (v14.8) | Intercept (v14.7) |
|---|---|---|---|---|
| Entry method | `W` | `K` | `x` | table invoked `:x()(...)`; members `OU`, `q`, `p5`, `t`… |
| Opcode var | `y = j[V]` | `r = g[l]` | `G = v[f]` | `w = q[E]` |
| State table var | `d` | `v` | `z` | `T` (self `m`) |
| Opcode array field | `p[11]` | `p[3]` | `p[9]` | `e[2]` (`q`) |
| Closure-creator key | state[52] | state[52] | state[54] | T[59] |
| Dispatcher loop | `repeat…until false` | `while true do` | `repeat…until false` | `while true do` |
| Unique handlers | 156 (→172 clean) | 174 | 122 | 253 |
| Protos dumped | 456 | 472 | 396 | 44 (24 non-empty) |
| Registers var | `T` | `T` | `w` | `p` |

Intercept's VM table has **120 function members** with names like `OU, q, p5, t, T, K, O5, l, v,
S, S5, g, I5, Q5, D5, z5, U, sU, H5, VU, EU, r5, dU, G5, kU, n5, B, i5, X5, E5, z, IU, qU, uU,
FU, x, u5, GU, mU, QU …` `(VM)` — a name-space of at least a few hundred distinct symbols
drawn from 1–2 alphanumeric chars.

## 7.2 State-table slot randomization

The infrastructure table uses **sparse, randomized numeric keys**: 33 distinct keys up to 32,014
in the dispatcher alone `(DISP)` (T[59], b[1558], b[11671], b[3352], b[32374], D[10366],
D[1661], D[7083], D[11941], D[11486]…). Known identities: cd66 `d[4]=table.create`,
`d[39]=table.move`, `d[46]=bit32.bxor`, `d[14]=unpack`, `d[52]=closure creator`; 39d4
`v[20]=unpack`, `v[32]=select`, `v[27]=getfenv`, `v[5]=setfenv`, `v[21]=coroutine.wrap`;
Intercept `T[54]=table.move`, `T[59]=closure creator`, `T[12]=setfenv`, `T[25]=buffer-read`
family (WL Task 4/6-10, `state_funcs.txt`). No two builds share slot assignments.

## 7.3 Strings built at runtime

The VM source text contains **exactly one occurrence each** of `setfenv`, `getfenv`, `pcall`, and
zero of `debug`/`xpcall`/`loadstring` `(VM)` (Intercept; loadstring only appears in the two-blob
loader). Every other stdlib binding is materialized at runtime via the state table and the
constmap — so string-grepping the VM source finds almost nothing. Base85's zero-group literal is
hidden behind `\z` escapes: the replacement for `z` is written `"\z  !!!\33\z  !"` which Lua
concatenates to `"!!!!!"` — five '!' (ASCII 33, escaped as `\33` to break the literal) `(VM)`.

## 7.4 Structural minification

The whole VM ships as ONE line with uniform token spacing — 41,431 bytes in a single line for
the Intercept dispatcher, 709,920 for the VM — which defeats line-oriented tools, diffing, and
human reading; the only spacing deviation in the file is the deliberately glued PC increment
(§2.4).

## 7.5 Multi-layer packaging

base85 → (LZMA1 preset / LZMA2 / zstd, per-build) → VM table + marker bytecode → runtime
constmap → payload protos gated on env checks. Each layer uses a different per-build parameter
(§11). The two-blob loader additionally carries its own anti-tamper magic check (§8.8).

---

# 8. Anti-tamper & anti-analysis

This is the layer that separates Luraph from every structural obfuscator in our corpus. The
techniques below are ordered by how much campaign time they cost.

## 8.1 The anti-tamper program runs BEFORE the payload

`(TRACE)` measured execution order in Intercept (300,000-line trace, per-pid instruction counts):

| Proto (pid) | Instructions traced | Role |
|---|---|---|
| 1 | 435 | anti-tamper scan chunk (smallest) |
| 3 | 1,204 | anti-tamper / env-scan |
| 7/9/15/17/19/27/32/36/43 | 47–355 each | check helpers |
| 39 | 21,341 | program infra |
| **37** | **273,968** | main user program |

The scan chunk executes **before** the closure creator ever instantiates the payload protos, and
the payload's constant materialization is gated on its outcome (`smt > 0` = deserialization
reached) `[handoff]`. Consequence: you cannot "just run it and dump constants" — running in a
non-conforming environment never decrypts the payload.

## 8.2 The env-scan is a self-modifying bytecode program

`[handoff]` The scan chunk is a multi-proto self-modifying program (protos p5, p6, p7, p8, p14 …)
with its own mini-dispatch loop (§2.7). Decoded mechanics:

- **p14's jump logic**: opcode `0` = jump to `B[pc]+1` — the scan program's opcodes are *data*
  that the scan mutates as it runs (it rewrites its own operand arrays through the state-table
  write op 88, §2.8).
- **p5-style value providers**: `(VM)` verbatim — `p5 = function ( m , m , D , c ) c = 118 ;
  m = D [ 22 ] ( D [ 37 ] , D [ 7 ] ) ; return c , m ; end` — hardcoded expected value **118**
  (also present as K-table entry `[218] = 118` `(PROTO)`), compared against the *computed*
  environment measurement.
- In the byte-exact mock environment the computed value came out **282 vs expected 118** — and
  the delta was still being decoded at campaign end (p5/p6/p7/p8 computation path). The value is
  an accumulator over environment properties (raw-key counts, library sizes, per-key hash sums).

Design lesson: a self-modifying checker cannot be patched statically, because the check code you
read at time T is not the check code that runs at time T+1.

## 8.3 The Luraph hash — FNV variant with conditional recomputation

`[handoff]` Fully reproduced byte-for-byte against the VM:

```
init  : 2166136261            (FNV-1a 32-bit offset basis)
prime : 16777619              (FNV-1a 32-bit prime)
branch: on hash overflow (prob 403/65536) — conditional RECOMPUTATION of the step
```

All constants sit in the scan proto's K-table `(PROTO)`: `[103] = 2166136261`,
`[43] = 16777619`, `[69] = 65536`, `[100] = 403`, `[71] = -4294967296` (the 2^32 wrap),
`[40] = -2474617875`, `[107] = 1`, `[108] = -1`. The overflow branch makes the hash
data-dependent in a way that a clean-room reimplementation gets wrong unless you port the branch
exactly — an independent reimplementation was validated over 80 iterations with a zero-difference
sum before being trusted.

## 8.4 The constraint table — keyed by hashed names, packed binary values

`[handoff]` + `(PROTO)`:

- **Lookup key** = `bit32.bxor(hash(key), 1730073131)`.
- Decoded entries: `2405494981 → "nfdnormalize"`, `2054065462 → "graphemes"`,
  `3845609218 → "nfcnormalize"` (utf8 library function names).
- Constraint values are **packed 8-byte big-endian integers**: the K-table carries the literal
  `">i8"` format string plus packed octets (`"\000\000\000\000\000\000\001N"`), and unpacked u32
  values like `2097177351`, `331557960`, `459141666`, `1901551227`, `3993928783`, `2220434312`
  `(PROTO)`.
- The hash loop processes only the **first 2 bytes per key** before the constraint lookup —
  enough to discriminate, cheap to run, and a trap for reimplementors who hash whole strings.

## 8.5 Library table iteration-order verification

`[handoff]` Function `v_76(T, hashes)` verifies the **iteration order** of standard library
tables (utf8, math — 2–3 constraints each). This is an order-of-magnitude harder to fake than
key-existence checks: Lua/Luau `next()` order depends on the runtime's internal hashing/layout,
so a mock environment must reproduce the *exact* iteration sequence of the target runtime, not
just its contents. Our conformance environment had to implement a custom `next()` order
per library to pass message-49 (§8.11).

## 8.6 Anti-dump: lazy decryption of opcode entries

`(WL OPCODE-FIX-1)` — the strongest anti-dump mechanism measured in the bytecode layer:

> "Luraph v14.7 lazily decrypts SOME opcode entries at runtime (anti-dump protection). The proto
> dump (captured at closure creation) holds stale/encrypted opcodes for exactly those
> instructions. The trace records the REAL executed opcodes. Evidence: pid 1 ip 232 dump_op=135
> but trace_op=169 (constant-load); 428/435 opcodes match, **only the constant-loading ones
> mismatch**."

38 stale opcodes were patched in Intercept using trace majority-vote ground truth. So: dump the
protos at closure-creation time and you get a corrupted instruction stream *specifically on the
LOADK-class instructions* — the ones that carry the strings. Static-only analysis is poisoned
while dynamic-only analysis can't see the unexecuted protos; you need both and must reconcile
them.

## 8.7 Gated payload constants — the check is the encryption

`[handoff]` The definitive negative result: after forcing the full constant dump of the Intercept
sample (all state tables, all K-tables, all constmaps), **343 string constants and 32,480 number
constants materialized — and every single string was Luraph/Roblox infrastructure (anti-tamper
messages, API surface for the checks, stdlib names, format strings, the two mojibake keys). Zero
game-payload constants.** The payload's constants are only ever decrypted if the environment
checks pass (and possibly via a second, different mechanism). For comparison, in v14.8 samples
the game strings (Path2D APIs, `LastTimeRankUpdate`, `Rank`, `Leader`…) sit in plaintext
K-tables — the gating is a v14.7 escalation.

## 8.8 Loader-level integrity check

`(LURAPH_ANALYSIS §2)` two-blob loader:

```lua
do R = {13296, {0x1B,0x4C,0x75,0x61,0x50}, U(P)}
   for s,W in R do ... r=15.0 end end
```

Checks for the `\x1BLuaP` magic header; on tamper sets `r = 15.0` instead of `r = 5`, so the
base85 decoder strips the wrong prefix length and silently decodes garbage. **The failure mode is
corruption, not error** — no stack trace, no clue.

## 8.9 Crash functions and anti-beautify

`[handoff]` + `(DISP)`:

- **RunCrashFunction**: an infinite loop driven by `string.byte("        ")` — an 8-space string
  whose byte-at-index walk never terminates the loop condition (designed loop). No error is
  raised; the process just spins. Called when a check fails.
- **RunAntiBeautifyChecks**: uses the error-line format string `":(%d+)[:\r\n]"` to re-parse
  runtime error messages and detect beautified/rewritten environments. The pattern is embedded
  with an escape to hide the `:` from string search: `T [ 10 ] ( h , '\58(%d+)...' )` — ASCII 58
  is ':' `(DISP)`.
- **MustEqOrCrash** semantics: expected-vs-computed with the crash path as the only failure
  behavior.
- **The metatable is locked** — locked-metatable detection string in the constant pool.
- Debug-library ticket message: `"The debug library is required on Luau platforms. Please open a
  support ticket."` — presence checks on `debug`, `iscclosure`, `islclosure`, `debug.info`
  returning `"=[C]"`/`"[C]"` markers with the exact C-function shape `(debug.info → "[C]", -1,
  name, 0, vararg)`.
- Macro availability check: `"Your Lua environment does not support load or loadstring,
  therefore you are unable to use Luraph's 'LPH_NO_UPVALUES' macro."`

## 8.10 Anti-instrumentation behavior (measured, unexplained)

- **Hook sensitivity**: a `debug.sethook` instruction-count watchdog — even at 200,000-instruction
  granularity — changed execution enough to crash 39d4; removed in favor of process-level
  timeouts. LuaJIT's hooks also don't fire inside JIT-compiled loops (WL Task 3). The VM's
  control flow is on a knife edge where *any* observation perturbs it.
- **getfenv volume**: instrumenting state[27] (the getfenv slot) recorded the big environment
  being returned **84,949 times** (84949× state27.getfenv GETGLOBAL) plus 13,038 `string.byte`
  calls, from just 397 environment records before the nil-guard patches (WL at-chain phase).
- **The GFLOG mystery**: a core-level `getfenv` monitor never fired, yet the state[27] wrapper
  returned the environment 84,949× — the anti-tamper env does not flow through core `getfenv`;
  it binds the function another way `[handoff]`. Never fully resolved.
- **VM comparison opcodes contain nil guards** whose absence crashes the whole scan — patching
  comparisons like `k [ C ] < d [ r [ C ] ]` → `( k [ C ] or 0 ) < ( d [ r [ C ] ] or 0 )` raised
  env records 397 → 98,255 (the guards hide nil-typed state slots until the right execution
  stage).

## 8.11 What the environment must reproduce to pass (the conformance bill)

`[handoff]` The final conformance environment (`roblox_env.lua`, ~1,770 lines; message-49
validator; 1,408 recorded calls; 100% pass, double-verified) had to implement, byte-exactly:

- **C-registry emulation**: every VM-bound function reports `debug.info → "[C]", -1, name, 0,
  vararg`; `iscclosure`/`islclosure` answered correctly per function.
- **Random**: Roblox `Random` with seed 177465824 replayed from a tape (deterministic).
- **Path2D**: exact curve math — zero-tangent 2/3 smooth handles, 408-sample f32 chord-length
  parameterization, GL32-style arc-length integration, tangent lookup. The oracle block demanded
  length `119.61338806152344` in a 130×231 frame space (f32-exact).
- **buffer**: the full 26-function Luau buffer library with `frexp`-exact bit packing.
- **string.pack/unpack/packsize**: real implementations — stubs sent the VM's deserializer into
  an infinite loop.
- **bit32**: unsigned 0..2^32−1 results; shifts with |disp| ≥ 32 return 0; `rrotate/lrotate`
  naming (vs LuaJIT `ror/rol`).
- **nil-safe iteration** and library-scan `next()` order (§8.5).
- **pcall VM error rewriting** and exact Luau error formats.
- **getfenv() with no argument** → `debug.getinfo(2, "f")` semantics.
- **Instance/Signal/Enum/EnumItem/DataModel** surface with metatable identities.

The point for a builder: **the check's strength is measured by the size of the emulator the
attacker must write.** Ours was 1,770 lines and one oracle still failed.

---

# 9. Structural mangling

## 9.1 Proto serialization

- A proto is an ~11-field Lua table whose field *positions* are randomized per build (§2.3,
  §7.1): opcodes at `e[2]` (Intercept), `p[11]` (cd66), `p[3]` (39d4), `p[9]` (bb66); other
  samples use `[6]`/`[7]`/`[8]` (WL FINAL-V3-COMPLETE: "the layout's opcodes field (v14.7=[7],
  v14.8=[11], some=[6]/[8])").
- Intercept proto field map (WL Task 8): `[1]` s array (jump targets + operands, 440 entries,
  range 0–1106), `[2]` q opcodes (440, 0–235), `[3]` B operands (0–1139), `[4]` N mixed K-table
  (241), `[5]` K numeric K-table (157), `[6]` v operands (0–1071), `[7]` upvalue refs,
  `[8]` numparams (e.g. 35), `[9]` child protos, `[10]` src/debug K-table (11, bit32 names),
  `[11]` vararg flag.
- Nested protos exist as table references; **even proto IDs are closure-factory second args**
  (Intercept's even-numbered protos are empty "second args" of a closure factory — 44 IDs but 24
  real protos, WL REAL-EXEC-COMPLETE-1 audit pass 2).
- Inline-blob variants (12e8, 13ef): protos serialized as a *binary blob*, not Lua arrays — a
  completely different parser is needed (WL Task 3-multi-sample).

## 9.2 Closure creation

`(HANDLERS)` op 195, verbatim — proto pulled from the *numeric* K-table, upvalue defs from field
9, closure via the state-table creator, then immediate `setfenv`:

```lua
local z = ( K [ E ] ) ;            -- proto table from numeric constants
local Q = z [ 9 ] ;                -- upvalue definitions
local G = # Q ;                    -- count
local U = G > 0 and { } ;          -- upvalue box table
local V = T [ 59 ] ( z , U ) ;     -- closure creator (state[59])
T [ 12 ] ( V , r ) ;               -- setfenv (state[12])
( p ) [ B [ ... ] ] = V ;          -- store into register
```

The v14.8 equivalent binds the environment differently: `d[48](J, z)` after `d[52](i, g)`
(LURAPH_ANALYSIS §7), and the upvalue def protocol is `[type, index]` with type 0/1 = parent
register, 2 = parent upvalue.

## 9.3 Register allocation vs vanilla compilers

- Luraph does **not** preserve Lua 5.1/Luau compiler register discipline. Registers are
  addressed by build-specific operand arrays, reused aggressively (the trim loops §2.2 nil whole
  ranges mid-function), and the accumulator hidden register file (§3.4) holds live values that a
  register-level view reports as dead.
- numparams is inflated (35 in Intercept's main proto, 17 in cd66's) — parameters and locals are
  flattened into one register space rather than following the compiler's slot discipline.
- Output form after devirtualization uses `v_1, v_2, …` register names because **no symbol
  information exists in the format at all** — original variable names only survive if they were
  string constants (e.g. `LastTimeRankUpdate`, `Rank`, `Leader` in cd66; WL Task 6-10).

## 9.4 Per-build grammar drift

Small syntactic details of the *VM source* change between versions and break tooling written
against the previous one — all measured:
- v14.7 writes closure-factory entries as `[N] = function` (no parens) vs v14.8's
  `[N] = (function` — broke CC-key detection (WL 2-v14.7-FINAL).
- The opcode fetch appears both as `arr[ip]` and `(arr[ip])` — parenthesized and not — so the
  trace loop pattern had to become parens-optional with `%(*`/`%)*` (WL 2-v14.7-FINAL).
- LZMA presets vary per sample (13 presets observed); three compression families (LZMA1/LZMA2/
  zstd) selected per build (WL FINAL-2-ATTEMPT-REMAINING).
- The base85 prefix char varies: `LPH)` / `LPH/` / `LPH@` (LURAPH_ANALYSIS §2).

---

# 10. Luau-specific behavior

## 10.1 The VM source is a "lenient Luau" dialect

`(WL Task 3)` The VM source uses Luau syntax but ALSO uses unknown-escape passthrough
(`'\114ead\11732'` → `"readu32"`, `\i` → `i`, `\e` → `e`) which *real* Luau rejects — Luraph
targets **Lua 5.1-based exploit runtimes with Luau-style extensions**, not Roblox's own Luau.
Features used: `continue`, compound assignment (`x *= h`, `E += 1`), floor division `//`,
`\u{X}` and `\z` escapes, `goto`/labels. (The `__floordiv` marker in the recovered handler map is
our transpiler's expansion of `//`.)

## 10.2 bit32 semantics landmines (measured, each one a crash)

- Results must be **unsigned 0..2^32−1**; LuaJIT `bit.*` returns signed → opaque predicates took
  wrong branches (WL Task 3).
- Shifts with |disp| ≥ 32 must return **0**; LuaJIT masks disp&31 → `rshift(x,32)` returned `x`
  → 39d4's state machine entered an infinite loop (WL Task 3).
- Rotation names: `rrotate/lrotate` vs LuaJIT `ror/rol`.
- `bit32.band` is bound directly as a VM-table member (`RP = bit32.band` in single-blob mode,
  `YU = bit32.band` in Intercept's table tail `(VM)`).

## 10.3 Luau runtime surface the VM consumes

`buffer.fromstring`, `buffer.readu8/readu16/readu32/readf32` (library-style calls, not methods —
WL Task 3), `string.pack/unpack/packsize` with `">i8"`/`"<I4"`, `table.create/move/find/clear`,
`utf8.nfcnormalize/nfdnormalize/graphemes`, `typeof`, `Random`, `Instance`/`Signal`/`Enum`
metatables. The env-scan (§8) fingerprints exactly this Luau surface, so the *dialect* is itself
part of the check.

## 10.4 Structural differences from genuine Luau bytecode

| Property | Luau | Luraph |
|---|---|---|
| Instruction | 32-bit word, packed A/B/C/Bx/D fields | parallel arrays, one column per PC |
| Opcode count | ~90 fixed | 122–253, randomized mapping per build |
| Jump targets | signed offsets in word | absolute (stored −1) in operand array, per-opcode array choice |
| Constants | typed constant pool per proto | 3 pools (N/K/o) + runtime constmap + computed (K−o) |
| Registers | fixed per-proto max, encoded in word | unbounded array indices, trimmed at runtime |
| Upvalues | descriptor list | boxed `{[1]=idx,[2]=box}` with capture protocol |
| Source info | debug protos with line tables | stripped; only a bit32-name debug table survives |
| Load time | deserializer in C | a Lua state machine (`smt` flag) gated on env checks |

**No native codegen path is used or needed** — the VM is pure (Luau-dialect) Lua, JIT-agnostic.

---

# 11. Bootstrap & execution flow

End-to-end chain, measured from file to first user instruction:

```
file (686,835 B, v14.7 Intercept)
 ├─ line 1: comment banner (typo'd "ttps://lura.ph/]")
 ├─ line 3: return( { …120 function members… } ):x()( ... )
 │     └─ the table IS the VM; :x() bootstraps, result called with varargs
 ├─ base85 decode of the LPH blob
 │     ├─ strip 4-char prefix ("LPH"+char), start at offset 5
 │     ├─ z → "!!!!!" (hidden as "\z  !!!\33\z  !" via \z escapes + \33)
 │     └─ 5 chars → LE uint32: T=(c5-33)+(c4-33)*85+(c3-33)*7225+(c2-33)*614125+(c1-33)*52200625
 │        pack "<I4" → 4 bytes
 ├─ [two-blob only] LZMA1 (lc=3, lp=0, pb=0 — STANDARD, FORMAT_RAW decodable)
 │   or LZMA2 or zstd (magic 28 B5 2F FD), preset per build
 │   ├─ blob1 → VM source (709,920 B)   ├─ blob2 → bytecode (508,012 B)
 │   └─ loader magic check \x1BLuaP → tamper silently shifts prefix strip (r=15 vs 5)
 ├─ loadstring(VM, chunkname "Luraph" .. "   ")      (two-blob mode)
 ├─ VM table entry :x()( ... )
 │   ├─ T[1..N] state slots bound (table.move, setfenv, getfenv, unpack, buffer.readu*, …)
 │   ├─ closure creator installed at randomized key (T[59] / d[52] / z[54])
 │   ├─ bytecode buffer parsed: 4-byte header, varint sizes, MARKER-separated arrays
 │   └─ protos built lazily; deserialization progress in `smt` state slot
 ├─ ANTI-TAMPER SCAN (pids 1/3 first: 435 + 1,204 instructions)
 │   ├─ env-scan self-modifying program (p5/p6/p7/p8/p14, own dispatch loop)
 │   ├─ FNV-variant hash per key (2166136261/16777619/403/65536)
 │   ├─ constraint lookup bxor(hash, 1730073131) → packed >i8 values
 │   ├─ library iteration-order verification (v_76)
 │   ├─ error-format probe ':(%d+)[:\r\n]' (as '\58(%d+)...')
 │   └─ on failure: RunCrashFunction → string.byte("        ") infinite loop
 ├─ (checks pass) → payload protos materialize, constants decrypt, smt > 0
 └─ user program runs in setfenv sandbox
       (' --[[%s]] return setfenv(function(...) return %s(...) end,
          setmetatable({ ["%s"] = ... }, { __index = getfenv((...)) })) ')
```

The Intercept trace's pid ordering (§8.1) is direct evidence of the "scan-before-payload" stage
ordering. In the mock environment the chain died between the scan and payload stages — which is
exactly where the 343-strings-but-zero-game-constants dump came from `[handoff]`.

---

# 12. Layering & composition

The individual techniques are known; the composition is the product. The interlocks we measured:

1. **Opcode randomization is protected by VM-source obscurity.** You can't build the opcode map
   without first extracting the dispatcher — which requires decompressing (per-build format
   choice), transpiling the lenient-Luau dialect, and resolving opaque predicates — which
   requires the state table dump — which requires running the VM — which the anti-tamper layer
   tries to prevent. Every layer is reachable only *through* a layer that randomizes per build.
2. **Constants are protected by the environment check, not by crypto.** The K-tables of v14.8
   are plaintext; it doesn't matter, because finding *which* constants matter requires
   decompiling flattened irreducible CFGs. v14.7 escalates: the payload constants never exist in
   memory unless the world checks pass (§8.7).
3. **CFF is protected by junk and irreducibility.** The state machines include dead states,
   opaque transitions, runtime-valued dispatch cells (Q[N]/M[N]), and multi-entry cycles — so
   the structurer's duplication budget explodes exponentially (budget 200 still insufficient,
   WL YAKDAN-CLEANUP-1).
4. **Self-modification is protected by lazy decryption.** Dumps taken at closure-creation are
   stale precisely on LOADK-class opcodes (§8.6), so a static dump is poisoned and a dynamic
   trace is incomplete — only the *combination* recovers truth.
5. **The ISA defends the state table and vice versa.** Opcodes 88/180 let bytecode read/write
   VM state (§2.8) — which is how the scan rewrites itself — which means an attacker hooking the
   state table sees self-modification traffic, and an attacker *not* hooking it sees stale
   opcodes.
6. **The check's failure mode is silence.** Corrupt-the-decoder (§8.8) and infinite-loop
   (§8.9) instead of error() — no stack trace ever points at the check that failed.
7. **Formatting inconsistencies defend the critical path.** The one glued statement
   `E=E+(1)` (§2.4), `\58` for ':' (§8.9), `\z`-hidden "!!!!!" (§7.3) — each one defeated
   real regex tooling during this campaign.

Net effect measured on ourselves: the *format* was fully decoded in about one session
(base85/LZMA/dispatcher/protos/opcode semantics). Everything after that — 45+ subsequent
worklog tasks across many sessions — was fighting the randomized-per-build details, the
irreducible control flow, the junk, and above all the environment-conformance gate.

---

# 13. What resisted us — defenses that worked

Every item below cost real campaign time and is, from the builder's perspective, a validated
defense. Sources: worklog tasks and the final at-chain handoff.

1. **The environment conformance gate (§8.2–8.7, §8.11).** The single most effective defense.
   Status at campaign end: 282-vs-118 accumulator mismatch unresolved; payload constants never
   materialized; a 1,770-line emulator was still insufficient. The attacker must emulate the
   *world*, not the VM.
2. **Per-build layout randomization.** 15 samples failed with layout-detection errors (rc=3);
   7 of 12 v14.8 single-blob samples initially unparseable ("no dispatcher found", "no cc key
   detected", "dispatch loop not found after closure creator" — DEOBFUSCATION_SAMPLES.md). Even
   the closure-creator key — the single most valuable static target — auto-detects in only 36/44
   samples; 8 builds hide it so well that a universal function-hooking fallback was required
   (WL FINAL-2-ATTEMPT-REMAINING). Each adaptation was multi-hour work; ~25–38 v14.7 samples
   stayed unprocessed ("non-standard LZMA presets or trace entry-pattern mismatches", WL
   3-FULL-COVERAGE-FINAL).
3. **Anti-instrumentation in the mock environment.** 11 samples: "bootstrap proto missing (VM
   trace doesn't dump protos because closure creator never gets called during VM init crash)";
   5+ OOM'd on multi-MB VM sources (WL FINAL-2-ATTEMPT-REMAINING). The VM *init itself* crashes
   in non-conforming environments before any payload structure exists to dump.
4. **Irreducible multi-entry cycles (§4.2).** 12e8 `f_1`: 238-state SCC, period-50 window emitted
   200×; needed "retroactive loop-wrapping" never implemented. 21,020/21,486 `__st` assigns
   survived in 12e8/13ef register-array machines.
5. **Lazy opcode decryption (§8.6).** Corrupted every early constant-coverage audit until
   trace-vs-dump reconciliation was built.
6. **The PC increment formatting trap (§2.4).** Twice caused full-handler-map corruption (173
   handlers overwritten with `V = V + 1.0` — "the trailing increment became a top-level leaf",
   WL Task 5).
7. **bit32 semantics (§10.2).** One shift-count masking difference = infinite loop, requiring
   byte-level shim work before anything ran.
8. **The debug.sethook sensitivity (§8.10).** Even coarse instruction-count hooks perturbed
   execution; hooks also don't fire in JIT-compiled loops. Observation itself is detected.
9. **RunCrashFunction's 8-space loop and the GFLOG mystery (§8.9, §8.10).** Unresolved at
   campaign end.
10. **Register-array state machines with runtime transitions (§4.2).** The structurer's
    duplication budget (raised 14→200) and total factor (22→60) were still insufficient —
    exponential state sharing. 150 OOM-killed batches forced the budget back down.
11. **The two mojibake decrypt keys (§5.5).** `"봢눋퉰켔딂찉뗧뛆"` / `"쳺섋č쏥쏅먧쮩뽢"` — never
    decoded `[handoff]`.
12. **Cross-sample contamination discipline.** One 2b8e deliverable was silently cross-
    contaminated with 12e8 proto data by a shared-process pipeline (WL REDECOMP-R2-1) — the
    per-build randomization makes such corruption *undetectable by eye*, since all samples look
    equally alien.
13. **Two 94_gir2 IR bugs that silently dropped real code** (multi-name locals set to `Sym('unk')`
    → every Path2D GETFIELD lost; string upvalue keys crashed on `r[N[E]]` where N[E]='workspace').
    The user's "you are missing something — the file is an actual 600 kb script" push-back was
    correct: 64% of the program was missing (4,164/5,202 pid-3 instructions referenced strings
    that never decompiled + 11 never-executed protos) — invisible until a byte-level,
    form-aware audit was written (WL REAL-EXEC-COMPLETE-1). Lesson: the obfuscation produces
    output whose *completeness* is hard to even measure.
14. **The interceptor-order checks (§8.5).** Custom `next()` order per library had to be
    reproduced to pass one message.
15. **Path2D float oracle.** Expected length 119.61338806152344 — an f32-exact curve integration
    oracle; near-misses fail `[handoff]`.

---

# 14. Comparison to other Lua obfuscators

Ground rules: claims about Luraph are measured above. Claims about other tools are limited to
what is publicly structural about them and are marked accordingly; where we cannot ground a
comparison, we say so.

**IronBrew2, PSU (Prometheus / Prometheus Next), Moonsec V2/V3, Luaseal** `[SPECULATION — public
architecture knowledge, not measured in this campaign]` are, to varying degrees,
transpiler-layer obfuscators: they transform Lua source/bytecode into still-Lua constructs
(wrapped functions, proxy tables, string-decoding stubs) and/or ship a *fixed* VM layer whose
structure does not re-randomize per output. Against such tools, a single general deobfuscator
scales across all outputs of a version.

What Luraph measurably does that shifts the economics:

1. **Per-build ISA re-randomization** (§3.1, §7.1): no two outputs share opcode IDs, field maps,
   slot keys, marker bytes, or compression parameters. A tool that defeats one sample defeats
   exactly one sample — we re-derived the field map for every build (WL Task 8: building one
   v14.7 config was "multi-hour engineering"; 15+ samples never got one).
2. **Parallel-array instruction encoding** (§2.3): no instruction word to pattern-match; operand
   roles are per-opcode. Bytecode-signature tools and standard Lua decompilers are structurally
   inapplicable, not just confused.
3. **Environment-gated payload decryption** (§8): the others' payload is present in the file
   (encrypted with a static key recovered from the stub). Luraph v14.7's payload constants do
   not exist in memory unless the *host runtime identity* checks pass — converting "static
   analysis + one decryption routine" into "emulate a Roblox client byte-exactly."
4. **Anti-dump via lazy opcode decryption** (§8.6): dumps are poisoned, not merely encrypted.
5. **Silent failure modes** (§8.8–8.9): corrupted decode or infinite loop, never a clean error
   pointing at the defense.
6. **Observed weaknesses where others do better**: the VM ships as recoverable (decompressed)
   Lua source — a `string.dump`-ed or natively-compiled VM would remove the #1 attack surface
   (§16.1); and two-blob LZMA is *standard*, so the container is transparent once detected.

Honest bottom line: we did not run IronBrew2/PSU/Moonsec/Luaseal through this pipeline, so no
quantitative claim is offered about them. The defensible statement is the economic one: for
Luraph, per-sample reverse-engineering cost was bounded below by hours and, for ~40% of the
corpus, never paid off at all; nothing in the architecture pins that cost to a one-time
general-tool investment the way a fixed-ISA obfuscator does.

---

# 15. Design principles distilled

If you are building a Luraph-class obfuscator, these are the load-bearing properties, in
descending order of measured effectiveness:

1. **Gate payload decryption on environment identity, not file integrity.** Hash the world
   (library key sets, table sizes, iteration order, per-key FNV-variant hashes), compare against
   packed constraint tables, and materialize constants only on pass. This converted the attack
   from "break the crypto" to "emulate a Roblox client" — a 1,770-line emulator was not enough.
2. **Re-randomize the ISA per build**: opcode IDs, ID-space size, operand-array roles, proto
   field positions, state-slot keys, register/variable names, marker byte, base85 prefix char,
   compression family and preset. Every randomized axis multiplies the attacker's per-sample
   cost.
3. **Kill the instruction word.** Parallel arrays with per-opcode role polymorphism have no
   stable binary signature, no operand-width ceiling, and defeat every standard Lua bytecode
   tool by construction.
4. **Compile control flow to irreducible state machines**: multi-entry cycles, runtime-valued
   dispatch cells, non-sequential state numbers, dead states, binary-search dispatch in user
   code. Target the structurer, not the reader.
5. **Run the checks as a self-modifying program with its own dispatch loop**, before payload
   instantiation, with write access to VM state from bytecode. Static patches age out because
   the program rewrites its own check code.
6. **Decrypt check-critical opcodes lazily** so runtime dumps are stale exactly on the
   instructions that matter, forcing trace+dump reconciliation.
7. **Fail silently**: corrupt decode parameters, spin on `string.byte("        ")`, never raise
   an error that names the failing check.
8. **Hide strings in the mechanics**: `\58` for ':', `\z`-escaped "!!!!!", zero literal
   occurrences of stdlib names in VM text, mojibake XOR keys, memoized constants computed from
   state slots.
9. **Break your own formatting consistency at the critical path** (the glued `E=E+(1)`) —
   regex tooling tuned to the file's uniform style will skip the most important statement.
10. **Salt the environment with junk**: decoy constants, dead LOADKs, duplicate opcode IDs (30
    aliases across a 31-ID run), dead tree splits, decoy banner with typo.
11. **Make observation detectable**: execution must be sensitive to debug hooks; getfenv
    wrappers should be re-entered tens of thousands of times so instrumentation drowns in
    volume; bind env through paths a core-level hook can't see (the GFLOG mystery).
12. **Measure your checks against a real attacker**: the hash's overflow branch (403/65536) was
    precisely the detail a clean-room reimplementation got wrong.

---

# 16. Known weaknesses

Everything below was exploited or observed; a builder should fix each in their own design.

1. **The VM ships as readable (Luau-dialect) Lua source.** Once decompressed, the full ISA,
   state table, and check logic are on disk. This is the #1 weakness (LURAPH_ANALYSIS §12;
   confirmed by the entire campaign). Mitigation for your build: nested self-protection,
   `string.dump` where available, or a generated C/native stage.
2. **Standard compression.** LZMA1 lc=3/lp=0/pb=0 is decodable by Python's `lzma` FORMAT_RAW
   with zero porting (the "custom LZMA" claim in our own early notes was a misreading of
   `((1 + matchBit) << 8) + symbol`, corrected in DEOBFUSCATION_REPORT §3.1). Only format
   *selection* varies per build, not the algorithm.
3. **The state table is hookable.** Wrapping it with a `__newindex` metatable revealed the
   closure creator, dumped all protos, and resolved every opaque predicate (WL Task 4). One
   well-placed hook = the whole lower stack.
4. **`y == N then HANDLER` leaves are structurally regular.** 48 leaf comparisons + 223 pivots
   is a parseable shape; our static extractor with predicate resolution recovered all 253
   handlers (WL Task 5).
5. **Execution traces reveal semantics.** 300,000 trace lines exposed jump targets, register
   traffic, call shapes, and the anti-tamper-before-payload stage ordering (§8.1).
6. **Opaque predicates are simple once the state dumps.** `d[40] == d[32]` with type-mismatched
   slots resolves exactly; the values persist after the run (WL Task 5).
7. **Duplicate handlers are detectable** — the 222/224–252 group and 129–150 group collapse under
   body-comparison, shrinking the effective ISA (§3.2).
8. **Marker byte is trivially detected** by frequency analysis (most common byte at
   every-other offset, first 400 bytes) (§5.1).
9. **Deterministic output**: twin samples 0942/9140 differ by 1 byte (147,244 vs 147,245) —
   same input ⇒ nearly identical output; builds are comparable and diffable.
10. **The goto-based CFG is structurable** in most functions once flattened SMs are lifted (84%
    of 3,207 SM functions structured; 30/51 files reached zero `__st`, WL ST-ELIMINATION-1).
11. **Constmap keys leak structure**: letter-encoded families (A/A5/AU…) are stable enough to
    parse once seen; `slnaf` is a fixed marker key.
12. **Env checks leak their own vocabulary**: the check layer's 343 strings (Roblox API names,
    bit32/utf8 names, error formats) sit in plaintext and map exactly onto the checks they
    feed — the defense documents itself (§8.7).
13. **Constants available in plaintext in v14.8** — the payload-gating escalation arrived only
    in v14.7; older-format outputs hand over game strings.
14. **A 1-byte typo'd banner** makes signature tooling *and* defenders sloppy (both sides key on
    the wrong URL).
15. **numparams inflation (35+)** and giant register frames push outputs over Lua 5.1's
    200-local limit, but that's an attacker-inconvenience, not a defense — the cap was worked
    around in one line (nparam ≤ 180).

## 17.1 Full recovered opcode map — Intercept v14.7 (253 opcodes)

Verbatim handler bodies from `results/Intercept/handlers.json` (extracted from the
binary-search dispatcher with opaque predicates resolved). Variables: `p` register file,
`q` opcode array, `E` PC, `s`/`B`/`v` operand arrays, `N`/`K`/`o` constant tables, `Y`
upvalue table, `i` varargs table, `X`/`C`/`l`/`y`/`A` accumulators, `T[5]` VM state
table, `__GI` register iterator, `__floordiv` = Luau `//`. All handlers are followed by
the glued post-increment `E=E+(1)`; jump operands are stored target−1.

| Op | Handler (verbatim, post-increment omitted) |
|---|---|
| 0 | `E = B [ E ] ;` |
| 1 | `p [ v [ E ] ] = p [ s [ E ] ] ~= N [ E ] ;` |
| 2 | `( p [ v [ E ] ] ) [ p [ s [ E ] ] ] = ( N [ E ] ) ;` |
| 3 | `X [ C ] = l ;` |
| 4 | `( Y [ v [ E ] ] ) [ p [ s [ E ] ] ] = ( N [ E ] ) ;` |
| 5 | `r [ N [ E ] ] = ( K [ E ] ) ;` |
| 6 | `L = ( { [ 4 ] = a , [ 3 ] = L , [ 2 ] = Z , [ 5 ] = R } ) ; j = ( v [ E ] ) ; local a = T [ 43 ] ( function ( ... ) T [ 8 ] ( ) ; for R , L in ... do ( T [ 8 ] ) ( tru...` |
| 7 | `local e = B [ E ] ; j = e + 1 ; for Z in __GI ( p ) do if not ( Z > j ) then` |
| 8 | `C = v [ E ] ;` |
| 9 | `if not ( not ( o [ E ] < p [ s [ E ] ] ) ) then else E = B [ E ] ; end ;` |
| 10 | `local a = v [ E ] ; local R , L , z = Z ( ) ;` |
| 11 | `X = ( p ) ; C = ( B [ E ] ) ; l = ( o [ E ] ) ;` |
| 12 | `p [ B [ E ] ] = Y [ s [ E ] ] [ o [ E ] ] ;` |
| 13 | `( p ) [ B [ E ] ] = e ;` |
| 14 | `p [ s [ E ] ] = B ;` |
| 15 | `l = ( p ) ; y = ( s [ E ] ) ; l = ( l [ y ] ) ;` |
| 16 | `( p ) [ B [ E ] ] = ( { } ) ;` |
| 17 | `X = p ; C = ( v [ E ] ) ;` |
| 18 | `( p ) [ B [ E ] ] = o [ E ] + p [ s [ E ] ] ;` |
| 19 | `p [ B [ E ] ] = p [ v [ E ] ] ~= p [ s [ E ] ] ;` |
| 20 | `p [ s [ E ] ] = T [ 1 ] ( v [ E ] ) ;` |
| 21 | `Y [ B [ E ] ] [ K [ E ] ] = o [ E ] ;` |
| 22 | `j = ( B [ E ] ) ; for z in __GI ( p ) do if not ( z > j ) then` |
| 23 | `y = ( p ) ; A = B [ E ] ; y = ( y [ A ] ) ;` |
| 24 | `X = ( p ) ; C = s [ E ] ; l = p ;` |
| 25 | `X = p ; C = ( B [ E ] ) ; l = { } ;` |
| 26 | `y = o [ E ] ; l = l [ y ] ;` |
| 27 | `A = ( s [ E ] ) ; y = ( y [ A ] ) ;` |
| 28 | `A = ( nil ) ;` |
| 29 | `local e , Z = s [ E ] , p [ B [ E ] ] ; p [ e + 1 ] = ( Z ) ; ( p ) [ e ] = ( Z [ o [ E ] ] ) ;` |
| 30 | `X = B [ E ] ;` |
| 31 | `y = B [ E ] ; l = l [ y ] ;` |
| 32 | `C = ( K [ E ] ) ; l = N [ E ] ;` |
| 33 | `( p [ B [ E ] ] ) [ p [ v [ E ] ] ] = ( p [ s [ E ] ] ) ;` |
| 34 | `for e = 1 , v [ E ] do ( p ) [ e ] = i [ e ] ;` |
| 35 | `( p ) [ s [ E ] ] = o [ E ] / p [ B [ E ] ] ;` |
| 36 | `y = X ; X = ( s [ E ] ) ; A = ( 1 ) ;` |
| 37 | `( p ) [ v [ E ] ] = ( T [ 19 ] ( p [ B [ E ] ] , K [ E ] ) ) ;` |
| 38 | `( p ) [ v [ E ] ] = p [ B [ E ] ] >= p [ s [ E ] ] ;` |
| 39 | `p [ v [ E ] ] = ( r [ N [ E ] ] ) ;` |
| 40 | `p [ s [ E ] ] = p [ v [ E ] ] % N [ E ] ;` |
| 41 | `local e , Z , r , a , R = 59 ; while true do if e < 59 and e > 31 then r = r * ( Z ) ; e = ( - 4240441279 + ( T [ 5 ] [ 6 ] ( ( T [ 5 ] [ 7 ] ( B [ E ] ) ) + s [ E ] -...` |
| 42 | `( p ) [ B [ E ] ] = ( p [ v [ E ] ] * p [ s [ E ] ] ) ;` |
| 43 | `y = ( B [ E ] ) ; l = l [ y ] ; y = o [ E ] ;` |
| 44 | `l = X ;` |
| 45 | `local e = Y [ v [ E ] ] ; ( p ) [ B [ E ] ] = e [ 2 ] [ e [ 1 ] ] [ K [ E ] ] ;` |
| 46 | `S = nil ;` |
| 47 | `local e = s [ E ] ; local Z = ( p [ e ] ) ; local a = ( B [ E ] ) ; ( T [ 54 ] ) ( p , e + 1 , j , a + 1 , Z ) ;` |
| 48 | `X = nil ;` |
| 49 | `( p ) [ v [ E ] ] = K [ E ] <= N [ E ] ;` |
| 50 | `( Y [ s [ E ] ] ) [ N [ E ] ] = p [ v [ E ] ] ;` |
| 51 | `p [ B [ E ] ] = o [ E ] + K [ E ] ;` |
| 52 | `p [ v [ E ] ] = p [ B [ E ] ] + p [ s [ E ] ] ;` |
| 53 | `X = ( p ) ; C = ( v [ E ] ) ;` |
| 54 | `p [ v [ E ] ] = ( N [ E ] >= K [ E ] ) ;` |
| 55 | `l = l ( ) ;` |
| 56 | `( p ) [ s [ E ] ] = s ;` |
| 57 | `for e = l , O do y = ( p ) ; X = e ; A = ( i ) ; e = ( I ) ; S = ( C ) ; e = e + ( S ) ; A = ( A [ e ] ) ; y [ X ] = A ; y = ( C ) ; X = 1 ; y = y + ( X ) ; C = ( y ) ;` |
| 58 | `if p [ B [ E ] ] == o [ E ] then E = s [ E ] ; end ;` |
| 59 | `p [ v [ E ] ] = p [ B [ E ] ] == K [ E ] ;` |
| 60 | `p [ v [ E ] ] = p [ B [ E ] ] == K [ E ] ;` |
| 61 | `X = ( p ) ; C = ( v [ E ] ) ; l = ( p ) ;` |
| 62 | `p [ s [ E ] ] = not p [ B [ E ] ] ;` |
| 63 | `y = p ;` |
| 64 | `l = K [ E ] ; y = o [ E ] ; l = l > y ;` |
| 65 | `local e = ( v [ E ] ) ; j = ( e + 2 ) ; for Y in __GI ( p ) do if Y > j then ( p ) [ Y ] = nil ;` |
| 66 | `l = nil ;` |
| 67 | `X = ( p ) ; C = s [ E ] ; l = ( N [ E ] ) ;` |
| 68 | `p [ s [ E ] ] = p [ B [ E ] ] > p [ v [ E ] ] ;` |
| 69 | `return true , B [ E ] , 1 ;` |
| 70 | `local e = B [ E ] ; j = ( e + v [ E ] - 1 ) ; for Y in __GI ( p ) do if Y > j then ( p ) [ Y ] = nil ;` |
| 71 | `local e = Y [ s [ E ] ] ; e [ 2 ] [ e [ 1 ] ] [ p [ B [ E ] ] ] = p [ v [ E ] ] ;` |
| 72 | `if not ( p [ v [ E ] ] <= N [ E ] ) then E = ( s [ E ] ) ; end ;` |
| 73 | `C = v [ E ] ; X = ( X [ C ] ) ;` |
| 74 | `local e = v [ E ] ; for g in __GI ( p ) do if not ( g > j ) then` |
| 75 | `y = K [ E ] ;` |
| 76 | `y = ( s [ E ] ) ;` |
| 77 | `( p ) [ B [ E ] ] = o [ E ] * p [ s [ E ] ] ;` |
| 78 | `X = X - ( A ) ; O = y + X ;` |
| 79 | `return ;` |
| 80 | `( p ) [ v [ E ] ] = ( p [ B [ E ] ] < p [ s [ E ] ] ) ;` |
| 81 | `X = p ; C = s [ E ] ;` |
| 82 | `if p [ v [ E ] ] ~= p [ B [ E ] ] then else E = ( s [ E ] ) ; end ;` |
| 83 | `A = ( A [ X ] ) ; y = ( y [ A ] ) ; C [ l ] = ( y ) ;` |
| 84 | `if not ( not ( N [ E ] <= p [ s [ E ] ] ) ) then else E = v [ E ] ; end ;` |
| 85 | `local e = Y [ v [ E ] ] ; ( p ) [ s [ E ] ] = ( e [ 2 ] [ e [ 1 ] ] ) ;` |
| 86 | `l = ( not l ) ;` |
| 87 | `y = X ;` |
| 88 | `T [ 5 ] [ v [ E ] ] = p [ s [ E ] ] ;` |
| 89 | `local e = ( Y [ v [ E ] ] ) ; e [ 2 ] [ e [ 1 ] ] = ( p [ B [ E ] ] ) ;` |
| 90 | `y = K [ E ] ; l = l + ( y ) ; X [ C ] = ( l ) ;` |
| 91 | `p [ B [ E ] ] = ( K [ E ] - o [ E ] ) ;` |
| 92 | `if not ( p [ B [ E ] ] < p [ s [ E ] ] ) then E = v [ E ] ; end ;` |
| 93 | `local e = g - H - 1 ; local g , Z = s [ E ] , ( 0 ) ; for r = g , g + e do ( p ) [ r ] = ( i [ I + Z ] ) ; Z = Z + ( 1 ) ;` |
| 94 | `C = s [ E ] ; l = ( p ) ;` |
| 95 | `if p [ B [ E ] ] == p [ s [ E ] ] then else E = ( v [ E ] ) ; end ;` |
| 96 | `p [ v [ E ] ] = p [ B [ E ] ] * K [ E ] ;` |
| 97 | `return false , B [ E ] , j ;` |
| 98 | `if not ( p [ B [ E ] ] < p [ s [ E ] ] ) then else E = ( v [ E ] ) ; end ;` |
| 99 | `l = nil ;` |
| 100 | `y = ( p ) ; A = s [ E ] ; y = y [ A ] ;` |
| 101 | `l = ( p ) ; y = s [ E ] ; l = ( l [ y ] ) ;` |
| 102 | `C = ( nil ) ;` |
| 103 | `p [ v [ E ] ] = ( v ) ;` |
| 104 | `local e = s [ E ] ; local g = p [ e ] ; local Z = ( v [ E ] ) ; ( T [ 54 ] ) ( p , e + 1 , e + B [ E ] , Z + 1 , g ) ;` |
| 105 | `for e = B [ E ] , v [ E ] do ( p ) [ e ] = nil ;` |
| 106 | `local e = ( v [ E ] ) ; j = ( e + 2 ) ; for g in __GI ( p ) do if not ( g > j ) then` |
| 107 | `( p ) [ v [ E ] ] = N [ E ] ~= K [ E ] ;` |
| 108 | `( p ) [ s [ E ] ] = ( q ) ;` |
| 109 | `local e = ( s [ E ] ) ; j = e + 1 ; return true , e , 2 ;` |
| 110 | `l = l [ y ] ;` |
| 111 | `X = p ;` |
| 112 | `( p ) [ B [ E ] ] = p [ v [ E ] ] / K [ E ] ;` |
| 113 | `local z = ( Y [ s [ E ] ] ) ; p [ B [ E ] ] = z [ 2 ] [ z [ 1 ] ] [ p [ v [ E ] ] ] ;` |
| 114 | `p [ B [ E ] ] = ( p [ s [ E ] ] > o [ E ] ) ;` |
| 115 | `p [ v [ E ] ] [ N [ E ] ] = ( p [ s [ E ] ] ) ;` |
| 116 | `y = B [ E ] ; X = ( X [ y ] ) ; ( C ) [ l ] = ( X ) ;` |
| 117 | `l = ( X ) ; X = 1 ;` |
| 118 | `Y [ s [ E ] ] [ p [ v [ E ] ] ] = p [ B [ E ] ] ;` |
| 119 | `( p ) [ B [ E ] ] = ( p [ v [ E ] ] .. p [ s [ E ] ] ) ;` |
| 120 | `y = ( s [ E ] ) ;` |
| 121 | `local z = s [ E ] ; j = ( z + 1 ) ; for Q in __GI ( p ) do if not ( Q > j ) then` |
| 122 | `local z = Y [ B [ E ] ] ; ( z [ 2 ] [ z [ 1 ] ] ) [ K [ E ] ] = p [ v [ E ] ] ;` |
| 123 | `( p ) [ v [ E ] ] = N [ E ] .. p [ s [ E ] ] ;` |
| 124 | `if not p [ s [ E ] ] then E = ( B [ E ] ) ; end ;` |
| 125 | `H = ( B [ E ] ) ; for z = 1 , H do ( p ) [ z ] = ( i [ z ] ) ;` |
| 126 | `local z , Q , G , U , V = ( 111 ) ; while true do if z <= 4 then if not ( z < 4 ) then Q = T [ 5 ] ; break ; else Q = 4503599627370495 ; z = ( - 3221225477 + ( T [ 5 ]...` |
| 127 | `local z = ( false ) ; Z = Z + ( a ) ; if a <= 0 then z = Z >= R ; else z = Z <= R ; end ; ;` |
| 128 | `y = ( B [ E ] ) ; l = l [ y ] ;` |
| 129 | `y = ( nil ) ;` |
| 130 | `local z = ( Y [ B [ E ] ] ) ; z [ 2 ] [ z [ 1 ] ] [ o [ E ] ] = K [ E ] ;` |
| 131 | `l = ( l [ y ] ) ; ( X ) [ C ] = l ;` |
| 132 | `( p ) [ s [ E ] ] = p [ B [ E ] ] <= p [ v [ E ] ] ;` |
| 133 | `if p [ s [ E ] ] == N [ E ] then else E = ( v [ E ] ) ; end ;` |
| 134 | `p [ v [ E ] ] = ( p [ B [ E ] ] == p [ s [ E ] ] ) ;` |
| 135 | `p [ B [ E ] ] = o [ E ] - p [ s [ E ] ] ;` |
| 136 | `p [ B [ E ] ] = __floordiv ( p [ v [ E ] ] , p [ s [ E ] ] ) ;` |
| 137 | `l = l ^ ( y ) ; ( X ) [ C ] = l ;` |
| 138 | `j = ( s [ E ] ) ; for z in __GI ( p ) do if not ( z > j ) then` |
| 139 | `p [ s [ E ] ] = ( N [ E ] ) ;` |
| 140 | `l = l [ y ] ; ( X ) [ C ] = ( l ) ;` |
| 141 | `C = v [ E ] ; X = X [ C ] ; C = N [ E ] ;` |
| 142 | `if not ( p [ B [ E ] ] <= p [ s [ E ] ] ) then E = v [ E ] ; end ;` |
| 143 | `X = X [ C ] ; C = K [ E ] ; l = ( N [ E ] ) ;` |
| 144 | `l = l [ X ] ; X = ( p ) ;` |
| 145 | `local z = ( Y [ B [ E ] ] ) ; ( z [ 2 ] ) [ z [ 1 ] ] = ( o [ E ] ) ;` |
| 146 | `l = ( N [ E ] ) ; X [ C ] = l ;` |
| 147 | `local z , Q , G , U , V , _ = "\0\0\0\0\0\0\0\x10" , - 4294966926 , ( 37 ) ; while true do if G <= 37 then if not ( G < 37 ) then U = 0 ; G = - 4294967229 + ( T [ 5 ] ...` |
| 148 | `X = B [ E ] ; C = v [ E ] ; for z = X , C do l = p ; y = ( z ) ; z = nil ; l [ y ] = z ;` |
| 149 | `X = ( 1 ) ;` |
| 150 | `( p ) [ v [ E ] ] = p [ s [ E ] ] + N [ E ] ;` |
| 151 | `local z , Q = B [ E ] , s [ E ] ; j = ( z + Q - 1 ) ; for G in __GI ( p ) do if G > j then p [ G ] = ( nil ) ; local G , U , V = ( v [ E ] ) ; U , V = T [ 58 ] ( p [ z...` |
| 152 | `r [ N [ E ] ] = ( p [ s [ E ] ] ) ;` |
| 153 | `y = nil ;` |
| 154 | `C = B [ E ] ; l = o [ E ] ;` |
| 155 | `l = l + ( y ) ; X [ C ] = ( l ) ;` |
| 156 | `p [ B [ E ] ] = o [ E ] ^ p [ s [ E ] ] ;` |
| 157 | `A = ( X ) ;` |
| 158 | `X = ( Y ) ; C = ( v [ E ] ) ;` |
| 159 | `local z = s [ E ] ; j = z + v [ E ] - 1 ; for Q in __GI ( p ) do if not ( Q > j ) then` |
| 160 | `p [ v [ E ] ] = p ;` |
| 161 | `C = nil ;` |
| 162 | `X = ( Y ) ; C = v [ E ] ; X = X [ C ] ;` |
| 163 | `l = ( l <= y ) ; X [ C ] = l ;` |
| 164 | `Z = L [ 2 ] ; R = L [ 5 ] ; a = L [ 4 ] ; L = L [ 3 ] ;` |
| 165 | `p [ B [ E ] ] = ( T [ 19 ] ( p [ v [ E ] ] , p [ s [ E ] ] ) ) ;` |
| 166 | `p [ v [ E ] ] = ( p [ B [ E ] ] / p [ s [ E ] ] ) ;` |
| 167 | `local z , Q , G , U , V , _ , d = 7 , 72 ; while true do if Q > 7 and Q < 72 then d = ( 4503599627370495 ) ; break ; elseif Q > 58 then G = - 2986345158 ; Q = - 160 + ...` |
| 168 | `if not ( p [ B [ E ] ] ) then else E = ( s [ E ] ) ; end ;` |
| 169 | `( p [ v [ E ] ] ) [ K [ E ] ] = N [ E ] ;` |
| 170 | `p [ v [ E ] ] = ( p [ s [ E ] ] .. N [ E ] ) ;` |
| 171 | `local z , Q = s [ E ] , v [ E ] ; j = z + Q - 1 ; for G in __GI ( p ) do if not ( G > j ) then` |
| 172 | `y = j ; l = ( l [ y ] ) ;` |
| 173 | `( p ) [ v [ E ] ] = ( p [ s [ E ] ] [ p [ B [ E ] ] ] ) ;` |
| 174 | `X [ C ] = ( l ) ;` |
| 175 | `C = ( v [ E ] ) ; l = ( K [ E ] ) ; y = N [ E ] ;` |
| 176 | `( p ) [ B [ E ] ] = ( p [ v [ E ] ] - p [ s [ E ] ] ) ;` |
| 177 | `l = l [ y ] ;` |
| 178 | `X = ( v [ E ] ) ; C = ( 0 ) ;` |
| 179 | `return true , v [ E ] , 0 ;` |
| 180 | `( p ) [ v [ E ] ] = T [ 5 ] [ B [ E ] ] ;` |
| 181 | `A = ( 2 ) ; y = ( y [ A ] ) ;` |
| 182 | `X = nil ;` |
| 183 | `j = ( X ) ; for z in __GI ( p ) do if not ( z > j ) then` |
| 184 | `L = { [ 4 ] = a , [ 3 ] = L , [ 2 ] = Z , [ 5 ] = R } ; local z = ( s [ E ] ) ; a = ( p [ z + 2 ] + 0 ) ; R = ( p [ z + 1 ] + 0 ) ; Z = p [ z ] - a ; E = ( v [ E ] ) ;` |
| 185 | `local z = ( s [ E ] ) ;` |
| 186 | `( p ) [ B [ E ] ] = ( o [ E ] < K [ E ] ) ;` |
| 187 | `X = B [ E ] ; C = ( v [ E ] ) ; for z = X , C do l = ( p ) ; y = ( z ) ; z = nil ; l [ y ] = z ;` |
| 188 | `X = p ; C = v [ E ] ; l = Y ;` |
| 189 | `l = r ; y = ( N [ E ] ) ;` |
| 190 | `p [ B [ E ] ] = p [ v [ E ] ] - K [ E ] ;` |
| 191 | `y = B [ E ] ;` |
| 192 | `l = ( Y ) ; y = s [ E ] ; l = l [ y ] ;` |
| 193 | `( p ) [ s [ E ] ] = ( nil ) ;` |
| 194 | `C = j ; l = p ;` |
| 195 | `local z = ( K [ E ] ) ; local Q = z [ 9 ] ; local G = # Q ; local U = G > 0 and { } ; local V = T [ 59 ] ( z , U ) ; T [ 12 ] ( V , r ) ; ( p ) [ B [ E ] ] = V ;` |
| 196 | `l = Y ;` |
| 197 | `p [ s [ E ] ] = # p [ v [ E ] ] ;` |
| 198 | `( p ) [ v [ E ] ] = ( - p [ B [ E ] ] ) ;` |
| 199 | `X = ( X [ C ] ) ; C = ( p ) ; l = s [ E ] ;` |
| 200 | `l = p ; y = ( B [ E ] ) ;` |
| 201 | `p [ v [ E ] ] = p [ s [ E ] ] ;` |
| 202 | `p [ v [ E ] ] = ( p [ B [ E ] ] % p [ s [ E ] ] ) ;` |
| 203 | `( p ) [ v [ E ] ] = ( K [ E ] == N [ E ] ) ;` |
| 204 | `( p ) [ B [ E ] ] = ( K [ E ] > o [ E ] ) ;` |
| 205 | `local z = B [ E ] ; return false , z , z ;` |
| 206 | `p [ v [ E ] ] = ( Y [ B [ E ] ] ) ;` |
| 207 | `C = ( v [ E ] ) ; l = ( p ) ;` |
| 208 | `y = B [ E ] ; l = ( l [ y ] ) ; ( X ) [ C ] = l ;` |
| 209 | `X = p ;` |
| 210 | `for z in __GI ( p ) do if not ( z > j ) then` |
| 211 | `X = ( p ) ; C = B [ E ] ;` |
| 212 | `local z = s [ E ] ; for Q in __GI ( p ) do if Q > j then ( p ) [ Q ] = nil ;` |
| 213 | `X = p ; C = ( B [ E ] ) ; l = ( K [ E ] ) ;` |
| 214 | `local z = ( s [ E ] ) ; return false , z , z + v [ E ] - 2 ;` |
| 215 | `l = K [ E ] ;` |
| 216 | `C = X ; l = ( 2 ) ; C = ( C [ l ] ) ;` |
| 217 | `if not ( not ( p [ s [ E ] ] < N [ E ] ) ) then else E = ( v [ E ] ) ; end ;` |
| 218 | `X = ( p ) ; C = ( B [ E ] ) ;` |
| 219 | `p [ s [ E ] ] = p [ B [ E ] ] [ o [ E ] ] ;` |
| 220 | `O = ( nil ) ;` |
| 221 | `y = o [ E ] ; l = l - ( y ) ;` |
| 222 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 223 | `y = N [ E ] ; l = ( l == y ) ;` |
| 224 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 225 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 226 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 227 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 228 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 229 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 230 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 231 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 232 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 233 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 234 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 235 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 236 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 237 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 238 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 239 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 240 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 241 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 242 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 243 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 244 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 245 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 246 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 247 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 248 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 249 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 250 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 251 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |
| 252 | `( p ) [ B [ E ] ] = Y [ v [ E ] ] [ p [ s [ E ] ] ] ;` |

---

# 17. Appendix — raw data

## 17.0 Verbatim snippet corpus (evidence index)

| Snippet | Where in this doc | Source file |
|---|---|---|
| Two-blob loader skeleton | §1.1 | `luraph_deobfuscated/worklog.md`, LURAPH_ANALYSIS §1 |
| `}: x ( ) ( ... )` invocation + memoized `pU` | §1.1, §5.4 | `extracted/Intercept_vm.lua` tail |
| Dispatcher head with 8-level binary tree | §2.1 | `extracted/Intercept_dispatcher.lua` |
| Proto unpack `local o, v, B, K, q, s, N, F = e[10], e[6], e[3], e[5], e[2], e[1], (e[4])` | §2.3 | `extracted/Intercept_dispatcher.lua` (T[59]) |
| Glued PC increment `E=E+(1) ; end` | §2.4 | `extracted/Intercept_dispatcher.lua` (loop end) |
| CALL0 with register-trim loops + `__GI` | §2.2 | `extracted/Intercept_dispatcher.lua` |
| Frame push `L = {[4]=a,[3]=L,[2]=Z,[5]=R}` / unwind | §2.6 | `results/Intercept/handlers.json` ops 184/164 |
| Upvalue box read/write/capture | §2.6 | handlers.json ops 85/89/45 + dispatcher tail |
| State-slot write/read opcodes 88/180 | §2.8 | handlers.json |
| Entry method `OU` for-loop-as-state-machine | §4.6 | `extracted/Intercept_vm.lua` |
| `p5` hardcoded 118 | §8.2 | `extracted/Intercept_vm.lua` |
| Memoized constant `q` (slot 11671) | §5.4 | `extracted/Intercept_vm.lua` |
| Base85 zero-group `'\zz' → "\z  !!!\33\z  !"` | §7.3 | `extracted/Intercept_vm.lua` |
| Banner with typo | §5.5 | `extracted/Intercept_vm.lua` |
| `T[10](h, '\58(%d+)...')` anti-beautify probe | §8.9 | `extracted/Intercept_dispatcher.lua` |
| CLOSURE op 195 | §9.2 | handlers.json |
| setfenv wrapper format string | §5.6 | Intercept constants inventory |
| `\x1BLuaP` magic check `R = {13296, {0x1B,0x4C,0x75,0x61,0x50}, U(P)}` | §8.8 | LURAPH_ANALYSIS §2 |
| Blob heads `96 B7 02 00 AC…` / `E9 90 05 00 E2…` | §5.1 | `extracted/Intercept_blob1.out`, `cd66_blob1.out` |
| State table dump values (2^31/2^32/2^52/2^53/142/68670/false) | §4.4 | `results/Intercept/state_dump.txt` |
| Constmap letter families A/A5/AU… | §5.3 | `results/Intercept/constmaps.txt` |
| FNV constants in K-table `[103]=2166136261, [43]=16777619, [100]=403, [69]=65536` | §8.3 | proto dumps (at_chain tool-results) |
| `>i8` + packed constraint values | §8.4 | proto dumps (at_chain tool-results) |
| Trace head `1 0 1 jump66 / 1 14 331 fall …` | §2.4, §8.1 | `results/Intercept/trace2.txt` |

## 17.2 Recovered keys, constants, and identities

**Cipher/check constants**
- FNV init 2166136261, prime 16777619, overflow branch threshold 403/65536
- Constraint-table XOR key: **1730073131**
- Decoded constraint lookups: 2405494981→"nfdnormalize", 2054065462→"graphemes",
  3845609218→"nfcnormalize"
- Constraint values observed: 2097177351, 331557960, 459141666, 1901551227, 3993928783,
  2220434312; pack format ">i8"; packed octet strings in K-table
- Magic header bytes: 1B 4C 75 61 50 (`\x1BLuaP`), tamper constant 13296, r=5 vs r=15.0
- Expected env-scan accumulator: 118 (computed in mock env: 282)
- Random seed tape: 177465824; Path2D oracle length 119.61338806152344 @ 130×231

**Per-build randomization values (measured examples)**
- Marker bytes: 0942=0x8A, 2b8e=0x3C, 2f30=0x85, cd66=0xE2, Intercept=0xAC
- Closure-creator state keys: cd66=52, 39d4=52, bb66=54, Intercept=59
- Opcode array proto fields: cd66 p[11], 39d4 p[3], bb66 p[9], Intercept e[2]; others [6]/[7]/[8]
- State-slot cache keys seen: 11671, 1558, 3352, 32374, 10366, 1661, 7083, 11941, 11486,
  12537, 32500, 32014 (sparse, up to 5 digits)

**State-table identities (per build)**
- cd66: d[4]=table.create, d[39]=table.move, d[46]=bit32.bxor, d[14]=unpack, d[52]=closure
  creator, d[48]=setfenv-applier, d[26]=unpack-for-calls
- 39d4: v[20]=unpack, v[32]=select, v[27]=getfenv, v[5]=setfenv, v[21]=coroutine.wrap
- Intercept: T[54]=table.move, T[59]=closure creator, T[12]=setfenv, T[58]=arity capture
  (select '#'), T[51]=random/source, T[25]=buffer-read family, T[10]=error-format matcher,
  T[1]=upvalue prep, T[6]/T[46]=closure init
- Intercept state values: slot 24=2^52, 27=2^31, 29=2^32, 34=142, 39=2^53, 40=false, 7=68670

**Anti-tamper string constants (full set recovered from the forced dump `[handoff]`)** — 343
strings, of which the distinctive ones: "LAPVmBC", "Luraph", the debug-library ticket message,
the LPH_NO_UPVALUES message, "The metatable is locked", the setfenv wrapper format,
'":(%d+)[:\r\n]"', '"=[C]"', '">i8"', full Roblox API surface, stdlib/debug introspection
names, and the two mojibake keys "봢눋퉰켔딂찉뗧뛆" / "쳺섋č쏥쏅먧쮩뽢". Numbers: 32,480, all
infrastructure.

**Corpus statistics (final campaign state)**
- 51 deliverable deobfuscations: Lua 5.1 parse 51/51, LuaJIT parse 51/51, 0 comments, 0
  goto/labels, 0 string-coverage misses; 535,762 → 382,122 lines (-28.7%) in the final round
- 3,207 flattened SM functions → 2,688 structured (84%); 30/51 files at zero `__st`
- 1,417 dead protos removed (757 empty + 660 orphan); 311 constmaps extracted
- 2,688/2,688 blob strings covered corpus-wide at the 100%-coverage milestone
- Intercept trace: 300,000 instructions (pid 37 = 273,968)
- Intercept dispatch census: 253 handlers, 14 special entries, 262 dispatch entries (WL Task 5)
- Intercept K-table audit (22 non-empty protos): 138 unique strings, 234 unique numbers,
  2 unique bools (WL Task 7); constmap census: 315 entries = 123 strings + 165 function
  refs + 24 tables + 3 bools (WL Task 6)
- Common-string census across the corpus: 117 strings common to 17+ files; 56 of them are pure
  VM runtime vocabulary (next/getmetatable/rawget/unpack/…) — the shared strings are
  infrastructure, not user payload (WL YAKDAN-CLEANUP-1)
- Intercept deliverable: 5,274 lines after the IR fixes (127/127 strings, 208 functions,
  15/15 SMs structured, 3/3 execution-equivalent); 3,779 lines after the final collapse round
  (0 `__st`, 0 comments, 0 goto)

## 17.3 Unresolved questions (for the next attacker — or builder)

1. The 282-vs-118 accumulator: which env property (raw-key count, library sizes, per-key hash
   sum) feeds it, and what exact environment passes? (p5/p6/p7/p8 computation path never fully
   decoded.)
2. The payload-constant decryption mechanism post-check — same format, second key, or streamed?
3. The two mojibake keys' role (decode keys vs markers).
4. GFLOG: how the anti-tamper env binds getfenv without core-level getfenv calls (84,949
   wrapper returns, zero core hits).
5. RunCrashFunction's full trigger condition (suspected RunAntiBeautifyChecks
   `":(%d+)[:\r\n]"` parse or MustEqOrCrash).
6. The 8-space `string.byte` loop's exact protocol.
7. 12e8/13ef register-array SM structuring (retroactive loop-wrapping).
8. The 47 inline-blob samples' factory discoverer; the remaining ~40 unprocessed v14.7 samples.
9. v14.9's five-dispatch-loop architecture (only structure-mapped, not semantics-mapped).
10. Whether the payload gate can be bypassed by forging the constraint table rather than the
    environment.

## 17.4 Worklog pointers

- `/home/z/my-project/worklog.md` — 1,396 lines, Tasks 2-v14.7-FINAL → REDECOMP-R2-1 (the
  campaign's multi-sample pipeline record). Key tasks: 3-rebuild-disassembler (per-instruction
  disassembler), 8-V14.7-DECOMPILER-BUILT (v14.7 config), OPCODE-FIX-1 (lazy decryption),
  V4-CORE-FIXES (handler shredding), ST-ELIMINATION-1 (unflattening), YAKDAN-CLEANUP-1
  (dispatch collapse + cp/dce), REAL-EXEC-COMPLETE-1 (5× Intercept audit), REDECOMP-R2-1.
- `/home/z/my-project/download/luraph_deobfuscated/worklog.md` — 144 lines, Tasks 1–6/10: blob
  extraction, transpile, shim wars, proto dump, opcode extraction, first decompiler.
- `/home/z/my-project/luraph_work/LURAPH_ANALYSIS.md` — 707 lines, the v14.8 deep-dive (opcode
  tables, CLOSURE handler, anti-analysis census, design recommendations).
- `/home/z/my-project/luraph_work/DEOBFUSCATION_REPORT.md` — 192 lines: pipeline, per-sample
  randomization inventory, honest failure log.
- `/home/z/my-project/download/DEOBFUSCATION_SAMPLES.md` — DCE safety proofs, decoy census,
  coverage semantics.
- `/home/z/my-project/download/FINAL_REPORT_V4.md` — final 51-file state table.
- at_chain phase (roblox_env.lua, at_vm_run, constraint-table decode) `[handoff]` — artifacts
  lost to environment reset; facts preserved in §8 and the session handoff summary.

## 17.5 Reproduction pointers (what exists on disk today)

```
luraph_work/extracted/           95 VMs + dispatchers + blobs (Intercept, cd66, 39d4, bb66,
                                 v147a/b, v149a, ~60 more)
luraph_work/results/<sample>/    proto_dump.txt, trace2.txt, state_dump.txt, constmaps.txt,
                                 handlers.json, dispatch_live.txt, deobf.lua
download/                        51 deobfuscations + 45 constant dumps + reports
scripts/                         full pipeline (01_extract_blobs → 114_extract_v147a,
                                 dce, sm_core/sm_structure/sm_emit, collapse_dispatch,
                                 cp_dce, quad_check, equiv_harness, …)
tool-results/read_1787866*       at_chain-era proto dumps (constraint tables, FNV constants)
```
