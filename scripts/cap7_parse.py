#!/usr/bin/env python3
"""Parse the cap7_v6 capture: steady arrays + mode-112 window quads."""
import json
import re
from collections import Counter

RUNS = "/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs"
OUT = RUNS + "/cap7_v8/parsed.json"

data = open(RUNS + "/../.." + "/../../tmp/cap7_v6_out.txt", encoding="latin-1").read() \
    if False else open("/tmp/cap7_v8_out.txt", encoding="latin-1").read()

# --- parse W7P/W7E array sections
arrays = {}
cur = None
cur_keys = []
for line in data.split("\n"):
    if line.startswith("\x01W7P\x01"):
        parts = line.split("\x01")
        nm = parts[2].split(" ")[0]
        cur = nm
        cur_keys = []
    elif line.startswith("\x01W7E\x01"):
        arrays[cur] = cur_keys
        cur = None
    elif cur is not None and line:
        cur_keys.extend(line.split(","))

print("arrays:", {k: len(v) // 3 for k, v in arrays.items()})


def to_map(v):
    m = {}
    for i in range(0, len(v) - 2, 3):
        k, t, val = v[i], v[i + 1], v[i + 2]
        if t == "number" and re.match(r"^-?\d+$", str(k)):
            m[int(k)] = int(val)
        else:
            m[k] = (t, val)
    return m


maps = {k: to_map(v) for k, v in arrays.items()}
for nm, mp in maps.items():
    nums = {k: v for k, v in mp.items() if isinstance(k, int) and
            isinstance(v, int)}
    print("  %s: %d keys, %d numeric" % (nm, len(mp), len(nums)))

# --- parse the window quads
i = data.index("\x01W7N\x01")
j = data.index("\x01W7END\x01", i)
seg = data[i:j]
m = re.search(r"\x01W7N\x01(\d+)\n", seg)
count = int(m.group(1))
vals = []
for line in seg.split("\n"):
    if line.startswith("\x01"):
        continue
    if line:
        vals.extend(int(x) for x in line.split(","))
print("window values:", len(vals), "expected:", count)
QUADS = [(vals[k], vals[k + 1]) for k in range(0, len(vals) // 2 * 2, 2)]
print("quads:", len(QUADS), "first 10:", QUADS[:10])

# executed slots and ops
slot_ops = {}
slot_ops_d = {}
for p, D in QUADS:
    slot_ops_d.setdefault(p, Counter())[D] += 1
print("distinct executed slots:", len(slot_ops_d))
hot = sorted(((sum(c.values()), p) for p, c in slot_ops_d.items()),
             reverse=True)[:15]
print("hot slots:", hot)
cycle_check = [p for p, _ in QUADS[:200]]
print("first 60 slot seq:", cycle_check[:60])

json.dump({
    "arrays": {k: {str(a): b for a, b in mp.items()} for k, mp in maps.items()},
    "quads": QUADS[:400000],
}, open(OUT, "w"))
print("wrote", OUT)
