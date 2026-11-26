#!/usr/bin/env python3
"""v150_scan_globals.py -- for each v15.0 sample: find the machine-table call
(largest AstExprTable arg), then list table items that READ globals
(AstExprIndexName over AstExprGlobal / AstExprSymbol global) at construction
time. These reads must resolve in the sandbox env or construction dies.
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SAMPLES = os.path.join(REPO, "samples", "v15_0")


def find_machine(a):
    best = [None, -1]

    def scan(x):
        if isinstance(x, dict):
            if x.get("type") == "AstExprCall" and x.get("args"):
                a0 = x["args"][0]
                if isinstance(a0, dict) and a0.get("type") == "AstExprTable":
                    n = len(a0.get("items", []))
                    if n > best[1]:
                        best[0], best[1] = x, n
            for v in x.values():
                scan(v)
        elif isinstance(x, list):
            for v in x:
                scan(v)
    scan(a)
    return best[0], best[1]


def global_reads(tbl):
    """collect global-name reads inside table items (value expressions)."""
    out = []

    def scan(x):
        if isinstance(x, dict):
            t = x.get("type")
            if t == "AstExprIndexName" and x.get("expr", {}).get("type") == "AstExprGlobal":
                out.append((x["expr"].get("global"), x.get("index")))
            elif t == "AstExprGlobal":
                out.append((x.get("global"), None))
            for k, v in x.items():
                if k in ("location",):
                    continue
                scan(v)
        elif isinstance(x, list):
            for v in x:
                scan(v)
    for it in tbl.get("items", []):
        scan(it.get("value"))
    return out


def main():
    stems = sorted(f[:-4] for f in os.listdir(SAMPLES) if f.endswith(".lua"))
    for stem in stems:
        sample = os.path.join(SAMPLES, stem + ".lua")
        cache = os.path.join(REPO, "work", "v150", "runs", stem, "sample_ast.json")
        if os.path.exists(cache):
            a = json.load(open(cache, encoding="latin1"))
        else:
            r = subprocess.run([os.path.join(REPO, "bin", "luau-ast"), sample],
                               capture_output=True, text=True)
            if r.returncode != 0:
                print(stem, "AST-FAIL", flush=True)
                continue
            a = json.loads(r.stdout)
        sm, n = find_machine(a)
        if sm is None:
            print(stem, "no machine table", flush=True)
            continue
        reads = global_reads(sm["args"][0])
        tail_loc = sm["location"].split(" - ")[1]
        l, c = map(int, tail_loc.split(","))
        lines = open(sample, encoding="latin1").read().split("\n")
        tail = lines[l - 1][c:c + 40] if l - 1 < len(lines) else "?"
        print(f"{stem} items={n} global_reads={reads} chain_tail={tail!r}", flush=True)


if __name__ == "__main__":
    main()
