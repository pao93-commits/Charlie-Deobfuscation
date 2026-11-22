#!/usr/bin/env python3
"""static_decode_v152_1.py -- offline stage-1 decoder for samples/v15_2/sample_v152_1.lua.

Implements the Ms outer loop machine (field 16) with handlers dispatched by name
(ts/hs/ks/Qs/Os/xs/zs/bs/ms/Ls/qs/Ps), transcribed 1:1 from the extracted state
sources in results/states_v152_1/ (session 12). Decode inputs: field 70 `rs`
carrier, field 169 `vs` pattern, field 215 `ns` replacement table (all located
session 13). Validation target: results/dump_v152_1/decoded_w32.bin.

Run: python3 scripts/static_decode_v152_1.py
"""
import json, math, os, struct, sys

REPO = '/home/z/my-project/luraph-deob'
STATES = os.path.join(REPO, 'Charlie-Deobfuscation/results/states_v152_1')
DUMP = os.path.join(REPO, 'Charlie-Deobfuscation/results/dump_v152_1/decoded_w32.bin')


def load_field(fname):
    with open(os.path.join(STATES, fname), encoding='latin1') as f:
        return f.read()


# ---- decode inputs -------------------------------------------------------
rs_raw = load_field('070_rs.lua')            # [==[...]==]
assert rs_raw.startswith('[==[') and rs_raw.endswith(']==]')
rs = rs_raw[4:-4]
vs = json.loads(load_field('169_vs.lua'))     # "[ -$z-~]"
import re as _re
ns_raw = load_field('215_ns.lua')             # {["~"]="b0)[T", ...}
ns = {}
_entry = _re.compile(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*"((?:[^"\\]|\\.)*)"|([A-Za-z_][A-Za-z0-9_]*)\s*=\s*"((?:[^"\\]|\\.)*)"')
for m in _entry.finditer(ns_raw):
    k_esc, v_esc, k_bare, v_bare = m.group(1), m.group(2), m.group(3), m.group(4)
    unesc = lambda s: s.replace('\\"', '"').replace('\\\\', '\\')
    if k_esc is not None:
        ns[unesc(k_esc)] = unesc(v_esc)
    else:
        ns[k_bare] = unesc(v_bare)
assert len(ns) == 10, ns

# string.sub(rs, 5): 1-based, drop first 4 chars
s5 = rs[4:]

# gsub emulation: pattern "[ -$z-~]" -> ranges 0x20..0x2D, 0x7A..0x7E
def in_class(c):
    return ('\x20' <= c <= '-') or ('z' <= c <= '~')

out = []
repl_count = 0
for c in s5:
    if in_class(c) and c in ns:
        out.append(ns[c])
        repl_count += 1
    else:
        out.append(c)
U = ''.join(out)
sys.stderr.write(f'rs len={len(rs)} sub5 len={len(s5)} gsub repls={repl_count} U len={len(U)}\n')

# ---- Lua buffer emulation (little-endian) --------------------------------
class Buf:
    __slots__ = ('b',)
    def __init__(self, n=0):
        self.b = bytearray(n)
    @staticmethod
    def fromstring(s):
        bf = Buf()
        bf.b = bytearray(s.encode('latin1'))
        return bf
    def readu8(self, off):
        if off >= len(self.b):
            raise IndexError(f'readu8 oob {off}/{len(self.b)}')
        return self.b[off]
    def readu16(self, off):
        return struct.unpack_from('<H', self.b, off)[0]
    def readu32(self, off):
        return struct.unpack_from('<I', self.b, off)[0]
    def readi32(self, off):
        return struct.unpack_from('<i', self.b, off)[0]
    def readf32(self, off):
        return struct.unpack_from('<f', self.b, off)[0]
    def writeu32(self, off, v):
        if off + 4 > len(self.b):
            self.b.extend(bytes(off + 4 - len(self.b)))
        struct.pack_into('<I', self.b, off, int(v) & 0xFFFFFFFF)
    def writei32(self, off, v):
        if off + 4 > len(self.b):
            self.b.extend(bytes(off + 4 - len(self.b)))
        struct.pack_into('<i', self.b, off, int(v) & 0xFFFFFFFF)
    def writef32(self, off, v):
        if off + 4 > len(self.b):
            self.b.extend(bytes(off + 4 - len(self.b)))
        struct.pack_into('<f', self.b, off, v)
    def writef64(self, off, v):
        if off + 8 > len(self.b):
            self.b.extend(bytes(off + 8 - len(self.b)))
        struct.pack_into('<d', self.b, off, v)
    def copy(self, doff, src, soff, count):
        need = doff + count
        if need > len(self.b):
            self.b.extend(bytes(need - len(self.b)))
        self.b[doff:doff + count] = src.b[soff:soff + count]
    def tostring(self):
        return bytes(self.b)


# ---- Lua semantics helpers -----------------------------------------------
def lmod(a, b):
    # Lua % : floored; for ints Python % matches, for floats use formula
    if isinstance(a, int) and isinstance(b, int):
        return a % b
    return a - math.floor(a / b) * b


def idx(t, i):   # Lua 1-based dict-backed table
    return t.get(i)


def seti(t, i, v):
    t[i] = v


def bxor(a, b):
    return (int(a) ^ int(b)) & 0xFFFFFFFF


def table_create(n):
    return {}


def lua_sub(s, i, j=None):
    n = len(s)
    if i < 0:
        i = max(n + i + 1, 1)
    elif i == 0:
        i = 1
    if j is None:
        j = n
    elif j < 0:
        j = n + j + 1
    if i > j:
        return ''
    return s[i - 1:j]


def lua_gsub(s, pat, repl):
    # supports the bracketed char-class pattern used by this sample:
    # items: ranges a-b, single chars
    assert pat[0] == '[' and pat[-1] == ']', pat
    items = pat[1:-1]
    ranges = []
    k = 0
    while k < len(items):
        if k + 2 < len(items) and items[k + 1] == '-':
            ranges.append((items[k], items[k + 2]))
            k += 3
        else:
            ranges.append((items[k], items[k]))
            k += 1

    def hit(c):
        return any(a <= c <= b for a, b in ranges)

    out2 = []
    cnt = 0
    for c in s:
        if hit(c):
            r = repl.get(c)
            if r is None or r is False:
                out2.append(c)
            else:
                out2.append(r)
                cnt += 1
        else:
            out2.append(c)
    return ''.join(out2), cnt


SLOTS = {
    0: lambda b, o: b.readf32(o),
    2: lambda b, o, v: b.writei32(o, v),
    4: lambda b, o, v: b.writef32(o, v),
    6: lambda t2: t2.clear(),
    12: lambda d2, do, s2, so, c: d2.copy(do, s2, so, c),
    13: lambda b, o: b.readu16(o),
    19: lambda b, o, v: b.writef64(o, v),
    22: Buf.fromstring,
    28: table_create,
    46: lambda a, b: (int(a) | int(b)) & 0xFFFFFFFF,
    54: lua_sub,
    72: lambda x, y: (x, y),   # Vector2.new (packs pair; stage-2 use)
    78: lambda b, o: b.readi32(o),
    99: lambda b, o: b.readu8(o),
    101: lambda b, o: b.readu32(o),
    105: lambda t2, sep: sep.join(str(x) for x in t2),
    108: lambda n: Buf(int(n)),
    115: lua_gsub,
    121: lambda b, o, v: b.writeu32(o, v),
    123: bxor,
}
# ---- T table -------------------------------------------------------------
Is = {}      # field 52 Is (empty literal, LCG-filled)
ps = {}      # field 13 ps
B = {}       # field 153 B
T = {
    'Is': Is, 'ps': ps, 'B': B, 'rs': rs, 'vs': vs, 'ns': ns,
    'S': None, 107: 0,
}
T.update(SLOTS)


# ---- handlers (transcribed 1:1) ------------------------------------------
def h_ts(T, I, U, l, z, w, _p, h, j):
    if _p <= 1:
        if _p <= 0:
            h[U] = I
            return (24, j, l, w, I)
        else:
            U2 = 1 + 0
            return (15, {1: None, 2: 0 - U2, 3: j, 4: 255 + 0, 5: U2}, 209, 241, I)
    elif _p <= 2:
        U2 = z + (I - 128) * 128
        return (0, j, l, w + 2, U2)
    elif _p <= 3:
        U2 = T[99](l, 1 + w)
        return ((23 if U2 >= 128 else 42), j, l, w, U2)
    else:
        return (6, j, l, w + 1, I)


def h_hs(T, I, U, l, z, w, _p, h, j, p):
    if _p <= 6:
        if _p <= 5:
            E = T[99](I, j + 2)
            return ((22 if 128 <= E else 20), j, w, U, p, l, E)
        else:
            E, W = T[99](I, j), 1 + j
            seti(z, 5, (0 != E))
            E = T[99](I, W)
            return ((21 if E >= 128 else 35), W, w, E, p, l, h)
    elif _p <= 7:
        E = T[99](I, 2 + j)
        return ((12 if 128 <= E else 17), j, w, U, p, E, h)
    elif _p <= 8:
        _u, E = T[101](z, w), T[99](z, w + 4)
        z64 = E * 4294967296 + _u
        W = j.get(z64)
        if W is not None:
            return (36, j, W, U, p, l, h)
        else:
            return (29, j, _u, E, z64, l, h)
    else:
        U2 = T[99](I, j)
        return ((27 if U2 < 128 else 3), j, w, 6, U2, l, h)


def h_ks(T, I, U, l, z, w):
    if l <= 10:
        l2 = lmod(w + z * U, 256)
        _u = lmod(w + l2 * z, 256)
        h = lmod(_u * z + w, 256)
        j = lmod(w + z * h, 256)
        p_, E_, W_ = T['Is'], _u * 256, h * 65536
        p_[U] = 16777216 * j + l2 + E_ + W_
        T['ps'][U] = j
        return (15, I)
    else:
        I2 = T[99](z, w + 2)
        return ((34 if I2 >= 128 else 31), I2)


def h_Qs(T, I, U, l, z, w, _p, h, j, p):
    if U <= 12:
        E = T[99](w, 3 + I)
        W, Y, q, L_, x = 128 * (_p - 128), 2097152 * (z - 128), l - 128, E % 128 * 16384, E % 128
        t = 2097152 * (E - x)
        x = q + L_ + (t + (Y + W))
        return (41, p, w, I + 4, j, x, z)
    elif U <= 13:
        U2 = (z - 128) * 128 + (16384 * (l - 128) + h)
        return (33, p, w, I + 3, j, _p, U2)
    else:
        I2, U3 = idx(p, 3), lua_gsub(lua_sub(T['rs'], 5), T['vs'], T['ns'])[0]
        l3, w3, h3 = T[22](U3), len(U3) - 1, 5 + 0
        U4 = 0 - h3
        return (39, {1: w3 + 0, 2: None, 3: h3, 4: U4, 5: I2}, 0, {}, l3, _p, z)


def h_Os(T, I, U, l, z, w, _p, h, j, p):
    if l <= 15:
        E, W, Y = idx(_p, 2), idx(_p, 5), idx(_p, 4)
        q, L_ = E + W, W <= 0
        E2, W2 = q >= Y, q <= Y
        Y2 = (E2 if L_ else (W2 if not L_ else False))
        if L_:
            Y2 = E2
        else:
            Y2 = W2
        seti(_p, 2, q)
        if Y2:
            return (10, _p, U, w, q, h, I)
        else:
            return (14, _p, U, w, z, h, I)
    elif l <= 16:
        l2 = idx(_p, 5)
        T['S'] = z
        E, W = T['S'], T[107]
        Y = T[99](E, W)
        main.os16_seen = True
        return ((4 if Y < 128 else 32), l2, E, W, {}, Y, I)
    else:
        T2 = 128 * (I - 128)
        I2 = (p - 128) * 16384 + (T2 + j)
        return (41, _p, U, w + 3, z, h, I2)


def h_xs(T, I, U, l, z, w, _p, h, j, p, E):
    if h <= 18:
        W = T[99](w, 3 + E)
        T2, w2, Y, q, L_ = (I - 128) * 128, 2097152 * (j - 128), p - 128, 16384 * (W % 128), W % 128
        x = (W - L_) * 2097152
        W2 = T2 + (Y + q + x) + w2
        return (33, 4 + E, z, W2, j)
    elif h <= 19:
        T2, w2, h2, W2 = 7225 * (z - _p), 614125 * (j - 37), (p - 37) * 85, 52200625 * (U - 37)
        U2 = l + (T2 + h2) + (w2 + W2)
        E[I] = U2
        return (36, E, U2, I, j)
    else:
        T2 = 128 * (j - 128)
        U2 = 16384 * (p - 128) + (T2 + l)
        return (0, E + 3, z, I, U2)


def h_zs(T, I, U, l, z, w, _p, h):
    if l <= 21:
        l2 = T[99](_p, h + 1)
        return ((7 if l2 >= 128 else 40), h, l2, I)
    else:
        l2 = T[99](_p, h + 3)
        T2, _u, j, p_ = (I - 128) * 128, 2097152 * (z - 128), U - 128, l2 % 128 * 16384
        I2 = j + ((l2 - l2 % 128) * 2097152 + p_ + (_u + T2))
        return (0, h + 4, w, I2)


def h_bs(T, I, U, l, z, w, _p):
    if I <= 23:
        h = T[99](_p, 2 + U)
        return ((18 if 128 <= h else 13), z, w, h)
    elif I <= 24:
        T2, I2, U2 = idx(z, 2), idx(z, 5), idx(z, 4)
        _u, h = T2 + I2, I2 <= 0
        T3, I3 = _u >= U2, _u <= U2
        U3 = (T3 if h else (I3 if not h else False))
        seti(z, 2, _u)
        if U3:
            return (26, z, _u, l)
        else:
            return (25, z, w, l)
    else:
        return (9, idx(z, 1), w, l)


def h_ms(T, I, U, l, z, w, _p, h, j, p, E):
    if h <= 28:
        if h <= 26:
            W = T[99](_p, I)
            return ((38 if 128 <= W else 30), I, l, W, z, U, p)
        elif h <= 27:
            return (33, I + 1, l, w, z, U, p)
        else:
            T2 = (l - 128) * 128 + j
            return (6, I + 2, T2, w, z, U, p)
    elif h <= 29:
        T2 = l % 256
        _u = (l - T2) / 256
        W = lmod(_u, 256)
        _u = (_u - W) / 256
        Y = lmod(_u, 256)
        return (19, I, W, Y, (_u - Y) / 256, (T2 - 37) * 1, 37)
    elif h <= 30:
        return (0, I + 1, l, w, z, U, p)
    else:
        T2 = (l - 128) * 128
        l2 = (j - 128) * 16384 + (T2 + E)
        return (6, 3 + I, l2, w, z, U, p)


def h_Ls(T, I, U, l, z, w, _p, h):
    if z <= 33:
        if z <= 32:
            j = T[99](_p, w + 1)
            return ((28 if j < 128 else 11), _p, w, I, j)
        else:
            j = T[108](U)
            T[12](j, 0, _p, w, U)
            p_ = U + w
            h[l] = j
            T[107] = p_
            raise Stage1Done('stage1 complete: Us handoff', buf=_p, Vtable=h,
                             I=I, U=U, l=l, w=w, p_=p_)
    elif z <= 34:
        j = T[99](_p, w + 3)
        p_, E_, W_, Y_ = (I - 128) * 128, (l - 128) * 2097152, U - 128, 16384 * (j % 128)
        U2 = 2097152 * (j - j % 128) + (E_ + p_) + (W_ + Y_)
        return (6, _p, 4 + w, U2, l)
    elif z <= 35:
        return (41, _p, 1 + w, I, l)
    else:
        T[121](h, _p, I)
        return (39, 4 + _p, w, I, l)


def h_qs(T, I, U, l, z, w, _p):
    if I <= 37:
        return (2,)
    elif I <= 38:
        I2 = T[99](z, U + 1)
        return (1, (2 if 128 > I2 else 5), l, I2)
    else:
        T2, I2, U2 = idx(w, 4), idx(w, 3), idx(w, 1)
        z2, h = T2 + I2, I2 <= 0
        T3, I3 = z2 >= U2, z2 <= U2
        U3 = (T3 if h else (I3 if not h else False))
        seti(w, 4, z2)
        if U3:
            return (1, 8, z2, _p)
        else:
            return (1, 16, l, _p)


def h_Ps(T, I, U, l, z, w, _p, h):
    if z <= 40:
        j = (w - 128) * 128 + U
        return (41, l, 2 + I, j, U)
    elif z <= 41:
        z2 = w - 35492
        j = table_create(z2)
        seti(h, 7, j)
        T2 = 1 + 0
        return (24, {1: l, 2: 1 - T2, 3: None, 4: z2 + 0, 5: T2}, I, j, U)
    else:
        T2 = (U - 128) * 128 + _p
        return (33, l, I + 2, w, T2)


HANDLERS = {
    'ts': h_ts, 'hs': h_hs, 'ks': h_ks, 'Qs': h_Qs, 'Os': h_Os, 'xs': h_xs,
    'zs': h_zs, 'bs': h_bs, 'ms': h_ms, 'Ls': h_Ls, 'qs': h_qs, 'Ps': h_Ps,
}


class Stage1Done(Exception):
    def __init__(self, msg, buf=None, Vtable=None, I=None, U=None, l=None, w=None, p_=None):
        super().__init__(msg)
        self.buf = buf
        self.Vtable = Vtable
        self.entry = (I, U, l, w, p_)


# ---- main loop (Ms, field 16) --------------------------------------------
def main():
    # As(): I=true, then 12 nils; second bank from first bank
    I = True
    L, x, t, Q, V, k, v, G, d, J, f, C = 1, None, None, None, None, None, None, None, None, None, None, None
    steps = 0
    written = []
    trace = []
    while I:
        steps += 1
        if steps > 50_000_000:
            raise RuntimeError('loop budget exceeded')
        if getattr(main, 'os16_seen', False) and len(trace) < 80:
            trace.append((steps, L, repr(x)[:60], repr(t)[:40], repr(Q)[:30], repr(V)[:30], repr(k)[:24], repr(v)[:24], repr(G)[:24], repr(d)[:24]))
        if L <= 20:
            if L <= 9:
                if L <= 4:
                    L, x, t, Q, d = HANDLERS['ts'](T, d, G, t, J, Q, L, v, x)
                else:
                    L, Q, k, v, G, d, f = HANDLERS['hs'](T, t, v, d, V, k, L, f, Q, G)
            elif L <= 14:
                if L <= 11:
                    L, G = HANDLERS['ks'](T, G, V, L, t, Q)
                else:
                    L, x, t, Q, V, v, G = HANDLERS['Qs'](T, Q, L, d, G, t, v, J, V, x)
            elif L <= 17:
                L, x, t, Q, V, k, v = HANDLERS['Os'](T, v, t, L, V, Q, x, k, d, G)
            else:
                L, Q, k, G, d = HANDLERS['xs'](T, G, v, f, k, t, C, L, d, J, Q)
        elif L <= 22:
            L, Q, G, d = HANDLERS['zs'](T, d, f, L, J, G, t, Q)
        elif L <= 25:
            L, x, G, J = HANDLERS['bs'](T, L, Q, J, x, G, t)
        elif L <= 31:
            L, Q, k, d, J, f, C = HANDLERS['ms'](T, Q, f, k, J, d, t, L, v, C, G)
        elif L <= 36:
            L, t, Q, k, v = HANDLERS['Ls'](T, k, G, v, L, Q, t, V)
        elif L <= 39:
            p_, U2, W2, z2 = HANDLERS['qs'](T, L, Q, k, t, x, J)
            if p_ == 2:
                sys.stderr.write(f'terminated at step {steps}, L={L}\n')
                return t
            elif p_ == 1:
                L, k, J = U2, W2, z2
        else:
            L, x, Q, v, G = HANDLERS['Ps'](T, Q, G, x, L, v, d, V)
    return None


if __name__ == '__main__':
    try:
        res = main()
        print('result type:', type(res))
    except Stage1Done as e:
        buf = e.buf
        data = bytes(buf.b)
        out = os.path.join(REPO, 'Charlie-Deobfuscation/results/static_v152_1/stage1_inplace.bin')
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with open(out, 'wb') as fh:
            fh.write(data)
        print('stage1 complete at Us handoff')
        print('  Vtable:', e.Vtable)
        print('  entry(I,U,l,w,p):', e.entry)
        print('  inplace buffer len:', len(data), '-> ', out)
        # word region: writes went to 0,4,8,...; report where raw tail starts
        wmax = 0
        # heuristics: last written offset = last t before handoff; scan decoded word count
        print('  first 16 bytes:', data[:16].hex())
        raise SystemExit(0)
    for row in trace:
        print('|'.join(str(c) for c in row))
    if isinstance(res, Buf):
        data = res.tostring()
        out = '/home/z/my-project/luraph-deob/Charlie-Deobfuscation/results/static_v152_1/decoded_static.bin'
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with open(out, 'wb') as fh:
            fh.write(data)
        print('static len:', len(data), '-> ', out)
        if os.path.exists(DUMP):
            ref = open(DUMP, 'rb').read()
            n = min(len(ref), len(data))
            diff = next((i for i in range(n) if ref[i] != data[i]), None)
            print('runtime len:', len(ref), 'common:', n, 'first diff:', diff,
                  'byte-exact:', len(ref) == len(data) and diff is None)
