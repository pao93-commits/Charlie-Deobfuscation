#!/usr/bin/env python3
"""script7 mode-112 cycle analysis: per-slot ops, successor graph, state
sequence, branch threading -- mirrors cycle1_win1_clean.py."""
import json
from collections import Counter, defaultdict

REPO = "/home/z/my-project/Charlie-Deobfuscation"
P = json.load(open(REPO + "/work/zain20m/runs/cap7_v8/parsed.json"))
quads = P["quads"]
J = {int(k): v for k, v in P["arrays"]["j"].items() if isinstance(v, int)}
O_ = {int(k): v for k, v in P["arrays"]["o"].items() if isinstance(v, int)}
S_ = {int(k): v for k, v in P["arrays"]["s"].items() if isinstance(v, int)}
B_ = {int(k): v for k, v in P["arrays"]["b"].items() if isinstance(v, int)}
A_ = {int(k): v for k, v in P["arrays"]["A"].items() if isinstance(v, int)}
T_ = {int(k): v for k, v in P["arrays"]["t"].items() if isinstance(v, int)}
U_ = {int(k): v for k, v in P["arrays"]["u"].items() if isinstance(v, int)}

# verify steady arrays vs executed quads (D column = j[p])
mism = 0
for p, D in quads[:100000]:
    if J.get(p) != D:
        mism += 1
print("steady-vs-executed mismatch in 100k:", mism)

slot_ops = defaultdict(Counter)
for p, D in quads:
    slot_ops[p][D] += 1
print("distinct executed slots:", len(slot_ops))
print("per-slot executed op:")
for p in sorted(slot_ops):
    c = slot_ops[p]
    tops = ", ".join("%d x%d" % (op, n) for op, n in c.most_common(2))
    print("  %3d: %s" % (p, tops))

# successor graph
NXT = {}
MULTI = defaultdict(set)
for k in range(len(quads) - 1):
    a, b = quads[k][0], quads[k + 1][0]
    if a in NXT and NXT[a] != b:
        MULTI[a].add(b)
    NXT[a] = b
print("\nmulti-edges (branch/dispatch points):")
for a in sorted(MULTI):
    print("  %3d -> %s" % (a, sorted(MULTI[a])))

# dispatch slot = the one with many out-edges
print("\nslot 332 op:", J.get(332), "out-edges:", len(MULTI.get(332, [])))
# the state sequence after the dispatch
disp = [a for a in MULTI if len(MULTI[a]) > 4]
print("dispatch slots:", disp)
seq = []
prev = None
for p, D in quads[:20000]:
    if prev is not None and prev in disp:
        seq.append(p)
    prev = p
print("state sequence (first 32):", seq[:32])
print("state counter:", Counter(seq).most_common(24))
