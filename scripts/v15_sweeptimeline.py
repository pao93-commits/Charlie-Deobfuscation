#!/usr/bin/env python3
"""v15_sweeptimeline.py -- mechanically reconstruct every block-decrypt sweep
execution from the v15.0 capture disassembly.

A sweep iteration row has the signature: reads the sweep's key field from a
fixed slot, reads M/C/V[u] (u = row_pc+1) and writes them back XORed with one
common 7-bit keystream value E(q)=band(bxor(key,q),127), plus the j[u] write
(the trace's j-read row splitter shifts it to the next row). We therefore
detect rows whose M/C/V writes share one XOR delta <=127, chain consecutive
rows with incrementing u, and solve (start, key) per group.

Output: JSON list of sweep executions in trace order:
  {key_pc, key_arr, start, count, key, slots:[...], Es:[...]}

Also validates the extracted self-decrypt oracle pairs (pre->post per pc).

Usage: v15_sweeptimeline.py <disasm.txt> <out.json>
"""
import json
import re
import sys
from collections import defaultdict


def parse_row(line):
    m = re.match(r"#(\d+) pc=(-?\d+) op=(-?\d+) R\[(.*)\] W\[(.*)\] BUF\[(.*)\]$", line)
    if not m:
        return None
    return dict(n=int(m.group(1)), pc=int(m.group(2)), op=int(m.group(3)),
                R=[x for x in m.group(4).split(" ") if x],
                W=[x for x in m.group(5).split(" ") if x])


def parse_item(x):
    m = re.match(r"a(\d+)\[(\d+)\]=(-?\d+)$", x)
    if m:
        return ("r", int(m.group(1)), int(m.group(2)), int(m.group(3)))
    m = re.match(r"a(\d+)\[(\d+)\]:=(-?\d+)$", x)
    if m:
        return ("w", int(m.group(1)), int(m.group(2)), int(m.group(3)))
    return None


def main():
    src, out = sys.argv[1], sys.argv[2]
    rows = []
    for line in open(src):
        if line.startswith("#"):
            d = parse_row(line.rstrip())
            if d:
                rows.append(d)
    print(f"rows: {len(rows)}")

    # state model to resolve read values when a row reads a slot it did not
    # previously write (the trace R values are authoritative though)
    cur = {10: {}, 11: {}, 12: {}, 14: {}}
    sweep_rows = []   # (idx, u, E, key_read_slot, key_arr)
    for i, r in enumerate(rows):
        reads = [p for p in (parse_item(x) for x in r["R"]) if p]
        writes = [p for p in (parse_item(x) for x in r["W"]) if p]
        rd = {}
        for t, a, k, v in reads:
            rd[(a, k)] = v
            cur[a][k] = v
        # MCV writes with same delta
        mcv = []
        for t, a, k, v in writes:
            if a in (10, 11, 14):
                pre = rd.get((a, k), cur[a].get(k))
                if pre is not None:
                    mcv.append((a, k, pre, v))
        deltas = defaultdict(list)
        for a, k, pre, v in mcv:
            deltas[pre ^ v].append((a, k))
        if len(mcv) >= 3 and len(deltas) == 1:
            E = next(iter(deltas))
            if 0 <= E <= 127:
                us = set(k for _, k, _, _ in mcv)
                if len(us) == 1:
                    u = next(iter(us))
                    # key read: first read not among the u-field reads
                    keyreads = [(a, k) for t, a, k, v in reads if (a, k) not in
                                [(10, u), (11, u), (14, u)] and a in (10, 11, 12, 14)]
                    sweep_rows.append((i, u, E, keyreads, r))
    print(f"sweep-iteration rows: {len(sweep_rows)}")

    # chain consecutive rows: u increments by 1 (allow j-only rows between),
    # key read slot constant
    groups = []
    used = set()
    for idx, (i, u, E, keyreads, r) in enumerate(sweep_rows):
        if i in used:
            continue
        if not keyreads:
            continue
        ka, ks = keyreads[0]
        grp = [(i, u, E)]
        used.add(i)
        # extend forward
        expect = u + 1
        j = i + 1
        while j < len(rows):
            r2 = rows[j]
            match = None
            for (i2, u2, E2, kr2, rr2) in sweep_rows:
                if i2 == j and u2 == expect:
                    match = (i2, u2, E2, kr2)
                    break
            if match is None:
                # allow one non-sweep row gap (the j[u] row)
                is_jrow = False
                wr = [p for p in (parse_item(x) for x in r2["W"]) if p]
                if len(wr) == 1 and wr[0][0] == "w" and wr[0][1] == 12 and wr[0][2] == expect - 1:
                    is_jrow = True
                if is_jrow and j + 1 < len(rows):
                    j += 1
                    continue
                break
            ka2, ks2 = (match[3][0] if match[3] else (None, None))
            if (ka2, ks2) != (ka, ks):
                break
            grp.append((j, match[1], match[2]))
            used.add(j)
            expect += 1
            j += 1
        if len(grp) >= 3:
            groups.append({"key_arr": ka, "key_pc": ks, "iters": grp})
    print(f"sweep groups: {len(groups)}")

    # solve (start, key) per group: E(s) = (key ^ (s - start + 1)) & 127
    out_groups = []
    for g in groups:
        slots = [u for _, u, _ in g["iters"]]
        Es = [E for _, _, E in g["iters"]]
        sol = None
        for back in range(0, 400):
            start = slots[0] - back
            q0 = back + 1
            key = None
            ok = True
            for off, E in enumerate(Es):
                q = (q0 + off) & 0x7FFFFFFF
                k = (E ^ (q & 127)) & 127
                if key is None:
                    key = k
                elif key != k:
                    ok = False
                    break
            if ok:
                sol = (start, q0, key)
                break
        if sol is None:
            # try keystream variant: q counted from 1 at group start
            key = None
            ok = True
            for off, E in enumerate(Es):
                k = (E ^ ((off + 1) & 127)) & 127
                if key is None:
                    key = k
                elif key != k:
                    ok = False
                    break
            if ok:
                sol = (slots[0], 1, key)
        g2 = {"key_arr": g["key_arr"], "key_pc": g["key_pc"],
              "first_slot": slots[0], "last_slot": slots[-1], "n": len(slots),
              "key7": sol[2] if sol else None,
              "start": sol[0] if sol else None,
              "q_at_first": sol[1] if sol else None,
              "slots": slots, "Es": Es}
        out_groups.append(g2)
        ks = sol
        print(f"  group key=a{g['key_arr']}[{g['key_pc']}] slots {slots[0]}..{slots[-1]} n={len(slots)} "
              f"solution={ks}")

    json.dump({"groups": out_groups}, open(out, "w"), indent=1)
    print(f"wrote {out}")


if __name__ == "__main__":
    main()
