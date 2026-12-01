local buf_read_u8, buf_read_u16, buf_write_i16, buf_write_u32 = buffer.readu8, buffer.readu16, buffer.writei16, buffer.writeu32
local r2, r3, r4, r5, r6, r7, r18, r30, r31
local buf, r33, r34
while true do
  r2 = bit32.bxor(r18, r30)
  r2 = bit32.band(r2, 2147483647)
  r4 = bit32.bor(r2, 998468864)
  buf_write_i16(buf, r3, r4)
  r2 = bit32.rshift(r30, 8)
  r2 = bit32.bxor(r31, r2)
  r2 = bit32.bxor(r2, r3)
  r2 = bit32.band(r2, 2147483647)
  r7 = bit32.bor(r2, 385572352)
  buf_write_u32(buf, r6, r7)
  r2 = bit32.band(r30, 63)
  r2 = r3 + r2
  r2 = r2 + 1
  r2 = r2 % r34
  r3 = r33 + r2
  r2 = bit32.band(r30, 255)
  r2 = r3 + r2
  r2 = r2 + 1
  r2 = r2 % r34
  r6 = r33 + r2
  r7 = buf_read_u16(buf, r3)
  r4 = buf_read_u8(buf, r6)
  r2 = bit32.bxor(r31, r7)
  r5 = bit32.band(r4, 255)
  r5 = bit32.lshift(r5, 3)
  r2 = r2 + r5
  r2 = r2 + 936830459
  r2 = bit32.bxor(r2, r3)
  r30 = bit32.band(r2, 2147483647)
  r18 = bit32.bxor(r7, r4)
  r31 = r4
end
