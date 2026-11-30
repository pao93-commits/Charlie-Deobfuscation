#!/usr/bin/env python3
"""v149_att4_opsem.py (v2) -- resolve the executed-op arm texts from the v14.9
attachment interpreter's dispatch tree by DESCENDING the tree per op value.

The dispatch tree = nested if/else chains on C. For each executed op we
numerically evaluate every condition (C=op) and descend into the chosen
branch until a body that is not a dispatch-if -> that body span = the arm.

Usage: python3 scripts/v149_att4_opsem.py <sample.lua> <trace.txt> <out.txt>
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOOP = b"while true do local C=(A[Q]);"

WORDCH = set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")


class Tree:
    def __init__(self, text):
        self.t = text

    def find_then(self, pos):
        d = 0
        j = pos
        n = len(self.t)
        while j < n:
            c = self.t[j]
            if c in "([{":
                d += 1
            elif c in ")]}":
                d -= 1
            elif d == 0 and c == "t" and self.t[j:j + 4] == "then" and \
                    (j == 0 or self.t[j - 1] not in WORDCH):
                return j
            j += 1
        raise ValueError("no then")

    def scan_body_end(self, pos):
        """return (kind, idx): else/elseif/end at block-depth 0.
        pending_ends: +1 on function/do/if/for/while(repeat has no end);
        end decrements; else/elseif terminate only at depth 0."""
        pend = 0
        j = pos
        n = len(self.t)
        while j < n:
            c = self.t[j]
            if c in "\"'":
                q = c
                j += 1
                while j < n:
                    if self.t[j] == "\\":
                        j += 2
                        continue
                    if self.t[j] == q:
                        j += 1
                        break
                    j += 1
                continue
            if c in "([{":
                j += 1
                continue
            if c in ")]}":
                j += 1
                continue
            for kw, delta in (("function", 8), ("do", 2), ("if", 2)):
                if self.t[j:j + len(kw)] == kw and \
                        (j == 0 or self.t[j - 1] not in WORDCH):
                    pend += 1
                    j += len(kw)
                    break
            else:
                if self.t[j:j + 3] == "end" and \
                        (j == 0 or self.t[j - 1] not in WORDCH):
                    if pend == 0:
                        return "end", j
                    pend -= 1
                    j += 3
                    continue
                if pend == 0:
                    if self.t[j:j + 6] == "elseif" and \
                            (j == 0 or self.t[j - 1] not in WORDCH):
                        return "elseif", j
                    if self.t[j:j + 4] == "else" and \
                            (j == 0 or self.t[j - 1] not in WORDCH):
                        return "else", j
                j += 1
        raise ValueError("no body end")

    def eval_cond(self, cond, op):
        s = cond.strip()
        # C-conditions contain only C + numeric literals; strip ALL numeric
        # separator underscores (0X6_7, 0x3c_ trailing, 0B101__1...)
        s = s.replace("_", "")
        s = re.sub(r"__+", "", s)
        s = s.replace("~=", "!=")
        if not re.search(r"\bC\b", s):
            return None
        env = {"C": op, "not": lambda v: not v}
        # and/or/not/comparison are Python-compatible after ~= fix
        try:
            return bool(eval(s, {"__builtins__": {}}, env))
        except Exception:
            return None

    def resolve(self, op, pos):
        """descend from pos; return (start, end, path) of the chosen leaf"""
        path = []
        j = pos
        while True:
            # skip whitespace/semicolons
            while j < len(self.t) and self.t[j] in " \n\t;":
                j += 1
            if not (self.t[j:j + 2] == "if" and
                    (j == 0 or self.t[j - 1] not in WORDCH)):
                return (j, None, path)
            cpos = j + 2
            tpos = self.find_then(cpos)
            cond = self.t[cpos:tpos]
            val = self.eval_cond(cond, op)
            if val is None:
                return (j, None, path)  # non-dispatch condition -> leaf
            body = tpos + 4
            kind, kidx = self.scan_body_end(body)
            path.append((j, cond.strip(), val))
            if val:
                j = body
                # the taken body may itself be a dispatch-if; loop
                continue
            else:
                # false branch: elseif continues the chain; else body; or end
                if kind == "elseif":
                    j = kidx  # loop re-parses the elseif as a new if
                    continue
                if kind == "else":
                    j = kidx + 4
                    continue
                if kind == "end":
                    j = kidx + 3
                    continue
        # unreachable

    def leaf_span(self, pos):
        kind, kidx = self.scan_body_end(pos)
        return pos, kidx, kind


def main():
    sample, tracef, outf = sys.argv[1], sys.argv[2], sys.argv[3]
    raw = open(sample, "rb").read()
    text = raw.decode("utf-8", "replace")
    li = raw.find(LOOP)
    assert li >= 0
    start = text.find("local C=(A[Q]);", li) + len("local C=(A[Q]);")
    tree = Tree(text)
    ops = {}
    for line in open(tracef, "rb"):
        line = line.decode("utf-8", "replace")
        m2 = re.match(r"__OPDUMP (\d+) pc=(\d+) op=(\w+) ", line)
        if m2:
            ops[int(m2.group(3))] = ops.get(int(m2.group(3)), 0) + 1
    with open(outf, "w", encoding="utf8", errors="surrogateescape") as fo:
        fo.write(f"# v14.9 att4 op arms v2 (per-op tree descent); "
                 f"treehead@{start}; executed_ops={len(ops)}\n")
        for op in sorted(ops):
            j, _, path = tree.resolve(op, start)
            if path:
                b0, b1, kind = tree.leaf_span(j)
                body = text[b0:b1]
                fo.write(f"\n===== OP {op} steps={ops[op]} "
                         f"span=[{b0},{b1}) len={b1-b0} =====\n")
                fo.write(body + "\n")
            else:
                fo.write(f"\n===== OP {op} steps={ops[op]} NOT-RESOLVED "
                         f"@{j} =====\n")
    print(f"WROTE {outf}: {len(ops)} ops resolved")


if __name__ == "__main__":
    main()
