#!/usr/bin/env python3
"""v15_validate_arms.py -- validate the extracted self-decrypt arms against
the runtime oracle events from the capture disassembly.

For each oracle sd event (pc, op, pre, post): find the arm for (mode?, op),
run it over the pre state, compare writes to post.

Mode attribution for oracle events: the runtime executed 43 -> 15 -> 40; we
try the arm in ALL modes that have a matching marker and report any that
reproduces the event exactly.

Usage: v15_validate_arms.py <arms.json> <realrows.json>
"""
import json
import sys
sys.path.insert(0, "scripts")
from v15_arms import ArmEval

ARRS = ("M", "V", "C", "j")


def main():
    arms_path, real_path = sys.argv[1], sys.argv[2]
    arms = json.load(open(arms_path))["arms"]
    real = json.load(open(real_path))
    events = real["sd_events"]
    # marker -> arm index
    by_marker = {}
    for a in arms:
        if a["marker"] is not None:
            by_marker.setdefault((a["mode"], a["marker"]), a["id"])
    # manual override: arm 14 covers markers 84 and 85 (not(o~=85) branch)
    arm14 = next(a for a in arms if a["id"] == 14)
    by_marker[(40, 85)] = 14
    print("markers:", sorted(f"{m}/{k}" for (m, k) in by_marker))

    ok = bad = skipped = 0
    for ev in events:
        op = ev["op"]
        pre = ev["pre"]
        post = ev["post"]
        if ev.get("pre", {}).get("M") is None and ev.get("pre", {}).get("V") is None:
            skipped += 1
            continue
        cands = [aid for (m, k), aid in by_marker.items() if k == op]
        if not cands:
            print(f"pc={ev['pc']} op={op}: no arm with this marker")
            bad += 1
            continue
        matched = False
        for aid in cands:
            arm = next(a for a in arms if a["id"] == aid)
            pc = ev["pc"]
            arrs = {
                "M": {pc: pre["M"]} if pre.get("M") is not None else {},
                "V": {pc: pre["V"]} if pre.get("V") is not None else {},
                "C": {pc: pre["C"]} if pre.get("C") is not None else {},
                "j": {pc: op},
            }
            try:
                ev2 = ArmEval(arrs, pc)
                for s in arm["stmts"]:
                    ev2.exec_stmt(s)
            except Exception as ex:
                print(f"pc={pc} op={op} arm{aid}: ERROR {ex}")
                continue
            got = {}
            for a2, k2, v2 in ev2.writes:
                got.setdefault(a2, {})[k2] = v2
            # compare: writes at the pc for each array vs post
            good = True
            for n in ARRS:
                w = got.get(n, {}).get(pc)
                exp = post.get(n)
                if w != exp:
                    good = False
                    print(f"pc={pc} op={op} arm{aid} mode={arm['mode']}: {n} got={w} want={exp}")
            if good:
                print(f"pc={pc} op={op} arm{aid} mode={arm['mode']}: MATCH")
                matched = True
                ok += 1
                break
        if not matched:
            bad += 1
    print(f"validated: {ok}, failed: {bad}, skipped: {skipped}")


if __name__ == "__main__":
    main()
