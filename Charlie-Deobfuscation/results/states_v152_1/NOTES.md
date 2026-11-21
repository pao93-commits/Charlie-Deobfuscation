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
