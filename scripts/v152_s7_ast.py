#!/usr/bin/env python3
"""v152_s7_ast.py -- per-op arm extraction for the script7 mode-112 loop.

Adapted from v152_s94_ast.py: the loop is `while true do local D=j[p] ...`
(the AST root is the while statement), dispatch variable D, register file i.
"""
import json

AST = json.load(open("/tmp/s7_tree_ast.json"))["root"]
OUT = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
       "cap7_v8/s7_arms_ast.json")

CMP = {"CompareLt": "<", "CompareLe": "<=", "CompareGt": ">",
       "CompareGe": ">=", "CompareEq": "==", "CompareNe": "~="}
ARITH = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/", "IDiv": "//",
         "Mod": "%", "Pow": "^", "Concat": ".."}
UN = {"Not": "not ", "Minus": "-", "Len": "#"}


def is_d_cond(cond):
    while cond.get("type") == "AstExprGroup":
        cond = cond.get("expr", {})
    if cond.get("type") == "AstExprBinary" and cond.get("op") in CMP:
        l, r = cond.get("left", {}), cond.get("right", {})
        if (l.get("local") or {}).get("name") == "D" and \
                r.get("type") == "AstExprConstantNumber":
            return (False, CMP[cond["op"]], r.get("value"))
    if cond.get("type") == "AstExprUnary" and cond.get("op") == "Not":
        inner = cond.get("expr", {})
        while inner.get("type") == "AstExprGroup":
            inner = inner.get("expr", {})
        if inner.get("type") == "AstExprBinary" and inner.get("op") in CMP:
            l, r = inner.get("left", {}), inner.get("right", {})
            if (l.get("local") or {}).get("name") == "D" and \
                    r.get("type") == "AstExprConstantNumber":
                return (True, CMP[inner["op"]], r.get("value"))
    return None


def render(node):
    if node is None:
        return ""
    t = node.get("type", "")
    if t == "AstExprLocal":
        return (node.get("local") or {}).get("name", "?")
    if t == "AstExprGlobal":
        return node.get("global", "?")
    if t == "AstExprConstantNumber":
        v = node.get("value")
        return str(int(v)) if isinstance(v, float) and v == int(v) else str(v)
    if t == "AstExprConstantString":
        return repr(node.get("value"))
    if t == "AstExprConstantBool":
        return "true" if node.get("value") else "false"
    if t == "AstExprConstantNil":
        return "nil"
    if t == "AstExprVarargs":
        return "..."
    if t == "AstExprIndexExpr":
        return "%s[%s]" % (render(node.get("expr")), render(node.get("index")))
    if t == "AstExprIfElse":
        return "(if %s then %s else %s)" % (render(node.get("condition")),
                                            render(node.get("trueExpr")),
                                            render(node.get("falseExpr")))
    if t == "AstExprGroup":
        return "(%s)" % render(node.get("expr"))
    if t == "AstExprBinary":
        op = node.get("op")
        l, r = render(node.get("left")), render(node.get("right"))
        sym = ARITH.get(op) or CMP.get(op) or op
        return "(%s %s %s)" % (l, sym, r)
    if t == "AstExprUnary":
        return "%s(%s)" % (UN.get(node.get("op"), node.get("op")),
                           render(node.get("expr")))
    if t == "AstExprIndexName":
        return "%s.%s" % (render(node.get("expr")), node.get("name"))
    if t == "AstExprIndexRaw":
        return "%s[%s]" % (render(node.get("expr")), render(node.get("index")))
    if t == "AstExprCall":
        fn = render(node.get("func"))
        args = ", ".join(render(a) for a in node.get("args", []) if a)
        return "%s(%s)" % (fn, args)
    if t == "AstExprFunction":
        names = [a.get("name", "?") for a in node.get("args", [])]
        if node.get("vararg"):
            names.append("...")
        body = render_block(node.get("body", {}), 1)
        return "function(%s)\n%s\nend" % (", ".join(names), body)
    if t == "AstExprTable":
        items = []
        for it in node.get("items", []):
            k = it.get("key")
            v = render(it.get("value"))
            items.append("[%s]=%s" % (render(k), v) if k else v)
        return "{%s}" % ", ".join(items)
    if t == "AstStatAssign":
        vs = ", ".join(render(v) for v in node.get("vars", []) if v)
        es = ", ".join(render(v) for v in node.get("values", []) if v)
        return "%s = %s" % (vs, es)
    if t == "AstStatCompoundAssign":
        sym = ARITH.get(node.get("op"), node.get("op"))
        return "%s %s= %s" % (render(node.get("var")), sym,
                              render(node.get("value")))
    if t == "AstStatLocal":
        vs = ", ".join(v.get("name", "?") for v in node.get("vars", []))
        es = ", ".join(render(v) for v in node.get("values", []) if v)
        return "local %s%s" % (vs, (" = " + es) if es else "")
    if t == "AstStatExpr":
        return render(node.get("expr"))
    if t == "AstStatIf":
        c = render(node.get("condition"))
        tb = render_block(node.get("thenbody", {}), 1)
        eb = node.get("elsebody")
        out = "if %s then\n%s" % (c, tb)
        if eb is not None:
            if eb.get("type") == "AstStatIf":
                out += "\nelse %s" % render(eb)
            else:
                out += "\nelse\n%s" % render_block(eb, 1)
        out += "\nend"
        return out
    if t == "AstStatWhile":
        return "while %s do\n%s\nend" % (render(node.get("condition")),
                                         render_block(node.get("body", {}), 1))
    if t == "AstStatNumericFor":
        vs = ", ".join(v.get("name", "?") for v in node.get("vars", []))
        es = ", ".join(render(v) for v in node.get("exprs", []) if v)
        return "for %s = %s do\n%s\nend" % (vs, es,
                                            render_block(node.get("body", {}), 1))
    if t == "AstStatReturn":
        es = ", ".join(render(v) for v in node.get("list", []) if v)
        return "return %s" % es
    if t == "AstStatBreak":
        return "break"
    if t == "AstStatContinue":
        return "continue"
    if t == "AstStatBlock":
        return render_block(node, 0)
    return "?%s" % t


def render_block(node, indent=0):
    if node is None:
        return ""
    sts = node.get("body", []) if node.get("type") == "AstStatBlock" else []
    pad = "  " * indent
    return "\n".join(pad + render(st).replace("\n", "\n" + pad)
                     for st in sts if st)


def block_stmts(node):
    if node is None:
        return []
    if node.get("type") == "AstStatIf":
        return [node]
    return node.get("body", []) if node.get("type") == "AstStatBlock" else []


def descend(stmts, op, path=""):
    for st in stmts:
        if st.get("type") == "AstStatIf":
            zc = is_d_cond(st.get("condition", {}))
            if zc is None:
                continue
            neg, cmpop, val = zc
            take = {"<": op < val, "<=": op <= val, ">": op > val,
                    ">=": op >= val, "==": op == val, "~=": op != val}[cmpop]
            if neg:
                take = not take
            tag = "%s%d" % ("!" if neg else "", val)
            if take:
                return descend(block_stmts(st.get("thenbody", {})),
                               op, path + "T" + tag)
            eb = st.get("elsebody")
            if eb is None:
                continue
            return descend(block_stmts(eb), op, path + "F" + tag)
    text = "\n".join(render(st) for st in stmts if st)
    return (text, path)


def main():
    loop = AST
    if loop.get("type") == "AstStatBlock":
        loop = loop.get("body", [])[0]
    body = loop.get("body", {}).get("body", [])
    idx = None
    for k, st in enumerate(body):
        if st.get("type") == "AstStatLocal":
            vs = st.get("vars", [])
            if vs and vs[0].get("name") == "D":
                idx = k
                break
    assert idx is not None, "local D= not found"
    tree = body[idx + 1:]
    arms, paths = {}, {}
    for op in range(0, 256):
        text, path = descend(tree, op)
        arms[op] = text
        paths[op] = path
    json.dump({"arms": arms, "paths": paths}, open(OUT, "w"))
    print("wrote", OUT)
    EXEC = [5, 16, 33, 40, 42, 68, 70, 73, 85, 94, 100, 106, 119, 137, 139,
            146, 152, 159, 173, 174, 179]
    for op in EXEC:
        print("== op %d == %s" % (op, arms[op][:230].replace("\n", " | ")))


if __name__ == "__main__":
    main()
