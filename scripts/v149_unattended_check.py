#!/usr/bin/env python3
"""UNATTENDED v14.9 validation: one command per sample, no intervention.

Stage 1: run probe until the deob'd VM payload is loadstring'd and captured
         (max 115s). Verdict DEOB-OK.
Stage 2: run probe until 'vm finished ok=true' (bounded boot + deserialize +
         entry return) (max 285s). Verdict BOOT-OK.

PASS = both stages pass with byte-exact deob chunk written.

Usage: python3 scripts/v149_unattended_check.py <stem> [--fresh]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v149", "runs")
OUTD = os.path.join(REPO, "work", "v149", "deob_out")
SDIR = os.path.join(REPO, "samples", "v14_9")
EVID = os.path.join(REPO, "work", "v149", "run_evidence")
BIN = os.path.join(REPO, "bin", "luau")
MARKER = "\x01@LOADSTRING_SRC@\x01"


def run_probe(probe, secs):
    try:
        p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=secs)
        return p.returncode, p.stdout
    except subprocess.TimeoutExpired as e:
        return -1, e.stdout or b""


def main():
    stem = sys.argv[1]
    fresh = "--fresh" in sys.argv
    sample = os.path.join(SDIR, stem + ".lua")
    probe = os.path.join(RUNS, f"probe_{stem}.luau")
    ssize = os.path.getsize(sample)
    os.makedirs(EVID, exist_ok=True)
    if not os.path.exists(probe):
        env = dict(os.environ, V149_RETURN_RESULTS="1")
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"),
             sample, probe, "probe"], capture_output=True, text=True, env=env)
        if r.returncode != 0:
            print(f"VERDICT {stem}: FAIL(make-runner): {r.stderr[:200]}")
            return 1

    # ---- stage 1: deob capture
    rc, out = run_probe(probe, 115)
    t = out.decode("utf8", "surrogateescape")
    loads = re.findall(r"\[runner\] loadstring#(\d+) type=(\w+) len=(-?\d+) name=(.*?) ok=(\w+)", t)
    chunks = []
    i = 0
    while True:
        j = t.find(MARKER, i)
        if j < 0:
            break
        p2 = j + len(MARKER)
        a = t.index("@", p2); n = int(t[p2:a])
        b2 = t.index("@", a + 1); ln = int(t[a + 1:b2])
        chunks.append((n, ln, t[b2 + 2:b2 + 2 + ln])); i = b2 + 2 + ln  # skip \1 sep
    good = [(n, ln, s) for (n, ln, s) in chunks if ln != ssize and ln > 1000]
    if not good:
        print(f"VERDICT {stem}: FAIL(deob): no deob chunk; loads={loads}")
        return 1
    n, ln, src = good[-1]
    outp = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(src)
    print(f"stage1 DEOB-OK: {len(src)}B loadstring#{n} (rc={rc})")

    # ---- stage 2: boot completion
    rc2, out2 = run_probe(probe, 285)
    t2 = out2.decode("utf8", "surrogateescape")
    fin = [l for l in t2.splitlines() if "vm finished" in l]
    tots = [l for l in t2.splitlines() if "TOTAL" in l]
    ev = os.path.join(EVID, f"{stem}_unattended.txt")
    with open(ev, "w", encoding="utf8") as f:
        f.write(f"v14.9 UNATTENDED VALIDATION: {stem}\n")
        f.write(f"stage1 deob: {len(src)}B loadstring#{n}\n")
        f.write(f"stage2 rc={rc2}\nvm finished: {fin[0] if fin else 'NOT REACHED'}\n")
        f.write(f"TOTAL heartbeats: {len(tots)}\n")
        for l in tots[-2:]:
            f.write("  " + l[:150] + "\n")
    if fin and "ok=true" in fin[0]:
        print(f"stage2 BOOT-OK: {fin[0]}")
        print(f"VERDICT {stem}: PASS (deob {len(src)}B + boot ok, unattended)")
        return 0
    print(f"stage2 BOOT-unfinished after 285s (hb={len(tots)})")
    print(f"VERDICT {stem}: PARTIAL (deob OK, boot not reached)")
    return 2


if __name__ == "__main__":
    sys.exit(main())
