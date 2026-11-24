#!/usr/bin/env python3
"""v15_trace_disasm.py -- replay the ARR proxy trace into a per-dispatch
instruction listing (pc, final opcode, operands, constants).

Usage: v15_trace_disasm.py <capN.log> <out.txt> [maxrows]
"""
import re
import sys
from collections import defaultdict


def main():
    log, out = sys.argv[1], sys.argv[2]
    maxrows = int(sys.argv[3]) if len(sys.argv) > 3 else 100000
    data = open(log, "rb").read().decode("latin1")
    lines = data.split("\n")
    cidx = next(i for i, l in enumerate(lines) if "C done" in l)
    paidx = next((i for i, l in enumerate(lines) if "PAYLOAD" in l and "ok=" in l), len(lines))
    rows = []
    for l in lines[cidx + 1:paidx]:
        if l.startswith("\x00ARR\x00"):
            m = re.match(r"a(\d+) (r|w) (.+?) (.+)$", l.split("\x00")[2])
            rows.append((int(m.group(1)), m.group(2), m.group(3), m.group(4)))
        elif l.startswith("\x00RD\x00"):
            spec = l.split("\x00")[2]
            bid, rest = spec.split("@", 1)
            pos, val = rest.split("=", 1)
            rows.append(("RD", bid, pos, val))
        elif l.startswith("\x00WR\x00"):
            spec = l.split("\x00")[2]
            bid, rest = spec.split("@", 1)
            val, w = rest.rsplit(" w", 1)
            rows.append(("WR", bid, pos, val, w))

    # replay arrays: a10=V, a11=C, a12=j, a14=M
    state = {"10": {}, "11": {}, "12": {}, "14": {}}
    fetches = []   # each dispatch: j-fetch then operand reads until next j-fetch
    cur = None
    for r in rows:
        if r[0] in (10, 11, 12, 14):
            arr, rw, k, v = r
            idx = int(k[1:]) if k.startswith("n") else k
            val = int(v[1:]) if isinstance(v, str) and v.startswith("n") else v
            if arr == 12 and rw == "r":
                if cur:
                    fetches.append(cur)
                cur = {"pc": idx, "op": val, "reads": [], "writes": [], "buf": []}
            elif cur is not None:
                if rw == "r":
                    cur["reads"].append((arr, idx, val))
                    state[str(arr)][idx] = val
                else:
                    cur["writes"].append((arr, idx, val))
                    state[str(arr)][idx] = val
        elif r[0] == "RD" and cur is not None:
            cur["buf"].append(("RD", r[1], r[2], r[3]))
        elif r[0] == "WR" and cur is not None:
            cur["buf"].append(("WR", r[1], r[2], r[3]))
    if cur:
        fetches.append(cur)

    with open(out, "w") as f:
        f.write(f"fetches: {len(fetches)}\n")
        for n, d in enumerate(fetches[:maxrows]):
            rr = " ".join(f"a{a}[{i}]={v}" for a, i, v in d["reads"])
            ww = " ".join(f"a{a}[{i}]:={v}" for a, i, v in d["writes"])
            bb = " ".join(f"{t}:{b}@{p}={v}" for t, b, p, v in d["buf"])
            f.write(f"#{n} pc={d['pc']} op={d['op']} R[{rr}] W[{ww}] BUF[{bb}]\n")
    print(f"fetches: {len(fetches)} -> {out}")


if __name__ == "__main__":
    main()
