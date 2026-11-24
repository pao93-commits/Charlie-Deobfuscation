#!/usr/bin/env python3
"""v15_opmap.py -- enumerate the v15.0 VM dispatch trees: (mode, opcode) -> body.

Walks the AST of the VM closure (function at a known location), finds the four
`if h==N then while true do <dispatch tree> end` branches, and enumerates all
root-to-leaf paths where every condition constrains the fetch variable (o).
Emits JSON: {mode: {op: [stmt-render...]}} plus constraint coverage.

Usage: v15_opmap.py <ast.json> <closure-loc> <out.json>
"""
import json
import sys

OP_REFS = set()


OPN = {'CompareGe': '>=', 'CompareLt': '<', 'CompareEq': '==',
       'CompareNe': '~=', 'CompareGt': '>', 'CompareLe': '<=',
       'Add': '+', 'Sub': '-', 'Mul': '*', 'Div': '/', 'Mod': '%',
       'FloorDiv': '//', 'Pow': '^', 'Concat': '..'}


def render_expr(n, d=0):
    t = n.get("type")
    if t == "AstExprLocal":
        return n.get("local", {}).get("name", "?")
    if t == "AstExprGlobal":
        return n.get("global", "?")
    if t == "AstExprConstantNumber":
        v = n.get("value")
        return str(int(v)) if float(v).is_integer() else str(v)
    if t == "AstExprConstantString":
        v = n.get("value", "")
        return "'%s'" % v if len(v) < 40 else "STR#%d" % len(v)
    if t == "AstExprConstantBool":
        return "true" if n.get("value") else "false"
    if t == "AstExprConstantNil":
        return "nil"
    if t == "AstExprVararg" or t == "AstExprVarargs":
        return "..."
    if t == "AstExprIndexName":
        return "%s.%s" % (render_expr(n.get("expr", {}), d + 1), n.get("index"))
    if t == "AstExprIndexString":
        return "%s[%s]" % (render_expr(n.get("expr", {}), d + 1), render_expr(n.get("index", {}), d + 1))
    if t == "AstExprIndex" or t == "AstExprIndexExpr":
        return "%s[%s]" % (render_expr(n.get("expr", {}), d + 1), render_expr(n.get("index", {}), d + 1))
    if t == "AstExprCall":
        f = n.get("func", {})
        selfc = n.get("self")
        args = n.get("args", []) or []
        if selfc:
            return "%s:%s(%s)" % (render_expr(f.get("expr", {}), d + 1), f.get("index"), ", ".join(render_expr(a, d + 1) for a in args))
        return "%s(%s)" % (render_expr(f, d + 1), ", ".join(render_expr(a, d + 1) for a in args))
    if t == "AstExprFunction":
        return "fn@%s" % (n.get("location", "?"))
    if t == "AstExprBinary":
        op = OPN.get(n.get("op"), n.get("op"))
        return "(%s %s %s)" % (render_expr(n.get("left", {}), d + 1), op, render_expr(n.get("right", {}), d + 1))
    if t == "AstExprUnary":
        op = n.get("op")
        if op == "Not":
            op = "not "
        elif op == "Minus":
            op = "-"
        elif op == "Len":
            op = "#"
        return "%s(%s)" % (op, render_expr(n.get("expr", {}), d + 1))
    if t == "AstExprGroup":
        return render_expr(n.get("expr", {}), d)
    if t == "AstExprIfElseExpr":
        return "(if %s then %s else %s)" % (render_expr(n.get("condition", {}), d + 1), render_expr(n.get("trueExpr", {}), d + 1), render_expr(n.get("falseExpr", {}), d + 1))
    if t == "AstExprTable":
        items = n.get("items", [])
        if len(items) == 0:
            return "{}"
        parts = []
        for it in items[:6]:
            k, v = it.get("key"), it.get("value")
            if k is not None:
                parts.append("[%s]=%s" % (render_expr(k, d + 1), render_expr(v, d + 1)))
            else:
                parts.append(render_expr(v, d + 1))
        suffix = (",..." if len(items) > 6 else "")
        return "{%s%s}" % (", ".join(parts), suffix)
    return t or "?"


def render_stmt(s, ind=0):
    out = []
    pad = "  " * ind
    t = s.get("type")
    if t == "AstStatLocal":
        names = [v.get("name") for v in s.get("vars", []) if isinstance(v, dict)]
        vals = s.get("values", []) or s.get("list", []) or []
        out.append(pad + "local " + ", ".join(names) + (" = " + ", ".join(render_expr(v) for v in vals) if vals else ""))
    elif t == "AstStatAssign":
        vs = s.get("vars", []) or s.get("list", []) or []
        es = s.get("values", []) or s.get("exprlist", []) or []
        out.append(pad + ", ".join(render_expr(v) for v in vs) + " = " + ", ".join(render_expr(e) for e in es))
    elif t == "AstStatAssignList":
        vs = s.get("vars", []) or []
        es = s.get("values", []) or []
        out.append(pad + ", ".join(render_expr(v) for v in vs) + " = " + ", ".join(render_expr(e) for e in es))
    elif t == "AstStatExprCall" or t == "AstStatExpr" or t == "AstStatCall":
        f = s.get("func", s.get("expr", {}))
        out.append(pad + render_expr(f))
    elif t == "AstStatReturn":
        vals = s.get("list", []) or s.get("values", []) or []
        out.append(pad + "return " + ", ".join(render_expr(v) for v in vals))
    elif t == "AstStatIf":
        cond = render_expr(s.get("condition", {}))
        out.append(pad + "if %s then" % cond)
        for st in (s.get("body", {}) or {}).get("body", []) if isinstance(s.get("body"), dict) else (s.get("body") or []):
            out.extend(render_stmt(st, ind + 1))
        for ef in s.get("elseIfList") or []:
            out.append(pad + "elseif %s then" % render_expr(ef.get("condition", {})))
            for st in (ef.get("body", {}) or {}).get("body", []) if isinstance(ef.get("body"), dict) else (ef.get("body") or []):
                out.extend(render_stmt(st, ind + 1))
        eb = s.get("elseBody")
        if eb is not None:
            out.append(pad + "else")
            for st in (eb.get("body", []) if isinstance(eb, dict) else eb) or []:
                out.extend(render_stmt(st, ind + 1))
        out.append(pad + "end")
    elif t == "AstStatWhile":
        out.append(pad + "while %s do" % render_expr(s.get("condition", {})))
        b = s.get("body")
        for st in (b.get("body", []) if isinstance(b, dict) else b) or []:
            out.extend(render_stmt(st, ind + 1))
        out.append(pad + "end")
    elif t == "AstStatNumericFor":
        out.append(pad + "for %s=%s,%s%s do" % (
            (s.get("var") or {}).get("name"),
            render_expr(s.get("from", {})), render_expr(s.get("to", {})),
            ("," + render_expr(s.get("step", {})) if s.get("step") else "")))
        b = s.get("body")
        for st in (b.get("body", []) if isinstance(b, dict) else b) or []:
            out.extend(render_stmt(st, ind + 1))
        out.append(pad + "end")
    elif t == "AstStatGenericFor":
        out.append(pad + "for %s in %s do" % (
            ", ".join((v or {}).get("name", "?") for v in s.get("vars", []) if isinstance(v, dict)),
            ", ".join(render_expr(e) for e in s.get("exprs", []) or s.get("list", []) or [])))
        b = s.get("body")
        for st in (b.get("body", []) if isinstance(b, dict) else b) or []:
            out.extend(render_stmt(st, ind + 1))
        out.append(pad + "end")
    elif t == "AstStatDo":
        b = s.get("body")
        out.append(pad + "do")
        for st in (b.get("body", []) if isinstance(b, dict) else b) or []:
            out.extend(render_stmt(st, ind + 1))
        out.append(pad + "end")
    elif t == "AstStatBreak":
        out.append(pad + "break")
    elif t == "AstStatRepeat":
        out.append(pad + "repeat")
        b = s.get("body")
        for st in (b.get("body", []) if isinstance(b, dict) else b) or []:
            out.extend(render_stmt(st, ind + 1))
        out.append(pad + "until " + render_expr(s.get("condition", {})))
    else:
        out.append(pad + "<?%s>" % t)
    return out


def stmts_of(x):
    if x is None:
        return []
    if isinstance(x, list):
        return x
    if isinstance(x, dict):
        if x.get("type") == "AstStatBlock":
            return x.get("body", [])
        return [x]
    return []


def if_parts(st):
    """Flatten an if node: [(cond, thenbody-stmts), ...], else-stmts.
    Elseifs are represented as nested ifs inside elsebody."""
    arms = [(st.get("condition", {}), stmts_of(st.get("thenbody")))]
    eb = st.get("elsebody")
    while isinstance(eb, dict) and eb.get("type") == "AstStatIf" and "condition" in eb:
        arms.append((eb.get("condition", {}), stmts_of(eb.get("thenbody"))))
        eb = eb.get("elsebody")
    else_stmts = stmts_of(eb) if eb is not None else []
    return arms, else_stmts


def is_cond_on(cond, var):
    """True if the condition expression references only var comparisons."""
    txt = render_expr(cond)
    return var in txt


def collect(node, cons, leaves, var, depth=0, pre=None):
    """node: list of stmts. Find the if-chain on var; enumerate leaves.
    pre: statements walked over so far (they belong to the leaf)."""
    if depth > 60:
        return
    if pre is None:
        pre = []
    if not isinstance(node, list):
        node = stmts_of(node)
    if not node:
        leaves.append((cons, list(pre)))
        return
    head, rest = node[0], node[1:]
    t = head.get("type")
    if t == "AstStatIf" and is_cond_on(head.get("condition", {}), var):
        arms, else_stmts = if_parts(head)
        for cond, body in arms:
            collect(body + rest, cons + [("T", render_expr(cond))], leaves, var, depth + 1, list(pre))
        if head.get("elsebody") is not None:
            collect(else_stmts + rest, cons + [("F", render_expr(head.get("condition", {})))], leaves, var, depth + 1, list(pre))
    else:
        collect(rest, cons, leaves, var, depth + 1, pre + [head])


def sat(cons, v):
    """Evaluate constraint list for opcode v (naive eval of o<expr forms)."""
    for kind, expr in cons:
        # expr like "(o < 18)" or "(o >= 9)" or "(o == 14)"
        m = expr.strip("()")
        parts = m.split()
        if len(parts) != 3:
            return None
        a, op, b = parts
        if a != "o":
            return None
        try:
            b = int(b)
        except ValueError:
            return None
        ok = {"<": v < b, "<=": v <= b, ">": v > b, ">=": v >= b, "==": v == b, "~=": v != b}.get(op)
        if ok is None:
            return None
        if kind == "T" and not ok:
            return False
        if kind == "F" and ok:
            return False
    return True


def main():
    ast_path, loc, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
    a = json.load(open(ast_path))

    fn = [None]

    def walk(n):
        if isinstance(n, dict):
            if n.get("type") == "AstExprFunction" and n.get("location") == loc:
                fn[0] = n
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)

    walk(a["root"])
    if fn[0] is None:
        print("closure not found")
        return
    body = stmts_of(fn[0].get("body"))
    # body = [local decls..., if h==43 ..., if h==15 ..., if h==40 ..., if h==86 ...]
    modes = []
    for st in body:
        if st.get("type") == "AstStatIf":
            cond = render_expr(st.get("condition", {}))
            if "h ==" in cond or "h==" in cond:
                hval = None
                for tok in cond.replace("(", " ").replace(")", " ").split():
                    if tok.isdigit():
                        hval = int(tok)
                        break
                wb = stmts_of(st.get("thenbody") or st.get("body"))
                # while true do <tree> end
                tree = []
                for st2 in wb:
                    if st2.get("type") == "AstStatWhile":
                        tree = stmts_of(st2.get("body"))
                modes.append((hval, tree))
    print(f"modes found: {[m for m, _ in modes]}")
    result = {}
    for hval, tree in modes:
        if hval is None:
            continue
        core = [s for s in tree if not (s.get("type") == "AstStatLocal" and render_expr(s).startswith("local o ="))]
        core = [s for s in core if s.get("type") != "AstStatCompoundAssign"]
        leaves = []
        collect(core, [], leaves, "o")
        opmap = {}
        ambiguous = []
        for cons, stmts in leaves:
            matched = []
            for v in range(0, 260):
                if sat(cons, v):
                    matched.append(v)
            if matched:
                rendered = []
                for s in stmts:
                    rendered.extend(render_stmt(s, 0))
                entry = {"ops": matched, "stmts": rendered}
                if len(matched) == 1:
                    opmap[matched[0]] = entry
                else:
                    ambiguous.append(entry)
        result[str(hval)] = {"ops": {str(k): v for k, v in sorted(opmap.items())}, "ambiguous": ambiguous}
        print(f"  mode {hval}: {len(opmap)} single-op leaves, {len(ambiguous)} ambiguous (covering ops "
              f"{sum(len(x['ops']) for x in ambiguous)})")
    json.dump(result, open(out_path, "w"), indent=1)
    print(f"-> {out_path}")


if __name__ == "__main__":
    main()
