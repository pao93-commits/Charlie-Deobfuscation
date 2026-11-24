#!/usr/bin/env python3
"""v15_cascade4.py -- greedy scored decryption cascade for the v15.0 stream.

Each round, every pending sweep candidate is scored by applying it to a copy:
  score = (# stuck slots in range that become clean) - (# clean slots that
          become stuck) - penalty for overwriting oracle-final slots
The best-scoring sweep is applied for real; repeat. Self-decrypt arms are
scored the same way per slot. This resolves sweep ordering and filters false
candidates empirically.

Usage: v15_cascade4.py <state.json> <arms.json> <realrows.json> <out.json> [max_steps]
"""
import json
import sys
import os
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_arms import ArmEval

M32 = 0xFFFFFFFF
NARR = 4239

SWEEPS = {
    43: {"opfield": ("j", 4), "start": "V", "count": "M", "key": "C", "marker": ("j", 10)},
    15: {"opfield": ("j", 23), "start": "V", "count": "M", "key": "C", "marker": ("j", 65)},
    40: {"opfield": ("V", 47), "start": "M", "count": "C", "key": "j", "marker": ("V", 84)},
    86: {"opfield": ("V", 5), "start": "j", "count": "C", "key": "M", "marker": ("V", 66)},
}

MARKERS = {
    43: {"j": [0, 15, 27]},
    15: {"j": [9, 10, 14, 32, 56, 66]},
    40: {"V": [26, 56, 59, 80, 83, 84, 85]},
    86: {"V": [6, 13, 23, 31, 73, 86]},
}


class St:
    def __init__(self, j, M, V, C):
        self.a = {"j": dict(j), "M": dict(M), "V": dict(V), "C": dict(C)}

    def copy(self):
        s = St({}, {}, {}, {})
        s.a = {k: dict(v) for k, v in self.a.items()}
        return s

    def get(self, n, pc):
        return self.a[n].get(pc, 0)

    def set(self, n, pc, v):
        self.a[n][pc] = int(v) & M32

    def sweep(self, mode, pc):
        sd = SWEEPS[mode]
        start = self.get(sd["start"], pc) + 1
        count = self.get(sd["count"], pc)
        key = self.get(sd["key"], pc)
        for q in range(1, count + 1):
            E2 = (key ^ q) & 127
            u = start + q - 1
            for an in ("M", "V", "C", "j"):
                self.set(an, u, self.get(an, u) ^ E2)
        mf, mv = sd["marker"]
        self.set(mf, pc, mv)
        return (start, count, key)


def load(path):
    st = json.load(open(path))
    return St({int(k): v for k, v in st["j"].items()},
              {int(k): v for k, v in st["M"].items()},
              {int(k): v for k, v in st["V"].items()},
              {int(k): v for k, v in st["C"].items()})


def main():
    state_path, arms_path, real_path, out_path = sys.argv[1:5]
    max_steps = int(sys.argv[5]) if len(sys.argv) > 5 else 400
    st = load(state_path)
    arms = json.load(open(arms_path))["arms"]
    real = json.load(open(real_path))
    final_slots = set(int(k) for k in real.get("final", {}))
    arm_by = {}
    for a in arms:
        if a["marker"] is not None:
            arm_by.setdefault((a["mode"], a["marker"]), a)
    for a in arms:
        if a["id"] == 14:
            arm_by[(40, 85)] = a

    def stuck_count(s):
        return sum(1 for e in range(1, NARR + 1) if s.get("j", e) > 200)

    print(f"start stuck: {stuck_count(st)}")
    log = []
    for step in range(max_steps):
        # gather candidates
        cands = []
        for m, sd in SWEEPS.items():
            fld, opv = sd["opfield"]
            mf, mv = sd["marker"]
            for e in range(1, NARR + 1):
                if st.get(fld, e) != opv:
                    continue
                if st.get(mf, e) == mv:
                    continue
                start = st.get(sd["start"], e) + 1
                count = st.get(sd["count"], e)
                key = st.get(sd["key"], e)
                if count <= 0 or count > 4239 or start < 1 or start + count - 1 > 8478:
                    continue
                cands.append(("sweep", m, e, start, count, key))
        for m, spec in MARKERS.items():
            fld, vals = next(iter(spec.items()))
            for e in range(1, NARR + 1):
                if e in final_slots:
                    continue
                cur = st.get(fld, e)
                if cur not in vals:
                    continue
                arm = arm_by.get((m, cur))
                if arm is None:
                    continue
                arrs = {nm: {e: st.get(nm, e)} for nm in ("M", "V", "C", "j")}
                try:
                    ev = ArmEval(arrs, e)
                    for s in arm["stmts"]:
                        ev.exec_stmt(s)
                except Exception:
                    continue
                wset = {(a, k) for a, k, v in ev.writes}
                if not {"M", "V", "C", "j"} <= {a for a, k in wset} or any(k != e for a, k in wset):
                    continue
                cands.append(("arm", m, e, ev.writes, 0, 0))
        if not cands:
            print("no candidates left")
            break
        # score each candidate on a copy
        best = None
        for cd in cands:
            trial = st.copy()
            if cd[0] == "sweep":
                _, m, e, start, count, key = cd
                if any(u in final_slots for u in range(start, start + count)):
                    continue
                trial.sweep(m, e)
                rng = range(start, start + count)
            else:
                _, m, e, writes, _, _ = cd
                if any(k in final_slots for a, k, v in writes):
                    continue
                for a, k, v in writes:
                    trial.set(a, k, v)
                rng = [e]
            newly_clean = sum(1 for u in rng if st.get("j", u) > 200 and trial.get("j", u) <= 200)
            newly_stuck = sum(1 for u in rng if st.get("j", u) <= 200 and trial.get("j", u) > 200)
            score = newly_clean - 3 * newly_stuck
            if best is None or score > best[0]:
                best = (score, cd, trial)
        if best is None or best[0] <= 0:
            print(f"step {step}: no positive-scoring candidate; stopping")
            break
        score, cd, trial = best
        st = trial
        desc = f"{cd[0]} m{cd[1]} pc={cd[2]}" + (f" range {cd[3]}..{cd[3]+cd[4]-1}" if cd[0] == 'sweep' else "")
        log.append({"step": step, "score": score, "desc": desc})
        if step % 10 == 0 or score >= 50:
            print(f"step {step}: score={score} {desc} stuck={stuck_count(st)}")
    final_stuck = stuck_count(st)
    print(f"final stuck: {final_stuck}")
    ops = Counter(st.get("j", e) for e in range(1, NARR + 1))
    print("top ops:", ops.most_common(15))
    json.dump({"j": {str(k): v for k, v in st.a["j"].items()},
               "M": {str(k): v for k, v in st.a["M"].items()},
               "V": {str(k): v for k, v in st.a["V"].items()},
               "C": {str(k): v for k, v in st.a["C"].items()},
               "log": log}, open(out_path, "w"))
    print(f"wrote {out_path}")


if __name__ == "__main__":
    main()
