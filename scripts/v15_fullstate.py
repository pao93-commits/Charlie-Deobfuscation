#!/usr/bin/env python3
"""v15_fullstate.py -- reconstruct the fully-decrypted VM instruction stream.

1. Load the pre-state arrays (VMT pre dump).
2. Replay ALL ARR rows from the capture log in exact runtime order (reads
   update nothing; writes update j/M/V/C).
3. Statically cascade remaining self-decrypts (op27/15/0 style) and block
   decrypts for regions the runtime did not reach.
4. Emit final j/M/V/C + coverage stats.

Usage: v15_fullstate.py <capture.json> <caplog> <out.json>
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


def load_arr(vt, key):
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


def decrypt_variant(u, E, P, which):
    """which 27/15/0: per-instruction self-decrypt. Returns (M,V,C,j) new values.
    The variants differ only in which field plays which role."""
    # role assignment per mode-43 formulas
    if which == 27:
        s_field, q_fields = E, (u, E, P)
        s = 7 if E < 16384 else (14 if E < 2097152 else 21)
        T = band(E, (1 << s) - 1)
        B = rshift(E, s)
        a = d0(u)
        O = d0(E)
        nm = d0(bxor(a, 6) + H0(1196699960, M32) + (H0(3098267336, O) + H0(3098267336, bnot(O))))
        q = d0(T)
        nv = d0(bxor(d0(P), 117) + H0(1516861425, M32) + (H0(2778105871, q) + H0(2778105871, bnot(q))))
        nc = d0(H0(2147483649, M32) + H0(2147483648, O) + (H0(2147483648, 106) + H0(2147483647, bnot(bxor(O, 106)))))
        O2 = d0(B)
        nj = d0(bxor(O2, 53) + H0(1305409224, M32) + (H0(2989558072, q) + H0(2989558072, bnot(q))))
        return nm, nv, nc, nj
    if which == 15:
        s = 7 if P < 16384 else (14 if P < 2097152 else 21)
        T = band(P, (1 << s) - 1)
        B = rshift(P, s)
        O = d0(T)
        nm = d0(H0(2147483649, M32) + H0(2147483648, O) + (H0(2147483648, 87) + H0(2147483647, bnot(bxor(O, 87)))))
        n = d0(u)
        J = d0(T)
        nv = d0(bxor(n, 37) + H0(1195183911, M32) + (H0(3099783385, J) + H0(3099783385, bnot(J))))
        nc = d0(bxor(d0(E), 114) + H0(235243795, M32) + (H0(4059723501, 114) + H0(4059723501, bnot(114))))
        Bv = d0(B)
        nj = d0(bxor(Bv, 10) + H0(1779278, M32) + (H0(4293188018, d0(s)) + H0(4293188018, bnot(d0(s)))))
        return nm, nv, nc, nj
    if which == 0:
        s = 7 if u < 16384 else (14 if u < 2097152 else 21)
        T = band(u, (1 << s) - 1)
        B = rshift(u, s)
        O = d0(E)
        nm = d0(bxor(O, 81) + H0(223402337, M32) + (H0(4071564959, O) + H0(4071564959, bnot(O))))
        n = d0(T)
        J = d0(E)
        S = d0(P)
        nv = d0(bxor(n, 106) + H0(1425540300, J) + (H0(1425540300, S) + (H0(2869426996, band(J, S)) + H0(2869426996, bxor(J, S)))))
        nc = d0(bxor(d0(P), 7) + H0(375692852, M32) + (H0(3919274444, 7) + H0(3919274444, bnot(7))))
        n2 = d0(B)
        nj = d0(bxor(n2, 68) + H0(1787991444, M32) + (H0(2506975852, n2) + H0(2506975852, bnot(n2))))
        return nm, nv, nc, nj
    raise ValueError(which)


def main():
    capture_json, caplog, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
    c = json.load(open(capture_json))
    vt = c["meta"]["vmtables"]["pre"]
    j = load_arr(vt, "12")
    M = load_arr(vt, "14")
    V = load_arr(vt, "10")
    C = load_arr(vt, "11")
    n = vt["12"]["n"]
    print(f"pre-state: {n} instructions")

    # replay ARR writes in trace order
    data = open(caplog, "rb").read().decode("latin1")
    lines = data.split("\n")
    cidx = next(i for i, l in enumerate(lines) if "C done" in l)
    paidx = next((i for i, l in enumerate(lines) if "PAYLOAD" in l and "ok=" in l), len(lines))
    writes = 0
    arrmap = {"10": V, "11": C, "12": j, "14": M}
    for l in lines[cidx + 1:paidx]:
        if l.startswith("\x00ARR\x00"):
            m = re.match(r"a(\d+) (r|w) (.+?) (.+)$", l.split("\x00")[2])
            arr, rw, k, v = int(m.group(1)), m.group(2), m.group(3), m.group(4)
            if rw == "w" and str(arr) in arrmap:
                idx = int(k[1:])
                val = int(v[1:]) if v.startswith("n") else v
                arrmap[str(arr)][idx] = val
                writes += 1
    print(f"runtime writes applied: {writes}")

    # static cascade for the remaining encrypted instructions
    # encrypted markers in the CURRENT state: j values that are mode-43
    # decrypt ops (27/15/0) or block decrypts (4); plus scheme-B values are
    # decrypted by block decrypts only.
    decrypted = set()
    changed = True
    rounds = 0
    while changed and rounds < 30:
        changed = False
        rounds += 1
        for e in range(1, n + 1):
            if e in decrypted:
                continue
            op = j.get(e)
            if op in (27, 15, 0):
                u, E, P = M.get(e, 0), C.get(e, 0), V.get(e, 0)
                nm, nv, nc, nj = decrypt_variant(u, E, P, op)
                M[e], V[e], C[e], j[e] = nm, nv, nc, nj
                decrypted.add(e)
                changed = True
            elif op == 4:
                u = V.get(e, 0) + 1
                for a2 in range(1, M.get(e, 0) + 1):
                    E2 = band(bxor(C.get(e, 0), a2), 127)
                    M[u] = bxor(M.get(u, 0), E2)
                    V[u] = bxor(V.get(u, 0), E2)
                    C[u] = bxor(C.get(u, 0), E2)
                    j[u] = bxor(j.get(u, 0), E2)
                    u += 1
                j[e] = 10
                decrypted.add(e)
                changed = True

    from collections import Counter
    ops = Counter(j.get(e) for e in range(1, n + 1))
    big = sum(v for k, v in ops.items() if isinstance(k, int) and k > 100)
    print(f"static cascade rounds: {rounds}, decrypted: {len(decrypted)}")
    print(f"final op distribution (top): {ops.most_common(15)}")
    print(f"ops > 100 (likely still encrypted): {big} / {n}")
    json.dump({"j": {str(k): v for k, v in j.items()}, "M": {str(k): v for k, v in M.items()},
               "V": {str(k): v for k, v in V.items()}, "C": {str(k): v for k, v in C.items()}},
              open(out_path, "w"))


if __name__ == "__main__":
    main()
