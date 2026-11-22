#!/usr/bin/env python3
"""d033_ops.py v6 -- final [94] dispatch-tree parser.

Source: the complete [94] function (work/d033/entries/069_94.luau).
Parses the nested `if nm>=/< /== /~=` dispatch tree with correct block
depth (baseline = enclosing constructs) and narrowest-range-wins body
assignment, stripping dispatcher-token prefixes from bodies.
"""
import re

SRC = "/home/z/my-project/work/d033/entries/069_94.luau"
OUT = "/home/z/my-project/work/d033/gen/op_sem.txt"

text = open(SRC, encoding="utf-8").read()
j = text.find(")") + 1          # skip `function(n,Q,...)` parameter list
seg = text[j:]

def _before(pos0):
    k = pos0 - 1
    while k >= 0 and seg[k] in " \t\n":
        k -= 1
    return seg[k] if k >= 0 else ""

MASTER = re.compile(
    r"(?P<disp>(?:if|elseif)\s+nm\s*(?P<op>>=|<|==|~=)\s*(?P<val>-?\d+))"
    r"|(?P<kw>\bwhile\b|\bfor\b|\bfunction\b|\bif\b|\bdo\b|\brepeat\b|\bend\b|\buntil\b)"
)
events = []
for m in MASTER.finditer(seg):
    if m.group("disp"):
        events.append((m.start(), "disp", m.group("op"), int(m.group("val"))))
    else:
        events.append((m.start(), m.group("kw"), None, None))
events.sort(key=lambda e: e[0])

first_disp = next((idx for idx, e in enumerate(events) if e[1] == "disp"), None)
assert first_disp is not None, "no dispatcher tokens found"

depth0 = 0
sup = 0
for pos0, e, _o, _v in events[:first_disp]:
    if e in ("while", "for"):
        depth0 += 1
        sup = 1
    elif e == "do":
        if sup:
            sup = 0
        else:
            depth0 += 1
    elif e == "if":
        if _before(pos0) != "=":
            depth0 += 1
    elif e in ("function", "repeat"):
        depth0 += 1
    elif e in ("end", "until"):
        depth0 -= 1

depth0 += 1  # the [94]=function itself: its keyword precedes the param list
events = events[first_disp:]

DISP_PREFIX = re.compile(
    r"\s*(?:elseif|if)\s+nm\s*(?:>=|<|==|~=)\s*(-?\d+)\s*then(.*)$", re.S
)

def clean_body(s):
    prev_stripped = None
    while prev_stripped != s:
        prev_stripped = s
        m = DISP_PREFIX.match(s)
        if m:
            s = m.group(2)
    s = s.strip()
    if s.endswith("then"):
        s = s[:-4]
    return s.strip()

out = {}
stack = []
depth = depth0
suppress_do = 0
cur_lo, cur_hi = 0, 100000
prev = events[0][0]

def assign(lo, hi, body):
    if lo > hi:
        return
    code = clean_body(body)
    if not code:
        return
    width = hi - lo + 1
    for op in range(lo, hi + 1):
        old = out.get(op)
        if old is None or width < old[0]:
            out[op] = (width, code)

for pos, typ, kind, v in events:
    if typ == "disp":
        assign(cur_lo, cur_hi, seg[prev:pos])
        if stack:
            plo, phi = stack[-1][3], stack[-1][4]
        else:
            plo, phi = 0, 100000
        lo, hi = cur_lo, cur_hi
        if kind == "ge":
            lo = max(lo, v)
        elif kind == "lt":
            hi = min(hi, v - 1)
        elif kind == "eq":
            lo = hi = v
        elif kind == "ne":
            hi = min(hi, v - 1)
        stack.append([pos, kind, v, lo, hi, plo, phi])
        cur_lo, cur_hi = lo, hi
        prev = pos
    elif typ in ("while", "for"):
        depth += 1
        suppress_do = 1
    elif typ == "do":
        if suppress_do:
            suppress_do = 0
        else:
            depth += 1
    elif typ == "if":
        if _before(pos) != "=":
            depth += 1
    elif typ in ("function", "repeat"):
        depth += 1
    elif typ == "end":
        if depth == depth0 and stack:
            start, bkind, bv, blo, bhi, plo, phi = stack.pop()
            assign(blo, bhi, seg[prev:pos])
            if bkind == "ge":
                cur_lo, cur_hi = plo, min(phi, bv - 1)
            elif bkind == "lt":
                cur_lo, cur_hi = max(plo, bv), phi
            elif bkind == "eq":
                cur_lo, cur_hi = plo, phi
            elif bkind == "ne":
                cur_lo, cur_hi = bv, phi
            prev = pos
        else:
            depth -= 1
            if depth < depth0:
                depth = depth0
    elif typ == "until":
        depth -= 1
        if depth < depth0:
            depth = depth0

used = [15, 22, 23, 34, 35, 49, 53, 56, 68, 74, 77, 85, 88, 99, 106, 107,
        118, 122, 125, 135, 137, 143, 145, 146, 160, 175, 178, 182, 185]
with open(OUT, "w", encoding="utf-8") as f:
    for op in sorted(out):
        width, body = out[op]
        tag = "*" if op in used else " "
        f.write(f"{tag}op {op:3d} w={width} len={len(body)}\n    {body[:900]}\n\n")
missing = [op for op in used if op not in out]
print(f"mapped {len(out)} opcodes; missing used: {missing}")
print("used-op widths:", {op: out[op][0] if op in out else None for op in used})
