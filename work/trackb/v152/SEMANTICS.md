# v15.2 VM ARCHITECTURE (ground truth: bde0c0e312f47bbc, 2026-11-28)

Everything below was verified MANUALLY: byte-exact op bodies (hex-checked,
see scripts/v152_tree.py -> interp3_exact.txt), runtime captures
(scripts/v152_capture.py -> *_dump.jsonl / *_steps.txt), and the AST dispatch
tree (scripts/v152_ops_ast.py).

## Shape

`return setmetatable({<~130 handlers>, [k]=stdlib, ...},{}):hQ(...);`

- ~130 named handler functions (hZ/_Q/AQ/E/...): the deserializer/interpreter
  state machine, continuation-coded (each returns `(nextstate, ...)`).
- Numeric slots = stdlib (verified map below).
- Entry `hQ` = driver: `while D do` over states 0..~200 calling :eQ/:HQ/:OQ/
  :RQ/:xQ/:iQ/:UQ/:PQ/:_Q/:DQ/:qQ. Deserializes the program buffer, then
  RETURNS the program entry function (VM-FINISHED ok=true ret=function).

## Data contract (Family A)

Entry arg 1 = the program buffer (148346B for bde0c0e3). The state table
`u` holds: u[4] = the DATA BUFFER (142947B region used for constants),
u[5] = self-ref, u[6] = ref to cell table, u[7] = false.

## Closure maker chain (3 levels, per proto)

```
function(T, D, D, h, x, J, J, u, Q, Q, S, E, E, E, m, b, w, R)  -- outer (18 params)
  -> return function(W, O, z)                                   -- maker
       -> return function(...)                                  -- INTERPRETER
            local s,U = b==74, c(w);  local w,X,f,TI;
            if s then w,X,f,TI = x,z,b,O end
            while true do local DI=h[w]; <dispatch tree> ; w=w+1; end
```

Runtime-verified maker args (M29 dump):
- T = VM table (92 arr + 168 kv stdlib slots)
- D (param 2) = operand array A (n=9042, values < 2^29)
- h (param 4) = OPCODE array (n=9046, ENCRYPTED values up to 4e8)
- x (param 5) = initial pc (75 for bde0c0e3)
- Q/Q (params 9,10) = operand array B (n=9045) [same table, 2 refs]
- J/J (params 6,7) = small cell tables (loop state)
- m,b (params 15,16) = seeds (74, 178); param 3 = ref to operand array A

## Interpreter mechanics (VERIFIED)

- Register file U = table.create(w), 0-indexed.
- Implicit `w=w+1` AFTER every op body (3rd statement of the while body).
  Ops that jump set w = target-1 (or w=w-1 to re-execute self).
- op 20 = empty leaf = NOP (dispatch re-entry point; transformers rewrite
  themselves `h[w]=20` and let the loop advance).
- 4 parallel instruction arrays: h (opcode), m, D, Q. Blocks are ENCRYPTED;
  transformer ops decrypt IN PLACE and self-rewrite.

## Stdlib slot map (outer VM table, depth-1 parse -- VERIFIED)

0=buffer.readu8 1=buffer.readi8 2=bit32.rshift 3=buffer.readf64
4=buffer.writeu32 5=Color3.new 6=buffer.writei8 7=fn(handler) 8=buffer.writei16
9=table.pack 11=tostring 12=string.char 14=fn 15=Vector2.new 16=string.gmatch
17=rawset 18=coroutine.status 19=buffer.writef32 20=table.concat 21=fn
22=string.unpack 26=buffer.tostring 27=coroutine.isyieldable 29=vector.create
30=string.gsub 32=Rect.new 33=string.rep 34=Vector3.new 35=ipairs 38=fn
40=buffer.fill 42=buffer.writestring 43=fn 44=next 45=buffer.len
47=string.format 49=buffer.fromstring 50=buffer.readu16 52=buffer.readf32
54=buffer.readi32 55=typeof 56=pcall 57=string.find 58=fn 60=rawget
61=buffer.readbits 62=coroutine.running 63=coroutine.create 65=error
66=string.match 68=getmetatable 69=coroutine.close 71=buffer.writeu16
73=bit32.bxor 74=setmetatable 77=fn 78=buffer.readstring 79=table.move
80=bit32.band 81=fn 82=UDim.new 83=type 84=pairs 85=buffer.create
86=buffer.writef64 87=coroutine.resume 88=coroutine.wrap 89=bit32.bnot
91=bit32.countlz 92=tonumber 95=buffer.readi16 96=assert 98=bit32.bor
99=table.insert 100=buffer.writeu8 101=string.sub 102=table.clear
103=buffer.copy 105=buffer.readu32 106=xpcall 107=unpack 108=bit32.lrotate
110=coroutine.yield 111=bit32.lshift 112=fn 115=(0) 117=table.create
119=select 120=buffer.writebits 121=bit32.rrotate 122=buffer.writei32
123=string.byte 124=fn 125=string.pack 126=bit32.countrz 127=UDim2.new

IMPORTANT: a naive regex over the chunk text picks up NESTED table literals
(handlers return {[1]=..., [2]=...} slot tables -- e.g. [2]=bit32.rshift at
offset 94826) and produces a WRONG map. Only the depth-1 parse of the outer
setmetatable({...},{}) constructor is authoritative.

With this map the interpreter aliases resolve byte-consistently:
p = bit32.rshift, o = bit32.lshift, I = bit32.band, l = bit32.bxor,
q = buffer.readu8, Y = buffer.readu32, j = buffer.writeu32, L = buffer.writeu8.
The constant decryptor (ops 64/17/74) decrypts a region OF THE DATA BUFFER
(u[4]) 4 bytes at a time via writeu32(bxor(readu32(...), key)) with
key = seed * 16843009 (01010101h repeat), tail bytes via writeu8.

## Opcode semantics (main interpreter, DI=h[w], all byte-verified)

Registers: U. Per-pc operands: D[w], m[w], Q[w]; inline-const arrays J/E/S;
constant pool W (W[k] = {cell objects with [4][6] = value}).

| op | semantics (src) |
|----|--------------------------------------------------------------|
| 0  | U[D] = U[Q] // m            (idiv rk)                        |
| 1  | U[D] = Q                    (load imm)                       |
| 2  | pack U[D..m] into {n=m-D+1} at U[Q]                          |
| 3  | U[Q] = U[m] + D             (add rk)                         |
| 4  | U[Q] = bxor(U[m], E[w])     (bxor rk via E array)            |
| 5  | U[m](U[Q])                  (call 1 arg, no rets)            |
| 6  | U[m] = uint32(U[Q] * D)     (53-bit-safe mul)                |
| 7  | w = U[Q] and D or m         (truthy cond jump -> target-1)   |
| 8  | U[m] = U[D] % U[Q]          (mod rr)                         |
| 9  | U[Q] = bxor(U[D], m)        (bxor rk)                        |
| 10 | U[Q] = U[D][S[w]]           (gettable, S-array key)          |
| 11 | U[m] = VMOP(U[Q], U[D])     (stdlib binop via T[4] handler)  |
| 12 | U[Q] = U[D](U[m])           (call 1 arg, 1 ret)              |
| 13 | varargs -> U[D..D+m-1]      (table.move from {...})          |
| 14 | SELF-DECRYPT this instruction with key X (bit-sliced rewrite), w=w-1 |
| 15 | U[m] = uint32(U[Q] * U[D])  (mul rr)                         |
| 16 | U[m] = uint32(U[Q] * U[D])  (mul rr, long form)              |
| 17 | DATA decryptor: decrypt u[4] range, self-rewrite -> op 20    |
| 18 | closure frame pop (y = y[5], restore B,_,G,t)                |
| 19 | U[K],U[K+1] = D, U[m]       (imm + reg pair)                 |
| 20 | NOP (dispatch hole)                                          |
| 21 | U[D] = band(U[m], Q)        (band rk)                        |
| 22 | SELF-DECRYPT variant 2 (different slice widths), w=w-1       |
| 23 | U[m] = U[Q]                 (move)                           |
| 24 | W[Q].cell = U[D]            (settable via const cell)        |
| 25 | U[m] = -U[D]                (neg)                            |
| 26 | U[Q] = {}                   (newtable)                       |
| 27 | U[K] = U[K](U[K+1], U[K+2]) (call 2 args, K=Q)               |
| 28 | call with varargs: move U[D..] into {...}, ret via Z(K,...)   |
| 29 | U[K],U[K+1] = U[D], U[Q]    (reg pair, K=m)                  |
| 30 | U[D] = Q * U[m]             (mul kr)                         |
| 31 | w = U[D] and m or Q         (negated truthy jump)            |
| 32 | U[m] = uint32(U[D])         (toint)                          |
| 33 | numeric-FOR tick: B+=G; if in-range then U[D]=B; w=Q else w=m |
| 34 | U[Q] = U[m][U[D]]           (gettable rr)                    |
| 35 | U[m] = T[Q]                 (load VM slot)                   |
| 36 | CALLN: U[K..K+R-1] = U[K](U[K+1..K+N]), K=m, N=D, R=Q         |
| 37 | U[m] = (U[Q] ~= D)          (neq test)                       |
| 38 | U[m] = W[D].value           (getconst)                       |
| 39 | U[Q] = (U[m] < D)           (lt rk)                          |
| 40 | w = U[m[w]]                 (COMPUTED jump, reg-indirect)    |
| 41 | w = U[Q[w]]                 (computed jump, reg-indirect)    |
| 42 | w = (m[w] < U[D[w]]) and w or Q[w]  (lt jump)                |
| 43 | U[Q] = T                    (load VM table)                  |
| 44 | w = (U[Q] <= m) and w or D  (le jump)                        |
| 45 | numeric-FOR init: push y-frame, G=U[K+2], _=U[K+1], B=U[K]-G; w=D |
| 46 | U[D][U[Q]] = U[m]           (settable rr)                    |
| 47 | U[Q] = U[m] + U[D]          (add rr)                         |
| 48 | U[Q] = TI                   (load captured key reg)          |
| 49 | U[Q] = U[m] * D             (mul rk)                         |
| 50 | X = U[m]                    (capture key reg X)              |
| 51 | U[Q] = W[m]                 (load const object)              |
| 52 | U[D][m] = U[Q]              (settable const key)             |
| 53 | U[Q] = VMOP(U[m], E[w])     (stdlib binop + E operand)       |
| 54 | U[m] = U[D] - Q             (sub rk)                         |
| 55 | U[Q] = D + U[m]             (add kr)                         |
| 56 | U[m] = U[D] + J[w]          (add rk via J)                   |
| 57 | BLOCK decryptor (seed N=m[w], no key reg): decrypt Q[w] next instrs |
| 58 | U[m] = bxor(J[w], E[w])     (bxor via 2 arrays)              |
| 59 | U[D] = U[m] % Q             (mod rk)                         |
| 60 | U[m] = U[D] // U[Q]         (idiv rr)                        |
| 61 | U[D] = U[m][Q]              (gettable rk, imm key)           |
| 62 | U[m] = U[D] - U[Q]          (sub rr)                         |
| 63 | U[m] = U[D] - J[w]          (sub rk via J)                   |
| 64 | DATA decryptor variant -> self-rewrite (D=142,Q=111,m=108,h=20) |
| 65 | U[D] = bxor(U[m], U[Q])     (bxor rr)                        |
| 66 | w = (U[m] < Q) and w or D   (lt jump)                        |
| 67 | w = (U[m] ~= Q) and D or w  (neq jump)                       |
| 68 | U[D] = X                    (load captured X)                |
| 69 | U[Q]()                      (call 0 args)                    |
| 70 | U[D] = W[m].table[U[Q]]     (gettable via const table cell)  |
| 71 | w = m[w]                    (JUMP)                           |
| 72 | U[m] = W[D].table[U[Q]]     (gettable via const table cell)  |
| 73 | f = D[w]; w = m[w]+1; break  (RETURN from interpreter loop)  |
| 74 | DATA decryptor variant (TI-keyed) -> self-rewrite            |
| 75 | return                       (plain return)                  |
| 76 | BLOCK decryptor keyed by mix(TI, D[w])                       |
| 77 | return J[w]                  (return const)                  |
| 78 | BLOCK decryptor keyed by mix(X, D[w])                        |
| 79 | TI = U[D]                    (capture key reg TI)            |

Block-decryptor mix (ops 57/76/78), byte-verified:
```
N = band(bxor(N, lshift(N,13)), 536870911)
N = bxor(N, <helper p(N,13)>)          -- p = VM-slot handler / bor
N = band(bxor(N, lshift(N,14)), 536870911)
per instruction: m[K]^=band(N,127); D[K]^=bits7; Q[K]^=bits14; h[K]^=bits21
```

## Runtime capture facts (bde0c0e3)

- 95 executed steps, DETERMINISTIC across runs. pcs 4..74 = the init loop
  (constant-pool cell writes + decryptor orchestration, the "256-entry
  lookup-table build" from STATUS.md); pcs 75..118 = the entry proto, which
  RETURNS at pc 118 (op 73). The task.cancel error fires AFTER the main
  proto returns, in spawned helper protos (M6 maker dumps x5).
- NO program strings/functions ever enter registers during the executed
  prefix: the executed content is VM infrastructure. The actual program
  protos never run in the CLI env (honest stop; LESSONS 24).
- Post-run arrays (FULL0): decrypted region = pcs 3..148 (6 runs, 139 instrs
  >=8-long). Beyond that the stream is still encrypted.
- Keys: X = 3712633891, TI = 1183882980 (final captures), f = 97.
- Keys for FURTHER blocks chain from registers; computing them statically =
  the next Track B step (Python replay of ops 57/76/78 with trace-recovered
  seeds, then the handler-primitive transcription).

## Tooling (this dir)

- v152_ops_ast.py / v152_tree.py: exact opcode->body extraction (AST-based).
- v152_capture.py: maker hooks + STEP/FULL probes, quiet runner (fast-decode
  rule respected: <1s boot, bounded program stop).
- v152_resolve.py / v152_analyze.py: dump graph resolution + census.
- v152_lift.py: trace-driven statement lift (init-phase artifact:
  bde0c0e312f47bbc_lifted.lua).

## DECRYPTION CHAIN BOUNDARY (established this session)

The block-decryption chain is EXECUTION-DRIVEN: each block decryptor (ops
57/76/78) decrypts the NEXT Q[w] instructions; the next decryptor sits
INSIDE the newly decrypted block. Beyond the runtime stop (pc 148 in the
ground truth), the next decryptor is still encrypted and its location is
unknowable statically. Static replay of the mix (now fully specified:
seed = bxor(D[w], band(bxor(TI, band(rshift(TI,29),7)), 536870911)) for op
76, X-variant for op 78, m[w] for op 57; N-mix as above; per-instruction
slices bits 0/7/14/21 via band(rshift(N,k),127)) can re-verify the executed
blocks but CANNOT cross the stop. Decrypting further requires executing
further -- i.e. an environment that answers the program's probes past the
task.cancel boundary (the ancestor pipeline's unsolved Path2D-class blocker).
The honest Track B v15.x deliverable = full VM spec + deterministic trace +
arrays + init-phase lift (all committed here).

## UPDATE 2026-11-28 (late session): STATIC DECRYPTION LAYER COMPLETE

Corrections to the facts above (superseded):
- The u[4] constant buffer = full_vmdbuf[2003:144950] (NOT 5399).
- "Decrypted region = pcs 3..148" was WRONG: the op-78 at slot 16
  decrypts slots 85..9041 in ONE call; post-run FULL0 arrays = the
  fully decrypted stream (minus the ~6 runtime self-rewrites). The
  old M29-vs-FULL0 "mutation ranges" compared DIFFERENT protos' arrays.
- Op-78's arm covers DI==78 UNION DI>=80: every h >= 80 = the block
  decryptor body = the junk-padding layer (7186/9046 slots). The real
  program = the ~1800 slots with h < 80.
- The interpreter = TWO VMs: loop A (DI, loader) + loop B (x, gated by
  f==97, the program VM). Op 73 = the continuation switch. Proto VMs =
  the maker's b arg (74 = A, 97 = B). The maker T[21] = exposed to the
  program as a callable slot (closure creation).

Verified pipeline (scripts):
  v152_probe2.py  -- per-step decryptor probes, stable weak-key tids,
                     ref-expanding serializer, decryptor windows, the
                     middle-maker (W,O,z) pool dump
  tb_replay.py    -- op-78 chain replay, 8951/8957 byte-exact vs runtime
  v152_disasm.py  -- interval-SET dual-tree disassembler (76 VM-A +
                     258 VM-B arms), junk census
  v152_consts.py  -- data-decryptor static replay, 20/20 executed calls
                     byte-verified inside the runtime-decrypted ranges

Remaining to real code: (1) TQ constant-record transcription (lesson
111), (2) the structural generalization for the zain20m build (lesson
112), (3) the lifter rendering the ~1800 real instructions as Lua per
proto (the op semantics = the 76 VM-A arms, all readable).
