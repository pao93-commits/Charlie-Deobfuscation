#!/usr/bin/env python3
"""nestedvm_outer_sim.py -- Python simulator for the OUTER familyA k-state
VM (the program VM), validated against the captured handler-call trace.

The outer dispatch (while E do if k<=14 then ...):
  k<=2   -> m    k 3..6  -> Q    k 7..10 -> nf   k 11..14 -> Zf
  k 15..18 -> Gf  k 19..22 -> Hf   k 23..26 -> Wf  else     -> af
States > 26 all funnel into af whose sub-opcode = the state value itself.

Loop variables (from the call sites):
  m:  args (i,t,f,k,q,g,y,C)       returns k,C,f,t
  Q:  args (d,y,P,W,G,f,k,g,t,q,L,C)  returns k,L,P,W,C,d,f
  nf: args (g,L,W,y,d,C,J,G,f,i,q,t,k) returns k,L,W,f,t,g,i,G
  Zf: args (C,k,g,q,d,y,f)         returns k,C,d,f
  Gf: args (g,C,k,L,i)             returns _,O,Z,o,R (+ special cases)
  Hf: args (t,i,y,q,C,k,d,f)       returns k,C,q,d,f
  Wf: args (t,d,P,g,q,W,y,f,k,C)   returns k,C,y,q,d
  af: args (q,J,C,k,L,f,d,g)       returns k,q,d,f,J

Usage: nestedvm_outer_sim.py <capdir> <stem> [--max-steps N]
"""
import json
import os
import sys

M32 = 0xFFFFFFFF


def bx(*vs):
    r = 0
    for v in vs:
        r ^= v & M32
    return r


def band(a, b):
    return a & b & M32


class OuterSim:
    """Loop-variable state machine.  Buffer ops go through self.buf.

    Handlers whose bodies hit Q[62]/Q[28]/Q[127]/table cells not modeled
    here return ('boundary', ...) so the caller can stop cleanly.
    """

    def __init__(self, buf, OI, KI, helpers):
        self.buf = buf            # bytearray (the VM data buffer)
        self.OI = OI              # dict z -> value (Q.OI)
        self.KI = KI              # dict z -> value (Q.KI)
        self.helpers = helpers    # Q[62] etc. by slot id
        self.steps = 0
        self.boundaries = []
        self.trace = []

    def readu8(self, buf_id, pos):
        return self.buf[pos] if 0 <= pos < len(self.buf) else None

    def readu32(self, buf_id, pos):
        if not (0 <= pos <= len(self.buf) - 4):
            return None
        return int.from_bytes(self.buf[pos:pos+4], 'little')

    # ---- handlers -------------------------------------------------------
    def h_m(self, a, x, z, E, F, N, u, Z, st):
        # if E<=0: o=readu8(u,2+F); k=20/23; ret (Z,z,o)
        if E <= 0:
            o = self.readu8(u, 2 + F)
            if o is None:
                return ('boundary', 'm read oob')
            return (20 if o >= 128 else 23), {'C': Z, 'f': z, 't': o}
        if E <= 1:
            E2 = self.readu8(N, Z + 3)
            if E2 is None:
                return ('boundary', 'm read oob')
            Fv, uv, ov, _h, h = (16384 * (z - 128), 2097152 * (x - 128),
                                 a - 128, 128 * (E2 % 128), E2 % 128)
            a2 = (E2 - h) * 2097152
            h2 = Fv + (uv + (ov + _h)) + a2
            return 11, {'C': Z + 4, 'f': h2, 't': x}
        a2 = self.readu8(N, 2 + Z)
        if a2 is None:
            return ('boundary', 'm read oob')
        return (22 if a2 < 128 else 24), {'C': Z, 'f': z, 't': a2}

    def h_nf(self, g, L, W, y, d, C, J, G, f, i, q, t, k, st):
        R = k
        if R <= 8:
            if R <= 7:
                return ('boundary', 'nf R<=7 needs Q[62]/table cells')
            F = self.readu8(C, 1 + G)
            if F is None:
                return ('boundary', 'nf read oob')
            if F < 128:
                return 28, {'L': g, 'W': L, 'f': W, 't': y, 'g': d,
                            'i': C, 'G': J}
            return 0, {'L': g, 'W': L, 'f': W, 't': y, 'g': d,
                       'i': C, 'G': J}
        if R <= 9:
            return ('boundary', 'nf R<=9 needs exact N operand')
        F, N2 = None, self.readu32(C, G + d)
        return ('boundary', 'nf else needs Q[22] write')

    def h_Zf(self, C, k, g, q, d, y, f, st):
        x = k
        if x <= 12:
            if x <= 11:
                Z = self.readu8(g, a_ := C)
                return ('boundary', 'Zf x<=11 needs Q[28]')
            E = self.readu8(g, C)
            if E is None:
                return ('boundary', 'Zf read oob')
            return (9 if E >= 128 else 16), {'C': C, 'd': q, 'f': E}
        if x <= 13:
            Q2 = d + 128 * (q - 128)
            return 12, {'C': C + 2, 'd': Q2, 'f': d}
        return 12, {'C': 3 + C, 'd': q, 'f': d}

    def h_Gf(self, g, C, k, L, i, st):
        z = k
        if z <= 16:
            if z <= 15:
                N = self.readu8(g, C + 2)
                if N is None:
                    return ('boundary', 'Gf read oob')
                return 2, {'k': 21 if N < 128 else 1, 'L': L, 'C': C,
                           'i': N}
            return 2, {'k': 11, 'L': L, 'C': 1 + C, 'i': None}
        if z <= 17:
            return 1, {}
        return 2, {'k': 6, 'L': None, 'C': None, 'i': None}

    def af(self, q, J, C, k, L, f, d, g, st):
        E = k
        if E <= 28:
            if E <= 27:
                o = self.readu8(g, C + 1)
                if o is None:
                    return ('boundary', 'af read oob')
                return (2 if o >= 128 else 13), {'q': q, 'd': f,
                                                 'f': o, 'J': J}
            Q2 = f + (d - 128) * 128
            return 7, {'q': q + 2, 'd': Q2, 'f': f, 'J': J}
        if E <= 29:
            Q2, z2, E2 = L[1], L[5], L[4]
            Z2, o = Q2 + z2, z2 <= 0
            z2, Q3 = Z2 >= E2, Z2 <= E2
            E3 = (o and z2) or ((not o) and Q3)
            L[1] = Z2
            if E3:
                return 3, {'q': q, 'd': Z2, 'f': f, 'J': J}
            return 5, {'q': q, 'd': d, 'f': f, 'J': J}
        Q2, z2, E2 = L[2], L[5], L[3]
        Z2, o = Q2 + z2, z2 <= 0
        z2, Q3 = Z2 >= E2, Z2 <= E2
        E3 = (o and z2) or ((not o) and Q3)
        L[2] = Z2
        if E3:
            return 10, {'q': q, 'd': d, 'f': f, 'J': J}
        return 18, {'q': q, 'd': d, 'f': f, 'J': J}


def main():
    capdir, stem = sys.argv[1], sys.argv[2]
    oh = json.load(open(os.path.join(capdir, stem + "_pd_oh.json")))
    W = {1: 5, 2: 8, 3: 9, 4: 5, 5: 6, 6: 6, 7: 6, 8: 6}
    rows = []
    i = 0
    while i < len(oh):
        h = oh[i]
        rows.append((h,) + tuple(oh[i+1:i+W[h]]))
        i += W[h]
    print(f'handler rows: {len(rows)}')
    from collections import Counter
    hc = Counter(r[0] for r in rows)
    print('distribution:', dict(sorted(hc.items())))
    # af sub-opcode distribution (the state value entering af)
    afE = Counter(str(r[1]) for r in rows if r[0] == 8)
    print('af entry-states:', afE.most_common(10))
    # af return-k distribution
    afk = Counter(str(r[1]) for r in rows if r[0] == 8)
    print('af return-k (= same field):', afk.most_common(6))


if __name__ == '__main__':
    main()
