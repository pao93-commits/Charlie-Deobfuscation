#!/usr/bin/env python3
"""Extract the mode-112 dispatch tree of the script7 chunk to a standalone
file for AST parsing, plus the executed op census from the window."""
import json
import re
from collections import Counter

REPO = "/home/z/my-project/Charlie-Deobfuscation"
CHUNK = REPO + "/work/zain20m/deob_out/script7_v152_20261201_deob_chunk.lua"
PARSED = REPO + "/work/zain20m/runs/cap7_v8/parsed.json"

src = open(CHUNK, encoding="latin-1").read()

# mode-112 loop: head at 74745; tree = from `local D=j[p];` to the loop's
# matching end.  Find the loop span by brace counting from the head.
head = 74745
i = src.index("while true do", head)
tree_start = src.index("local D=j[p];", head)
# the loop ends where the `if tn==112 ... end` block ends: scan tokens
tok = re.compile(r"\b(while|if|for|function|do|then|end|repeat|until)\b")
pos = i
depth = 0
end_pos = None
while pos < len(src):
    m = tok.search(src, pos)
    if not m:
        break
    w = m.group(1)
    if w in ("while", "if", "for", "function", "repeat"):
        depth += 1
    elif w == "end":
        depth -= 1
        if depth == 0:
            end_pos = m.end()
            break
    pos = m.end()
print("loop span:", tree_start, end_pos, "len:", end_pos - tree_start)
seg = src[tree_start:end_pos]
open("/tmp/s7_mode112_tree.lua", "w", encoding="latin-1").write(
    "while true do " + seg + " end\n")
print("wrote /tmp/s7_mode112_tree.lua")

# executed op census
P = json.load(open(PARSED))
quads = P["quads"]
ops = Counter(q[1] for q in quads)
print("executed ops:", sorted(ops.items()))
slots = sorted(set(q[0] for q in quads))
print("executed slots (%d):" % len(slots), slots[:40])

# the steady arrays
J = P["arrays"]["j"]
O = P["arrays"]["o"]
S = P["arrays"]["s"]
B = P["arrays"]["b"]
print("j[332] (dispatch slot op):", J.get("332"))
print("j[335]:", J.get("335"), "j[336]:", J.get("336"))
print("o/s/b at 335:", O.get("335"), S.get("335"), B.get("335"))
print("i (register file):", P["arrays"]["i"])
