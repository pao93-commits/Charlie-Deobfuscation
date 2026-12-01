#!/usr/bin/env python3
"""cap1da2_v7_extract.py -- parse the two DUMPSTEP blocks from the v7 run
log into JSON: full outer-VM arrays (u,o,x,_,a,F,O) + A/T constant pools.

Usage: cap1da2_v7_extract.py <v7.log> <outdir>
"""
import json
import re
import sys

log, outdir = sys.argv[1], sys.argv[2]

text = open(log, encoding="latin-1", errors="replace").read()
# lines are separated by \x01 markers; rebuild logical lines
lines = []
for seg in text.split("\x01"):
    for ln in seg.split("\n"):
        ln = ln.strip()
        if ln:
            lines.append(ln)

dumps = []
cur = None
for ln in lines:
    if ln.startswith("DUMPSTEP="):
        cur = {"step": int(ln.split("=")[1].split(",")[0]), "rows": [ln]}
        dumps.append(cur)
    elif cur is not None:
        if ln.startswith("DUMPEND"):
            cur = None
        else:
            cur["rows"].append(ln)

print(f"dumps found: {len(dumps)}")
parsed = []
for d in dumps:
    vals = []
    for row in d["rows"]:
        vals.extend(row.split(","))
    parsed.append({"step": d["step"], "vals": vals})

def parse_dump(vals):
    if vals and vals[0].startswith("DUMPSTEP="):
        vals = vals[1:]
    out = {}
    i = 0
    while i < len(vals):
        v = vals[i]
        if v.startswith("ARR."):
            name = v[4:]
            n = int(vals[i + 1])
            arr = vals[i + 2:i + 2 + n]
            out[name] = arr
            i += 2 + n
        elif v in ("ACOUNT", "TCOUNT"):
            n = int(vals[i + 1])
            pairs = vals[i + 2:i + 2 + 2 * n]
            out[v] = [(pairs[2 * k], pairs[2 * k + 1])
                      for k in range(n)]
            i += 2 + 2 * n
        else:
            i += 1
    return out

d0 = parse_dump(parsed[0]["vals"])
d1 = parse_dump(parsed[1]["vals"])
print("d0 keys:", {k: (len(v) if isinstance(v, list) else v) for k, v in d0.items()})
print("d1 keys:", {k: (len(v) if isinstance(v, list) else v) for k, v in d1.items()})
same = all(d0.get(k) == d1.get(k) for k in ("u", "o", "x", "_", "a", "F", "O"))
print("arrays identical across dumps:", same)
json.dump(d0, open(outdir + "/outer_dump_early.json", "w"))
json.dump(d1, open(outdir + "/outer_dump_late.json", "w"))
print("wrote", outdir + "/outer_dump_early.json", "and outer_dump_late.json")
