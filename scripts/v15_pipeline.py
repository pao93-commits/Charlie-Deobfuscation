#!/usr/bin/env python3
"""v15_pipeline.py -- end-to-end deobfuscation pipeline for one v15.0 sample.

Steps: AST -> pump round 0 (trace) -> stateful fetch parse -> junk-cutoff
cleanstate -> cascade4 -> pump injection -> PAYLOAD ok=true check -> lift.

Usage: v15_pipeline.py <sample.lua> <outdir> [name]
"""
import json
import os
import re
import subprocess
import sys
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_lift import parse_payload_trace, parse_vmt

REPO = "/home/z/my-project/Charlie-Deobfuscation"
LUAU = os.path.join(REPO, "bin", "luau")
ARMS = os.path.join(REPO, "work", "v150", "5ae", "arms.json")
CONTROL = os.path.join(REPO, "work", "v150", "5ae", "control.json")
BEAUTY = os.path.join(REPO, "work", "l2", "v150", "5ae_vm_beauty.luau")

SWITCH_OPS = {43: lambda op: op >= 34 and op != 35, 15: lambda op: op == 3,
              40: lambda op: op == 79, 86: lambda op: False}


def plausible(f):
    """is this fetch a real dispatch (not junk)?"""
    op = f.get("op")
    if op is None:
        return False
    if not isinstance(op, int):
        return False
    return 0 <= op <= 127


def run(cmd, timeout=600):
    return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, cwd=REPO)


def main():
    sample, outdir = sys.argv[1], sys.argv[2]
    name = sys.argv[3] if len(sys.argv) > 3 else os.path.basename(sample)[:8]
    os.makedirs(outdir, exist_ok=True)
    # 1. AST
    ast_path = os.path.join(outdir, f"{name}_ast.json")
    r = run([os.path.join(REPO, "bin", "luau-ast"), sample])
    open(ast_path, "w").write(r.stdout)
    print(f"[1] AST: {len(r.stdout)} bytes")
    # 2. pump round 0
    harness0 = os.path.join(outdir, f"{name}_harness0.luau")
    r = run(["python3", "scripts/v15_make_pump.py", sample, ast_path, outdir, "4000000"])
    src = open(os.path.join(outdir, "harness_pump.luau")).read()
    open(harness0, "w").write(src)
    log0 = os.path.join(outdir, f"{name}_r0.log")
    with open(log0, "wb") as lf:
        try:
            subprocess.run([LUAU, harness0], stdout=lf, stderr=subprocess.STDOUT,
                           timeout=900, cwd=REPO)
        except subprocess.TimeoutExpired:
            print("    round-0 timed out (partial log kept)")
    data = open(log0, "rb").read().decode("latin1")
    ok = re.search(r"\0PAYLOAD\0 ok=(\w+)", data)
    print(f"[2] round-0: PAYLOAD ok={ok.group(1) if ok else '?'}")
    # 3. fetch parse + cutoff
    fetches = parse_payload_trace(log0)
    print(f"[3] fetches: {len(fetches)}, modes: {Counter(f['mode'] for f in fetches)}")
    # find the junk boundary: last index such that fetches[i] plausible and
    # the run of implausible fetches after it is long (>=8)
    cutoff = len(fetches)
    run_bad = 0
    for i in range(len(fetches) - 1, -1, -1):
        if plausible(fetches[i]):
            if run_bad >= 8:
                cutoff = i + 1
            break
        run_bad += 1
    else:
        cutoff = len(fetches)
    if run_bad < 8:
        cutoff = len(fetches)
    print(f"    junk cutoff: fetches[{cutoff}:] implausible ({run_bad} tail fetches)")
    # last write row of the cutoff fetch: replay writes fetch-by-fetch
    arrays = parse_vmt(log0, "pre")
    for f in fetches[:cutoff]:
        for a, k, v in f["writes"]:
            arr = {10: 10, 11: 11, 12: 12, 14: 14}.get(a)
            if arr is not None:
                try:
                    arrays[arr][k] = int(v)
                except (TypeError, ValueError):
                    pass
    st = {"j": {str(k): v for k, v in arrays[12].items()},
          "M": {str(k): v for k, v in arrays[14].items()},
          "V": {str(k): v for k, v in arrays[10].items()},
          "C": {str(k): v for k, v in arrays[11].items()}}
    clean = os.path.join(outdir, f"{name}_cleanstate.json")
    json.dump(st, open(clean, "w"))
    stuck = sum(1 for v in st["j"].values() if v > 200)
    print(f"    cleanstate: {len(st['j'])} slots, stuck={stuck}")
    # 4. oracle realrows for cascade4: final map from plausible fetches
    final = {}
    for f in fetches[:cutoff]:
        if not plausible(f):
            continue
        vals = final.setdefault(f["pc"], {"j": f.get("jfetch"), "M": None, "V": None, "C": None})
        for (a, k), v in f["reads"].items():
            nm = {10: "V", 11: "C", 12: "j", 14: "M"}.get(a)
            if nm and k == f["pc"] and vals[nm] is None:
                vals[nm] = v
    realp = os.path.join(outdir, f"{name}_realrows.json")
    json.dump({"final": {str(k): v for k, v in final.items()}, "sd_events": []},
              open(realp, "w"))
    # 5. cascade4
    casc = os.path.join(outdir, f"{name}_cascade4.json")
    r = run(["python3", "scripts/v15_cascade4.py", clean, ARMS, realp, casc, "300"], timeout=600)
    print(r.stdout.strip().split("\n")[-3] if r.stdout else r.stderr[-200:])
    # 6. pump with injection
    harness1 = os.path.join(outdir, f"{name}_harness1.luau")
    run(["python3", "scripts/v15_make_pump.py", sample, ast_path, outdir, "4000000", casc])
    src = open(os.path.join(outdir, "harness_pump.luau")).read()
    open(harness1, "w").write(src)
    log1 = os.path.join(outdir, f"{name}_pump.log")
    with open(log1, "wb") as lf:
        try:
            subprocess.run([LUAU, harness1], stdout=lf, stderr=subprocess.STDOUT,
                           timeout=900, cwd=REPO)
        except subprocess.TimeoutExpired:
            print("    pump timed out")
    data = open(log1, "rb").read().decode("latin1")
    ok = re.search(r"\0PAYLOAD\0 ok=(\w+)", data)
    print(f"[6] pump: PAYLOAD ok={ok.group(1) if ok else '?'}")
    if ok and ok.group(1) == "true":
        # 7. lift
        liftj = os.path.join(outdir, f"{name}_lift.json")
        run(["python3", "scripts/v15_lift.py", log1, ARMS, CONTROL, os.path.join(outdir, f"{name}_lift")])
        r = run(["python3", "scripts/v15_render.py", liftj, BEAUTY,
                 os.path.join(outdir, f"decomp_{name}.luau")])
        print(r.stdout.strip()[-120:])
        print(f"[7] lifted -> {outdir}/decomp_{name}.luau")
    else:
        print("    payload did not complete; inspect logs")
    json.dump({"sample": sample, "name": name,
               "round0_ok": ok.group(1) if ok else None},
              open(os.path.join(outdir, f"{name}_pipeline.json"), "w"))


if __name__ == "__main__":
    main()
