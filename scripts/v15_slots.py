#!/usr/bin/env python3
"""v15_slots.py -- dump machine-table numeric slot identities (source snippet).

Usage: v15_slots.py <ast.json>
"""
import json
import sys

a = json.load(open(sys.argv[1]))
e = a["root"]["body"][0]["list"][0]
sm = e["func"]["func"]["expr"]
t0 = sm["args"][0]


def src(n, d=0):
    t = n.get("type")
    if t == "AstExprConstantNumber":
        return str(n.get("value"))
    if t == "AstExprConstantString":
        v = n.get("value", "")
        if isinstance(v, str) and len(v) < 40 and all(32 <= ord(c) < 127 for c in v):
            return "'%s'" % v
        return "STR(%d chars)" % (len(v) if isinstance(v, str) else -1)
    if t == "AstExprGlobal":
        return n.get("global", "?")
    if t == "AstExprIndexName":
        return "%s.%s" % (src(n.get("expr", {}), d + 1) if d < 3 else "?", n.get("index"))
    if t == "AstExprLocal":
        return n.get("local", {}).get("name", "?")
    if t == "AstExprFunction":
        return "FUNC@%s" % n.get("location")
    if t == "AstExprGroup":
        return "(%s)" % src(n.get("expr", {}), d)
    if t == "AstExprCall":
        f = n.get("func", {})
        return "CALL(%s,%d args)" % (src(f, d + 1), len(n.get("args", [])))
    if t == "AstExprTable":
        return "TBL(%d)" % len(n.get("items", []))
    if t == "AstExprBinary":
        return "%s %s %s" % (src(n.get("left", {}), d + 1), n.get("op"), src(n.get("right", {}), d + 1))
    if t == "AstExprIndexString":
        return "%s[%s]" % (src(n.get("expr", {}), d + 1), src(n.get("index", {}), d + 1))
    if t == "AstExprVararg":
        return "..."
    if t == "AstExprUnary":
        return "%s%s" % (n.get("op"), src(n.get("expr", {}), d + 1))
    return t


for it in t0["items"]:
    k = it.get("key")
    v = it.get("value")
    if k is not None and k.get("type") == "AstExprConstantNumber":
        print("v[%d] = %s" % (int(k["value"]), src(v)))

# named constants of interest
for it in t0["items"]:
    k = it.get("key")
    v = it.get("value")
    if k is not None and k.get("type") == "AstExprConstantString":
        print("%s = %s" % (k["value"], src(v)))
