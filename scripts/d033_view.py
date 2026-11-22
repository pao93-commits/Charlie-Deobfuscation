#!/usr/bin/env python3
"""d033_view.py -- print a byte-range slice of a (single-line) obfuscated file,
optionally splitting at semicolons for readability.
Usage: d033_view.py <file> <start> <len> [--semi]"""
import sys

path = sys.argv[1]
start = int(sys.argv[2])
length = int(sys.argv[3])
data = open(path, encoding="utf-8", errors="replace").read()
seg = data[start:start + length]
if "--semi" in sys.argv:
    seg = seg.replace(";", ";\n")
print(f"[file={path} len={len(data)} slice={start}:{start+length}]")
print(seg)
