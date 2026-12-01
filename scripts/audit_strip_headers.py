#!/usr/bin/env python3
"""audit_strip_headers.py -- for every _devirt file whose ONLY gate errors
are comment lines, strip the full-line comments, re-verify with luau-ast,
and report.  Files with other errors are left untouched (queue items).
"""
import os
import re
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
BIN = REPO + "/bin/luau-ast"
AUDIT = "/tmp/audit_full.txt"


def parse_audit():
    fails = {}
    cur = None
    for ln in open(AUDIT, encoding="latin-1"):
        ln = ln.rstrip("\n")
        m = re.match(r"^(PASS|FAIL)\s+\[\s*(\w+)\]\s+(.*)$", ln)
        if m:
            cur = m.group(3).strip()
            fails.setdefault(cur, [])
            continue
        em = re.match(r"\s+ERROR (\w+) line \d+", ln)
        if em and cur:
            fails[cur].append(em.group(1))
    return fails


def main():
    fails = parse_audit()
    fixed = []
    skipped = []
    for path, errs in sorted(fails.items()):
        if not errs or any(e != "comment" for e in errs):
            skipped.append((path, errs[:3]))
            continue
        src = open(path, encoding="latin-1").read()
        out = [ln for ln in src.split("\n")
               if not ln.lstrip().startswith("--")]
        new = "\n".join(out)
        open(path, "w", encoding="latin-1", newline="\n").write(new)
        r = subprocess.run([BIN, path], capture_output=True, timeout=120)
        ok = r.returncode == 0
        fixed.append((path, ok))
        print(("OK  " if ok else "BAD ") + path)
    print(f"\nfixed: {len(fixed)} ({sum(1 for _, ok in fixed if ok)} syntax-ok)"
          f"  skipped(queue): {len(skipped)}")
    for path, errs in skipped:
        print("  QUEUE", path, errs)


if __name__ == "__main__":
    main()
