#!/usr/bin/env python3
"""batch_stateclean.py -- apply v15_stateclean + fold_pass to every devirt
output in samples/ that still has residue; verify each with bin/luau-ast."""
import os
import re
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
sys.path.insert(0, REPO + "/scripts")
import v15_stateclean as sc
import fold_pass

targets = []
for base, _, files in os.walk(REPO + "/samples"):
    for fn in files:
        if (fn.endswith(".devirt.luau") or fn.endswith("_devirt.lua")) \
                and "raw" not in fn:
            targets.append(os.path.join(base, fn))

AST = REPO + "/bin/luau-ast"


def ast_ok(path):
    r = subprocess.run([AST, path], capture_output=True, timeout=120)
    return r.returncode == 0 and r.stdout.lstrip().startswith(b"{")


changed, clean = [], []
for path in sorted(targets):
    text = open(path, encoding="utf-8").read()
    final, ok, report = sc.clean_text(text, 8, verbose=False)
    lines = final.split("\n")
    flines, n_inline, rounds = fold_pass.fold_file(lines)
    final2 = "\n".join(flines).rstrip("\n") + "\n"
    total = sum(r[1] + r[2] + r[3] + r[4] for r in report)
    ok2 = ast_ok("/dev/null") if False else None
    if final2 != text:
        with open("/tmp/_bsc_check.luau", "w") as f:
            f.write(final2)
        good = ast_ok("/tmp/_bsc_check.luau")
        if good:
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(final2)
            changed.append((os.path.relpath(path, REPO), total, n_inline))
        else:
            changed.append((os.path.relpath(path, REPO), "SKIPPED-AST-FAIL", 0))
    else:
        clean.append(os.path.relpath(path, REPO))

print("=== changed ===")
for c in changed:
    print(" ", c)
print(f"=== already clean: {len(clean)} ===")
for c in clean:
    print(" ", c)
