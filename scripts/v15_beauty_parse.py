#!/usr/bin/env python3
"""v15_beauty_parse.py -- mechanically extract the per-opcode handler bodies
of the v15.0 machine-table VM from the beautified VM source, using the
lua_subset recursive-descent parser (exact block structure, no heuristics).

For each of the four mode trees (`if h==N then ... end`), walks the if/elseif
chain on the fetched opcode `o`, tracking numeric constraints to every leaf,
and emits the EXACT statement AST per (mode, op).

Usage: v15_beauty_parse.py <beauty.luau> <out.json>
"""
import json
import re
import sys

import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_subset as ls


def collect_ops(node, out, mode_depth=0):
    """node: parsed statement list. Find the chain: while true do
    local o = j[e]; if o<...> ... e+=1 end. Walk If stmts whose condition
    references `o`."""
    if isinstance(node, dict):
        return
    for st in node:
        if st.get("t") == "If":
            branches = st["branches"]
            for cond, body in branches:
                collect_ops_from_chain(cond, body, out)


def o_constraint(cond, ops):
    """Narrow an explicit op SET by a condition AST. Returns None if cond
    does not constrain `o`."""
    if cond is None:
        return ops
    if cond.get("t") == "Unop" and cond.get("op") == "Not":
        inner = cond.get("e", {})
        sub = o_constraint(inner, ops)
        if sub is None:
            return None
        return set(ops) - sub
    if cond.get("t") == "Binop":
        l, r = cond.get("l", {}), cond.get("r", {})
        opl = cond.get("op")
        if l.get("t") == "Name" and l.get("name") == "o" and r.get("t") == "Number":
            v = r["v"]
            if not isinstance(v, (int, float)):
                return None
            if opl == "Lt":
                return {o for o in ops if o < v}
            if opl == "Le":
                return {o for o in ops if o <= v}
            if opl == "Gt":
                return {o for o in ops if o > v}
            if opl == "Ge":
                return {o for o in ops if o >= v}
            if opl == "Eq":
                return {v} if v in ops else set()
            if opl == "Ne":
                return {o for o in ops if o != v}
        if r.get("t") == "Name" and r.get("name") == "o" and l.get("t") == "Number":
            v = l["v"]
            if not isinstance(v, (int, float)):
                return None
            if opl == "Lt":
                return {o for o in ops if o > v}
            if opl == "Le":
                return {o for o in ops if o >= v}
            if opl == "Gt":
                return {o for o in ops if o < v}
            if opl == "Ge":
                return {o for o in ops if o <= v}
    return None


def walk_chain(cond, body, out, ops, implicit=False):
    """Walk an if-chain on `o`. `ops` = the ops still reachable at this
    branch (accumulates the chain prefix: each elseif only sees ops the
    previous branches did not take)."""
    nb = o_constraint(cond, ops) if cond is not None else set(ops)
    if not nb:
        return
    if cond is not None:
        implicit = False
    inner = next((s for s in body if s.get("t") == "If" and _refs_o(s)), None)
    remaining = set(nb)
    if inner is not None:
        idx = body.index(inner)
        pre = body[:idx]
        branches = inner["branches"]
        for bcond, bbody in branches:
            taken = o_constraint(bcond, remaining) if bcond is not None else set(remaining)
            if bcond is None:
                walk_chain(None, bbody, out, set(remaining), implicit=True)
            else:
                walk_chain(bcond, bbody, out, set(remaining), implicit)
            remaining -= (taken if taken is not None else set())
        for op in sorted(remaining):
            out.setdefault(op, {"pre": [], "body": []})
        if not implicit or len(nb) <= 2:
            for op in sorted(nb):
                if op not in out and pre:
                    out[op] = {"pre": pre, "body": None}
    else:
        if not implicit or len(nb) <= 2:
            for op in sorted(nb):
                out.setdefault(op, {"pre": [], "body": body})


def _refs_o(st):
    if st.get("t") != "If":
        return False
    for cond, _b in st["branches"]:
        if cond is None:
            continue
        s = render_cond_text(cond)
        if re.search(r"\bo\b", s):
            return True
    return False


OPSYM = {"Eq": "==", "Ne": "~=", "Lt": "<", "Le": "<=", "Gt": ">", "Ge": ">=",
         "And": "and", "Or": "or", "Add": "+", "Sub": "-", "Mul": "*", "Div": "/",
         "Mod": "%", "Cat": "..", "Band": "band", "Bxor": "bxor", "Bor": "bor"}


def render_cond_text(e):
    if e is None:
        return ""
    t = e.get("t")
    if t == "Name":
        return e["name"]
    if t == "Number":
        return str(e["v"])
    if t == "Binop":
        sym = OPSYM.get(e["op"], e["op"])
        return f"{render_cond_text(e['l'])} {sym} {render_cond_text(e['r'])}"
    if t == "Unop":
        return f"{e['op']} {render_cond_text(e['e'])}"
    return t


def main():
    beauty, outp = sys.argv[1], sys.argv[2]
    text = open(beauty, encoding="latin1").read()
    toks = ls.tokenize(text)
    p = ls.Parser(toks)
    top = p.parse_block()
    # descend into function literals: the vm body is `local __vmf = function(...) ... end`
    def find_fn_bodies(stmts, acc, depth=0):
        if depth > 12:
            return acc
        for st in stmts:
            vals = []
            if st.get("t") in ("Local", "Assign", "Return"):
                vals = st.get("values", []) or []
            elif st.get("t") == "ExprStat":
                vals = [st.get("expr", {})]
            for v in vals:
                if isinstance(v, dict) and v.get("t") == "Function":
                    acc.append(v["body"])
                    find_fn_bodies(v["body"], acc, depth + 1)
                elif isinstance(v, dict) and v.get("t") == "Call":
                    find_fn_bodies([v.get("fn", {})] + list(v.get("args", [])), acc, depth + 1)
            for b in st.get("body", []) if isinstance(st.get("body"), list) else []:
                find_fn_bodies([b], acc, depth + 1)
        return acc
    scopes = find_fn_bodies(top, [])
    if not scopes:
        scopes = [top]
    modes = {}
    for scope in scopes:
      for st in scope:
        if st.get("t") != "If":
            continue
        for cond, body in st["branches"]:
            if cond is None:
                continue
            c = render_cond_text(cond)
            m2 = re.search(r"\bh\s*==\s*(\d+)\b", c)
            if m2:
                modes[int(m2.group(1))] = body
    out = {}
    meta = {}
    for mode, body in modes.items():
        # inside: while true do local o=j[e]; <chain> e+=1 end
        res = {}
        for st in body:
            if st.get("t") == "While":
                inner = st["body"]
                # skip the `local o = j[e]` prefix; find the first If on o
                chain = None
                for s2 in inner:
                    if s2.get("t") == "If" and _refs_o(s2):
                        chain = s2
                        break
                if chain is None:
                    continue
                all_ops = set(range(0, 512))
                remaining = set(all_ops)
                for cond, bbody in chain["branches"]:
                    taken = o_constraint(cond, remaining) if cond is not None else set(remaining)
                    walk_chain(cond, bbody, res, set(remaining))
                    remaining -= (taken if taken else set())
        out[str(mode)] = {str(k): v for k, v in sorted(res.items())}
        meta[str(mode)] = {"ops_found": len(res)}
    json.dump({"ops": out, "meta": meta}, open(outp, "w"), indent=1)
    print("parsed: " + ", ".join(f"mode {m}: {meta[m]['ops_found']} ops" for m in out))


if __name__ == "__main__":
    main()
