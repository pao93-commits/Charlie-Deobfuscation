#!/usr/bin/env python3
"""v152_outer_ast.py -- build the outer-VM (L8) per-op arm table from the
luau-ast JSON of the instrumented chunk.

Finds the `if s==94 then while true do ... end` dispatch, descends the
if/elseif chain numerically per op value, and emits:
  <outdir>/l8_arms_ast.txt   unique arm bodies (rendered Luau) with op counts
  <outdir>/l8_opmap.json     op -> {arm, text}
"""
import json
import os
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v7"

AST = json.load(open("/tmp/l8_ast.json"))


def render(node):
    t = node.get("type")
    if t == "LocalStatement" or t == "LocalAssign":
        names = [render(v) for v in node.get("variables", [])]
        vals = [render(v) for v in node.get("init", [])]
        s = "local " + ", ".join(names)
        if vals:
            s += " = " + ", ".join(vals)
        return s
    if t == "AssignStatement" or t == "Assign":
        lhs = ", ".join(render(v) for v in node.get("variables", []))
        rhs = ", ".join(render(v) for v in node.get("init", []))
        return f"{lhs} = {rhs}"
    if t == "CallStatement":
        return render(node["expression"])
    if t == "Call" or t == "Index":
        base = render(node.get("base") or node.get("func", {}))
        if t == "Call":
            args = ", ".join(render(a) for a in node.get("args", []))
            return f"{base}({args})"
        idx = render(node["index"])
        return f"{base}[{idx}]"
    if t == "MethodCall":
        return (f"{render(node['base'])}:{node['name']}("
                + ", ".join(render(a) for a in node.get("args", [])) + ")")
    if t == "Identifier" or t == "Name":
        return node.get("name", "?")
    if t == "NumericLiteral" or t == "Number":
        return str(node.get("value", "?"))
    if t == "StringLiteral":
        v = node.get("value", "")
        return "'" + v.replace("\\", "\\\\").replace("'", "\\'") + "'"
    if t == "BooleanLiteral":
        return "true" if node.get("value") else "false"
    if t == "NilLiteral" or t == "Nil":
        return "nil"
    if t == "VarargLiteral" or t == "Vararg":
        return "..."
    if t == "BinaryExpression" or t == "Binary":
        op = node.get("operator", "?")
        return f"({render(node['left'])} {op} {render(node['right'])})"
    if t == "UnaryExpression" or t == "Unary":
        return f"({node.get('operator','?')}{render(node['operand'])})"
    if t == "LogicalExpression" or t == "Logical":
        op = node.get("operator", "?")
        return f"({render(node['left'])} {op} {render(node['right'])})"
    if t == "IfStatement" or t == "If":
        parts = []
        for i, cl in enumerate(node.get("clauses", [])):
            cond = render(cl["condition"])
            body = render_body(cl.get("body", []))
            parts.append(("if " if i == 0 else "elseif ") + cond
                         + " then " + body)
        els = node.get("elseBody")
        if els:
            parts.append("else " + render_body(els))
        return " ".join(parts) + " end"
    if t == "IfClause":
        return render_body(node.get("body", []))
    if t == "DoStatement" or t == "Do":
        return "do " + render_body(node.get("body", [])) + " end"
    if t == "WhileStatement" or t == "While":
        return ("while " + render(node["condition"]) + " do "
                + render_body(node.get("body", [])) + " end")
    if t == "RepeatStatement":
        return ("repeat " + render_body(node.get("body", [])) + " until "
                + render(node["condition"]))
    if t == "NumericForStatement" or t == "NumericFor":
        names = ", ".join(render(n) for n in node.get("variables", []))
        it = ", ".join(render(v) for v in node.get("iterators", []))
        return (f"for {names} = {it} do "
                + render_body(node.get("body", [])) + " end")
    if t == "GenericForStatement" or t == "GenericFor":
        names = ", ".join(render(n) for n in node.get("variables", []))
        it = ", ".join(render(v) for v in node.get("iterators", []))
        return (f"for {names} in {it} do "
                + render_body(node.get("body", [])) + " end")
    if t == "FunctionDeclaration" or t == "Function":
        isloc = node.get("isLocal", False)
        names = []
        fn = node
        chain = []
        while fn.get("type") == "FunctionDeclaration" or \
                fn.get("type") == "Function":
            ident = fn.get("identifier")
            if ident is None:
                chain.append(None)
                fn = {}
                break
            if ident.get("type") in ("Identifier", "Name"):
                chain.append(ident.get("name"))
            else:
                chain.append(render(ident))
            fn = fn.get("identifier") or {}
        if node.get("isLocal"):
            head = "local function " + (chain[0] or "anon")
        else:
            head = "function " + (chain[0] or "anon")
        params = ", ".join(render(p) for p in node.get("parameters", []))
        return (head + "(" + params + ") "
                + render_body(node.get("body", [])) + " end")
    if t == "FunctionCallExpression" or t == "CallExpression":
        return (render(node.get("base") or node.get("callee", {})) + "("
                + ", ".join(render(a) for a in node.get("arguments", []))
                + ")")
    if t == "TableConstructorExpression" or t == "Table":
        fields = []
        for item in node.get("fields", []) or node.get("entries", []):
            ft = item.get("type")
            if ft in ("TableKey", "TableKeyString", "TableKeyValue"):
                k = render(item.get("key"))
                v = render(item.get("value"))
                if ft == "TableKeyString":
                    fields.append(f"{k} = {v}")
                else:
                    fields.append(f"[{k}] = {v}")
            elif ft in ("TableValue", "TableEntry"):
                fields.append(render(item.get("value")))
            else:
                fields.append(render(item))
        return "{" + ", ".join(fields) + "}"
    if t == "ReturnStatement" or t == "Return":
        vals = [render(v) for v in node.get("arguments", [])]
        return "return " + (", ".join(vals) if vals else "")
    if t == "BreakStatement" or t == "Break":
        return "break"
    if t == "ConditionalExpression" or t == "IfElseExpression":
        return (f"(if {render(node['condition'])} then "
                f"{render(node['expression'])} else "
                f"{render(node.get('elseExpression') or node.get('elseBody'))})")
    if t == "StringCall":
        return (render(node.get("base") or node.get("func", {}))
                + render(node.get("string")))
    if t == "TableIndexValue":
        return f"[{render(node.get('key'))}] = {render(node.get('value'))}"
    if t == "TableLiteralValue" or t == "TableValue":
        return render(node.get("value"))
    # fallback: raw json
    return f"<{t}>"


def render_body(stmts):
    return "; ".join(render(s) for s in stmts)


def find_dispatch(node):
    """find the IfStatement whose first clause condition renders to s==94
    and whose body contains a While with body[0] rendering 'local z=u[J]'"""
    if isinstance(node, dict):
        t = node.get("type")
        if t in ("IfStatement", "If"):
            cl = (node.get("clauses") or [{}])[0]
            cond = render(cl.get("condition", {}))
            body = cl.get("body") or []
            if cond.replace(" ", "") == "s==94" and body:
                w = body[0]
                if w.get("type") in ("WhileStatement", "While"):
                    wb = w.get("body") or []
                    if wb and render(wb[0]).replace(" ", "") == "localz=u[J]":
                        return w
        for k, v in node.items():
            if k in ("clauses",):
                for item in v:
                    r = find_dispatch(item)
                    if r:
                        return r
            elif isinstance(v, list):
                for item in v:
                    r = find_dispatch(item)
                    if r:
                        return r
            elif isinstance(v, dict):
                r = find_dispatch(v)
                if r:
                    return r
    elif isinstance(node, list):
        for item in node:
            r = find_dispatch(item)
            if r:
                return r
    return None


def eval_cond_node(node, op):
    t = node.get("type")
    if t == "UnaryExpression":
        assert node.get("operator") == "not "
        return not eval_cond_node(node["operand"], op)
    if t == "BinaryExpression":
        o = node["operator"]
        l = eval_cond_node(node["left"], op)
        r = eval_cond_node(node["right"], op)
        return {"<": l < r, "<=": l <= r, ">": l > r, ">=": l >= r,
                "==": l == r, "~=": l != r}[o]
    if t in ("Identifier", "Name"):
        assert node["name"] == "z"
        return op
    if t in ("NumericLiteral", "Number"):
        return node["value"]
    raise ValueError(f"cond node {t}")


def descend(clauses, else_body, op):
    for cl in clauses:
        try:
            take = eval_cond_node(cl["condition"], op)
        except (ValueError, AssertionError, KeyError):
            return ("COND", render(cl["condition"]))
        if take:
            return ("THEN", cl.get("body", []))
    return ("ELSE", else_body)


def stmts_to_arm(stmts):
    """render statement list; strip leading 'local E;' style locals? no --
    keep everything (semantics matter)"""
    return render_body(stmts)


def main():
    loop = find_dispatch(AST)
    assert loop, "dispatch not found"
    body = loop["body"]
    # body[0] = local z=u[J]; body[1] = the big if chain
    chain = body[1]
    assert chain.get("type") in ("IfStatement", "If"), chain.get("type")
    clauses = chain.get("clauses", [])
    else_body = chain.get("elseBody")

    opmap = {}
    arms = []
    arm_ids = {}
    for op in range(0, 256):
        kind, payload = descend(clauses, else_body, op)
        if kind in ("THEN", "ELSE"):
            text = stmts_to_arm(payload)
            key = text
            if key not in arm_ids:
                arm_ids[key] = len(arms)
                arms.append(key)
            opmap[op] = {"arm": arm_ids[key], "text": text}
        else:
            opmap[op] = {"arm": None, "text": f"{kind}:{payload[:80]}"}

    with open(OUTDIR + "/l8_arms_ast.txt", "w", encoding="latin-1") as f:
        for i, a in enumerate(arms):
            cnt = sum(1 for v in opmap.values() if v["arm"] == i)
            f.write(f"--- arm {i} ({cnt} ops) ---\n{a}\n\n")
    json.dump(opmap, open(OUTDIR + "/l8_opmap_ast.json", "w"), indent=0)
    print(f"unique arms: {len(arms)}; mapped ops: "
          f"{sum(1 for v in opmap.values() if v['arm'] is not None)}")
    for i, a in enumerate(arms[:14]):
        print(f"  arm {i}: {a[:120]}")


if __name__ == "__main__":
    main()
