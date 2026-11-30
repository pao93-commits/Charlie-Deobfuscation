#!/usr/bin/env python3
"""v151_family_scan.py -- structural scan of all v15.1 samples (no execution).
Classifies each sample: entry op name, loadstring count, buffer usage, table
shape. Fast-DECODE RULE: this is static analysis only, must be instant."""
import re
import sys
from pathlib import Path

DIR = Path("/home/z/my-project/Charlie-Deobfuscation/samples/v15_1")


def scan(stem):
    src = (DIR / f"{stem}.lua").read_text(errors="replace")
    info = {
        "len": len(src),
        "loadstring": src.count("loadstring"),
        "buffer": src.count("buffer"),
        "bit32": src.count("bit32"),
        "gsub": src.count("string.gsub"),
        "entry": None,
        "nfuncs": len(re.findall(r"\bfunction\b", src)),
        "setmetatable": src.count("setmetatable"),
    }
    m = re.search(r"\}\,\{\}\)\:(\w+)\(\)", src[-500:])
    if m:
        info["entry"] = m.group(1)
    else:
        m = re.search(r"\:(\w+)\(\)\(\.\.\.\)", src)
        info["entry"] = m.group(1) if m else "?"
    # named VM functions (upper-ish random names)
    named = re.findall(r"(\w{1,3})=function\(", src)
    info["named_fns"] = len(set(named))
    # string-table style (["k"]="v")?
    info["strtab"] = ('["' in src[-3000:]) or ('["' in src[:4000])
    return info


if __name__ == "__main__":
    for f in sorted(DIR.glob("*.lua")):
        stem = f.stem
        i = scan(stem)
        print(f"{stem[:12]}  len={i['len']:>8} entry=:{i['entry']}  "
              f"ls={i['loadstring']} buf={i['buffer']} bit32={i['bit32']} "
              f"gsub={i['gsub']} funcs={i['nfuncs']} named={i['named_fns']} "
              f"setmt={i['setmetatable']}")
