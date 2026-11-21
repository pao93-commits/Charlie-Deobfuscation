#!/usr/bin/env python3
"""Find the Luraph runtime registry table in input-0047's AST.
Fingerprint: AstExprTable with >=62 list items, item[25] IndexName '.copy',
item[28] IndexName '.rshift' (t10 arr[25]=buffer.copy, arr[28]=bit32.rshift).
Extract verbatim spans of items 26,27,59,60,61 (lf136..lf153 neighbors)."""
import json, re

SRC = "/home/z/my-project/work/runs/input-0047/work/input-0047.lua"
AST = "/home/z/my-project/work/runs/input-0047/ast.json"

lines = open(SRC, encoding="utf-8", errors="replace").read().split("\n")
ast = json.load(open(AST, encoding="utf-8", errors="replace"))

def span_text(loc):
    m = re.fullmatch(r"(\d+),(\d+) - (\d+),(\d+)", loc)
    if not m:
        return None
    l1, c1, l2, c2 = map(int, m.groups())
    if l1 >= len(lines) or l2 >= len(lines):
        return None
    if l1 == l2:
        return lines[l1][c1:c2]
    return "\n".join([lines[l1][c1:]] + lines[l1 + 1:l2] + [lines[l2][:c2]])

def list_items(node):
    out = []
    for it in node.get("items", []):
        if it.get("kind") == "List":
            out.append(it.get("value"))
    return out

def index_name(e):
    if isinstance(e, dict) and e.get("type") == "AstExprIndexName":
        return e.get("index")
    return None

hits = []
def walk(node, path):
    if isinstance(node, dict):
        if node.get("type") == "AstExprTable":
            items = list_items(node)
            if len(items) >= 62:
                n25 = index_name(items[25])
                n28 = index_name(items[28])
                if n25 == "copy" and n28 == "rshift":
                    hits.append((node, path, items))
        for k, v in node.items():
            walk(v, path + "." + str(k))
    elif isinstance(node, list):
        for i, v in enumerate(node):
            walk(v, path + "[%d]" % i)

walk(ast, "root")
print("hits:", len(hits))
for node, path, items in hits[:2]:
    print("path:", path[:150], "items:", len(items))
    for idx in (24, 25, 26, 27, 28, 58, 59, 60, 61):
        e = items[idx]
        t = e.get("type") if isinstance(e, dict) else type(e).__name__
        txt = span_text(e.get("location", "")) if isinstance(e, dict) else ""
        print("  [%d] %s :: %s" % (idx, t, (txt or "")[:110].replace("\n", "\\n")))
    out = {}
    for idx in range(20, min(62, len(items))):
        e = items[idx]
        if isinstance(e, dict) and e.get("type") == "AstExprFunction":
            out[str(idx)] = {"loc": e.get("location"), "text": span_text(e.get("location", ""))}
    json.dump(out, open("/home/z/my-project/work/runs/input-0047/registry_functions.json", "w"), indent=1)
    print("saved", len(out), "function spans -> registry_functions.json")
