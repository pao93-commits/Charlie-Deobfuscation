#!/usr/bin/env python3
"""trackb_regen.py -- per-step executed-prefix lift for the trackb/v152
family-B devirt files.

Ground truth per sample:
  * fbtrace.txt  __PB <step> <pc> <op> <tf> | R{snapshots}
  * fbopdump.txt __OP <tf> <pc> G=<op> j= F= k= r= b= E= p= __REG=
  * fbL1.json    per-step dispatch-tree text; descend with the step's op
                 to the leaf body (source-level descender)

Render: each executed step -> a concrete Luau statement (registers named
rN, operands inlined from fbopdump); branch steps folded to the observed
direction (the next executed pc); decode/coroutine steps dissolved.
"""
import json
import re
import sys

sys.path.insert(0, "/home/z/my-project/scripts")
from v152_arms_src import depth_walk  # noqa: E402

DIR = "/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152/"


def parse_fbtrace(path):
    steps = []
    for ln in open(path, encoding="latin-1"):
        m = re.match(r"__PB (\d+) (\d+) (\d+) (\d+) \| (.*)", ln)
        if m:
            steps.append({"step": int(m.group(1)), "pc": int(m.group(2)),
                          "op": int(m.group(3)), "tf": int(m.group(4)),
                          "regs": m.group(5)})
    return steps


def parse_fbopdump(path):
    ops = {}
    for ln in open(path, encoding="latin-1"):
        m = re.match(r"__OP (\d+) (\d+) G=(\d+) (.*)", ln)
        if not m:
            continue
        tf, pc, op = int(m.group(1)), int(m.group(2)), int(m.group(3))
        rest = m.group(4)
        vals = {}
        for kv in re.finditer(r"(\w+)=(.*?)( \(number\)| \(string\)| "
                              r"\(boolean\)| \(table\)| \(function\)| "
                              r"\(nil\)| \(ERR\))(?= \w+=| __REG=|$)", rest):
            vals[kv.group(1)] = kv.group(2)
        ops.setdefault(tf, {})[pc] = {"op": op, "vals": vals}
    return ops


def descend_text(tree, op):
    """source-level descent on the mode tree text; returns the leaf body"""
    pos = 0
    n = len(tree)
    COND = re.compile(r"(?:if|elseif)\s+(?:not\(\s*)?MJ\s*(>=|<=|>|<|==|~=)"
                      r"\s*(\d+)\s*\)?\s*then")
    while pos < n:
        m = COND.match(tree, pos)
        if not m:
            w, stop = depth_walk(tree, pos, ("else", "elseif", "end"))
            return tree[pos:stop].rstrip(" ;")
        cmpop, val = m.group(1), int(m.group(2))
        take = {"<": op < val, "<=": op <= val, ">": op > val,
                ">=": op >= val, "==": op == val, "~=": op != val}[cmpop]
        w, tpos = depth_walk(tree, m.end(), ("then",))
        nxt = tpos + 4
        w, bend = depth_walk(tree, nxt, ("else", "elseif", "end"))
        if take:
            pos = nxt
            continue
        if w == "else":
            pos = bend + 4
        elif w == "elseif":
            pos = bend
        else:
            return ""
    return ""


def main(sample):
    steps = parse_fbtrace(DIR + sample + "_fbtrace.txt")
    ops = parse_fbopdump(DIR + sample + "_fbopdump.txt")
    L1 = json.load(open(DIR + sample + "_fbL1.json"))
    print("%s: %d executed steps" % (sample, len(steps)))
    # per step: leaf body of the mode tree with the step's op
    leaves = {}
    for st in steps:
        key = str(st["step"])
        tree = L1.get(key)
        if tree is None:
            leaves[st["step"]] = None
            continue
        leaf = descend_text(tree, st["op"])
        leaves[st["step"]] = leaf
    # collect distinct leaf shapes
    from collections import Counter
    shapes = Counter(re.sub(r"\d+", "N", v or "None") for v in leaves.values())
    for s, c in shapes.most_common(30):
        print("  x%-4d %s" % (c, s[:100]))
    json.dump({str(k): v for k, v in leaves.items()},
              open(DIR + sample + "_leaves.json", "w"))
    print("wrote leaves.json")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "15aeeebd75513a05")
