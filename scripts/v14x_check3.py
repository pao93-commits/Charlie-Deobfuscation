#!/usr/bin/env python3
"""One 3-3-3 batch: capture + boot + integrity R1-R8 + pretty render for 3 stems.

Usage: python3 scripts/v14x_check3.py <samples_dirname> <work_dirname> <stem1> [stem2] [stem3]
Env-driven scripts are invoked with V15X=<samples_dirname>, V15XWORK=<work_dirname>.
Exit 0 iff every stem passes integrity R1-R8.
"""
import importlib.util
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault("V15X", sys.argv[1] if len(sys.argv) > 1 else "v15_1")
os.environ.setdefault("V15XWORK", sys.argv[2] if len(sys.argv) > 2 else "v151")

spec = importlib.util.spec_from_file_location(
    "v151ic", os.path.join(REPO, "scripts", "v151_integrity_check.py"))
v151ic = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v151ic)


def main():
    sdir, wdir = sys.argv[1], sys.argv[2]
    stems = sys.argv[3:]
    r = subprocess.run([sys.executable, os.path.join(REPO, "scripts", "v14x_batch3.py"),
                        sdir, wdir, *stems], capture_output=True, text=True,
                       timeout=520)
    print(r.stdout.strip()[-600:])
    if r.returncode != 0:
        print("BATCH-DRIVER rc", r.returncode)
    all_ok = True
    for s in stems:
        res = v151ic.check(s)
        ok = all(res["rules"].values())
        bad = [k for k, v in res["rules"].items() if not v]
        fam = res.get("family")
        eng = res.get("syntax_engine")
        print(f"INTEG {s[:12]} fam={fam} size={res['size']} "
              f"{'PASS' if ok else 'FAIL:' + ','.join(bad)} engine={eng}")
        all_ok = all_ok and ok
        if ok:
            pr = subprocess.run([sys.executable, os.path.join(REPO, "scripts", "v14x_pretty_all.py"),
                                 wdir], capture_output=True, text=True, timeout=520)
            line = [ln for ln in pr.stdout.splitlines()
                    if ln.startswith("PRETTY") and s[:12] in ln]
            if line:
                print(line[0])
    print("BATCH-RESULT:", "PASS" if all_ok else "FAIL")
    sys.exit(0 if all_ok else 1)


if __name__ == "__main__":
    main()
