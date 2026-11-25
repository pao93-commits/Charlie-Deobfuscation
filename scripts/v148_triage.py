#!/usr/bin/env python3
"""Fast triage for v14.8 samples: generate probe, run briefly, classify.

Usage: python3 scripts/v147_triage.py <sample>... [--timeout N]
Classification:
  DECOMP family : probe emitted DecompressBuffer markers (zstd parts capturable)
  SELFDECODING  : probe completed, no markers (arithmetic-decoder family)
  VM-JUNK       : timed out mid-run (VM dispatch junk loop)
  PARSE-FAIL    : sample failed to load
"""
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v148", "runs")
MAKE = os.path.join(REPO, "scripts", "v148_make_runner.py")
MARK = b"\x01@PROBE_DECOMPRESS_BUFFER@\x01"


def classify(sample, timeout):
    name = os.path.basename(sample).replace("sample_v148_", "").replace(".lua", "")
    probe = os.path.join(RUNS, f"probe_{name}.luau")
    r = subprocess.run(
        [sys.executable, MAKE, sample, probe, "probe"], capture_output=True, text=True
    )
    if r.returncode != 0:
        return name, "MAKE-FAIL", r.stderr[:200]
    try:
        p = subprocess.run(
            [os.path.join(REPO, "bin", "luau"), probe],
            capture_output=True,
            timeout=timeout,
        )
        rc, out = p.returncode, p.stdout
    except subprocess.TimeoutExpired as e:
        rc, out = -1, e.stdout or b""
    n_marks = out.count(MARK)
    if n_marks > 0:
        fam = f"DECOMP({n_marks})"
    elif rc == 0:
        fam = "SELFDECODING"
    else:
        fam = "VM-JUNK/TIMEOUT"
    tail = out[-200:].decode("utf8", "replace").replace("\n", " | ")
    return name, fam, tail


def main():
    args = sys.argv[1:]
    timeout = 45
    files = []
    for a in args:
        if a.startswith("--timeout="):
            timeout = int(a.split("=")[1])
        else:
            files.append(a)
    for s in files:
        name, fam, tail = classify(s, timeout)
        print(f"{name}: {fam} :: {tail[-150:]}")


if __name__ == "__main__":
    main()
