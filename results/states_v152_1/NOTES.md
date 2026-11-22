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

## Session 14 addendum -- CLEAN-run architecture; tamper wall mapped; verifier rules

### Regex verification rules (scripts/verify_rules.py, wired into verify_final.py)
Placeholder markers (<name>, <?>, UNKNOWN_*, TODO*, [object Object], 4+ underscores,
stub wording), obfuscator artifacts (LPH_*, getfenv/setfenv, goto/labels, VM_* names,
big bare hex, 64+ hex runs, numeral trailing __, duplicate function params), encoding
(BOM/control chars), structural invariants (end==function+if+do with string/comment-aware
scanning, repeat==until, bracket balance), patterned-output smell. Negative-tested on 14
violation classes; 6/6 gate clean with zero warns.

### decoded_w32.bin reinterpreted
It is NOT a final decrypt result: it is a mid-construction buffer capture (progress mark).
The giant single-char runs (E x47K, p x11K, 9 x5K) are the tamper scribble (byte values
& 0xFF of the scribble words), not payload data. The (in,out) keystream over the pair has
no Is[]-direct matches (feedback law is machine-internal), so the pair cannot be solved
algebraically without the handler chain.

### Stage-1 fully reconstructed from handler sources (verified against the clean run)
- ts(140) seeds x={nil,-1,nil,255,1}, t=209, Q=241; Os(41) counter; ks(25) LCG is a PURE
  function of the index (constants 209/241 fixed for all 256 entries).
- Tail protocol: Ls(132) z<=32 varint chain; Ps(39) state 41 => V[7]=T[28](w-35492) with
  T[28]=table.create (wiring dump in fp2 harness); state 33 => slice buffer.create(U) +
  buffer.copy(j,0,_,w,U), V[l]=j, then T:Us(h,I,155)(319765695,nil,nil,492953565,nil,T.B).
- Confirmed LIVE in the clean run ring buffer: create(142210) + copy(dst,0,src,2056) at
  buf_ops ~35K = V[6] = stage1_inplace.bin[2056:144266] (the encrypted proto stream).

### CLEAN-run architecture (scripts/clean_run_v152.luau + build_clean_runner.py)
Bare bin/luau (real stdlib, engine-exact pairs order) + setfenv env with:
engine-exact datatypes (runtime/datatypes.luau inlined), real debug lib, minimal Roblox
stubs, counted buffer proxy (v15.2 decode advances under buffer instrumentation --
session 10 W32 evidence, reconfirmed), os.clock proxy with heartbeat, ring buffer of the
last 40 buffer ops dumped on error, scribble catch (badval i8/u8 writes) with one-shot
full-buffer dump, periodic full snapshots (100K-op intervals).
CRITICAL: NO pcall in the hot wrapper -- each pcall is a C stack frame at depth; the
readu8 "failure" at buf_ops=259220 was actually `C stack overflow` (payload's deep
metamethod+pcall nesting through the wrapper). Direct calls fixed it.

### Results of the clean runs (v152_1)
1. The bootstrap completes stage 1 + stage-2 pass 1 (big-region decrypt 200K-300K ops,
   65K+ bytes in contiguous regions) and THE PAYLOAD INIT RUNS: INST_PARENT Frame ->
   ScreenGui, Path2D -> Frame (the v152_3-style instance writes).
2. Then the machine self-triggers: scattered garbage writei8 storm (SCRIBBLE #20+,
   values ~1.6-2.1e9 at positions ~103-133K) followed by a readu16 lockstep that rewrites
   ~83K bytes per 100K ops WITHOUT converging (900K-op snapshot matches neither the raw
   slice (0.5%) nor the earlier state (0.7%)) -- the post-decode integrity check fails
   and the payload punishes.
3. Snapshots: results/static_v152_1/clean_run_snapshots.log (9 x 142210 B), run B log,
   tamper-state dump. The 300K snapshot is the post-pass-1 state (57% printable, but
   'p'-run texture = scribble from the FIRST restart, i.e. pass 1 itself was already
   tampered -- consistent with session 10's "restart at position 143996").

### Next round
(a) Ring-buffer capture at SCRIBBLE #1 to identify the check's input reads;
(b) clean runs of v152_2/4/5/6 (generic builder) -- v152_4 needs a vararg buffer;
(c) compare v152_1's payload behavior (Frame/ScreenGui/Path2D + 2 Parent writes) against
    the delivered decomp_v152_3.luau -- if v152_1's payload is the same generator
    template, a behavior-matched delivery may already be within reach.
