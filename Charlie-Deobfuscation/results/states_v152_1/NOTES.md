# v152_1 static decode -- state extraction notes (session 12)

Extracted with `scripts/extract_fn_sources.js samples/v15_2/sample_v152_1.lua results/states_v152_1`
(240 fields, 241 files incl. `_slotmap.json`). Slot suffix in filename = T-slot.

## Confirmed decode chain (all ops verified against extracted sources)

1. `061_Qs.lua` (U<=13 branch): `U = T[115](T[54](T.rs, 5), T.vs, T.ns)[1]` ->
   `string.gsub(string.sub(rs, 5), vs, ns)` (rs carrier = `070_rs.lua`, 180K).
2. `T[22]` = `buffer.fromstring` (083_slot_22.lua) -> decode buffer (session 10: 181285 B).
3. `025_ks.lua` (l<=10): Is/ps LCG fill, EXACT:
   `l=(w+z*U)%256; _=(w+l*z)%256; h=(_*z+w)%256; j=(w+z*h)%256;
    Is[U]=j*2^24 + h*2^16 + _*2^8 + l;  ps[U]=j;  next=15`
   (else branch: `I = T[99](z, w+2)` = buffer.readu8 header stream, `next = I>=128 and 34 or 31`).
4. `029_MP.lua` (w>93): `E=(I+228)%256; w=1+U; writeu32(ys, 0, bxor(3840206052, Is[E], readu32(_, w)));
   next=96, readf32(ys, z)` -- header word constant 3840206052 confirmed.
5. `004_rP.lua` (decode core, l>84): `writeu32(ys, U, bxor(z, readu32(w, j+U), Is[I]));
   ps[I]; ys; next=96, <feedback>` where feedback = `T[72](readf32(ys,h), readf32(ys,4))` = Vector2-packed key.
6. `237_nP.lua` (I>90): `E=1+_; writeu32(ys, 0, bxor(Is[E], 471604252, readu32(j, 0+I)));
   ps[E]; next=96, readf32(ys, w)` -- rekey constant 471604252 confirmed.

Helper slots: T[0]=buffer.readf32 (066), T[22]=buffer.fromstring (083), T[54]=string.sub (161),
T[72]=Vector2.new (051), T[99]=buffer.readu8 (031), T[101]=buffer.readu32 (116),
T[115]=string.gsub (082), T[121]=buffer.writeu32 (122), T[123]=bit32.bxor (202).

## What the static driver still needs

1. The dispatcher's state-id -> function binding (states return numeric ids, e.g. 15/31/34/
   41/88/96/108/139/181; these index a state array inside the outer constructor, not T slots
   directly -- T[96] is coroutine.wrap, so the mapping is a separate array). Reconstruct from
   the constructor field order (the 240 extracted fields in file order = declaration order).
2. The register-binding protocol: states return `(next, regs...)` and the dispatcher rebinds
   them to the `(I, U, l, z, w, ...)` params -- transcribe from the main loop state.
3. Initial seeds: derived from the buffer header via readu8 varints (ks else-branch), so the
   decode is fully deterministic given rs/ns/vs -- no environment input observed (session 10).
4. Validation target: `results/dump_v152_1/decoded_w32.bin` (runtime-captured decoded stream,
   142210 B) -- byte-compare per decoded word; the first-word XOR identity
   `out[0:4] = bxor(3840206052, Is[(I+228)%256], buf[1:5])` solves one Is entry immediately
   once the buffer is built.

vs/ns values: not yet located as literal carriers (grep T.ns/T.vs hit Qs/ks only; the
substitution table (10 entries per session 11) and pattern may be built by bootstrap code
or stored in fields not captured as text -- check 057_slot_38.lua (40K, function-returning-
table shape) and the outer constructor's non-function fields).

## Session 13 addendum -- vs/ns LOCATED; stage-1 machine decoded statically

The earlier grep missed the literal carriers: the extraction files were there
all along (named by field):

- `169_vs.lua` = `"[ -$z-~]"` -- the gsub pattern (class 0x20-0x2D + 0x7A-0x7E).
- `215_ns.lua` = 10-entry replacement table (keys ~ " { $ | # SP ! }; each
  value is a 5-char string, e.g. ~=b0)[T, z==X\Kv).
- `070_rs.lua` = the rs carrier literal (181,161 chars inside [==[...]==]).
- `092_ys.lua` = buffer.create(16). `210_j.lua` = 9 seed constants.
- The substitution expansions run 32 times: #U = 181,161-4+32*4 = **181,285**
  -- matches the session-10 buffer size exactly.

### Main loop identified: field 16 `Ms` (params=1)

`Ms` = `function(T,...) local I,U,l,..,q=T:As(); local L,x,t,Q,V,k,v,G,d,J,f,C=U,l,..,q; while I do
<range dispatch on L> end`. Handlers are called BY NAME (no numeric state
array -- the session-12 "state array" hypothesis is resolved): L<=4 ts,
<=9 hs, <=11 ks, <=14 Qs, <=17 Os, <=20 xs, <=22 zs, <=25 bs, <=31 ms,
<=36 Ls, <=39 qs (p==2 -> `return t` = machine output), else Ps (40-41).
As (field 106) = initial state (L=1, rest nil). Every returned numeric id
(0..41) maps back into these ranges -- verified across all 12 handlers.

### Stage-1 decode (implemented + running: scripts/static_decode_v152_1.py)

Faithful Python transcription of the 12 handlers (Lua 1-based dict tables,
floored %, float / semantics, LE buffer ops). Trace:

1. L=1 ts -> {x={nil,-1,nil,255,1}, t=209, Q=241} (LCG seeds in registers).
2. Os/ks ping-pong fills Is[0..255]/ps[0..255] (Os x[2] counter, ks LCG:
   l=(w+z*U)%256; _=(w+l*z)%256; h=(_*z+w)%256; j=(w+z*h)%256;
   Is[U]=j*2^24+l+_*256+h*2^16 -- wait, transcription is literal in the
   script; ps[U]=j; seeds w=241 z=209).
3. Os l<=15 compares q=x[2]+1 against Y=x[4]=255 -> at q>255 returns 14.
4. Qs U>13: U2 = gsub(sub(rs,5), vs, ns); v = buffer.fromstring(U2) (181,285 B);
   x={#U2-1, nil, 5, -5, x[3]}; t=0; Q={}; -> L=39.
5. qs else: x[4] += x[3] (read ptr +5); compare vs x[1] bound; -> L=8.
6. hs _<=8: readu32(buf, k) + readu8(buf, k+4) -> z64 key; Q[z64] dedup map
   (Q={}) -> miss -> L=29.
7. ms h<=29: split the u32 into 4 bytes (l%256, then /256 twice) -> L=19.
8. xs h<=19: base-85 assembly, offset 37:
   value = 52200625*(b0-37)+614125*(b1-37)+7225*(b2-37)+85*(b3-37)+(b4-37)
   (5 bytes per group: readu32 + readu8); E[z64]=value; -> L=36.
9. Ls else: writeu32(V, t, value) -- IN-PLACE into the same 181,285 B buffer;
   t += 4; -> L=39 (qs) -> next group at read ptr +5.
10. 36,257 groups (read ptr 0,5,...,181280) -> qs detects read ptr 181285 >
    bound 181284 -> L=16.
11. Os l<=16: T.S = V; byte = readu8(T.S, T[107]=0) = 131 (first decoded word
    byte; the buffer IS the decoded stream now) -> >=128 -> L=32.
12. Ls z<=32: readu8(t, Q+1) -> 28/11 (protocol continues: ms 2-byte varint
    at T[107]+1, hs re-entry at +4 ...).
13. Eventually L=33 -> Ls z==33: j=buffer.create(U); buffer.copy(j,0,t,w,U);
    V[l]=j; T[107]=U+w; **T:Us(h, I, 155)** -> closure(args 319765695, nil,
    nil, 492953665..., T.B) -> return 37 -> qs(37) -> p==2 -> `return t` =
    the Us result = FINAL ctor output.

### Handoff state captured (results/static_v152_1/stage1_inplace.bin)

- V-table at handoff: V[5]=false, V[6]=<buffer copy>, V[7]=<~700-entry
  numeric table = stage-2 constants/state data>.
- Ls params at handoff: I=438, U=142210, l=6, w=2056, p=144266.
  **U = 142,210 = decoded_w32.bin size exactly** (the stage-2 expected output
  length is carried by the machine itself).
- Us (field 115, 40,078 B params=4) = second orchestrator: `T:_()` init
  (123: returns true,23,nil...) -> t=23 -> SP (field 3) -> numeric states
  0..29 over handlers E(109)/K(121)/jP(38)/GP(149)/FP(139)/SP(3)/ZP(126)/
  HP(186)/CP(53); GP I==2 -> return V,k = output. rP(4)/MP(29)/nP(237)
  are callees of these (the ks/MP/rP/nP chain from the session-12 table).
  T[100]=buffer.writeu8, T[33]=bit32.lrotate, T[66]=buffer.len, T[87]=rshift,
  T[102]=readi16, T[113]=string.pack, T[117]=string.match (wiring dump).

### Next (stage 2 -- next session)

Transcribe Us + the 9 mid handlers + rP/MP/nP into the same driver
(entry state: t=23, V=Vtable, k=155; seeds 319765695/492953565 + T.B);
validate ys words byte-exact vs dump_v152_1/decoded_w32.bin via the
first-word identity out[0:4]=bxor(3840206052, Is[(I+228)%256], buf[1:5]).
