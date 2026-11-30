#!/usr/bin/env python3
"""syncheck.py -- STRICT syntax check for Luau output files.

bin/luau-ast rc==0 does NOT guarantee an error-free parse (Luau's parser
recovers silently and still emits JSON, e.g. for `tbl9odel] = ...` in a
shipped artifact).  This wrapper bakes the target path into a tiny Luau
script that loadstrings (compiles) the target WITHOUT running it, so any
recoverable parse error is reported.

Usage: python3 scripts/syncheck.py <file.luau> [more files...]
Exit 0 = all clean; 1 = any failure (details on stdout).
"""
import os
import subprocess
import sys
import tempfile

REPO = "/home/z/my-project/Charlie-Deobfuscation"
LUAU = os.path.join(REPO, "bin", "luau")

def _long_bracket(src):
    """Pick a long-bracket level not present in the source."""
    lvl = 0
    while ("=" * (lvl + 1)) in _re_bracket_levels(src):
        lvl += 1
    return lvl


def _re_bracket_levels(src):
    import re
    return set(re.findall(r"\](=*)\]", src))


def check(path):
    try:
        src = open(path, "rb").read().decode("latin-1")
    except Exception as e:
        return False, f"cannot read: {e}"
    lvl = _long_bracket(src)
    op = "[" + "=" * (lvl + 1) + "["
    cl = "]" + "=" * (lvl + 1) + "]"
    wrap = ("local fn, err = loadstring(" + op + "\n" + src + "\n" + cl
            + ", \"@target\")\n"
            + "if fn then print(\"SYNCHK-OK\") "
            + "else print(\"SYNCHK-FAIL \" .. tostring(err)) end\n")
    fd, wpath = tempfile.mkstemp(suffix=".luau")
    os.write(fd, wrap.encode())
    os.close(fd)
    try:
        r = subprocess.run([LUAU, wpath], capture_output=True,
                           text=True, timeout=120)
        out = (r.stdout or "") + (r.stderr or "")
        if "SYNCHK-OK" in out:
            return True, ""
        for ln in out.split("\n"):
            if "SYNCHK-FAIL" in ln:
                return False, ln.strip()
        return False, out.strip()[:200]
    finally:
        os.unlink(wpath)


def main():
    bad = 0
    for p in sys.argv[1:]:
        ok, msg = check(p)
        print(("OK   " if ok else "FAIL ") + p + ("  " + msg if msg else ""))
        if not ok:
            bad += 1
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
