#!/usr/bin/env python3
"""v15_extract_fns.py -- extract member function source fragments verbatim
from a v15.x sample using luau-ast char-span locations.

Usage: v15_extract_fns.py <sample.lua> <ast.json> <outdir>
Writes <outdir>/<name>.luau for every function member + a members.json index.
"""
import json
import os
import sys


def extract(sample_path, ast_path, outdir):
    os.makedirs(outdir, exist_ok=True)
    with open(sample_path, encoding="latin1") as f:
        lines = f.read().split("\n")
    a = json.load(open(ast_path))
    e = a["root"]["body"][0]["list"][0]
    sm = e["func"]["func"]["expr"]
    t0 = sm["args"][0]
    index = {}
    for it in t0["items"]:
        k = it.get("key")
        v = it.get("value")
        if k is None:
            continue
        if k.get("type") == "AstExprConstantString":
            name = k["value"]
        elif k.get("type") == "AstExprConstantNumber":
            name = "slot%d" % int(k["value"])
        else:
            continue
        if not isinstance(v, dict):
            continue
        if v.get("type") == "AstExprFunction":
            index[name] = v.get("location")
        else:
            index[name] = {"type": v.get("type")}
    fns = {}
    for name, loc in index.items():
        if isinstance(loc, str) and " - " in loc:
            span = loc.split(" - ")
            start, end = span[0], span[1]
            sl, sc = start.split(",")
            el, ec = end.split(",")
            sl, sc, el, ec = int(sl), int(sc), int(el), int(ec)
            # luau-ast locations for this build: 0-based line, 0-based col
            # (the header comment occupies ast-line 0/1; the code line is 2)
            line = lines[sl]
            frag = line[sc:ec]
            fns[name] = {"loc": loc, "start": [sl, sc], "end": [el, ec], "len": len(frag)}
            with open(os.path.join(outdir, f"{name}.luau"), "w", encoding="latin1") as f:
                f.write(frag)
    with open(os.path.join(outdir, "members.json"), "w") as f:
        json.dump(index, f, indent=1)
    print(f"extracted {len(fns)} function fragments -> {outdir}")
    return fns


if __name__ == "__main__":
    extract(sys.argv[1], sys.argv[2], sys.argv[3])
