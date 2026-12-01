#!/usr/bin/env python3
"""v152_outer_extract.py -- extract the familyA interpreter dispatch loop
(the `if s==94 then while true do` variant) from the v15.2 instrumented
chunk, plus the static per-op arm table via numeric tree descent.

Keyword-depth scheme (robust for this generated source): depth +1 on the
words if/while/for/function/do, -1 on the word end; then/elseif/else are
neutral.  Conditions here are simple numeric compares on z, so numeric
descent is exact.

Outputs:
  <outdir>/l8_loop.lua       the byte-exact dispatch loop source
  <outdir>/l8_arms.txt       unique arm bodies with op counts
  <outdir>/l8_opmap.json     op -> {arm, text}
"""
import json
import os
import re
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
CHUNK = REPO + "/work/zain20m/runs/cap1da2_v7/instrumented_chunk.luau"

WORDCH = set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")
OPENERS = ("if", "while", "for", "function", "do")


def word_at(t, j, w):
    n = len(t)
    if j + len(w) > n or t[j:j + len(w)] != w:
        return False
    if j > 0 and t[j - 1] in WORDCH:
        return False
    if j + len(w) < n and t[j + len(w)] in WORDCH:
        return False
    return True


def depth_walk(t, pos, stop_words, init_d=0):
    """walk from pos tracking block depth; stop at depth-0 occurrence of
    any stop word.  Returns (stop_word, stop_pos)."""
    d = init_d
    j = pos
    n = len(t)
    skip_do = 0
    while j < n:
        c = t[j]
        if c in "\"'":
            q = c
            j += 1
            while j < n and t[j] != q:
                j += 2 if t[j] == "\\" else 1
            j += 1
            continue
        if c in "([{":
            d += 1
            j += 1
            continue
        if c in ")]}":
            d -= 1
            j += 1
            continue
        if d == 0 and c.isalpha():
            hit = None
            for w in OPENERS:
                if word_at(t, j, w):
                    hit = w
                    break
            if hit == "for" or hit == "while":
                d += 1
                skip_do = 1
                j += len(hit)
            elif hit == "do" and skip_do:
                skip_do = 0
                j += 2
            elif hit:
                d += 1
                j += len(hit)
            elif word_at(t, j, "end"):
                d -= 1
                j += 3
                continue
            else:
                for w in stop_words:
                    if word_at(t, j, w):
                        return w, j
                j += 1
            continue
        j += 1
    return None, n


class Tree:
    def __init__(self, text):
        self.t = text

    def resolve(self, op, pos):
        t = self.t
        while True:
            while pos < len(t) and t[pos] in " ;\n":
                pos += 1
            if word_at(t, pos, "if"):
                cpos = pos + 2
                # condition ends at depth-0 'then'
                w, tpos = depth_walk(t, cpos, ("then",))
                assert w == "then", (w, t[tpos:tpos + 20])
                cond = t[cpos:tpos].strip()
                try:
                    take = self.eval_cond(cond, op)
                except ValueError:
                    return ("COND?" + cond, tpos + 4)
                nxt = tpos + 4
                w, bend = depth_walk(t, nxt, ("elseif", "else", "end"))
                if take:
                    pos = nxt
                    continue
                if w == "elseif":
                    pos = bend
                    continue
                if w == "else":
                    pos = bend + 4
                    continue
                return ("END", bend)
            w, bend = depth_walk(t, pos, ("end", "else", "elseif"))
            return ("ARM", t[pos:bend].rstrip(" ;"))

    def eval_cond(self, cond, op):
        cond = cond.strip()
        m = re.fullmatch(r"not\((.+)\)", cond)
        if m:
            return not self.eval_cond(m.group(1), op)
        m = re.fullmatch(r"z\s*(>=|<=|>|<|==|~=)\s*(\d+)", cond)
        if m:
            a, b = op, int(m.group(2))
            c = m.group(1)
            return {"<": a < b, "<=": a <= b, ">": a > b, ">=": a >= b,
                    "==": a == b, "~=": a != b}[c]
        raise ValueError(f"unhandled cond: {cond!r}")


def find_loop(text, head):
    i = text.index(head)
    j = text.index("do", i) + 2
    w, e = depth_walk(text, j, ("end",), init_d=1)
    assert w == "end"
    return i, e + 3


def main():
    outdir = sys.argv[1] if len(sys.argv) > 1 else \
        REPO + "/work/zain20m/runs/cap1da2_v7"
    os.makedirs(outdir, exist_ok=True)
    chunk = open(CHUNK, encoding="latin-1").read()
    head = "if s==94 then while true do"
    s, e = find_loop(chunk, head)
    loop = chunk[s:e]
    open(outdir + "/l8_loop.lua", "w", encoding="latin-1").write(loop)
    print(f"loop text: {len(loop)} bytes -> {outdir}/l8_loop.lua")

    m = re.search(r"local z=u\[J\];", loop)
    dispatch = loop[m.end():]
    tree = Tree(dispatch)
    opmap = {}
    arm_ids = {}
    arms = []
    for op in range(0, 256):
        kind, body = tree.resolve(op, 0)
        if kind == "ARM":
            key = body
            if key not in arm_ids:
                arm_ids[key] = len(arms)
                arms.append(key)
            opmap[op] = {"arm": arm_ids[key], "text": body}
        else:
            opmap[op] = {"arm": None, "text": f"{kind}:{body[:80]}"}
    with open(outdir + "/l8_arms.txt", "w", encoding="latin-1") as f:
        for i, a in enumerate(arms):
            cnt = sum(1 for v in opmap.values() if v["arm"] == i)
            f.write(f"--- arm {i} ({cnt} ops) ---\n{a}\n\n")
    json.dump(opmap, open(outdir + "/l8_opmap.json", "w"), indent=0)
    print(f"unique arms: {len(arms)}")
    for i, a in enumerate(arms[:10]):
        print(f"  arm {i}: {a[:110]}")


if __name__ == "__main__":
    main()
