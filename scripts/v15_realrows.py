#!/usr/bin/env python3
"""v15_realrows.py -- separate real VM dispatches from sweep-iteration rows in
the v15.0 disassembly, and emit:
  1. executed-final slots (pc + the M/V/C/j values the VM used)  -> oracle
  2. self-decrypt events (pre -> post per pc) for arm validation

Usage: v15_realrows.py <disasm.txt> <out.json>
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

    sweep_idx = set()
    events = []
    for i, r in enumerate(rows):
        reads = [p for p in (parse_item(x) for x in r["R"]) if p]
        writes = [p for p in (parse_item(x) for x in r["W"]) if p]
        rd = {}
        for t, a, k, v in reads:
            rd[(a, k)] = v
        mcv = []
        for t, a, k, v in writes:
            if a in (10, 11, 14):
                pre = rd.get((a, k))
                if pre is not None:
                    mcv.append((a, k, pre, v))
        deltas = defaultdict(list)
        for a, k, pre, v in mcv:
            deltas[pre ^ v].append((a, k))
        is_sweep = False
        if len(mcv) >= 3 and len(deltas) == 1:
            E = next(iter(deltas))
            us = set(k for _, k, _, _ in mcv)
            if 0 <= E <= 127 and len(us) == 1:
                is_sweep = True
        if is_sweep:
            sweep_idx.add(i)
            continue
        events.append({"n": r["n"], "pc": r["pc"], "op": r["op"],
                       "reads": reads, "writes": writes})
    print(f"real-dispatch rows: {len(events)} / {len(rows)} (sweep rows: {len(sweep_idx)})")

    # executed-final: real rows' fetch pc + any self-decrypt target pc
    final = {}
    for ev in events:
        pc = ev["pc"]
        vals = final.setdefault(pc, {"j": ev["op"], "M": None, "V": None, "C": None})
        for t, a, k, v in ev["reads"] + ev["writes"]:
            name = {10: "V", 11: "C", 12: "j", 14: "M"}.get(a)
            if name and k == pc and vals[name] is None:
                vals[name] = v
    # self-decrypt events: real rows where the pc's own M/V/C/j were all rewritten
    sd_events = []
    for ev in events:
        wpc = set()
        wnames = {}
        for t, a, k, v in ev["writes"]:
            if a in (10, 11, 12, 14):
                wpc.add(k)
                wnames.setdefault(k, set()).add({10: "V", 11: "C", 12: "j", 14: "M"}[a])
        if len(wpc) == 1:
            pc = next(iter(wpc))
            if {"M", "V", "C", "j"} <= wnames.get(pc, set()):
                rd = {}
                for t, a, k, v in ev["reads"]:
                    rd[(a, k)] = v
                pre = {n: rd.get((a, pc)) for n, a in
                       (("M", 14), ("V", 10), ("C", 11), ("j", 12))}
                post = {}
                for t, a, k, v in ev["writes"]:
                    post[{10: "V", 11: "C", 12: "j", 14: "M"}[a]] = v
                sd_events.append({"pc": pc, "op": ev["op"], "pre": pre, "post": post})
    print(f"self-decrypt events: {len(sd_events)}")
    byop = defaultdict(int)
    for e in sd_events:
        byop[e["op"]] += 1
    print("by op:", dict(sorted(byop.items())))
    json.dump({"real_rows": len(events),
               "final": {str(k): v for k, v in final.items()},
               "sd_events": sd_events}, open(out, "w"), indent=1)
    print(f"wrote {out}")


if __name__ == "__main__":
    main()
