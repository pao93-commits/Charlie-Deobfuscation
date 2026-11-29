#!/usr/bin/env python3
"""One-shot Luraph sample processor (generic v13.x/v14.x; env dirs): run probe (timeout-bounded), extract the
deob'd VM payload chunk, write lifecycle record. Idempotent.

Usage: python3 scripts/v149_process_sample.py <sample_stem> <run_seconds>
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VER = os.environ.get("V13X", "v13_8_1")
RUNS = os.path.join(REPO, "work", VER, "runs")
OUTD = os.path.join(REPO, "work", VER, "deob_out")
SDIR = os.path.join(REPO, "samples", VER)
STREAMD = os.path.join(REPO, "work", "v149", "sandbox_streams")
BIN = os.path.join(REPO, "bin", "luau")
MARKER = "\x01@LOADSTRING_SRC@\x01"


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    sample = os.path.join(SDIR, stem + ".lua")
    probe = os.path.join(RUNS, f"probe_{stem}.luau")
    outtxt = os.path.join(RUNS, f"{stem}_r1.txt")
    if not os.path.exists(probe):
        env = dict(os.environ, V149_RETURN_RESULTS="1")
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"),
             sample, probe, "probe"], capture_output=True, text=True, env=env)
        if r.returncode != 0:
            print("MAKE FAIL:", r.stderr[:300]); return 1
    if not os.path.exists(outtxt) or os.environ.get("FORCE_RERUN") == "1":
        try:
            p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=secs)
            out = p.stdout; rc = p.returncode
        except subprocess.TimeoutExpired as e:
            out = e.stdout or b""; rc = -1
        with open(outtxt, "wb") as f:
            f.write(out)
        print(f"run rc={rc} bytes={len(out)}")
    t = open(outtxt, encoding="utf8", errors="surrogateescape").read()
    loads = re.findall(r"\[runner\] loadstring#(\d+) type=(\w+) len=(-?\d+) name=(.*?) ok=(\w+)", t)
    print("loadstrings:", loads)
    ssize = os.path.getsize(sample)
    chunks = []
    i = 0
    while True:
        j = t.find(MARKER, i)
        if j < 0:
            break
        p2 = j + len(MARKER)
        a = t.index("@", p2); n = int(t[p2:a])
        b2 = t.index("@", a + 1); ln = int(t[a + 1:b2])
        src = t[b2 + 2:b2 + 2 + ln]  # skip the \1 separator after the last @
        chunks.append((n, ln, src)); i = b2 + 2 + ln
    good = [(n, ln, s) for (n, ln, s) in chunks if ln != ssize and ln > 1000]
    if not good:
        print("NO DEOB CHUNK YET")
        return 2
    n, ln, src = good[-1]
    outp = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(src)
    print(f"WROTE {outp} ({len(src)}B loadstring#{n})")
    print("TAIL:", repr(src[-80:]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
