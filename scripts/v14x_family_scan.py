#!/usr/bin/env python3
"""v14x static family scan (no execution, instant -- FAST-DECODE RULE).

Classifies every sample in samples/<DIRNAME>/ by structural fingerprint:
  banner   : protected/generated header line
  tail     : last 120 chars collapsed whitespace (shape evidence)
  shape    : one of A-G (v151 boot harness taxonomy) + B-VM subtypes
  loads    : loadstring occurrence count
  entry    : detected entry name if any

Usage: python3 scripts/v14x_family_scan.py <samples_dirname>
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def classify(src: str):
    info = {"entry": None}
    mb = re.search(r"--\s*This file was (protected|generated) using Luraph", src)
    info["banner"] = mb.group(1) if mb else None
    info["loads"] = len(re.findall(r"\bloadstring\b|\bload\b\s*\(", src))
    info["buffer"] = src.count("buffer.")
    info["setmt"] = src.count("setmetatable")
    info["funcs"] = len(re.findall(r"\bfunction\b", src))
    tail = re.sub(r"\s+", " ", src[-160:]).strip()
    info["tail"] = tail[-110:]
    # shape detection (v151 boot harness taxonomy A-G)
    if re.search(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$", src):
        info["shape"] = "A/B inline setmetatable VM"
        m = re.search(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$", src)
        info["entry"] = m.group(1)
    elif re.search(r"\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "C chain-call"
        m = re.search(r"\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src)
        info["entry"] = m.group(1)
    elif re.search(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "D entry+varargs"
        m = re.search(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src)
        info["entry"] = m.group(1)
    elif "return(function(" in src[:300] and \
            re.search(r"\}\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "E wrapped-fn VM (drop trailing (...))"
    elif re.search(r"\)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "F loader chain end)()(...)"
    elif re.search(r",\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "G plain-script tail"
    elif re.search(r"return\s*\(\s*\{[\s\S]*?\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$", src):
        info["shape"] = "B table-literal VM"
        m = re.search(r"return\s*\(\s*\{[\s\S]*?\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$", src)
        info["entry"] = m.group(1)
    elif re.search(r"return\s*\(\s*\{[\s\S]*\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src):
        info["shape"] = "B2 table-literal chain-call VM"
        m = re.search(r"\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$", src)
        info["entry"] = m.group(1)
    else:
        info["shape"] = "?"
        info["entry"] = None
    return info


def main():
    d = os.path.join(REPO, "samples", sys.argv[1] if len(sys.argv) > 1 else "v14_1")
    shapes = {}
    for f in sorted(os.listdir(d)):
        if not f.endswith(".lua"):
            continue
        raw = open(os.path.join(d, f), "rb").read()
        src = raw.decode("utf8", "surrogateescape")
        i = classify(src)
        shapes.setdefault(i["shape"], []).append(f[:-4])
        print(f"{f[:-4][:14]}  {len(raw):>8}B  banner={i['banner'] or '-'} "
              f"loads={i['loads']} buf={i['buffer']} funcs={i['funcs']} "
              f"shape={i['shape']} entry=:{i['entry'] or '-'}")
        if i["shape"] == "?":
            print(f"    TAIL: {i['tail']}")
    print("\n== shape summary ==")
    for s, lst in sorted(shapes.items()):
        print(f"  {s}: {len(lst)}")


if __name__ == "__main__":
    main()
