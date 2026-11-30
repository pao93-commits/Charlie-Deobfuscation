#!/usr/bin/env python3
"""corpus_polish.py -- bring every shipped output to the quality bar:
strip toolchain comment banners into sibling .report.txt files, fold
single-use temporaries, keep everything luau-ast verified.

Usage: python3 scripts/corpus_polish.py FILE... [--dry-run]
"""
import argparse
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AST = os.path.join(REPO, "bin", "luau-ast")
sys.path.insert(0, os.path.join(REPO, "scripts"))
import fold_pass  # noqa: E402


def ast_ok(path):
    try:
        r = subprocess.run([AST, path], capture_output=True, timeout=120)
        return r.returncode == 0 and r.stdout.lstrip().startswith(b"{")
    except Exception:
        return False


def is_toolchain_comment(line):
    s = line.strip()
    if not s.startswith("--"):
        return False
    # fold.py markers are consumed elsewhere; everything else = toolchain
    if s.startswith("--@"):
        return False
    return True


def strip_trailing_comments(lines):
    """Remove trailing toolchain comments (string-aware, e.g. the
    `--> buffer.create(...) [stub: ...]` annotations)."""
    out = []
    for ln in lines:
        masked = fold_pass.strip_strings(ln)
        idx = masked.find("--")
        if idx > 0 and "--" not in ln[:idx]:
            head = ln[:idx].rstrip()
            if head:
                out.append(head)
        else:
            out.append(ln)
    return out


def polish(path, dry=False):
    # evidence policy: files that did not parse BEFORE polishing stay
    # untouched (they are committed round evidence, not deliverables)
    if not ast_ok(path):
        return "skip (pre-existing ast fail, evidence kept as-is)"
    text = open(path, encoding="utf-8", errors="replace").read()
    lines = text.split("\n")
    banners = [l for l in lines if is_toolchain_comment(l)]
    if not banners and "--" not in "".join(lines[:3]):
        pass
    body = [l for l in lines if not is_toolchain_comment(l)]
    body = strip_trailing_comments(body)
    body = [l for l in body if l.strip()]
    if body == [l for l in lines if l.strip()]:
        changed = False
    else:
        changed = True
    # fold (ast-guarded: on parse failure keep the banner-stripped body)
    stripped = list(body)
    body, n_inline, rounds = fold_pass.fold_file(body)
    folded = n_inline > 0
    with open("/tmp/_polish_trial.luau", "w", encoding="utf-8") as f:
        f.write("\n".join(body))
    if not ast_ok("/tmp/_polish_trial.luau"):
        body = stripped
        n_inline = 0
        folded = False
    changed = changed or folded
    if not changed:
        return None
    if dry:
        return "would polish: %d banner lines, %d inlines" % (len(banners), n_inline)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(body).rstrip("\n") + "\n")
    if banners:
        rp = re.sub(r"\.(devirt|deobf)\.luau$", ".report.txt", path)
        if rp == path:
            rp = path + ".report.txt"
        header = "" if not os.path.exists(rp) else "\n\n"
        with open(rp, "a", encoding="utf-8") as f:
            f.write(header + "== toolchain banner lines moved out of %s ==\n" %
                    os.path.basename(path))
            f.write("\n".join(banners) + "\n")
    if not ast_ok(path):
        return "POLISHED BUT AST-FAIL: %s" % path
    return "polished: %d banner lines -> report, %d inlines" % (len(banners), n_inline)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("paths", nargs="+")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    files = []
    for p in a.paths:
        if os.path.isdir(p):
            for root, _d, fns in os.walk(p):
                for fn in fns:
                    if fn.endswith(".luau"):
                        files.append(os.path.join(root, fn))
        else:
            files.append(p)
    for fp in sorted(files):
        if not os.path.isfile(fp):
            continue
        try:
            r = polish(fp, a.dry_run)
        except Exception as ex:
            r = "ERROR: %s" % ex
        if r:
            print("%s: %s" % (os.path.basename(fp), r))


if __name__ == "__main__":
    main()
