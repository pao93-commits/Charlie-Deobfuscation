local buffer_1 = buffer.create(1)
local qp = {}
qp[17] = bit32.lshift
qp[22] = buffer.writeu32
qp[36] = bit32.rshift
qp[39] = select
qp[42] = next
qp[51] = bit32.band
qp[64] = buffer.writeu8
qp[66] = buffer.readu8
qp[70] = bit32.bxor
qp[73] = coroutine.wrap
qp[78] = table.pack
qp[81] = buffer.readu32
qp[93] = unpack
qp[116] = table.move
qp[118] = bit32.bnot
qp[122] = table.create

local function nested_payload(...)
local r0, r1, r3, r4, r10, r15, r21, r24, r27, r29, r41, r43, r47, r61, r66, r73, r75, r77, r78, r79, r80, r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r94, r95, r96, r97, r98, r99, r101, r102, r103, r109, r112, r116, r118, r120, r8856
r79, r80 = r89, r112
r81, r82 = r73, r29
r83, r84 = r116, r120
r85, r86 = r66, r4
r87 = r41
r75 = r21
r88 = r24
r78 = r43
r77 = 8843
vop_53(r8856, r0, r0)
vop_67(r0, r0, r77)
r89, r90 = r103, r97
r91, r92 = r27, r10
r94, r95 = r101, r99
r96, r97 = r1, r102
r61 = r118
r98 = r109
r15 = r47
r99 = r3
r77 = 8833
vop_53(r8856, r0, r0)
return
end
return nested_payload
