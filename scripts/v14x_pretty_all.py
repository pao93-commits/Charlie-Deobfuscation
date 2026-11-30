#!/usr/bin/env python3
"""Generate pretty renders for every deob chunk in a corpus deob_out dir.

Usage: python3 scripts/v14x_pretty_all.py <work_dir> [timeout_per_file]
Writes <stem>_deob_pretty.lua next to the chunk; prints a PASS/FAIL line.
"""
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    wdir = sys.argv[1]
    tmo = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    outd = os.path.join(REPO, "work", wdir, "deob_out")
    ok = fail = 0
    for f in sorted(os.listdir(outd)):
        if not f.endswith("_deob_chunk.lua"):
            continue
        stem = f[: -len("_deob_chunk.lua")]
        pretty = os.path.join(outd, f"{stem}_deob_pretty.lua")
        if os.path.exists(pretty) and os.path.getsize(pretty) > 0:
            ok += 1
            continue
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "beautify.py"),
             os.path.join(outd, f), pretty],
            capture_output=True, timeout=tmo)
        if r.returncode == 0 and os.path.getsize(pretty) > 0:
            ok += 1
            print(f"PRETTY-OK {stem[:12]} ({os.path.getsize(pretty)}B)")
        else:
            fail += 1
            print(f"PRETTY-FAIL {stem[:12]}: "
                  f"{(r.stderr or b'').decode('utf8', 'replace')[:150]}")
    print(f"RESULT pretty {ok}/{ok + fail}")


if __name__ == "__main__":
    main()
