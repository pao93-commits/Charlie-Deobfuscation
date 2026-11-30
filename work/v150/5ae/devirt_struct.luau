local y, U, m, N, Z, i = bit32.band, bit32.bxor, bit32.bxor, bit32.lshift, bit32.rshift, bit32.bnot
local function d0(x)
    return x % 4294967296
end
local function H0(R, g)
    local o = R % 65536
    local o2 = math.floor(R / 65536)
    local Z2 = g % 65536
    local U2 = math.floor(g / 65536)
    return (o * Z2 + ((o * U2 + o2 * Z2) % 65536) * 65536) % 4294967296
end
local function Q(dst, di, dj, si, src)
    for k = 0, dj - di do dst[di + k] = src[si + k] end
end
local D = table.unpack
local function __uvc(_t)
    for kk, cell in pairs(_t) do
        if type(cell) == "table" then
            cell[3] = cell
            cell[4] = nil
            cell[5] = 4
            _t[kk] = nil
        end
    end
end
local f, q, t, r, p, b, W, l, F, v, L, g, k, w, Y, x, d, s, T, B, E, P, u, _

local function LPH_vm_payload(...)
    Q(E, 1, (u - 1), P, L)
    L[((P + u) - 1)] = f(q(u, ...))
    r22 = r63
    r23 = r28
    r63 = r57
    r64 = r107
    r65 = r38
    r66 = r84
    r68 = r39
    r49 = r1
    r15 = r78
    r42 = r74
    r100 = r28
    r66 = 4198
    r90 = r59
    r88 = r61
    r90 = r17
    r84 = r120
    r82 = r62
    r126 = 29
    r77 = r38
    r78 = r83
    r106 = r116
    r10 = r1
    r119 = r10
    r81 = r82
    r13 = r108
    r11 = r97
    u, E = 22, 21
    P = {[F]=((E - u) + 1)}
    Q(L, u, E, 1, P)
    r21 = P
    r39 = 38
    r32 = r93
    r1 = r95
    r2 = r57
    r3 = r56
    r4 = r108
    r5 = r55
    r6 = r38
    r7 = r88
    r10 = r31
    r40 = r45
    r41 = r97
    r82 = r52
    r2 = r127
    r4 = r119
    r13 = r72
    r11 = r41
    r24 = r25
    r62 = r111
    r20 = r119
    r68 = (r49 % 37)
    r3 = (r5 % 111)
    r2 = (r5 % 109)
    r291 = m(51, r120)
    r44()
    r47 = (r109 ~= 47)
    r124 = U(r251, 46)
    r61 = U(r219, 7)
    r116 = y(r83, r17)
    r107 = U(r376, 100)
    r39 = U(r137, 100)
    r290 = m(100, r76)
    r15311 = (not r61)
    r735 = 44
    r65 = m(19, r52)
    __uvc(_)
    do return end
    do return end
    r5()
    r370 = U(r61, 119)
    r113 = r117[r135]
    __uvc(_)
    do return r2466 end
    do return end
    r116 = i(r116)
    r100 = v[100]
    r51 = v
    r2141 = t(17)
    r51()
end
LPH_vm_payload()
