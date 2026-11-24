#!/usr/bin/env python3
"""v15_cascade3.py -- full static decryption cascade for the v15.0 stream.

Starting from the replayed post-runtime state (fullstate2.json), iterates:
  1. pending block-decrypt sweeps (op-field per mode: m43 j==4, m15 j==23,
     m40 V==47, m86 V==5; completion markers j==10/65, V==84/66)
  2. pending self-decrypt arms (21 mechanically extracted arms, validated
     against runtime oracle events) triggered by mode-specific markers:
     m43 j in {0,15,27}; m15 j in {9,10,14,32,56,66};
     m40 V in {26,56,59,80,83,84,85}; m86 V in {6,13,23,31,73,86}
  3. mode tagging: swept targets inherit the sweep mode; self-decrypted
     slots take the arm mode; explicit tags via modes.json/modes2.json.

Safety: never modifies slots whose final values are known from real runtime
dispatches (oracle), never re-applies completed sweeps.

Usage: v15_cascade3.py <fullstate.json> <arms.json> <realrows.json> <modes.json> <out.json>
"""
import json
import sys
import os
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_arms import ArmEval

M32 = 0xFFFFFFFF
NARR = 18343  # full stream slot count

SWEEPS = {
    43: {"opfield": ("j", 4), "start": "V", "count": "M", "key": "C",
         "marker": ("j", 10), "mode": 43},
    15: {"opfield": ("j", 23), "start": "V", "count": "M", "key": "C",
         "marker": ("j", 65), "mode": 15},
    40: {"opfield": ("V", 47), "start": "M", "count": "C", "key": "j",
         "marker": ("V", 84), "mode": 40},
    86: {"opfield": ("V", 5), "start": "j", "count": "C", "key": "M",
         "marker": ("V", 66), "mode": 86},
}

MARKERS = {
    43: {"j": [0, 15, 27]},
    15: {"j": [9, 10, 14, 32, 56, 66]},
    40: {"V": [26, 56, 59, 80, 83, 84, 85]},
    86: {"V": [6, 13, 23, 31, 73, 86]},
}


class State:
    def __init__(self, j, M, V, C):
        self.a = {"j": j, "M": M, "V": V, "C": C}

    def get(self, name, pc):
        return self.a[name].get(pc, 0)

    def set(self, name, pc, val):
        self.a[name][pc] = int(val) & M32


def load_state(path):
    st = json.load(open(path))
    return State({int(k): v for k, v in st["j"].items()},
                 {int(k): v for k, v in st["M"].items()},
                 {int(k): v for k, v in st["V"].items()},
                 {int(k): v for k, v in st["C"].items()})


def main():
    fullstate, arms_path, real_path, modes_path, out_path = sys.argv[1:6]
    st = load_state(fullstate)
    arms = json.load(open(arms_path))["arms"]
    real = json.load(open(real_path))
    # oracle: slots whose values are final (real dispatch fetch pcs)
    final_slots = {}
    for pcs, vals in real["final"].items():
        final_slots[int(pcs)] = vals
    n = max(st.a["j"])
    print(f"instructions: {n}")

    # mode tags
    mode_of = {}
    for path in (modes_path,):
        p2 = os.path.join(os.path.dirname(fullstate), "modes2.json")
        if os.path.exists(p2):
            for k, v in json.load(open(p2)).items():
                mode_of[int(k)] = v
        if os.path.exists(path):
            for k, v in json.load(open(path)).items():
                mode_of.setdefault(int(k), v)

    # arm lookup
    arm_by = {}
    for a in arms:
        if a["marker"] is not None:
            arm_by.setdefault((a["mode"], a["marker"]), a["id"])
    arm_by[(40, 85)] = next(a["id"] for a in arms if a["id"] == 14)
    arm_evals = {a["id"]: a for a in arms}
    # markers unique across modes (safe to apply on untagged slots)
    all_markers = {}
    for m, spec in MARKERS.items():
        fld, vals = next(iter(spec.items()))
        for v in vals:
            all_markers.setdefault(v, set()).add((m, fld))
    unique_markers = {v: next(iter(s)) for v, s in all_markers.items() if len(s) == 1}
    ambiguous_markers = {v for v, s in all_markers.items() if len(s) > 1}
    print(f"unique markers: {sorted(unique_markers)}, ambiguous: {sorted(ambiguous_markers)}")

    applied_sweeps = 0
    applied_arms = 0
    rejected_final = 0
    changed = True
    rounds = 0
    sweep_log = []
    while changed and rounds < 60:
        changed = False
        rounds += 1
        # --- sweeps ---
        for m, sd in SWEEPS.items():
            fld, opv = sd["opfield"]
            done_fld, done_val = sd["marker"]
            for e in list(range(1, n + 1)):
                cur = st.get(fld, e)
                if cur != opv:
                    continue
                tag = mode_of.get(e)
                if tag is not None and tag != m:
                    continue
                if st.get(done_fld, e) == done_val and done_fld == fld:
                    continue
                if done_fld == fld and st.get(done_fld, e) == done_val:
                    continue
                start = st.get(sd["start"], e) + 1
                count = st.get(sd["count"], e)
                key = st.get(sd["key"], e)
                # sanity
                if count <= 0 or count > NARR or start < 1 or start + count - 1 > NARR + 4096:
                    continue
                # never touch oracle-final slots
                bad = False
                for s2 in range(start, start + count):
                    if s2 in final_slots:
                        bad = True
                        break
                if bad:
                    rejected_final += 1
                    continue
                for q in range(1, count + 1):
                    E2 = (key ^ q) & 127
                    u = start + q - 1
                    for an in ("M", "V", "C", "j"):
                        st.set(an, u, st.get(an, u) ^ E2)
                mf, mv = sd["marker"]
                st.set(mf, e, mv)
                mode_of[e] = m
                applied_sweeps += 1
                changed = True
                sweep_log.append({"round": rounds, "mode": m, "pc": e,
                                  "start": start, "count": count, "key": key})
        # --- self-decrypt arms (mode-gated) ---
        for e in list(range(1, n + 1)):
            if e in final_slots:
                continue
            tag = mode_of.get(e)
            for m, spec in MARKERS.items():
                fld, vals = next(iter(spec.items()))
                cur = st.get(fld, e)
                if cur not in vals:
                    continue
                # gate: explicit tag must match; untagged slots only via
                # unique-across-modes markers
                if tag is not None:
                    if tag != m:
                        continue
                else:
                    if (m, fld) != unique_markers.get(cur):
                        continue
                aid = arm_by.get((m, cur))
                if aid is None:
                    continue
                arm = arm_evals[aid]
                arrs = {nm: dict() for nm in ("M", "V", "C", "j")}
                for nm in ("M", "V", "C", "j"):
                    arrs[nm][e] = st.get(nm, e)
                try:
                    ev = ArmEval(arrs, e)
                    for s in arm["stmts"]:
                        ev.exec_stmt(s)
                except Exception:
                    continue
                if not ev.writes:
                    continue
                wset = {(a, k) for a, k, v in ev.writes}
                if not {"M", "V", "C", "j"} <= {a for a, k in wset}:
                    continue
                if any(k != e for a, k in wset):
                    continue
                bad = False
                for a, k, v in ev.writes:
                    if k in final_slots:
                        bad = True
                        break
                if bad:
                    rejected_final += 1
                    continue
                for a, k, v in ev.writes:
                    st.set(a, k, v)
                mode_of[e] = m
                applied_arms += 1
                changed = True
    # --- report ---
    j = st.a["j"]
    stuck = [e for e in range(1, n + 1) if j.get(e, 0) > 200]
    print(f"rounds: {rounds}")
    print(f"sweeps applied: {applied_sweeps}, self-decrypts: {applied_arms}, oracle-rejected: {rejected_final}")
    print(f"stuck (j>200): {len(stuck)} / {n}")
    ops = Counter(j.get(e) for e in range(1, n + 1))
    print("top ops:", ops.most_common(18))
    json.dump({"j": {str(k): v for k, v in st.a["j"].items()},
               "M": {str(k): v for k, v in st.a["M"].items()},
               "V": {str(k): v for k, v in st.a["V"].items()},
               "C": {str(k): v for k, v in st.a["C"].items()},
               "modes": {str(k): v for k, v in mode_of.items()},
               "sweeps": sweep_log}, open(out_path, "w"))
    print(f"wrote {out_path}")


if __name__ == "__main__":
    main()
