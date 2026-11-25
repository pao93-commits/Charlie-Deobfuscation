#!/usr/bin/env python3
"""v14.9 raw family scan: head/tail fingerprints of each sample.

Classifies decoded-VM (gsub+loadstring bootstrap) vs direct-VM (VM table +
entry call baked in) vs other, purely from raw bytes -- no execution.
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDIR = os.path.join(REPO, "samples", "v14_9")


def scan(path):
    with open(path, "rb") as f:
        head = f.read(1200)
        f.seek(max(0, os.path.getsize(path) - 1200))
        tail = f.read()
    size = os.path.getsize(path)
    h = head.decode("utf8", "replace")
    t = tail.decode("utf8", "replace")
    fam = "?"
    if "protected using Luraph" in h:
        m = re.search(r"v14\.(\d)", h)
        ver = f"v14.{m.group(1)}" if m else "?"
    else:
        ver = "no-banner"
    # decoded-VM signature: loadstring + gsub decode bootstrap near head
    dec = ("loadstring" in h[:900] and ("gsub" in h[:600] or "byte" in h[:600]))
    # direct-VM signature: chain-call tail }) : X ( ) ( ... )
    chain = re.search(r"\}\)\s*:\s*(\w+)\s*\(\)\s*\(", t)
    loadstr_ret = bool(re.search(r"\bb\s*\(\s*\w", h)) and dec
    if chain and not dec:
        fam = f"direct-VM(entry={chain.group(1)})"
    elif dec:
        fam = "decoded-VM"
    elif chain:
        fam = f"chain-tail(entry={chain.group(1)})"
    else:
        fam = "other"
    # tail shape
    tsnip = " ".join(t[-220:].split())
    return size, ver, fam, tsnip


def main():
    files = sorted(os.listdir(SDIR))
    print(f"{len(files)} samples in {SDIR}\n")
    for fn in files:
        size, ver, fam, tsnip = scan(os.path.join(SDIR, fn))
        print(f"== {fn}  {size}B  {ver}  {fam}")
        print(f"   tail: ...{tsnip[-180:]}")


if __name__ == "__main__":
    main()
