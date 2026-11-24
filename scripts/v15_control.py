#!/usr/bin/env python3
"""v15_control.py -- mechanically extract per-mode control-flow semantics of
the v15.0 payload VM from the beautified machine source, and walk the
decrypted stream from the entry to recover the execution order of every
instruction (sweeps included).

For each mode tree (h==43/15/40/86) and each opcode arm we scan the arm's
statements for assignments to the dispatch variables e (pc) and h (mode):
  - e=X[e] / e=X[e]+1 / e=if ... then A[e] else B[e]  -> jump/switch targets
  - h=X[e]                                            -> mode switch
  - e+=1 / e-=1                                       -> tail adjust
Output: JSON {mode: {op: {"kind": ..., "targets": [...], "modefrom": ...}}}

Usage: v15_control.py <beauty.luau> <out.json>
"""
import json
import subprocess
import sys
import os
import re

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_arms import load_ast, cond_consts, CTRL, direct_h0, lname

ARRS = ("M", "V", "C", "j")


def arm_stmts_of(tree_stmt, opvar="o"):
    """yield (chain, stmts) for every leaf arm of an if/elseif tree"""
    out = []

    def walk_if(stmt, chain):
        if stmt.get("type") != "AstStatIf":
            if isinstance(stmt, list):
                for s in stmt:
                    walk_if(s, chain)
            elif isinstance(stmt, dict) and stmt.get("type") == "AstStatWhile":
                for s in stmt["body"].get("body", []):
                    walk_if(s, chain)
            return
        negs = []
        cur = stmt
        while cur is not None and cur.get("type") == "AstStatIf":
            consts = cond_consts(cur.get("condition"))
            arm_cons = chain + negs + consts
            body = cur["thenbody"]
            out.append((arm_cons, body.get("body", [])))
            # recurse into nested control flow (deeper dispatch trees)
            for s in body.get("body", []):
                st2 = s.get("type")
                if st2 in ("AstStatIf", "AstStatWhile", "AstStatNumericFor", "AstStatForIn"):
                    walk_if(s, arm_cons)
                elif st2 == "AstStatBlock":
                    for s2 in s.get("body", []):
                        walk_if(s2, arm_cons)
            negs = negs + [negate_cmp(c) for c in consts]
            eb = cur.get("elsebody")
            if eb is None:
                cur = None
            elif isinstance(eb, list):
                for s in eb:
                    walk_if(s, chain + negs)
                cur = None
            elif eb.get("type") == "AstStatIf":
                cur = eb
            else:
                out.append((chain + negs, eb.get("body", [])))
                for s in eb.get("body", []):
                    st2 = s.get("type")
                    if st2 in ("AstStatIf", "AstStatWhile", "AstStatNumericFor", "AstStatForIn"):
                        walk_if(s, chain + negs)
                cur = None

    def negate_cmp(c):
        kind, v = c
        flipmap = {"CompareEq": ("CompareNe", v), "CompareNe": ("CompareEq", v),
                   "CompareLt": ("CompareGe", v), "CompareGe": ("CompareLt", v),
                   "CompareLe": ("CompareGt", v), "CompareGt": ("CompareLe", v)}
        return flipmap.get(kind, (kind, v))

    # top-level: descend through the mode-if's thenbody (while/block) into
    # the dispatch if-trees
    def descend(node):
        if isinstance(node, list):
            for s in node:
                descend(s)
            return
        if not isinstance(node, dict):
            return
        t = node.get("type")
        if t == "AstStatWhile":
            descend(node["body"].get("body", []))
        elif t == "AstStatBlock":
            descend(node.get("body", []))
        elif t == "AstStatIf":
            walk_if(node, [])

    if tree_stmt.get("type") == "AstStatIf":
        descend(tree_stmt["thenbody"].get("body", []))
    return out


def marker_of_chain(chain):
    for kind, c in chain:
        if kind == "CompareEq":
            return int(c)
    lo = hi = None
    holes = []
    for kind, c in chain:
        if c is None:
            continue
        if kind == "CompareGe":
            lo = c if lo is None else max(lo, c)
        elif kind == "CompareGt":
            lo = c + 1 if lo is None else max(lo, c + 1)
        elif kind == "CompareLe":
            hi = c if hi is None else min(hi, c)
        elif kind == "CompareLt":
            hi = c - 1 if hi is None else min(hi, c - 1)
        elif kind == "CompareNe":
            holes.append(c)
    if lo is not None and hi is not None:
        cands = [v for v in range(lo, hi + 1) if v not in holes]
        if len(cands) == 1:
            return cands[0]
    if hi is not None and lo is None:
        cands = [v for v in range(0, hi + 1) if v not in holes]
        if len(cands) == 1:
            return cands[0]
    return None


def main():
    src, out = sys.argv[1], sys.argv[2]
    root = load_ast(src)
    fn = root["body"][0]["values"][0]["body"]
    control = {}
    for st in fn["body"]:
        if st.get("type") != "AstStatIf":
            continue
        cond = st["condition"]
        if cond.get("op") != "CompareEq":
            continue
        mode = int(cond["right"].get("value"))
        ctrl = {}
        for chain, stmts in arm_stmts_of(st):
            op = marker_of_chain(chain)
            if op is None:
                continue
            # scan statements for e/h assignments
            sem = scan_ctrl(stmts)
            if sem:
                ctrl[str(op)] = sem
        control[str(mode)] = ctrl
        print(f"mode {mode}: {len(ctrl)} ops with control semantics")
    json.dump(control, open(out, "w"), indent=1)
    print(f"wrote {out}")


def scan_ctrl(stmts):
    """find assignments to e / h in an arm's statement list (shadow-aware)"""
    # pass 1: shadow aliases (local q = e)
    aliases = {}

    def collect_aliases(stmts_):
        for s in stmts_:
            t = s.get("type")
            if t == "AstStatLocal":
                names = [v.get("name") for v in s.get("vars", [])]
                vals = s.get("values") or []
                for i, nm in enumerate(names):
                    if i < len(vals) and vals[i].get("type") == "AstExprLocal" \
                            and vals[i]["local"]["name"] == "e":
                        aliases[nm] = "e"
            elif t == "AstStatIf":
                collect_aliases(s.get("thenbody", {}).get("body", []))
                eb = s.get("elsebody")
                if eb is not None:
                    collect_aliases(eb if isinstance(eb, list) else eb.get("body", []))
    collect_aliases(stmts)
    sem = {}
    for s in stmts:
        t = s.get("type")
        if t == "AstStatAssign":
            vars_ = s["vars"]
            vals = s.get("values", [])
            for i, var in enumerate(vars_):
                if var.get("type") == "AstExprLocal":
                    nm = lname(var)
                    if nm in ("e", "h"):
                        val = vals[i] if i < len(vals) else None
                        sem.setdefault(nm, []).append(expr_desc(val, aliases))
        elif t == "AstStatCompoundAssign":
            var = s["var"]
            if var.get("type") == "AstExprLocal":
                nm = lname(var)
                if nm in ("e", "h"):
                    sem.setdefault(nm, []).append({"kind": "compound", "op": s["op"],
                                                   "value": expr_desc(s["value"], aliases)})
        elif t == "AstStatIf":
            sub = scan_ctrl(s.get("thenbody", {}).get("body", []))
            for k, v in sub.items():
                sem.setdefault(k, []).append({"kind": "cond-then", "inner": v})
            eb = s.get("elsebody")
            if eb is not None:
                ebs = eb if isinstance(eb, list) else eb.get("body", [])
                sub2 = scan_ctrl(ebs)
                for k, v in sub2.items():
                    sem.setdefault(k, []).append({"kind": "cond-else", "inner": v})
    return sem


def expr_desc(node, aliases=None):
    if node is None:
        return {"kind": "nil"}
    t = node.get("type")
    if t == "AstExprConstantNumber":
        return {"kind": "const", "value": node.get("value")}
    if t == "AstExprBinary":
        op = node.get("op")
        if op == "Add" and node["right"].get("type") == "AstExprConstantNumber" \
                and node["left"].get("type") == "AstExprIndexExpr":
            base = idx_desc(node["left"], aliases)
            if base:
                return {"kind": "field+1", "field": base}
        if op in ("And", "Or"):
            return {"kind": "ifelse", "then": expr_desc(node["left"], aliases),
                    "else": expr_desc(node["right"], aliases)}
        return {"kind": "bin", "op": op, "left": expr_desc(node["left"], aliases),
                "right": expr_desc(node["right"], aliases)}
    if t == "AstExprIndexExpr":
        base = idx_desc(node, aliases)
        if base:
            return {"kind": "field", "field": base}
        return {"kind": "expr", "t": t}
    if t == "AstExprLocal":
        nm = lname(node)
        if aliases and nm in aliases:
            return {"kind": "local", "name": aliases[nm]}
        return {"kind": "local", "name": nm}
    if t == "AstExprCall":
        f = node.get("func")
        return {"kind": "call", "func": (f.get("global") if f.get("type") == "AstExprGlobal" else "?")}
    if t == "AstExprIfElse":
        return {"kind": "ifelse", "then": expr_desc(node.get("trueExpr"), aliases),
                "else": expr_desc(node.get("falseExpr"), aliases)}
    return {"kind": "expr", "t": t}


def idx_desc(node, aliases=None):
    """field descriptor for X[e]-style index (shadow-aware)"""
    ex = node.get("expr")
    idx = node.get("index")
    iname = None
    if idx is not None:
        if idx.get("type") == "AstExprLocal":
            iname = lname(idx)
        elif idx.get("type") == "AstExprBinary":
            iname = "e"
    if iname is not None and aliases:
        iname = aliases.get(iname, iname)
    if ex.get("type") == "AstExprGlobal" and iname == "e":
        return ex.get("global")
    return None


if __name__ == "__main__":
    main()
