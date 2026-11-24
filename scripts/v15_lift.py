#!/usr/bin/env python3
"""v15_lift.py -- lift the executed v15.0 payload trace back to readable Luau.

Input: the successful pump log (payload-phase ARR trace + VMT post dump with
memoized z constants) + the extracted dispatch arms (semantics) + control map.

Method:
 1. parse payload-phase ARR rows -> fetch list (pc, reads, writes)
 2. track the dispatch mode through switch ops
 3. for each fetch: substitute traced operand values into the arm's AST and
    render Luau statements
 4. emit the program with control flow reconstructed from switches/jumps

Usage: v15_lift.py <pumplog> <arms.json> <control.json> <out.luau> [out.json]
"""
import json
import re
import sys
import os
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_control import load_ast

MARKERS = {
    43: {"j": [0, 15, 27]},
    15: {"j": [9, 10, 14, 32, 56, 66]},
    40: {"V": [26, 56, 59, 80, 83, 84, 85]},
    86: {"V": [6, 13, 23, 31, 73, 86]},
}
SWEEP_OPS = {43: 4, 15: 23, 40: 47, 86: 5}
SWITCH_OPS = {43: lambda op: op >= 34 and op != 35, 15: lambda op: op == 3,
              40: lambda op: op == 79, 86: lambda op: False}
RET_OPS = {43: {35}, 15: set(), 40: set(), 86: set()}


SWITCH_OPS = {43: lambda op: op >= 34 and op != 35, 15: lambda op: op == 3,
              40: lambda op: op == 79, 86: lambda op: False}


def parse_payload_trace(log_path):
    """stateful parse: split fetches on the opcode-field read of the CURRENT
    dispatch mode (a12 for 43/15, a10 for 40/86); track mode through switches"""
    data = open(log_path, "rb").read().decode("latin1")
    lines = data.split("\n")
    cidx = next(i for i, l in enumerate(lines) if "C done" in l)
    pidx = next(i for i, l in enumerate(lines) if "PAYLOAD" in l)
    fetches = []
    cur = None
    mode = 43
    for l in lines[cidx:pidx]:
        if not l.startswith("\0ARR\0"):
            continue
        m = re.match(r"a(\d+) (r|w) (.+?) (.+)$", l.split("\0")[2])
        if not m:
            continue
        a, rw, k, v = int(m.group(1)), m.group(2), m.group(3), m.group(4)
        try:
            idx = int(k[1:]) if k.startswith("n") else int(k)
        except ValueError:
            continue
        try:
            val = int(float(v[1:])) if v.startswith("n") else None
        except ValueError:
            val = None
        opfield = 12 if mode in (43, 15) else 10
        if a == opfield and rw == "r" and idx is not None:
            if cur:
                # determine the dispatched op of the previous fetch
                if cur["pc"] is not None:
                    fmode = cur["mode"]
                    op = cur["jfetch"] if fmode in (43, 15) else cur["reads"].get((10, cur["pc"]))
                    if SWITCH_OPS.get(fmode, lambda o: False)(op):
                        # mode switch: h-field read at this fetch
                        hf = 14 if fmode in (43, 15) else 12
                        nm = cur["reads"].get((hf, cur["pc"]))
                        if nm is not None:
                            mode = nm
                        else:
                            mode = fmode
            if cur is not None:
                fetches.append(cur)
            cur = {"pc": idx, "jfetch": val, "op": None, "mode": mode,
                   "reads": {}, "writes": [], "reads_list": []}
        elif cur is None:
            # leading rows before the first opcode read: attach to a synthetic
            # fetch at the entry
            cur = {"pc": None, "jfetch": None, "op": None, "mode": mode,
                   "reads": {}, "writes": [], "reads_list": []}
            if rw == "r":
                cur["reads"][(a, idx)] = val
                cur["reads_list"].append((a, idx, val))
            else:
                cur["writes"].append((a, idx, val))
            continue
        else:
            if rw == "r":
                cur["reads"][(a, idx)] = val
                cur["reads_list"].append((a, idx, val))
            else:
                cur["writes"].append((a, idx, val))
    if cur:
        fetches.append(cur)
    fetches = [f for f in fetches if f["pc"] is not None]
    for f in fetches:
        f["op"] = f["jfetch"] if f["mode"] in (43, 15) else f["reads"].get((10, f["pc"]))
    return fetches


def parse_vmt(log_path, tag="post"):
    arrays = {}
    cur_key = None
    in_tag = False
    data = open(log_path, "rb").read().decode("latin1")
    for line in data.split("\n"):
        if line.startswith("\0VMSTATE\0" + tag):
            in_tag = True
            continue
        if in_tag and line.startswith("\0VMSTATE\0end-" + tag):
            break
        if not in_tag:
            continue
        if line.startswith("\0VMT\0key="):
            body = line.split("\0")[2] if line.count("\0") >= 2 else line[len("\0VMT\0"):]
            kvs = dict(p.split("=", 1) for p in body.split(" ") if "=" in p)
            try:
                cur_key = int(kvs.get("key", "0"))
            except ValueError:
                cur_key = None
            continue
        if line.startswith("\0VMTROW\0") and cur_key is not None:
            body = line[len("\0VMTROW\0"):]
            d = arrays.setdefault(cur_key, {})
            for it in body.split(";"):
                k, _, v = it.partition(":")
                try:
                    if v.startswith("n"):
                        d[int(k)] = int(float(v[1:]))
                    else:
                        d[int(k)] = v
                except ValueError:
                    d[int(k)] = v
    return arrays


def track_modes(fetches):
    """assign a mode to each fetch; returns list of (pc, mode, op)"""
    out = []
    mode = 43
    for f in fetches:
        pc = f["pc"]
        # mode-40/86 fetch the opcode from V; 43/15 from j
        opv = f["reads"].get((10, pc))
        jv = f["jfetch"]
        # determine the opcode actually dispatched: for modes 43/15 it is the
        # j-fetch value (possibly after a self-decrypt); for 40/86 the V read
        op = jv if mode in (43, 15) else opv
        out.append([pc, mode, op])
        # switch detection happens after the lifter interprets the op
    return out


def main():
    log_path, arms_path, control_path, out_path = sys.argv[1:5]
    fetches = parse_payload_trace(log_path)
    vmt = parse_vmt(log_path, "post")
    zvals = vmt.get(9, {})
    arms = json.load(open(arms_path))["arms"]
    arm_by = {}
    for a in arms:
        arm_by[(a["mode"], a["marker"])] = a
    # full per-op arm index: rebuild chains -> op via control map
    control = json.load(open(control_path))
    # arms keyed by (mode, first-stmt-location) from the extraction; match ops
    # via control.json's per-op presence is indirect -- instead re-derive:
    # the lifter renders SEMANTICS from the arm AST; the (mode, op)->arm map
    # comes from the arms.json markers (self-decrypts) and for normal ops we
    # render from the tree directly via v15_control's arm walker
    import v15_control as vc
    root = vc.load_ast("/tmp/v15_beauty.json")
    fn = root["body"][0]["values"][0]["body"]
    mode_arms = {}
    for st in fn["body"]:
        if st.get("type") != "AstStatIf":
            continue
        c = st["condition"]
        if c.get("op") != "CompareEq":
            continue
        m = int(c["right"].get("value"))
        for chain, stmts in vc.arm_stmts_of(st):
            op = vc.marker_of_chain(chain)
            if op is None:
                continue
            key = (m, op)
            if key not in mode_arms:
                mode_arms[key] = stmts
    print(f"mode-op arms indexed: {len(mode_arms)}")

    seq = [[f["pc"], f["mode"], f["op"]] for f in fetches]
    print(f"fetches: {len(fetches)}")
    json.dump({"seq": seq, "z": {str(k): v for k, v in zvals.items()},
               "fetches": [{"pc": f["pc"], "j": f["jfetch"],
                            "reads": [[a, k, v] for (a, k), v in f["reads"].items()],
                            "writes": [[a, k, v] for a, k, v in f["writes"]],
                            "reads_list": [[a, k, v] for a, k, v in f["reads_list"]]}
                           for f in fetches]},
              open(out_path + ".json", "w"), indent=1)
    print(f"wrote {out_path}.json")


if __name__ == "__main__":
    main()
