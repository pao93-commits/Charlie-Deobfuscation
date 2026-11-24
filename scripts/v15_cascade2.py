#!/usr/bin/env python3
"""v15_cascade2.py -- mode-aware full static decryption of the v15.0 stream.

State = the replayed post-runtime arrays (from v15_fullstate-style replay,
pre-junk-loop). Iterate: find block-decrypt instructions (mode-specific op)
that the runtime did not dispatch and apply their range sweep; find
self-decrypt markers and apply their formulas. Modes propagate: swept pcs
inherit the sweep's mode.

Usage: v15_cascade2.py <fullstate.json> <out.json>
"""
import json
import sys
from collections import Counter

M32 = 0xFFFFFFFF


def band(a, b):
    return a & b & M32


def bxor(a, b):
    return (a ^ b) & M32


# block-decrypt sweeps per mode: (start-field, count-field, key-field, order, marker)
SWEEPS = {
    43: {"op": 4, "start": "V", "count": "M", "key": "C", "order": ("M", "V", "C", "j"), "marker": ("j", 10)},
    15: {"op": 23, "start": "V", "count": "M", "key": "C", "order": ("M", "C", "V", "j"), "marker": ("j", 65)},
    40: {"op": 47, "start": "M", "count": "C", "key": "j", "order": ("M", "C", "j", "V"), "marker": ("V", 84)},
    86: {"op": 5, "start": "j", "count": "C", "key": "M", "order": ("j", "C", "M", "V"), "marker": ("V", 66)},
}

# self-decrypt variants: mode -> {marker: (u_field, E_field, P_field)}
# variant ids keyed by the observed decrypt formula; the formula bodies differ
# per mode/marker (transcribed from the beautified source).
SELFDECRYPT = {
    43: {27: ("M", "C", "V"), 15: ("V", "C", "M"), 0: ("V", "M", "C")},
}


def decrypt43_27(M, V, C, j, e):
    u, E, P = M[e], C[e], V[e]
    s = 7 if E < 16384 else (14 if E < 2097152 else 21)
    T = band(E, (1 << s) - 1)
    B = (E % (1 << 32)) >> s

    def H0(R, g):
        R &= M32; g &= M32
        o = R & 0xFFFF; y = R >> 16
        Z = g & 0xFFFF; U = g >> 16
        return ((o * Z + (((o * U + y * Z) & 0xFFFF) << 16)) & M32) % (1 << 32)

    def d0(x):
        return x % (1 << 32)

    O = E % (1 << 32)
    nm = d0(bxor(u % (1 << 32), 6) + H0(1196699960, M32) + (H0(3098267336, O) + H0(3098267336, (~O) & M32)))
    q = T % (1 << 32)
    nv = d0(bxor(P % (1 << 32), 117) + H0(1516861425, M32) + (H0(2778105871, q) + H0(2778105871, (~q) & M32)))
    nc = d0(H0(2147483649, M32) + H0(2147483648, O) + (H0(2147483648, 106) + H0(2147483647, (~((O ^ 106) & M32)) & M32)))
    O2 = B % (1 << 32)
    nj = d0(bxor(O2, 53) + H0(1305409224, M32) + (H0(2989558072, q) + H0(2989558072, (~q) & M32)))
    return nm, nv, nc, nj


def main():
    state_path, out_path = sys.argv[1], sys.argv[2]
    st = json.load(open(state_path))
    j = {int(k): v for k, v in st["j"].items()}
    M = {int(k): v for k, v in st["M"].items()}
    V = {int(k): v for k, v in st["V"].items()}
    C = {int(k): v for k, v in st["C"].items()}
    n = max(j)
    print(f"instructions: {n}")

    mode_of = {}   # pc -> mode (43 for the whole stream initially unknown)
    # initial modes: unknown; we start with mode 43 assumptions only where the
    # value matches a decrypt marker. The sweep op itself identifies the mode
    # ONLY if we know the mode... The runtime decrypted 4174 pcs; their values
    # are final. The remaining encrypted = layer-2 values written by runtime
    # sweeps (mode-tagged by the sweep). We reconstruct modes from the trace
    # offline; here we take mode_of as an input side file if present.
    import os
    mode_path = os.path.join(os.path.dirname(state_path), "modes.json")
    if os.path.exists(mode_path):
        mode_of = {int(k): v for k, v in json.load(open(mode_path)).items()}
        print(f"loaded {len(mode_of)} mode tags")

    applied_sweeps = 0
    applied_self = 0
    changed = True
    rounds = 0
    while changed and rounds < 40:
        changed = False
        rounds += 1
        for e in range(1, n + 1):
            m = mode_of.get(e)
            if m is None:
                continue
            sd = SWEEPS[m]
            if j.get(e) == sd["op"]:
                # skip sweeps the runtime already executed: they were replayed
                # from the trace; a completed sweep has its marker written
                # (j[e]=10/65 or V[e]=84/66). If the marker is present, skip.
                mf, mv = sd["marker"]
                cur = {"j": j, "M": M, "V": V, "C": C}[mf].get(e)
                if cur == mv:
                    continue
                u = {"j": j, "M": M, "V": V, "C": C}[sd["start"]].get(e, 0) + 1
                cnt = {"j": j, "M": M, "V": V, "C": C}[sd["count"]].get(e, 0)
                key = {"j": j, "M": M, "V": V, "C": C}[sd["key"]].get(e, 0)
                for q in range(1, cnt + 1):
                    E2 = band(bxor(key, q), 127)
                    for name in sd["order"]:
                        d = {"j": j, "M": M, "V": V, "C": C}[name]
                        d[u] = bxor(d.get(u, 0), E2)
                    u += 1
                mf2, mv2 = sd["marker"]
                {"j": j, "M": M, "V": V, "C": C}[mf2][e] = mv2
                applied_sweeps += 1
                changed = True
            elif m == 43 and j.get(e) in (27, 15, 0):
                nm, nv, nc, nj = decrypt43_27(M, V, C, j, e)
                M[e], V[e], C[e], j[e] = nm, nv, nc, nj
                applied_self += 1
                changed = True
    print(f"rounds: {rounds}, sweeps applied: {applied_sweeps}, self-decrypts: {applied_self}")
    ops = Counter(j.get(e) for e in range(1, n + 1))
    big = sum(v for k, v in ops.items() if isinstance(k, int) and k > 200)
    print(f"j > 200 remaining: {big} / {n}")
    print("top ops:", ops.most_common(20))
    json.dump({"j": {str(k): v for k, v in j.items()}, "M": {str(k): v for k, v in M.items()},
               "V": {str(k): v for k, v in V.items()}, "C": {str(k): v for k, v in C.items()}},
              open(out_path, "w"))


if __name__ == "__main__":
    main()
