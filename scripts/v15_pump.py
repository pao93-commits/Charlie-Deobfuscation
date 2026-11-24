#!/usr/bin/env python3
"""v15_pump.py -- lift-pump driver for a v15.0 sample.

Alternates static decryption (v15_cascade3) and native re-runs with the
decrypted stream injected (v15_make_pump harness) until the stream fully
decrypts. Each native round is ground truth: the VMT post dump captures the
full post-run state; real dispatch rows extend the oracle.

Usage: v15_pump.py <sample.lua> <ast.json> <outdir> [rounds]
Requires: work dir with cascade3 state from a prior fullstate build
(fullstate2.json) or produces it from scratch via boot+capture replay.
"""
import json
import os
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
LUAU = os.path.join(REPO, "bin", "luau")


def sh(cmd, timeout=240):
    return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, cwd=REPO)


def parse_vmt_post(log_path):
    """extract the VMT post dump arrays (10/11/12/14) as {pc: val}"""
    arrays = {10: {}, 11: {}, 12: {}, 14: {}}
    in_post = False
    cur_key = None
    with open(log_path, "rb") as f:
        data = f.read().decode("latin1")
    for line in data.split("\n"):
        if line.startswith("\0VMSTATE\0post"):
            in_post = True
            continue
        if in_post and line.startswith("\0VMSTATE\0end-post"):
            break
        if not in_post:
            continue
        if line.startswith("\0VMT\0key="):
            body = line.split("\0")[2] if line.count("\0") >= 2 else line[len("\0VMT\0"):]
            kvs = {}
            for p in body.split(" "):
                if "=" in p:
                    a, b = p.split("=", 1)
                    kvs[a] = b
            try:
                cur_key = int(kvs.get("key", "0"))
            except ValueError:
                cur_key = None
            continue
        if line.startswith("\0VMTROW\0") and cur_key in arrays:
            body = line[len("\0VMTROW\0"):]
            for it in body.split(";"):
                k, _, v = it.partition(":")
                try:
                    if v.startswith("n"):
                        arrays[cur_key][int(k)] = int(float(v[1:]))
                except ValueError:
                    pass
    return arrays


def parse_arr_real_rows(log_path):
    """real-dispatch rows (non-sweep) for the oracle final map + ARR writes"""
    import re
    rows = []
    with open(log_path, "rb") as f:
        data = f.read().decode("latin1")
    cidx = data.find("\0C done\0")
    pidx = data.find("\0PAYLOAD\0")
    if cidx < 0 or pidx < 0:
        return [], {}
    seg = data[cidx:pidx]
    for line in seg.split("\n"):
        if not line.startswith("\0ARR\0"):
            continue
        m = re.match(r"a(\d+) (r|w) (.+?) (.+)$", line.split("\0")[2])
        if not m:
            continue
        arr, rw, k, v = int(m.group(1)), m.group(2), m.group(3), m.group(4)
        idx = int(k[1:]) if k.startswith("n") else None
        if idx is None:
            try:
                idx = int(k)
            except ValueError:
                continue
        val = int(float(v[1:])) if v.startswith("n") else None
        rows.append((arr, rw, idx, val))
    # sweep-detection like v15_realrows: group into fetches
    fetches = []
    cur = None
    for arr, rw, idx, val in rows:
        if arr == 12 and rw == "r":
            if cur:
                fetches.append(cur)
            cur = {"pc": idx, "op": val, "reads": [], "writes": []}
        elif cur is not None:
            if rw == "r":
                cur["reads"].append((arr, idx, val))
            else:
                cur["writes"].append((arr, idx, val))
    if cur:
        fetches.append(cur)
    # classify sweeps: >=3 MCV writes sharing one XOR delta <=127 at one slot
    from collections import defaultdict

    def classify(f):
        rd = {}
        for a, k, v in f["reads"]:
            rd[(a, k)] = v
        mcv = []
        for a, k, v in f["writes"]:
            if a in (10, 11, 14):
                pre = rd.get((a, k))
                if pre is not None:
                    mcv.append((a, k, pre, v))
        deltas = defaultdict(list)
        for a, k, pre, v in mcv:
            deltas[pre ^ v].append(k)
        if len(mcv) >= 3 and len(deltas) == 1:
            E = next(iter(deltas))
            us = set(k for _, k, _, _ in mcv)
            if 0 <= E <= 127 and len(us) == 1:
                return True
        return False

    final = {}
    for f in fetches:
        if classify(f):
            continue
        vals = final.setdefault(f["pc"], {"j": f["op"], "M": None, "V": None, "C": None})
        for a, k, v in f["reads"] + f["writes"]:
            name = {10: "V", 11: "C", 12: "j", 14: "M"}.get(a)
            if name and k == f["pc"] and vals[name] is None:
                vals[name] = v
    return fetches, final


def main():
    sample, ast_path, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
    max_rounds = int(sys.argv[4]) if len(sys.argv) > 4 else 6
    os.makedirs(outdir, exist_ok=True)
    state_path = os.path.join(outdir, "pump_state.json")
    # round 0: base state = fullstate2.json if present
    base = os.path.join(outdir, "fullstate2.json")
    if not os.path.exists(base):
        print("ERROR: need fullstate2.json (run v15_fullstate first)")
        return
    subprocess.run(["cp", base, state_path], check=True)

    for rnd in range(max_rounds):
        st = json.load(open(state_path))
        print(f"--- round {rnd}: j>200 = {sum(1 for v in st['j'].values() if v > 200)}")
        # 1. static cascade
        arms_path = os.path.join(outdir, "arms.json")
        real_path = os.path.join(outdir, "realrows.json")
        modes_path = os.path.join(REPO, "work", "v150", "5ae", "modes.json")
        casc = sh(["python3", "scripts/v15_cascade3.py", state_path, arms_path,
                   real_path, modes_path, os.path.join(outdir, f"cascade_r{rnd}.json")],
                  timeout=300)
        print(casc.stdout[-600:])
        if casc.returncode != 0:
            print("cascade failed:", casc.stderr[-300:])
            return
        casc_out = os.path.join(outdir, f"cascade_r{rnd}.json")
        # 2. build pump harness with injection
        hb = sh(["python3", "scripts/v15_make_pump.py", sample, ast_path, outdir,
                 "4000000", casc_out], timeout=120)
        print(hb.stdout.strip())
        harness = os.path.join(outdir, "harness_pump.luau")
        log_path = os.path.join(outdir, f"pump_r{rnd}.log")
        with open(log_path, "wb") as lf:
            try:
                r = subprocess.run([LUAU, harness], stdout=lf, stderr=subprocess.STDOUT,
                                   timeout=600, cwd=REPO)
            except subprocess.TimeoutExpired:
                print("pump run timed out (partial log kept)")
        # 3. parse post state
        arrays = parse_vmt_post(log_path)
        total = sum(len(v) for v in arrays.values())
        print(f"VMT post: {total} slots across 4 arrays")
        if total == 0:
            print("no post state; stopping")
            return
        merged = {"j": {str(k): v for k, v in arrays[12].items()},
                  "M": {str(k): v for k, v in arrays[14].items()},
                  "V": {str(k): v for k, v in arrays[10].items()},
                  "C": {str(k): v for k, v in arrays[11].items()}}
        json.dump(merged, open(state_path, "w"))
        # 4. real rows -> oracle
        fetches, final = parse_arr_real_rows(log_path)
        print(f"round {rnd}: {len(fetches)} fetches, {len(final)} final slots")
        json.dump({"final": {str(k): v for k, v in final.items()}, "sd_events": []},
                  open(real_path, "w"))
        stuck = sum(1 for v in merged["j"].values() if v > 200)
        print(f"round {rnd} done: stuck={stuck}")
        if stuck == 0:
            print("FULLY DECRYPTED")
            break


if __name__ == "__main__":
    main()
