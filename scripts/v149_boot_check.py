#!/usr/bin/env python3
"""Boot-completion check for v14.9 samples: run the probe long enough to reach
the 'vm finished ok=true' milestone (bounded VM boot + deserialize + entry
return), record evidence. Writes work/v149/run_evidence/<stem>_vm_run.txt.

Usage: python3 scripts/v149_boot_check.py <stem> <run_seconds>
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v149", "runs")
EVID = os.path.join(REPO, "work", "v149", "run_evidence")
BIN = os.path.join(REPO, "bin", "luau")


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    os.makedirs(EVID, exist_ok=True)
    probe = os.path.join(RUNS, f"probe_{stem}.luau")
    ev = os.path.join(EVID, f"{stem}_vm_run.txt")
    try:
        p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=secs)
        out = p.stdout; rc = p.returncode
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""; rc = -1
    t = out.decode("utf8", "surrogateescape")
    lines = t.splitlines()
    fin = [l for l in lines if "vm finished" in l]
    calls = [l for l in lines if "[runner] vm-calls:" in l]
    tots = [l for l in lines if "TOTAL" in l]
    with open(ev, "w", encoding="utf8") as f:
        f.write(f"v14.9 boot check: {stem}\nrun_seconds={secs} rc={rc}\n\n")
        f.write("vm finished lines:\n" + "\n".join(fin) + "\n\n")
        f.write("vm-calls summary:\n" + "\n".join(calls) + "\n\n")
        f.write(f"TOTAL heartbeats: {len(tots)}\n")
        for l in tots[:2] + tots[-3:]:
            f.write("  " + l[:160] + "\n")
        f.write("\nlast 12 lines:\n")
        for l in lines[-12:]:
            f.write("  " + l[:180] + "\n")
    print(f"{stem}: rc={rc} vm_finished={'YES' if fin else 'NO'} "
          f"total_hb={len(tots)} evidence={ev}")
    if fin:
        print("  " + fin[0][:150])


if __name__ == "__main__":
    main()
