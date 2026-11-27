#!/usr/bin/env python3
"""v151 Family B capture: the inline-VM samples (no loadstring, entry :rH()(...))
already ARE the VM source class that Family A decodes to. The deob artifact =
sample body with the Luraph banner comment stripped (readable VM source).
Also baselines a quiet unmodified run for boot evidence.

Usage: python3 scripts/v151_capture_family_b.py <stem>
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "runs")
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "deob_out")
SDIR = os.path.join(REPO, "samples", os.environ.get("V15X", "v15_1"))
BIN = os.path.join(REPO, "bin", "luau")


def main():
    stem = sys.argv[1]
    sample = os.path.join(SDIR, stem + ".lua")
    raw = open(sample, encoding="utf8", errors="surrogateescape").read()
    # strip the banner comment line(s): '-- This file was protected using ...'
    lines = raw.split("\n")
    body_start = 0
    for i, ln in enumerate(lines[:5]):
        if re.match(r"^-- This file was (protected|generated) using Luraph", ln):
            body_start = i + 1
        elif ln.strip() == "" and body_start == i:
            body_start = i + 1
    body = "\n".join(lines[body_start:])
    os.makedirs(RUNS, exist_ok=True)
    os.makedirs(OUTD, exist_ok=True)
    outp = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(body)
    print(f"WROTE {outp} ({len(body)}B, banner stripped, "
          f"entry tail: {body[-40:]!r})")
    # quiet baseline run (bounded): confirms fast boot + program-phase stop
    runner = os.path.join(RUNS, f"quiet_{stem}.luau")
    if not os.path.exists(runner):
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v151_make_quiet_runner.py"),
             sample, runner], capture_output=True, text=True)
        print(r.stdout.strip()[:120])
    outtxt = os.path.join(RUNS, f"{stem}_quiet1.txt")
    if not os.path.exists(outtxt) or os.environ.get("FORCE_RERUN") == "1":
        try:
            p = subprocess.run([BIN, "--codegen", runner], capture_output=True,
                               timeout=100)
            out = p.stdout; rc = p.returncode
        except subprocess.TimeoutExpired as e:
            out = e.stdout or b""; rc = -1
        with open(outtxt, "wb") as f:
            f.write(out)
        t = out.decode("utf8", "surrogateescape")
        status = [l for l in t.splitlines() if l.startswith("OUTER-DONE")]
        print(f"quiet run rc={rc}: {status[-1][:120] if status else 'no status'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
