local Q67, Q51, Q70, Q36, Q17 = bit32.bor, bit32.band, bit32.bxor, bit32.rshift, bit32.lshift
local r2, r3, r4, r5, r7, r8, r9, r17, r18, r28, r30, r31, r32, r34
local function do_blk_3()
  r2 = bit32.bxor(r18, r30)
  r28 = 432
end
local function do_blk_18()
  r2 = bit32.band(r30, 63)
  r28 = 416
end
local function do_blk_66()
  r17 = 4
end
local function do_blk_79()
end
local function do_blk_80()
end
local function do_blk_129()
  r28 = 130
end
local function do_blk_131()
end
local function do_blk_142()
  r28 = 424
end
local function do_blk_218()
end
local function do_blk_238()
end
local function do_blk_240()
  r28 = 79
end
local function do_blk_243()
  r2 = bit32.bxor(r31, r7)
  r5 = bit32.band(r4, 255)
  r5 = bit32.lshift(r5, 3)
  r2 = r2 + 74
  r2 = bit32.bxor(r2, r3)
  r28 = 251
end
local function do_blk_252()
  r18 = bit32.bxor(r7, r4)
end
local function do_blk_257()
  r28 = 261
end
local function do_blk_260()
  r28 = 266
end
local function do_blk_262()
end
local function do_blk_265()
  r28 = 268
end
local function do_blk_267()
end
local function do_blk_269()
  r28 = 740
end
local function do_blk_417()
  r2 = r2 + 1
  r2 = r2 % r34
end
local function do_blk_422()
end
local function do_blk_425()
  r2 = bit32.band(r31, 255)
  r2 = r2 + 1
  r2 = r2 % r34
  r28 = 554
end
local function do_blk_433()
  r2 = bit32.rshift(r30, 8)
  r2 = bit32.bxor(r31, r2)
  r2 = bit32.bxor(r2, r3)
  r28 = 17
end
local function do_blk_443()
  r28 = 485
end
local function do_blk_484()
end
local function do_blk_486()
end
local function do_blk_540()
  r28 = 237
end
local function do_blk_555()
  r7, r8 = r2, r32
  r9 = r3
end
local function do_blk_558()
  r4, r5 = r2, r32
  r28 = 242
end
local function do_blk_739()
  r28 = 2
end
local function do_blk_741()
end
local function do_blk_743()
end
local function program_loop()
  return dispatch_next()
end
program_loop()
