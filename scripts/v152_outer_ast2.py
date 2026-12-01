#!/usr/bin/env python3
"""v152_outer_ast2.py (v2) -- descend the L8 dispatch tree per op using the
REAL luau-ast schema of this binary:
  AstStatIf {condition, thenbody, elsebody}
  AstExprBinary {op: CompareGe.., left, right}
  AstExprLocal {local:{name}} / AstExprGlobal {name} / AstExprConstantNumber
Emits l8_arms_ast.txt + l8_opmap_ast.json with rendered arm text.
"""
import json

AST = json.load(open("/tmp/l8_ast.json"))["root"]
OUT = ("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/"
       "cap1da2_v7")

CMP = {"CompareLt": "<", "CompareLe": "<=", "CompareGt": ">",
       "CompareGe": ">=", "CompareEq": "==", "CompareNe": "~="}
ARITH = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/", "IDiv": "//",
         "Mod": "%", "Pow": "^", "Concat": ".."}
UN = {"Not": "not ", "Minus": "-", "Len": "#"}
LOGIC = {"And": "and", "Or": "or"}


def find_dispatch(node):
    if isinstance(node, dict):
        if node.get("type") == "AstStatIf" and node.get("condition") is not None:
            c = node["condition"]
            if c.get("type") == "AstExprBinary" and c.get("op") == "CompareEq" \
                    and (c.get("left", {}).get("local", {}) or {}).get("name") == "s" \
                    and c.get("right", {}).get("value") == 94:
                bbs = node.get("thenbody", {}).get("body", [])
                for st in bbs:
                    if st.get("type") == "AstStatWhile":
                        return st
        if node.get("type") == "AstStatWhile":
            bbs = node.get("body", {}).get("body", [])
            for st in bbs[:6]:
                if st.get("type") == "AstStatLocal":
                    names = [v.get("name") for v in st.get("vars", [])]
                    vals = st.get("values", [])
                    if names == ["z"] and vals and \
                            vals[0].get("type") == "AstExprIndexExpr":
                        return node
        for v in node.values():
            if isinstance(v, list):
                for it in v:
                    r = find_dispatch(it)
                    if r:
                        return r
            elif isinstance(v, dict):
                r = find_dispatch(v)
                if r:
                    return r
    elif isinstance(node, list):
        for it in node:
            r = find_dispatch(it)
            if r:
                return r
    return None


def render(node):
    if node is None:
        return "nil"
    t = node.get("type")
    if t == "AstExprLocal":
        return node.get("local", {}).get("name") or node.get("name", "?")
    if t == "AstExprGlobal":
        return node.get("name", "?")
    if t == "AstExprConstantNumber":
        v = node.get("value")
        return str(int(v)) if isinstance(v, float) and v.is_integer() \
            else str(v)
    if t == "AstExprConstantString":
        v = str(node.get("value", ""))
        return "'" + v.replace("\\", "\\\\").replace("'", "\\'") + "'"
    if t == "AstExprConstantNil":
        return "nil"
    if t == "AstExprConstantBool":
        return "true" if node.get("value") else "false"
    if t == "AstExprVarargs":
        return "..."
    if t == "AstExprBinary":
        op = node["op"]
        sym = CMP.get(op) or ARITH.get(op) or LOGIC.get(op) or op
        return (f"({render(node['left'])} {sym} {render(node['right'])})")
    if t == "AstExprUnary":
        return f"({UN.get(node['op'], node['op'])}{render(node.get('expr'))})"
    if t == "AstExprGroup":
        return f"({render(node.get('expr') or node.get('body'))})"
    if t == "AstExprIndexExpr":
        return f"{render(node['expr'])}[{render(node['index'])}]"
    if t == "AstExprIndexName":
        return f"{render(node['expr'])}.{node.get('name', '?')}"
    if t == "AstExprCall":
        f = render(node["func"])
        args = ", ".join(render(a) for a in node.get("args", []))
        return f"{f}({args})"
    if t == "AstExprFunction":
        args = ", ".join(a.get("name", "?") for a in node.get("args", []))
        body = render_body(node.get("body", {}).get("body", []))
        return f"function({args}) {body} end"
    if t == "AstExprTable":
        items = []
        for it in node.get("items", []):
            if it.get("type") == "AstExprTableItem":
                k = it.get("key")
                if k is not None:
                    items.append(f"[{render(k)}]={render(it['value'])}")
                else:
                    items.append(render(it["value"]))
            else:
                items.append(render(it))
        return "{" + ", ".join(items) + "}"
    if t == "AstExprIfElse":
        return (f"(if {render(node['condition'])} then "
                f"{render(node.get('trueExpr'))} else "
                f"{render(node.get('falseExpr'))})")
    raise ValueError(f"render expr {t}")


def render_st(node, depth=0):
    ind = "  " * depth
    t = node.get("type")
    if t == "AstStatLocal":
        names = [v.get("name") for v in node.get("vars", [])]
        vals = node.get("values", [])
        s = f"{ind}local {', '.join(names)}"
        if vals:
            s += " = " + ", ".join(render(v) for v in vals)
        return s
    if t == "AstStatAssign":
        lhs = ", ".join(render(v) for v in node.get("vars", []))
        rhs = ", ".join(render(v) for v in node.get("values", []))
        return f"{ind}{lhs} = {rhs}"
    if t == "AstStatCompoundAssign":
        op = node.get("op", "Add")
        sym = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/"}.get(op, op)
        return (f"{ind}{render(node['var'])} {sym}= "
                f"{render(node['value'])}")
    if t == "AstStatExpr":
        return f"{ind}{render(node['expr'])}"
    if t == "AstStatIf":
        out = f"{ind}if {render(node['condition'])} then\n"
        for st in node.get("thenbody", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        eb = node.get("elsebody")
        if eb is not None:
            if eb.get("type") == "AstStatIf":
                out += render_st(eb, depth)
            else:
                out += f"{ind}else\n"
                for st in eb.get("body", []):
                    out += render_st(st, depth + 1) + "\n"
        return out + (f"{ind}end" if eb is not None or True else "")
    if t == "AstStatFor":
        names = [v.get("name") for v in node.get("vars", [])]
        vals = node.get("values", [])
        out = (f"{ind}for {', '.join(names)} = "
               f"{', '.join(render(v) for v in vals)} do\n")
        for st in node.get("body", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        return out + f"{ind}end"
    if t == "AstStatForIn":
        names = [v.get("name") for v in node.get("vars", [])]
        vals = node.get("values", [])
        out = (f"{ind}for {', '.join(names)} in "
               f"{', '.join(render(v) for v in vals)} do\n")
        for st in node.get("body", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        return out + f"{ind}end"
    if t == "AstStatWhile":
        out = f"{ind}while {render(node['condition'])} do\n"
        for st in node.get("body", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        return out + f"{ind}end"
    if t == "AstStatRepeat":
        out = f"{ind}repeat\n"
        for st in node.get("body", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        return out + f"{ind}until {render(node['condition'])}"
    if t == "AstStatReturn":
        vals = [render(v) for v in node.get("list", [])]
        return f"{ind}return {', '.join(vals)}" if vals else f"{ind}return"
    if t == "AstStatBreak":
        return f"{ind}break"
    if t == "AstStatDo":
        out = f"{ind}do\n"
        for st in node.get("body", {}).get("body", []):
            out += render_st(st, depth + 1) + "\n"
        return out + f"{ind}end"
    if t == "AstStatLocalFunction":
        return (f"{ind}local function "
                f"{node.get('vars',[{}])[0].get('name','?')}(...) end")
    if t == "AstStatFunction":
        return (f"{ind}function "
                f"{render(node.get('vars',[{}])[0])}(...) end")
    raise ValueError(f"render stat {t}")


def render_body(stmts):
    return ";\n".join(render_st(s) for s in stmts)


def eval_cond(node, op):
    t = node.get("type")
    if t == "AstExprUnary":
        assert node.get("op") in ("Not", "not"), node.get("op")
        return not eval_cond(node.get("expr"), op)
    if t == "AstExprBinary":
        o = node["op"]
        if o in LOGIC:
            l = eval_cond(node["left"], op)
            r = eval_cond(node["right"], op)
            return (l and r) if o == "And" else (l or r)
        l = eval_cond(node["left"], op)
        r = eval_cond(node["right"], op)
        return {CMP[k]: None for k in CMP} and \
            {"<": l < r, "<=": l <= r, ">": l > r, ">=": l >= r,
             "==": l == r, "~=": l != r}[CMP[o]]
    if t == "AstExprLocal":
        name = node.get("local", {}).get("name") or node.get("name")
        assert name == "z", name
        return op
    if t == "AstExprConstantNumber":
        return node["value"]
    raise ValueError(f"cond {t}")


def cond_var(s):
    c = s.get("condition", {})
    return (c.get("left", {}).get("local", {}) or {}).get("name") \
        or c.get("left", {}).get("name")


def block_is_chain(blk):
    """a then/else body = [prelude..., If(z)] -> (prelude_stmts, If) or None
    """
    bbs = blk.get("body", []) if blk else []
    for i, st in enumerate(bbs):
        if st.get("type") == "AstStatIf" and cond_var(st) == "z":
            return bbs[:i], st
    return None


def descend(node, op, prelude=None):
    prelude = list(prelude or [])
    while node is not None and node.get("type") == "AstStatIf":
        try:
            take = eval_cond(node["condition"], op)
        except (ValueError, AssertionError, KeyError):
            return ("COND", node["condition"])
        nxt = node.get("thenbody") if take else node.get("elsebody")
        if nxt is None:
            return ("END", prelude)
        if nxt.get("type") == "AstStatIf" and cond_var(nxt) == "z":
            node = nxt
            continue
        ch = block_is_chain(nxt)
        if ch:
            pre, nxt2 = ch
            prelude.extend(pre)
            node = nxt2
            continue
        bbs = nxt.get("body", [])
        return ("ARM", prelude + bbs)
    if node is None:
        return ("END", prelude)
    if node.get("type") == "AstStatBlock":
        return ("ARM", prelude + node.get("body", []))
    raise ValueError(f"else chain tail {node.get('type')}")


def main():
    loop = find_dispatch(AST)
    assert loop, "dispatch while not found"
    body = loop["body"]["body"]
    def cond_var(s):
        c = s.get("condition", {})
        return (c.get("left", {}).get("local", {}) or {}).get("name") \
            or c.get("left", {}).get("name")
    chain = next(s for s in body if s.get("type") == "AstStatIf"
                 and cond_var(s) == "z")
    opmap = {}
    arm_ids = {}
    arms = []
    for op in range(0, 256):
        kind, payload = descend(chain, op)
        if kind == "ARM":
            text = render_body(payload)
            key = text
            if key not in arm_ids:
                arm_ids[key] = len(arms)
                arms.append(key)
            opmap[op] = {"arm": arm_ids[key], "text": text}
        else:
            opmap[op] = {"arm": None, "text": kind}
    with open(OUT + "/l8_arms_ast.txt", "w", encoding="latin-1") as f:
        for i, a in enumerate(arms):
            cnt = sum(1 for v in opmap.values() if v["arm"] == i)
            f.write(f"--- arm {i} ({cnt} ops) ---\n{a}\n\n")
    json.dump(opmap, open(OUT + "/l8_opmap_ast.json", "w"), indent=0)
    mapped = sum(1 for v in opmap.values() if v["arm"] is not None)
    print(f"unique arms: {len(arms)}; mapped ops: {mapped}/256")
    for i, a in enumerate(arms[:10]):
        print(f"=== arm {i}: {a[:130]}")


if __name__ == "__main__":
    main()
