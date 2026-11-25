#!/usr/bin/env python3
"""v15_make_minrun.py -- build the minimal native-speed runner for a v15.0
sample: native Luau globals (no envlog engine), loadstring wrapped to capture
the deobfuscated VM payload source.

Usage: v15_make_minrun.py <sample.lua> <outdir>
Output: <outdir>/minrun.luau
"""
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TPL = os.path.join(REPO, "scripts", "v15_minrun_template.luau")


def main():
    sample, outdir = sys.argv[1], sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    with open(sample, encoding="latin1") as f:
        src = f.read()
    with open(TPL, encoding="latin1") as f:
        tpl = f.read()
    # pick a long-bracket level not present in the sample: the longest run
    # of '=' adjacent to any bracket (open or close), plus one
    import re as _re
    runs = [len(m.group(0)) - 1 for m in _re.finditer(r"\[=*\[|\]=*\]", src)]
    level = (max(runs) + 1) if runs else 0
    open_eq, close_eq = "[" + "=" * level + "[", "]" + "=" * level + "]"
    out = tpl.replace("SAMPLE_SRC", open_eq + src + close_eq)
    path = os.path.join(outdir, "minrun.luau")
    with open(path, "w", encoding="latin1") as f:
        f.write(out)
    print(f"minrun -> {path} ({len(out)} bytes)")


if __name__ == "__main__":
    main()
