#!/usr/bin/env python3
"""v15_cleanstate.py -- rebuild the VM stream state at the derailment point.

base = the VMT 'pre' dump (payload-start state, from a pump/capture log)
     + replay of the disasm fetch rows' writes up to the junk boundary
       (last real dispatch row index given on the command line)

Usage: v15_cleanstate.py <pumpr0.log> <disasm.txt> <last_real_row> <out.json>
"""
import json
import re
import sys


def parse_vmt_pre(log_path):
    arrays = {10: {}, 11: {}, 12: {}, 14: {}}
    in_pre = False
    cur_key = None
    data = open(log_path, "rb").read().decode("latin1")
    for line in data.split("\n"):
        if line.startswith("\0VMSTATE\0pre"):
            in_pre = True
            continue
        if in_pre and line.startswith("\0VMSTATE\0end-pre"):
            in_pre = False
            # keep going: multiple pre dumps; the LAST one before payload is
            # the freshest -- just let later dumps overwrite
            continue
        if not in_pre:
            continue
        if line.startswith("\0VMT\0key="):
            body = line.split("\0")[2] if line.count("\0") >= 2 else line[len("\0VMT\0"):]
            kvs = {}
            for p in body.split(" "):
                if "=" in p:
                    a, b = p.split("=", 1)
                    kvs[a] = b
            try:
                cur_key = int(kvs.get("key", "0"))
            except ValueError:
                cur_key = None
            continue
        if line.startswith("\0VMTROW\0") and cur_key in arrays:
            body = line[len("\0VMTROW\0"):]
            for it in body.split(";"):
                k, _, v = it.partition(":")
                try:
                    if v.startswith("n"):
                        arrays[cur_key][int(k)] = int(float(v[1:]))
                except ValueError:
                    pass
    return arrays


def parse_row(line):
    m = re.match(r"#(\d+) pc=(-?\d+) op=(-?\d+) R\[(.*)\] W\[(.*)\] BUF\[(.*)\]$", line)
    if not m:
        return None
    return dict(n=int(m.group(1)), pc=int(m.group(2)), op=int(m.group(3)),
                W=[x for x in m.group(5).split(" ") if x])


def main():
    log_path, disasm_path, cutoff, out_path = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
    arrays = parse_vmt_pre(log_path)
    print(f"pre state: {[len(v) for v in arrays.values()]}")
    n = 0
    for line in open(disasm_path):
        if not line.startswith("#"):
            continue
        d = parse_row(line.rstrip())
        if d is None:
            continue
        if d["n"] > cutoff:
            break
        for x in d["W"]:
            m = re.match(r"a(\d+)\[(\d+)\]:=(-?\d+)$", x)
            if m:
                a, k, v = int(m.group(1)), int(m.group(2)), int(m.group(3))
                if a in arrays:
                    arrays[a][k] = v
                    n += 1
    print(f"replayed writes up to row {cutoff}: {n}")
    st = {"j": {str(k): v for k, v in arrays[12].items()},
          "M": {str(k): v for k, v in arrays[14].items()},
          "V": {str(k): v for k, v in arrays[10].items()},
          "C": {str(k): v for k, v in arrays[11].items()}}
    stuck = sum(1 for e, v in st["j"].items() if v > 200)
    print(f"stuck (j>200): {stuck} / {len(st['j'])}")
    json.dump(st, open(out_path, "w"))
    print(f"wrote {out_path}")


if __name__ == "__main__":
    main()
