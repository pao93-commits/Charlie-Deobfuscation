#!/usr/bin/env python3
"""v150_chunk_globals.py -- list every global name a Luau chunk reads,
so a minrun harness can be provisioned with exactly the shims it needs.

Usage: v150_chunk_globals.py <ast.json> [<ast.json> ...]
Luau AST JSON: {"kind": "...", ...}. Global reads appear as:
  {"kind": "Global", "name": "X"}  or
  {"kind": "Name", ...} at statement level when the symbol is free.
Also flags `.new` member accesses whose object is a global read.
"""
import json
import sys
from collections import Counter

SHIMMED = {
    "task", "Vector2", "Vector3", "vector", "typeof", "Instance", "Random",
    "UDim2", "Enum", "identifyexecutor", "getgenv", "Color3", "CFrame",
    "TweenInfo", "game", "workspace", "script", "shared", "_G", "print",
    "warn", "pcall", "string", "table", "math", "os", "bit32", "buffer",
    "coroutine", "tick", "time", "wait", "spawn", "delay", "select",
    "unpack", "next", "tonumber", "tostring", "type", "rawget", "rawset",
    "setmetatable", "getmetatable", "assert", "error", "ipairs", "pairs",
    "loadstring", "require", "setfenv", "getfenv", "newproxy", "utf8",
    "Vector3int16", "DateTime", "NumberRange", "NumberSequence",
    "ColorSequence", "BrickColor", "Rect", "Ray", "Region3", "Font",
    "PhysicalProperties", "UDim", "TweenService", "elf", "luajit",
}


def walk(node, out, news):
    if isinstance(node, dict):
        k = node.get("kind")
        if k == "Global":
            name = node.get("name") or node.get("global")
            if name:
                out[name] += 1
        elif k in ("Name", "Variable", "Identifier"):
            name = node.get("name")
            # only counts free names; can't tell scope here, but the
            # diff against locals is done by frequency triage below
            if name:
                out[name] += 1
        elif k == "IndexName" or k == "MemberExpression" or k == "Index":
            # member access: node.name / node.index
            nm = node.get("name") or node.get("member") or node.get("index")
            base = node.get("base") or node.get("object") or node.get("expr")
            if nm == "new" and isinstance(base, dict):
                b = base.get("name") or base.get("global")
                if b:
                    news[b] += 1
        for v in node.values():
            walk(v, out, news)
    elif isinstance(node, list):
        for v in node:
            walk(v, out, news)


def main():
    for path in sys.argv[1:]:
        with open(path, encoding="latin1") as f:
            d = json.load(f)
        names = Counter()
        news = Counter()
        walk(d.get("root", d), names, news)
        print(f"== {path}")
        print("   .new bases:", ", ".join(f"{k}({v})" for k, v in news.most_common(20)))
        unknown = [(n, c) for n, c in names.most_common()
                   if n not in SHIMMED and not n.islower() or
                   (n not in SHIMMED and len(n) > 3)]
        seen = set()
        for n, c in unknown:
            if n not in seen and n not in SHIMMED:
                seen.add(n)
                print(f"   unshimmed: {n} ({c}x)")
                if len(seen) >= 40:
                    break


if __name__ == "__main__":
    main()
