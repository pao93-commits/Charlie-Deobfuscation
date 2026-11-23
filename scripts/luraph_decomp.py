#!/usr/bin/env python3
"""luraph_decomp.py -- static transcription of the Luraph v15.1 compressed
loader family (6a35e9/99ba87/2153b/cf96/e20f/390ea style).

Part 1: the decompressor (machine method A) -- arithmetic/range coder +
LZ77-style match loop, transcribed 1:1 from f_A.lua with exact Lua double
semantics (Python floats are IEEE-754 doubles; % is floored like Lua).

Part 2: the loader state machine (entry method v) -- gsub reconstruction of
two carriers, base-85 record decoding, dedup table, decompress + hand back
the decompressed chunk texts.

Usage:
  from scripts.luraph_decomp import run_loader
  texts = run_loader(sample_path)   # -> list of decompressed chunk texts
"""
import math, re, sys, os

M32 = 0xFFFFFFFF


def u32(x):
    return int(x) & M32


def lnum(x):
    """Lua number to integer the way V does: D-D%1 with NaN->0."""
    if x != x:
        return 0
    return x - x % 1


def lua_band(a, b):
    return u32(int(a) & int(b))


def lua_bnot(a):
    return u32(~int(a))


def lua_lshift(a, b):
    b = int(b) & 31
    return u32(int(a) << b)


def lua_rshift(a, b):
    b = int(b) & 31
    return u32(int(a) >> b)


def lua_bxor(a, b):
    return u32(int(a) ^ int(b))


def lua_mul32(a, b):
    return u32(int(a) * int(b))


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
    assert pat[0] == '[' and pat[-1] == ']', pat
    items = pat[1:-1]
    ranges, k = [], 0
    while k < len(items):
        if k + 2 < len(items) and items[k + 1] == '-':
            ranges.append((ord(items[k]), ord(items[k + 2])))
            k += 3
        else:
            ranges.append((ord(items[k]), ord(items[k])))
            k += 1

    def hit(c):
        return any(a <= ord(c) <= b for a, b in ranges)

    out, cnt = [], 0
    for c in s:
        if hit(c):
            r = repl.get(c)
            if r is None:
                out.append(c)
            else:
                out.append(r)
                cnt += 1
        else:
            out.append(c)
    return ''.join(out), cnt


class Buf:
    """Lua buffer emulation (little-endian), byte-granular reads/writes."""

    def __init__(self, data=b''):
        self.b = bytearray(data)

    def __len__(self):
        return len(self.b)

    def readu8(self, off):
        return self.b[off]

    def writeu8(self, off, v):
        need = off + 1
        if need > len(self.b):
            self.b.extend(bytes(need - len(self.b)))
        self.b[off] = int(v) & 0xFF

    def readu32(self, off):
        return int.from_bytes(self.b[off:off + 4], 'little')

    def writeu32(self, off, v):
        need = off + 4
        if need > len(self.b):
            self.b.extend(bytes(need - len(self.b)))
        self.b[off:off + 4] = (int(v) & M32).to_bytes(4, 'little')

    def tostring(self):
        return bytes(self.b)


class Machine:
    """The D table: slots + values + methods for one loader build."""

    def __init__(self, slots, values):
        self.slots = slots          # int -> callable
        self.values = values        # name -> python value
        self.C = values.get('C')    # powers table (list index 0..)

    # slot helpers used by the transcription
    def s(self, k):
        return self.slots[k]

    # method e: 32-bit multiply (f_e.lua)
    def e(self, i, m):
        i, m = lua_band(i, M32), lua_band(m, M32)
        Z = lua_band(i, 65535)
        K = lua_rshift(i, 16)
        a = lua_band(m, 65535)
        g = lua_rshift(m, 16)
        ev = u32(Z * a + lua_lshift(u32(Z * g + K * a), 16))
        # repeat a=e%4294967296; if a~=a then N=0 break end; N=a-a%1 until true
        if ev != ev:
            return 0
        return ev - ev % 1

    # method V: float->int
    def V(self, D):
        D %= 4294967296
        if D != D:
            return 0
        return D - D % 1

    # method m: table.move(N,1,N.n,m+1,i) equivalent
    def movem(self, N, dest_off, src_start):
        # N = table.pack(...) dict-like with n; move entries 1..n to
        # dest starting at m+1... simplified for the loader usage
        raise NotImplementedError

    # method A: THE DECOMPRESSOR (f_A.lua, 1:1)
    def A(self, i, m):
        # local N,Z,e,K,a,g,y,T,x,j,p,o,c,A,d,J,l=D[80](263776024,0),4,6,64,4,14,4,16,3,3,8,8,8,256,2,32,2048
        N = lua_bxor(263776024, 0)   # 263776024
        Z, e, K, a, g, y, T, x, j, p, o, c, A_, d, J_, l = 4, 6, 64, 4, 14, 4, 16, 3, 3, 8, 8, 8, 256, 2, 32, 2048
        O = l / 2                    # 1024.0
        s = 0
        v = 0
        h = v * 256
        s += 1                       # 1
        w = self.slots[111]          # readu8
        X = w(i, s - 1)              # byte 0
        v = h + X
        h = v * 256
        s += 1                       # 2
        v = h + w(i, s - 1)          # byte0*256+byte1
        h = self.V(X)
        N = self.V(self.e(1478377124, M32) + N + (self.e(2365509254, h) + self.e(2365509254, lua_bnot(h))))
        X = v * 256
        s += 1                       # 3
        v = X + w(i, s - 1)
        h = v * 256
        s += 1                       # 4
        I, C_ = i, s
        N = self.V(N - 50227887)
        v = h + w(I, C_ - 1)
        h = v * 256
        s += 1                       # 5
        v = h + w(i, s - 1)
        N = 4294967295               # range-coder bound (shadows N)

        # local function k(G) -- renormalize
        def k(G_):
            nonlocal N, v, s
            R = 0
            for r in range(G_, 0, -1):
                N /= 2
                r = N
                N = r - r % 1
                R *= 2
                r = not (v < N)
                if r:
                    v -= N
                    R += 1
                r = N <= 16777215
                if r:
                    N *= 256
                    G2 = v * 256
                    s += 1
                    v = G2 + w(i, s - 1)
            return R

        # local function G(R,r) -- decode one bit with adaptive prob R[r]
        def G(R, r):
            nonlocal N, v, s
            S = R[r]
            H = N / l
            t = (H - H % 1) * S
            H, F = v < t, None
            if H:
                N = t
                H = (l - S) / J_
                S = S + (H - H % 1)
                F = 0
            else:
                N -= t
                v -= t
                L2 = S / J_
                S = S - (L2 - L2 % 1)
                F = 1
            R[r] = S
            R2 = N <= 16777215
            if R2:
                N *= 256
                t = v * 256
                s += 1
                v = t + w(i, s - 1)
            return F

        # local function i(N,J,l) -- decode J bits via prob tree N, offset l
        # (parameter names shadow; body: s=1; for v=1,J: s=s*2+G(N,s); return s-l)
        def ibits(Nt, Jn, lv):
            sv = 1
            for vv in range(1, Jn + 1):
                sv = sv * 2 + G(Nt, sv)
            return sv - lv

        # local N=D.C -- powers table (shadows N)
        Np = self.C

        # local function J(l,s,v) -- bit-tree decode with weights Np
        def Jtree(lv, sv, vn):
            R, r = 1, 0
            for S in range(0, vn):
                vv = G(lv, sv + R)
                R = R * 2 + vv
                r = r + vv * Np[S]
            return r

        # local function l(s,v) -- adaptive byte decode (recursive tree)
        def lbyte(sv, vn):
            R = 1
            for r in range(7, -1, -1):
                S = vn / Np[r] % 2
                S -= S % 1
                r = G(sv, R + S * 256 + 256)
                vv = R * 2 + r
                if S != r:
                    R = vv
                    while R < 256:
                        R = R * 2 + G(sv, R)
                    break
                R = vv
            return R % 256

        h, C2, I2, X2 = Buf(bytearray(int(m))), {0: 0, 1: 0, 2: 0, 3: 0, 4: 1, 5: 2, 6: 3, 7: 4, 8: 5, 9: 6, 10: 4, 11: 5}, 7, None
        X2 = _tabcreate(I2)          # table.create(7)
        s2 = _tabcreate(767 * (I2 + 1))  # placeholder; built per loop below

        # the real allocation sequence:
        s3 = _tabcreate(I2)
        for vv in range(0, I2 + 1):
            R = _tabcreate(767)
            R[0] = O
            s3[vv] = R
        I3 = _tabcreate(11); I3[0] = O
        v3 = _tabcreate(11); v3[0] = O
        R3 = _tabcreate(11); R3[0] = O
        r3 = _tabcreate(11); r3[0] = O
        S3 = _tabcreate(11); S3[0] = O
        H3 = _tabcreate(11); H3[0] = O
        t3 = 3
        F3 = _tabcreate(t3)
        for U in range(0, t3 + 1):
            tt = _tabcreate(63)
            tt[0] = O
            F3[U] = tt
        t4 = _tabcreate(114); t4[0] = O
        U4 = _tabcreate(15); U4[0] = O
        u = {}
        Q = _tabcreate(7); Q[0] = O
        M = _tabcreate(7); M[0] = O
        P = _tabcreate(255); P[0] = O
        self.movem_loader(u, Q, M, P)
        Q2 = {}; M2 = _tabcreate(7); M2[0] = O
        P2 = _tabcreate(7); P2[0] = O
        _u2 = _tabcreate(255); _u2[0] = O
        self.movem_loader(Q2, M2, P2, _u2)
        M3, P3, _3, q, B, L, W, b, V2, f = self.slots[19], self.slots[86], 0, 0, 0, 0, 0, 0, 0, 0
        # M3=writeu8, P3=buffer.copy
        while b < m:
            if G(I3, V2) == 0:
                O2 = None
                if not W:
                    Xb = b - 0
                    O2 = 0 if Xb == 0 else w(h, Xb - 1)
                else:
                    O2 = W
                D2 = O2 / Np[5]
                O3, X3 = s3[int(D2 - D2 % 1)]
                if V2 < 7:
                    X3 = ibits(O3, 8, 256)
                else:
                    D3 = b - _
                    X3 = lbyte(O3, 0 if D3 == 0 else w(h, D3 - 1))
                M3(h, b, X3)
                W, b, V2 = X3, b + 1, C2[V2]
            else:
                D2 = None
                if G(v3, V2) != 0:
                    if G(R3, V2) == 0:
                        if G(H3, V2) == 0:
                            D2, V2 = 1, (9 if V2 < 7 else 11)
                        # else: (empty else in source)
                    else:
                        if G(r3, V2) == 0:
                            L4 = q
                        else:
                            if G(S3, V2) == 0:
                                L4 = B
                            else:
                                L4, L = L, B
                            B = q
                        _, q = L4, _
                    if D2 is None:
                        V2 = (8 if V2 < 7 else 10)
                        while True:
                            if G(Q, 1) == 0:
                                L4 = ibits(Q[3], x, o)
                                break
                            elif G(Q, 2) == 0:
                                L4 = o + ibits(Q[4], j, c)
                                break
                            L4 = 16 + ibits(Q[5], p, A_)
                            break
                        D2 = d + L4
                    # else branch had `else end` -- D2 stays None -> handled below?
                else:
                    while True:
                        if G(u, 1) == 0:
                            L4 = ibits(u[3], x, o)
                            break
                        elif G(u, 2) == 0:
                            L4 = o + ibits(u[4], j, c)
                            break
                        L4 = 16 + ibits(u[5], p, A_)
                        break
                    D2 = d + L4
                    L4 = D2 - d
                    x2 = ibits(F3[3 if Z <= L4 else L4], e, K)
                    if x2 >= a:
                        L4 = x2 / 2 - 1
                        L4 -= L4 % 1
                        i2 = x2
                        x2 = (2 + x2 % 2) * Np[int(L4)]
                        if i2 < g:
                            x2 += Jtree(t4, x2 - i2, L4)
                        else:
                            x2 += k(l3d - y) * T + Jtree(U4, 0, y)
                    L5 = V2
                    V2 = (7 if V2 < 7 else 10)
                    if x2 >= b:
                        V2, f = L5, 1
                        break
                    _, q, B, L = x2, _, q, B
                if D2 <= _ + 1:
                    # P(h,b,h,b-_-1,D) -- buffer.copy(h, b, h, b-_-1, D)
                    P3(h, b, h, b - _ - 1, D2)
                    W, b = None, b + D2
                else:
                    for i3 in range(1, int(D2) + 1):
                        i4 = w(h, b - _ - 1)
                        M3(h, b, i4)
                        W, b = i4, b + 1
        return h


# ---- helpers ---------------------------------------------------------------

def _tabcreate(n):
    """table.create(n) -- array part pre-sized; we use plain dict with int keys."""
    return {}


class LoaderState:
    """The v() loader state machine registers."""
    pass


def run_loader(sample_path):
    """Full static run of a v15.1 compressed loader: returns the
    decompressed chunk texts."""
    raise NotImplementedError('loader emulation lands in part 2')


if __name__ == '__main__':
    pass
