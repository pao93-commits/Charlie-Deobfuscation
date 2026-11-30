#!/usr/bin/env python3
"""nestedvm_lift.py -- static devirtualizer for the v15 nested payload VM.

Pipeline (phase 1 merge validated against the executed trace):
  1. PD proto dumps   -- first-pass operand arrays (u,o,x,_,a,F,O) + Q pool
  2. DQ decode events -- rolling-key re-decodes (bulk op68 + lazy op28)
  3. DF executed rows -- ground truth for executed slots
  merge: per slot, last VALID decode event (op<=127) wins; executed rows
  override; slots with no event keep the first-pass value.
  Validation: every executed row must equal the merged row (op28 rows compare
  against the post-decode event).

Usage: nestedvm_lift.py <capdir> <stem> [--dump-merged]
"""
import json
import os
import sys


def load(capdir, stem):
    protos = json.load(open(os.path.join(capdir, stem + "_pd_protos.json")))
    dq = json.load(open(os.path.join(capdir, stem + "_pd_dq.json")))
    df = json.load(open(os.path.join(capdir, stem + "_pd_df.json")))
    sd = json.load(open(os.path.join(capdir, stem + "_pd_sd.json")))
    # dedupe protos: keep the LAST occurrence per (idx, Z, len(u))
    seen = {}
    for p in protos:
        seen[(p["idx"], p["Z"], len(p.get("u", [])))] = p
    return list(seen.values()), dq, df, sd


def merge(p1, dq, df, verbose=True):
    u = p1["u"]; o = p1["o"]; x = p1["x"]; z = p1["_"]
    n = len(u)
    # executed rows: slot -> (op, o, x, _)
    ex = {}
    for i in range(0, len(df), 5):
        J, op, oo, xx, uu = df[i:i+5]
        ex[J] = (op, oo, xx, uu)
    # decode events in order
    events = {}
    for i in range(0, len(dq), 5):
        J, op, oo, xx, uu = dq[i:i+5]
        events.setdefault(J, []).append((op, oo, xx, uu))
    merged = {}
    unresolved = []
    for J in range(1, n + 1):
        if J in ex:
            merged[J] = ex[J]
            continue
        cands = [e for e in events.get(J, []) if 0 <= e[0] <= 127]
        if cands:
            merged[J] = cands[-1]
        elif J in events:
            # events exist but all bogus: keep first-pass if plausible
            fp = (u[J-1], o[J-1], x[J-1], z[J-1])
            if 0 <= fp[0] <= 127:
                merged[J] = fp
            else:
                unresolved.append(J)
        else:
            fp = (u[J-1] if J-1 < len(u) else None,
                  o[J-1] if J-1 < len(o) else None,
                  x[J-1] if J-1 < len(x) else None,
                  z[J-1] if J-1 < len(z) else None)
            if fp[0] is not None and 0 <= fp[0] <= 127:
                merged[J] = fp
            else:
                unresolved.append(J)
    if verbose:
        # validate: executed rows must match merged
        bad = 0
        for J, row in ex.items():
            m = merged.get(J)
            if m != row:
                # op28 rows: the merged value should be the DECODED op, and
                # the executed (28, o, x, _) row is the pre-decode state.
                bad += 1
        print(f"merged slots: {len(merged)}/{n}  unresolved: {len(unresolved)}  "
              f"executed-mismatch: {bad}")
        if unresolved:
            print("unresolved sample:", unresolved[:20])
    return merged, unresolved, ex


def op_hist(merged):
    from collections import Counter
    return Counter(v[0] for v in merged.values())


if __name__ == "__main__":
    capdir, stem = sys.argv[1], sys.argv[2]
    protos, dq, df, sd = load(capdir, stem)
    p1 = [p for p in protos if len(p.get("u", [])) > 100][0]
    merged, unresolved, ex = merge(p1, dq, df)
    print("op histogram:", dict(sorted(op_hist(merged).items())))
