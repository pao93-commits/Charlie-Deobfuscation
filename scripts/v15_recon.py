#!/usr/bin/env python3
"""v15_recon.py -- generic recon of a Luraph machine-table sample (v15.x).

Usage: v15_recon.py <ast.json> [outdir] [prefix]

Finds the top-level pattern
    return setmetatable({...}, {...}):method(...)...
AST shape (bin/luau-ast, 2026 build): Return values in 'list',
table items 'AstExprTableItem' with key/value, call args 'args'.
"""
import json
import os
import sys


def members(tbl):
    out = []
    for it in tbl:
        if it.get("type") != "AstExprTableItem":
            out.append(("RAW:" + it.get("type", "?"), it))
            continue
        k = it.get("key")
        v = it.get("value")
        if k is None:
            out.append((None, v))
        elif k.get("type") == "AstExprConstantNumber":
            out.append((int(k["value"]), v))
        elif k.get("type") == "AstExprConstantString":
            out.append((k.get("value"), v))
        elif k.get("type") == "AstExprIndexName":
            out.append((k.get("index"), v))
        elif k.get("type") == "AstExprIndexString":
            out.append((k.get("index"), v))
        else:
            out.append((("?", k.get("type")), v))
    return out


def count_nodes(n, acc):
    if isinstance(n, dict):
        acc[0] += 1
        for v in n.values():
            count_nodes(v, acc)
    elif isinstance(n, list):
        for v in n:
            count_nodes(v, acc)


def globals_used(fn):
    acc = set()

    def walk(n):
        if isinstance(n, dict):
            if n.get("type") == "AstExprGlobal":
                acc.add(n.get("global"))
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)

    walk(fn.get("body", {}))
    return acc


def local_names(fn):
    acc = set()

    def walk(n):
        if isinstance(n, dict):
            if n.get("type") == "AstExprFunction":
                for a in n.get("args", []) or n.get("argsList", []) or []:
                    if isinstance(a, dict):
                        acc.add(a.get("name", "?"))
            if n.get("type") == "AstStatLocal":
                for v in n.get("vars", []) or n.get("list", []) or []:
                    if isinstance(v, dict):
                        acc.add(v.get("name", "?"))
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)

    walk(fn.get("body", {}))
    return acc


def fn_args(fn):
    al = fn.get("args") or fn.get("argsList") or []
    return [a.get("name", "?") for a in al if isinstance(a, dict)]


def skeleton(stmts, depth=0, maxdepth=3, out=None, pre=""):
    if out is None:
        out = []
    for s in stmts:
        t = s.get("type", "?").replace("AstStat", "").replace("Ast", "")
        line = pre + t
        if t == "If":
            cond = s.get("condition")
            arms = 1 + len(s.get("elseIfList") or [])
            line += " arms=%d" % arms
        elif t == "Return":
            line += " (%d exprs)" % len(s.get("list", []))
        elif t == "Local":
            names = [v.get("name") for v in s.get("list", []) if isinstance(v, dict)]
            line += " " + ",".join(str(n) for n in names)
        elif t == "ExprCall":
            f = s.get("func", {})
            line += " fn=" + f.get("type", "?")
        out.append(line)
        if depth < maxdepth:
            b = s.get("body")
            if isinstance(b, dict) and b.get("type") == "AstStatBlock":
                skeleton(b.get("body", []), depth + 1, maxdepth, out, pre + "  ")
            elif isinstance(b, list):
                skeleton(b, depth + 1, maxdepth, out, pre + "  ")
            for c in s.get("elseIfList") or []:
                cb = c.get("body")
                if isinstance(cb, dict):
                    skeleton(cb.get("body", []), depth + 1, maxdepth, out, pre + "  ef> ")
                elif isinstance(cb, list):
                    skeleton(cb, depth + 1, maxdepth, out, pre + "  ef> ")
            eb = s.get("elseBody")
            if isinstance(eb, dict):
                skeleton(eb.get("body", []), depth + 1, maxdepth, out, pre + "  el> ")
            elif isinstance(eb, list):
                skeleton(eb, depth + 1, maxdepth, out, pre + "  el> ")
    return out


def main():
    ast_path = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else None
    prefix = sys.argv[3] if len(sys.argv) > 3 else "m"
    a = json.load(open(ast_path))
    stmts = a["root"].get("body", [])
    print(f"root: {len(stmts)} stmts")
    ret = stmts[-1]
    e = ret["list"][0]
    if e["type"] != "AstExprCall":
        print("root expr:", e["type"])
        return
    sm_call = e["func"]["func"]["expr"]
    print("base call:", sm_call["func"].get("global"), "args:", len(sm_call.get("args", [])))
    arg0 = sm_call["args"][0]
    if arg0["type"] != "AstExprTable":
        print("arg0:", arg0["type"])
        return
    mems = members(arg0["items"])
    arg1 = sm_call["args"][1] if len(sm_call["args"]) > 1 else None
    if arg1 is not None and arg1["type"] == "AstExprTable":
        mems2 = members(arg1["items"])
        print(f"metatable arg: {len(mems2)} members:")
        for k, v in mems2:
            vv = v.get("type") if isinstance(v, dict) else v
            extra = ""
            if isinstance(v, dict) and v.get("type") == "AstExprFunction":
                extra = f" loc={v.get('location')} args={fn_args(v)}"
            print(f"  {k}: {vv}{extra}")
    nums = {}
    named = []
    for k, v in mems:
        if k is None:
            named.append(("<array>", v))
        elif isinstance(k, int):
            nums[k] = v
        else:
            named.append((k, v))
    print(f"machine table: {len(nums)} numeric slots, {len(named)} named members")
    print("slot keys:", sorted(nums.keys()))
    const_types = {}
    for k, v in nums.items():
        const_types.setdefault(v["type"], []).append(k)
    for t, ks in const_types.items():
        print(f"  {t}: {len(ks)} slots -> {ks[:50]}")
    print("named keys:", [k if isinstance(k, str) else str(k) for k, _ in named])
    fns = {}
    for k, v in list(nums.items()) + named:
        if isinstance(v, dict) and v.get("type") == "AstExprFunction":
            fns[k] = v
    print(f"function members: {len(fns)}")
    for k, fn in sorted(fns.items(), key=lambda kv: str(kv[0])):
        acc = [0]
        count_nodes(fn, acc)
        loc = fn.get("location", "?")
        gl = sorted(globals_used(fn))
        print(f"--- member {k}: loc={loc} nodes={acc[0]} args={fn_args(fn)}")
        print(f"    globals: {gl}")
        body = fn.get("body", {})
        stmt_list = body.get("body", body.get("stmts", []))
        sk = skeleton(stmt_list, maxdepth=2)
        for line in sk[:24]:
            print("   ", line)
        if len(sk) > 24:
            print(f"    ... {len(sk)-24} more stmt lines")
        if outdir:
            os.makedirs(outdir, exist_ok=True)
            safe = str(k).replace("/", "_").replace("\\", "_")
            sp = os.path.join(outdir, f"{prefix}_{safe}_skel.txt")
            with open(sp, "w") as fh:
                fh.write(f"member {k}\nloc {loc}\nargs {fn_args(fn)}\nglobals {gl}\nlocals {sorted(local_names(fn))}\n\n")
                fh.write("\n".join(skeleton(stmt_list, maxdepth=10)))
            fp = os.path.join(outdir, f"{prefix}_{safe}_loc.txt")
            with open(fp, "w") as fh:
                fh.write(str(loc))
    print("skeletons written:", outdir)


if __name__ == "__main__":
    main()
