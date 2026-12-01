#!/usr/bin/env python3
"""v152_arms_src.py -- source-level dispatch-tree descender for the L8/s==94
interpreter loop.  Walks the byte-exact if-chain in the chunk text, evaluates
each condition numerically per op, and extracts the leaf statement run with a
keyword-depth scanner (validated).  Emits l8_arms_src.json: op -> arm text.
"""
import json
import re
import sys

sys.path.insert(0, "/home/z/my-project/scripts")
from v152_outer_extract import depth_walk, word_at  # noqa: E402

CHUNK = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
         "cap1da2_v7/instrumented_chunk.luau")
OUT = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
       "cap1da2_v7/l8_arms_src.json")


def find_chain(chunk, guard, zvar):
    """dispatch start after `if s==<guard> then while true do ... local
    z=<zvar>[J];`"""
    key = f"if s=={guard} then while true do"
    i = chunk.index(key)
    m = re.search(r"local z=" + re.escape(zvar) + r"\[J\];",
                  chunk[i:i + 8000])
    assert m, f"local z={zvar}[J] not found after s=={guard}"
    return i + m.end()


COND_RE = re.compile(
    r"if\s+(not\()?\s*z\s*(>=|<=|>|<|==|~=)\s*(\d+)\s*\)?")


def parse_cond(text, pos):
    m = COND_RE.match(text, pos)
    if not m:
        return None
    neg = bool(m.group(1))
    cmpop = m.group(2)
    val = int(m.group(3))
    return (neg, cmpop, val, m.end())


def eval_cond(cond, op):
    neg, cmpop, val, _ = cond
    r = {"<": op < val, "<=": op <= val, ">": op > val, ">=": op >= val,
         "==": op == val, "~=": op != val}[cmpop]
    return (not r) if neg else r


def descend(chunk, start, op):
    pos = start
    n = len(chunk)
    while True:
        while pos < n and chunk[pos] in " ;\n":
            pos += 1
        cond = parse_cond(chunk, pos)
        if cond is None:
            # leaf: statements until depth-0 else/elseif/end
            w, stop = depth_walk(chunk, pos, ("else", "elseif", "end"))
            return chunk[pos:stop].rstrip(" ;"), stop
        neg, cmpop, val, after = cond
        # find the 'then'
        w, tpos = depth_walk(chunk, after, ("then",))
        assert w == "then", (w, chunk[tpos:tpos + 20])
        take = eval_cond(cond, op)
        nxt = tpos + 4
        w, bend = depth_walk(chunk, nxt, ("else", "elseif", "end"))
        if take:
            pos = nxt
            continue
        if w == "else":
            pos = bend + 4
            continue
        if w == "elseif":
            pos = bend
            continue
        # end without else: this range tree does not cover the op --
        # continue with the NEXT statement (the next range tree)
        pos = bend + 3
        continue


def main():
    chunk = open(CHUNK, encoding="latin-1").read()
    out = {}
    for guard, zvar in ((94, "u"), (111, "_")):
        start = find_chain(chunk, guard, zvar)
        print(f"s=={guard} dispatch (z={zvar}[J]) starts at {start}")
        opmap = {}
        arms = {}
        for op in range(0, 260):
            try:
                text, _ = descend(chunk, start, op)
            except AssertionError as e:
                text = f"(DESCEND-FAIL {e})"
            opmap[op] = text
            arms.setdefault(text, []).append(op)
        out[guard] = opmap
        print(f"  unique arms: {len(arms)}")
        for text, ops in sorted(arms.items(), key=lambda kv: kv[1][0])[:14]:
            print(f"  ops {sorted(ops)[:10]}{'...' if len(ops) > 10 else ''}: "
                  f"{text[:100]!r}")
    json.dump(out, open(OUT, "w"))


if __name__ == "__main__":
    main()
