#!/usr/bin/env python3
"""m74_sim.py -- static simulation of message-74-032's uP decode machine.

Transcribes the prettified state functions (DP, dP, tP, rP, NP, OP, YP, zP,
HP, WP, XP, yP, lP, GP) and the uP driver exactly, then runs them against the
FP blob to recover the decoded program stream.

Register model (driver locals):
  v689 alive | v690 state | v691..v701 regs[0..10] -> stored as R[0..10]
  driver temporaries v702..v713 -> T[0..11]
"""
import math
import re
import struct
import sys

SRC = '/home/z/my-project/upload/message-74-032.txt'
src = open(SRC, encoding='latin-1').read()


def get_str_literal(text):
    """extract the FP string literal content (long-quoted with escapes)"""
    i = text.find('FP = "')
    if i == -1:
        raise SystemExit('FP literal not found')
    j = i + 6
    out = []
    while j < len(text):
        c = text[j]
        if c == '\\':
            nxt = text[j + 1]
            if nxt == '\\':
                out.append('\\'); j += 2; continue
            if nxt == '"':
                out.append('"'); j += 2; continue
            if nxt == 'n':
                out.append('\n'); j += 2; continue
            if nxt == 't':
                out.append('\t'); j += 2; continue
            if nxt == 'r':
                out.append('\r'); j += 2; continue
            if nxt.isdigit():
                # \ddd decimal escape
                k = j + 1
                num = ''
                while k < len(text) and len(num) < 3 and text[k].isdigit():
                    num += text[k]; k += 1
                out.append(chr(int(num))); j = k; continue
            if nxt == 'x':
                out.append(chr(int(text[j + 2:j + 4], 16))); j += 4; continue
            if nxt == 'z':
                k = j + 2
                while k < len(text) and text[k].isspace():
                    k += 1
                j = k; continue
            out.append(nxt); j += 2; continue
        if c == '"':
            break
        out.append(c)
        j += 1
    return ''.join(out)


FP = get_str_literal(src)
print('FP literal: %d chars, head %r' % (len(FP), FP[:16]))

VP = {
    '!': 'NnVvP',
    '{': 'r[,69',
    '$': ',=V8M',
    '"': ']7HW-',
    '|': '8Ed.E',
    '#': 'R>dYs',
    ' ': 'GP>Ur',
    '~': 'MiEP5',
    '}': '.aZd_',
    'z': 'x&8vT',
}
AP = '[ -$z-~]'
PATTERN_CHARS = set(chr(c) for c in list(range(0x20, 0x2E)) + list(range(0x7A, 0x7F)))


def gsub_expand(text):
    out = []
    for ch in text:
        if ch in PATTERN_CHARS and ch in VP:
            out.append(VP[ch])
        else:
            out.append(ch)
    return ''.join(out)


class Buf:
    """Luau buffer semantics: 0-indexed bytes."""

    def __init__(self, data=b''):
        self.d = bytearray(data)

    def __len__(self):
        return len(self.d)

    def readu8(self, pos):
        return self.d[int(pos)]

    def readu32(self, pos):
        pos = int(pos)
        b = self.d
        return b[pos] | (b[pos + 1] << 8) | (b[pos + 2] << 16) | (b[pos + 3] << 24)

    def readu16(self, pos):
        pos = int(pos)
        b = self.d
        return b[pos] | (b[pos + 1] << 8)

    def readi32(self, pos):
        v = self.readu32(pos)
        return v - (1 << 32) if v >= (1 << 31) else v

    def readf32(self, pos):
        return struct.unpack_from('<f', self.d, int(pos))[0]

    def writeu32(self, pos, v):
        pos = int(pos)
        self.d[pos:pos + 4] = struct.pack('<I', int(v) & 0xFFFFFFFF)

    def writei32(self, pos, v):
        pos = int(pos)
        self.d[pos:pos + 4] = struct.pack('<i', int(v))

    def writef32(self, pos, v):
        struct.pack_into('<f', self.d, int(pos), v)

    def writeu8(self, pos, v):
        self.d[int(pos)] = int(v) & 0xFF

    def writei8(self, pos, v):
        self.d[int(pos)] = int(v) & 0xFF

    def tostring_(self):
        return bytes(self.d)

    def copy(self, dst, dpos, srcb, spos, n):
        # memmove semantics (non-overlap in the decode path)
        self.d[dpos:dpos + n] = self.d[spos:spos + n]

    def create(self, n):
        return Buf(bytes(n))


class VM:
    def __init__(self):
        self.FP = FP
        self.AP = AP
        self.VP = VP
        self.v = {}
        self.eP = {}
        self.E = None
        self.e = None
        self.s57 = 0
        self.J = None
        self.p = {}
        self.log = []

    # numeric slots
    def s(self, name):
        return getattr(self, '_' + name, None)

    def op_103(self, buf, pos):        # buffer.readu8
        return buf.readu8(pos)

    def op_92(self, buf, pos):         # buffer.readu32
        return buf.readu32(pos)

    def op_105(self, buf, pos, v):     # buffer.writeu32
        buf.writeu32(pos, v)

    def op_85(self, s):                # buffer.fromstring
        return Buf(s.encode('latin-1'))

    def op_122(self, s, pat, tab):     # string.gsub
        return gsub_expand(s)

    def op_45(self, s, i):             # string.sub (1-based)
        return s[i - 1:]

    def op_107(self, dst, dpos, srcb, spos, n):   # buffer.copy
        dst.copy(dst, dpos, srcb, spos, n)

    def op_78(self, buf):              # buffer.tostring
        return buf.tostring_()

    def op_49(self, buf, pos):
        return buf.readu16(pos)

    def op_50(self, buf, pos, v):
        buf.writei32(pos, v)

    def op_11(self, buf, pos):
        return buf.readf32(pos)

    def op_83(self, buf, pos, v):
        buf.writef32(pos, v)

    def op_88(self, buf, pos, v):
        buf.writeu8(pos, v)

    def op_86(self, n, fill=None):     # table.create
        if fill is None:
            return {}
        return {i: fill for i in range(1, n + 1)}

    def op_19(self, *a):               # table.pack
        d = {i + 1: v for i, v in enumerate(a)}
        d['n'] = len(a)
        return d

    def op_54(self, src, f, e, dpos, dst):   # table.move(src, f, e, d, t)
        idx = dpos
        for i in range(f, e + 1):
            dst[idx] = src.get(i)
            idx += 1

    def op_69(self, n):                # buffer.create
        return Buf(bytes(n))

    def op_62(self, buf):
        return len(buf)

    def op_71(self, s, i=None):        # string.byte
        if i is None:
            return ord(s[0])
        return ord(s[i - 1])


# --------------------------------------------------------------------------
# state functions (exact transcriptions)
# --------------------------------------------------------------------------

def st_DP(vm, p184, p185, p186, p187, p188):
    if p186 <= 0:
        v152 = vm.op_103(p184, p187)
        return (28 if v152 >= 128 else 21), p184, p187, v152
    v153 = 128 * (p185 - 128) + p184
    return 9, 2 + p187, v153, p188


def st_dP(vm, p119, p120, p121, p122, p123, p124, p125, p126, p127):
    # note: driver calls dP(v693, v695, v698, v694, v697, v691, v690, v696, v692)
    # signature: (self, p119..p127)
    if p125 <= 2:
        v95 = p124[3]
        vm.e = p122
        e = vm.e
        v96 = vm.s57
        v97 = vm.op_103(e, v96)
        v98 = 1 + v96
        t2 = {6: v97 != 0}
        v99 = vm.op_103(e, v98)
        return (20 if v99 >= 128 else 6), v95, e, t2, v98, v99, p126
    if p125 <= 3:
        v100 = 16384 * (p126 - 128) + (p123 - 128 + 128 * p121)
        return 41, p124, p127, p119, p122 + 3, p120, v100
    v101 = p124[4]
    v102 = p124[2]
    v103 = p124[1]
    v104 = v101 + v102
    v105 = v102 <= 0
    v106 = v103 <= v104
    v107 = v104 <= v103
    if not v105 or not v106:
        v106 = (not v105) and v107
    p124[4] = v104
    if v106:
        return 36, p124, p127, p119, p122, v104, p126
    return 2, p124, p127, p119, p122, p120, p126


def st_tP(vm, p247, p248, p249, p250, p251, p252):
    if not (p251 <= 5):
        return 32, 1 + p248, p250
    v392 = vm.op_103(p249, p248 + 3)
    v393 = (p250 - 128) * 2097152
    v394 = p252 - 128
    v395 = 16384 * (p247 - 128)
    v396 = v392 % 128 * 128
    v397 = 2097152 * (v392 - v392 % 128) + v395 + v396 + (v393 + v394)
    return 41, 4 + p248, v397


def st_rP(vm, p29, p30, p31, p32, p33, p34):
    if p30 <= 7:
        v25 = (p29 + p31 * p34) % 256
        v26 = (p31 * v25 + p29) % 256
        v27 = (p29 + p31 * v26) % 256
        v28 = (p29 + v27 * p31) % 256
        v = vm.v
        v29 = 256 * v26
        v30 = v27 * 65536
        v31 = 16777216 * v28
        v[p34] = v30 + v25 + (v29 + v31)
        vm.eP[p34] = v28
        return 25, p31, p33
    if p30 <= 8:
        v32 = p32[3]
        v33 = p32[5]
        v34 = p32[1]
        v35 = v32 + v33
        v36 = v33 <= 0
        v37 = v34 <= v35
        v38 = v35 <= v34
        if not v36 or not v37:
            v37 = (not v36) and v38
        p32[3] = v35
        if v37:
            return 0, p31, v35
        return 35, p31, p33
    vm.s57 = p31
    return 38, vm.QP(p29, p34, 233), p33


def st_NP(vm, p429, p430, p431, p432, p433, p434, p435):
    if p431 <= 11:
        if p431 <= 10:
            v631 = 128 * (p430 - 128) + p433
            return 12, p432, 2 + p429, p434, v631, p433
        v632 = vm.op_103(p432, 2 + p429)
        return (3 if v632 < 128 else 5), p432, p429, p434, p430, v632
    if p431 <= 12:
        p435[p434] = p430
        return 8, p432, p429, p434, p430, p433
    if p431 <= 13:
        v633 = (p434 - 128) * 128 + p430
        return 41, p432, 2 + p429, v633, p430, p433
    vm.op_105(p429, p432, p435)
    return 4, p432 + 4, p429, p434, p430, p433


def st_OP(vm, p129, p130, p131, p132, p133, p134):
    if p133 <= 15:
        return 9, p129, 1 + p130, p134, p131, p132
    if p133 <= 16:
        v108 = vm.op_103(p130, p131 + 1)
        return (11 if v108 >= 128 else 13), p129, p130, p134, p131, v108
    v109 = p129[2]
    v110 = vm.op_122(vm.op_45(vm.FP, 5), vm.AP, vm.VP)
    v111 = vm.op_85(v110)
    desc = {1: len(v110) - 1 + 0, 2: 5, 3: v109, 4: -5, 5: None}
    return 4, desc, 0, {}, v111, p132


def st_YP(vm, p575, p576, p577, p578, p579, p580, p581, p582, p583, p584, p585):
    if p579 <= 18:
        v742 = 52200625 * (p578 - p580)
        v743 = 85 * (p576 - 37)
        v744 = (p577 - 37) * 7225 + (p584 - 37) * 614125 + (v742 + p582 + v743)
        p585[p575] = v744
        return 14, p583, v744, p584, p575
    if p579 <= 19:
        v745 = vm.op_103(p583, p581 + 2)
        if v745 < 128:
            return 37, v745, p578, p584, p575
        return 27, p583, p578, p584, v745
    v746 = vm.op_103(p583, p581 + 1)
    return (34 if v746 >= 128 else 29), p583, p578, v746, p575


def st_zP(vm, p207, p208, p209, p210, p211):
    if p210 <= 21:
        return 12, p209, p211, p207, 1 + p208
    return 25, {None: None, 2: p209, 3: -1, 4: 255, 5: 1}, 241, 167, p208


def st_HP(vm, p296, p297, p298, p299, p300, p301, p302, p303):
    if p302 <= 23:
        v467 = vm.op_103(p303, p298 + 2)
        return (42 if v467 >= 128 else 33), p298, p296, v467
    if p302 <= 24:
        v468 = vm.op_103(p303, 3 + p298)
        v469 = (p296 - 128) * 2097152
        v470 = p300 - 128
        v471 = (p301 - 128) * 16384
        v472 = v468 % 128 * 128
        v473 = v469 + (v470 + ((v468 - v468 % 128) * 2097152 + v471)) + v472
        return 32, p298 + 4, v473, p299
    v474 = p297[3]
    v475 = p297[5]
    v476 = p297[4]
    v477 = v474 + v475
    v478 = v475 <= 0
    v479 = v476 <= v477
    v480 = v477 <= v476
    if not v478 or not v479:
        v479 = (not v478) and v480
    p297[3] = v477
    if v479:
        return 7, v477, p296, p299
    return 17, p298, p296, p299


def st_WP(vm, p510, p511, p512, p513, p514, p515, p516):
    if p514 <= 26:
        v672 = vm.op_103(p511, p515 + 1)
        if v672 >= 128:
            return 19, p511, p515, v672, p510
        return 1, v672, p515, p516, p510
    if p514 <= 27:
        v673 = vm.op_103(p511, p515 + 3)
        v674 = 2097152 * (p513 - 128)
        v675 = p516 - 128
        v676 = (p512 - 128) * 16384
        v677 = 128 * (v673 % 128)
        v678 = 2097152 * (v673 - v673 % 128)
        v679 = v676 + (v675 + v677 + v674 + v678)
        return 9, p515 + 4, v679, p516, p510
    v680 = vm.op_103(p511, 1 + p515)
    return (23 if v680 >= 128 else 10), p511, p515, p516, v680


def st_XP(vm, p630, p631, p632, p633, p634, p635, p636, p637, p638):
    if p636 <= 29:
        v785 = p638 + (p631 - 128) * 128
        return 32, 2 + p634, v785, p638, p630, p632, p637, p635
    if p636 <= 30:
        v786 = p631 % 256
        v787 = (p631 - v786) / 256
        v788 = v787 % 256
        v789 = (v787 - v788) / 256
        v790 = v789 % 256
        return 18, p634, v788, p638, v790, (v789 - v790) / 256, (v786 - 37) * 1, 37
    v791 = vm.op_103(p633, p634)
    return (39 if v791 < 128 else 16), p634, 7, v791, p630, p632, p637, p635


def st_yP(vm, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45):
    if p40 <= 33:
        if p40 <= 32:
            v39 = p45 - 96084
            v40 = vm.op_86(v39)
            p43[4] = v40
            return 8, {1: v39 + 0, 2: p37, 3: 0, 4: None, 5: 1}, p42, v40, p38, p39
        v41 = (p39 - 128) * 16384
        v42 = p36 - 128
        v43 = 128 * p44 + v42 + v41
        return 12, p37, 3 + p42, p45, p38, v43
    if p40 <= 34:
        v44 = vm.op_103(p41, p42 + 2)
        return (24 if v44 >= 128 else 40), p37, p42, p45, p38, v44
    if p40 <= 35:
        return 31, p37[2], p42, p45, p38, p39
    v45 = vm.op_92(p42, p45)
    v46 = vm.op_103(p42, p45 + 4)
    v47 = 4294967296 * v46 + v45
    v48 = p43.get(v47)
    if v48 is not None and v48:
        return 14, p37, p42, v48, p38, p39
    return 30, p37, p42, v45, v46, v47


def st_lP(vm, p548, p549, p550, p551, p552):
    if p550 <= 37:
        v729 = 16384 * (p552 - 128)
        v730 = p551 - 128
        v731 = p548 * 128 + (v729 + v730)
        return 1, 9, 3 + p549, v731
    if p550 <= 38:
        return 2
    return 1, 41, p548, 1 + p549


def st_GP(vm, p650, p651, p652, p653, p654, p655, p656, p657, p658):
    if p658 <= 40:
        v799 = 16384 * (p651 - 128)
        v800 = p652 - 128
        v801 = 128 * p655 + v799 + v800
        return 32, p654, p657 + 3, v801, p655
    if p658 <= 41:
        v802 = vm.op_69(p652)
        vm.op_107(v802, 0, p654, p657, p652)
        v803 = p657 + p652
        p650[p651] = v802
        v804 = vm.op_103(p654, v803)
        if v804 >= 128:
            return 26, p654, v803, v804, p655
        return 15, v803, v804, p651, p655
    v805 = vm.op_103(p654, 3 + p657)
    v806 = (p655 - 128) * 2097152
    v807 = p656 - 128
    v808 = (p653 - 128) * 16384
    v809 = 128 * (v805 % 128)
    v810 = 2097152 * (v805 - v805 % 128)
    v811 = v806 + (v808 + v809 + v810 + v807)
    return 12, p654, 4 + p657, p651, v811


def pad(vals, n):
    vals = list(vals) + [None] * n
    return vals[:n]


def run():
    vm = VM()
    vm.QP = None

    # driver registers, named exactly as in the prettified source
    alive = True
    S = 22          # v690 state
    A = B = C = D = E = F = G = H = I = J = K = None   # v691..v701
    steps = 0
    while alive:
        steps += 1
        if steps > 8_000_000:
            print('STEP LIMIT', steps, 'state', S)
            break
        # temporaries v702..v713
        t2 = t3 = t4 = t5 = t6 = t7 = t8 = t9 = t10 = t11 = t12 = t13 = None
        if S <= 20:
            t13 = K
            t4 = D
            t6 = A
            t7 = C
            t8 = E
            t9 = F
            t10 = H
            if S <= 9:
                t5 = G
                if S <= 4:
                    if S <= 1:
                        t2, t3, t4, t5 = pad(st_DP(vm, B, E, S, D, G), 4)
                    else:
                        t2, t6, t3, t7, t4, t8, t9 = pad(st_dP(vm, C, E, H, D, G, A, S, F, B), 7)
                elif S <= 6:
                    t3 = B
                    t2, t4, t9 = pad(st_tP(vm, H, D, B, F, S, G), 3)
                else:
                    t2, t3, t9 = pad(st_rP(vm, C, S, B, A, F, D), 3)
            elif S <= 14:
                t2, t3, t4, t9, t5, t10 = pad(st_NP(vm, D, G, S, B, H, F, E), 6)
            elif S <= 17:
                t2, t6, t3, t7, t4, t5 = pad(st_OP(vm, A, B, D, G, S, C), 6)
            else:
                t2, t3, t8, t9, t5 = pad(st_YP(vm, G, H, I, E, S, K, D, J, B, F, C), 5)
            t11 = I
            t12 = J
        elif S <= 31:
            t5 = G
            t3 = B
            t6 = A
            t7 = C
            t8 = E
            t11 = I
            t12 = J
            t13 = K
            if S <= 25:
                if S <= 22:
                    t2, t6, t3, t7, t4 = pad(st_zP(vm, C, D, A, S, B), 5)
                else:
                    t2, t4, t8, t11 = pad(st_HP(vm, E, A, D, I, F, G, S, B), 4)
                t9 = F
                t10 = H
            elif S <= 28:
                t2, t3, t4, t9, t10 = pad(st_WP(vm, H, B, G, E, S, D, F), 5)
            else:
                t2, t4, t8, t9, t10, t11, t12, t13 = pad(st_XP(vm, H, E, I, B, D, K, S, J, F), 8)
        elif S <= 36:
            t13 = K
            t2, t6, t4, t8, t9, t5 = pad(st_yP(vm, H, A, F, G, S, B, D, C, I, E), 6)
            t3 = B
            t7 = C
            t10 = H
            t11 = I
            t12 = J
        elif S <= 39:
            r = st_lP(vm, B, D, S, F, E)
            v714 = r[0]
            if v714 == 1:
                t13 = K
                t2 = r[1]
                t6 = A
                t3 = r[2]
                t7 = C
                t4 = r[3]
                t8 = E
                t9 = F
                t5 = G
                t10 = H
                t11 = I
                t12 = J
            elif v714 == 2:
                break
            else:
                t13 = K
                t2 = S
                t6 = A
                t3 = B
                t7 = C
                t4 = D
                t8 = E
                t9 = F
                t5 = G
                t10 = H
                t11 = I
                t12 = J
        else:
            t13 = K
            t2, t3, t4, t8, t5 = pad(st_GP(vm, C, E, F, I, B, G, H, D, S), 5)
            t6 = A
            t7 = C
            t9 = F
            t10 = H
            t11 = I
            t12 = J
        # register update
        S = t2
        A = t6
        B = t3
        C = t7
        D = t4
        E = t8
        F = t9
        G = t5
        H = t10
        I = t11
        J = t12
        K = t13
        if S is None:
            alive = False

    print('machine ended after %d steps; state=%r' % (steps, S))
    print('vm.v size:', len(vm.v), 'vm.eP size:', len(vm.eP))
    print('vm.E:', type(vm.E).__name__, (len(vm.E) if hasattr(vm.E, '__len__') else vm.E))
    print('vm.e:', type(vm.e).__name__, (len(vm.e) if hasattr(vm.e, '__len__') else vm.e))
    print('vm.s57:', vm.s57)
    return vm, (S, A, B, C, D, E, F, G, H, I, J, K)


if __name__ == '__main__':
    run()
