#!/usr/bin/env python3
"""v15_vmdecode.py -- static instruction-stream decryptor for the v15.0 VM.

Implements d0 (mod 2^32), H0 (32x32 split multiply mix), and the mode-43
op27/15/0 self-decrypt formulas + op4 block decrypt, then cascades over the
pre-state arrays until the stream is fully decrypted.

Usage: v15_vmdecode.py <capture.json> <out.json>
"""
import json
import re
import sys

M32 = 0xFFFFFFFF


def d0(x):
    return x % (1 << 32)


def band(a, b):
    return a & b & M32


def bxor(a, b):
    return (a ^ b) & M32


def bnot(a):
    return (~a) & M32


def rshift(a, b):
    return (a % (1 << 32)) >> b


def lshift(a, b):
    return (a << b) & M32


def H0(R, g):
    R = band(R, M32)
    g = band(g, M32)
    o = band(R, 0xFFFF)
    y = rshift(R, 16)
    Z = band(g, 0xFFFF)
    U = rshift(g, 16)
    return band(o * Z + lshift(band(o * U + y * Z, 0xFFFF), 16), M32) % (1 << 32)


def op27_decrypt(M, V, C, j, e):
    """mode-43 op27: u=M[e], E=C[e], P=V[e]."""
    u, E, P = M[e], C[e], V[e]
    s = 7 if E < 16384 else (14 if E < 2097152 else 21)
    T = band(E, (1 << s) - 1)
    B = rshift(E, s)
    a = d0(u)
    O = d0(E)
    M[e] = d0(bxor(a, 6) + H0(1196699960, M32) + (H0(3098267336, O) + H0(3098267336, bnot(O))))
    q = d0(T)
    V[e] = d0(bxor(d0(P), 117) + H0(1516861425, M32) + (H0(2778105871, q) + H0(2778105871, bnot(q))))
    C[e] = d0(H0(2147483649, M32) + H0(2147483648, O) + (H0(2147483648, 106) + H0(2147483647, bnot(bxor(O, 106)))))
    O2 = d0(B)
    j[e] = d0(bxor(O2, 53) + H0(1305409224, M32) + (H0(2989558072, q) + H0(2989558072, bnot(q))))
    return j[e]


def op15_decrypt(M, V, C, j, e):
    """mode-43 op15: u=V[e], E=C[e], P=M[e]."""
    u, E, P = V[e], C[e], M[e]
    s = 7 if P < 16384 else (14 if P < 2097152 else 21)
    T = band(P, (1 << s) - 1)
    B = rshift(P, s)
    O = d0(T)
    M[e] = d0(H0(2147483649, M32) + H0(2147483648, O) + (H0(2147483648, 87) + H0(2147483647, bnot(bxor(O, 87)))))
    n = d0(u)
    J = d0(T)
    V[e] = d0(bxor(n, 37) + H0(1195183911, M32) + (H0(3099783385, J) + H0(3099783385, bnot(J))))
    C[e] = d0(bxor(d0(E), 114) + H0(235243795, M32) + (H0(4059723501, 114) + H0(4059723501, bnot(114))))
    Bv = d0(B)
    j[e] = d0(bxor(Bv, 10) + H0(1779278, M32) + (H0(4293188018, d0(s)) + H0(4293188018, bnot(d0(s)))))
    return j[e]


def op0_decrypt(M, V, C, j, e):
    """mode-43 op0: u=V[e], E=M[e], P=C[e]."""
    u, E, P = V[e], M[e], C[e]
    s = 7 if u < 16384 else (14 if u < 2097152 else 21)
    T = band(u, (1 << s) - 1)
    B = rshift(u, s)
    O = d0(E)
    M[e] = d0(bxor(O, 81) + H0(223402337, M32) + (H0(4071564959, O) + H0(4071564959, bnot(O))))
    n = d0(T)
    J = d0(E)
    S = d0(P)
    V[e] = d0(bxor(n, 106) + H0(1425540300, J) + (H0(1425540300, S) + (H0(2869426996, band(J, S)) + H0(2869426996, bxor(J, S)))))
    C[e] = d0(bxor(d0(P), 7) + H0(375692852, M32) + (H0(3919274444, 7) + H0(3919274444, bnot(7))))
    n2 = d0(B)
    j[e] = d0(bxor(n2, 68) + H0(1787991444, M32) + (H0(2506975852, n2) + H0(2506975852, bnot(n2))))
    return j[e]


def op4_block(M, V, C, j, e):
    """mode-43 op4: decrypt M[e] instructions starting at V[e]+1."""
    u = V[e] + 1
    for a in range(1, M[e] + 1):
        E = band(bxor(C[e], a), 127)
        M[u] = bxor(M.get(u, 0), E)
        V[u] = bxor(V.get(u, 0), E)
        C[u] = bxor(C.get(u, 0), E)
        j[u] = bxor(j.get(u, 0), E)
        u += 1
    j[e] = 10


def load_pre(capture_path):
    c = json.load(open(capture_path))
    vt = c["meta"]["vmtables"]["pre"]

    def arr(key):
        rows = vt[key]["rows"]
        d = {}
        for r in rows:
            for it in r.split(";"):
                k, _, v = it.partition(":")
                try:
                    d[int(k)] = int(v[1:]) if v.startswith("n") else v
                except ValueError:
                    pass
        return d

    return c, arr("12"), arr("14"), arr("10"), arr("11"), vt


def main():
    capture_path, out_path = sys.argv[1], sys.argv[2]
    c, j, M, V, C, vt = load_pre(capture_path)
    n = vt["12"]["n"]
    print(f"instructions: {n}")

    # cascade: decrypt self-decrypt ops (27/15/0) and block decrypts (4)
    changed = True
    rounds = 0
    decrypted = set()
    while changed and rounds < 50:
        changed = False
        rounds += 1
        for e in range(1, n + 1):
            if e in decrypted:
                continue
            op = j.get(e)
            if op == 27:
                newop = op27_decrypt(M, V, C, j, e)
                decrypted.add(e)
                changed = True
            elif op == 15:
                newop = op15_decrypt(M, V, C, j, e)
                decrypted.add(e)
                changed = True
            elif op == 0:
                newop = op0_decrypt(M, V, C, j, e)
                decrypted.add(e)
                changed = True
            elif op == 4:
                op4_block(M, V, C, j, e)
                decrypted.add(e)
                changed = True
    print(f"cascade rounds: {rounds}, self-decrypted: {len(decrypted)}")
    from collections import Counter
    ops = Counter(j.get(e) for e in range(1, n + 1))
    print("final opcode distribution:", ops.most_common(30))

    # oracle check: the ARR trace decrypt results for executed pcs
    # pc 7 example from the trace: M[7]=0 V[7]=99 C[7]=0 j[7]=22
    for pc, exp in [(7, (0, 99, 0, 22))]:
        got = (M.get(pc), V.get(pc), C.get(pc), j.get(pc))
        print(f"oracle pc {pc}: got {got} expected {exp} match={got == exp}")

    json.dump({"j": {str(k): v for k, v in j.items()}, "M": {str(k): v for k, v in M.items()},
               "V": {str(k): v for k, v in V.items()}, "C": {str(k): v for k, v in C.items()},
               "decrypted": sorted(decrypted)}, open(out_path, "w"))


if __name__ == "__main__":
    main()
