#!/usr/bin/env python3
"""v15_render.py -- render the executed v15.0 payload instructions as Luau.

For each traced fetch (pc, mode, op):
  - resolve the arm's AST statements for (mode, op)
  - substitute traced operand values (M/V/C/j at pc) and e=pc
  - render register accesses as r<idx> variables, z constants as CONST
  - track register values through the trace for conditionals
  - emit the program: straight-line per proto fragment, switches as comments,
    conditionals rendered with their taken branch and the untaken target

Usage: v15_render.py <lift.json> <beauty.luau> <out.luau>
"""
import json
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import v15_control as vc
from v15_arms import ArmEval

ARRN = {10: "V", 11: "C", 12: "j", 14: "M"}


class Render:
    def __init__(self, fetch_by_pc_seq, mode_arms, zvals):
        self.seq = fetch_by_pc_seq      # list of dicts with pc, mode, op, reads
        self.mode_arms = mode_arms
        self.zvals = zvals
        self.regs = {}                  # register index -> known value
        self.lines = []
        self.missing = []

    def val(self, node, pc, mode, reads, aliases):
        """resolve an expression node to a concrete value if possible"""
        if node is None:
            return None
        t = node.get("type")
        if t == "AstExprConstantNumber":
            return node.get("value")
        if t == "AstExprLocal":
            nm = node["local"]["name"]
            if nm in aliases:
                return aliases[nm]
            if nm == "e":
                return pc
            return None
        if t == "AstExprIndexExpr":
            base = node["expr"]
            idx = node["index"]
            iv = self.val(idx, pc, mode, reads, aliases)
            if base.get("type") == "AstExprGlobal":
                g = base.get("global")
                if g in ("M", "V", "C", "j") and iv is not None:
                    if g == "j" and iv == pc:
                        return reads.get("j", pc)
                    return reads.get(({"M": 14, "V": 10, "C": 11, "j": 12}[g], iv))
                if g == "L" and iv is not None:
                    return self.regs.get(int(iv))
                if g == "z" and iv is not None:
                    return ("ZVAL", iv)
            return None
        if t == "AstExprBinary":
            op = node.get("op")
            l = self.val(node["left"], pc, mode, reads, aliases)
            r = self.val(node["right"], pc, mode, reads, aliases)
            if l is None or r is None:
                return None
            li, ri = int(l), int(r)
            if op == "Add":
                return li + ri
            if op == "Sub":
                return li - ri
            if op == "Mul":
                return li * ri
            return None
        if t == "AstExprGroup":
            return self.val(node.get("expr"), pc, mode, reads, aliases)
        return None

    def render_expr(self, node, pc, mode, reads, aliases, indent=0):
        """render an expression to Luau text with substitutions"""
        if node is None:
            return "nil"
        t = node.get("type")
        if t == "AstExprConstantNumber":
            v = node.get("value")
            return str(int(v)) if float(v) == int(v) else repr(v)
        if t == "AstExprConstantString":
            return json.dumps(node.get("value", ""))
        if t == "AstExprConstantBool":
            return "true" if node.get("value") else "false"
        if t == "AstExprConstantNil":
            return "nil"
        if t == "AstExprLocal":
            nm = node["local"]["name"]
            if nm in aliases:
                return aliases[nm]
            if nm == "e":
                return str(pc)
            return nm
        if t == "AstExprGlobal":
            return node.get("global", "?")
        if t == "AstExprIndexExpr":
            base = node["expr"]
            idx = node["index"]
            iv = self.val(idx, pc, mode, reads, aliases)
            if base.get("type") == "AstExprGlobal":
                g = base.get("global")
                if g in ("M", "V", "C", "j") and iv is not None:
                    v = reads.get(({"M": 14, "V": 10, "C": 11, "j": 12}[g], int(iv)))
                    if v is not None:
                        return str(v)
                    return f"{g.lower()}[{int(iv)}]"
                if g == "z" and iv is not None:
                    z = self.zvals.get(str(iv))
                    if isinstance(z, str) and z.startswith("s:"):
                        return z[2:]
                    if isinstance(z, str) and z.startswith("n"):
                        return z[1:]
                    return f"Z[{iv}]"
                if g == "L":
                    if iv is not None:
                        return f"r{int(iv)}"
                    return "L[" + self.render_expr(idx, pc, mode, reads, aliases) + "]"
            return self.render_expr(base, pc, mode, reads, aliases) + "[" + \
                self.render_expr(idx, pc, mode, reads, aliases) + "]"
        if t == "AstExprBinary":
            opmap = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/",
                     "CompareEq": "==", "CompareNe": "~=", "CompareLt": "<",
                     "CompareLe": "<=", "CompareGt": ">", "CompareGe": ">="}
            op = node.get("op")
            if op in ("And", "Or"):
                return self.render_expr(node["left"], pc, mode, reads, aliases) + \
                    (" and " if op == "And" else " or ") + \
                    self.render_expr(node["right"], pc, mode, reads, aliases)
            return "(" + self.render_expr(node["left"], pc, mode, reads, aliases) + \
                " " + opmap.get(op, op) + " " + \
                self.render_expr(node["right"], pc, mode, reads, aliases) + ")"
        if t == "AstExprUnary":
            opmap = {"Minus": "-", "Not": "not ", "Len": "#"}
            return opmap.get(node.get("op"), "?") + \
                self.render_expr(node.get("expr") or node.get("operand"), pc, mode, reads, aliases)
        if t == "AstExprCall":
            f = node.get("func")
            args = ", ".join(self.render_expr(a, pc, mode, reads, aliases) for a in node.get("args", []))
            if f.get("type") in ("AstExprIndexName", "AstExprIndexExpr"):
                base = self.render_expr(f["expr"], pc, mode, reads, aliases)
                idx = f.get("index")
                if isinstance(idx, str):
                    return f"{base}:{idx}({args})"
                return f"{base}[{self.render_expr(f['index'], pc, mode, reads, aliases)}]({args})"
            return self.render_expr(f, pc, mode, reads, aliases) + f"({args})"
        if t == "AstExprIfElse":
            return "(if " + self.render_expr(node["condition"], pc, mode, reads, aliases) + \
                " then " + self.render_expr(node["trueExpr"], pc, mode, reads, aliases) + \
                " else " + self.render_expr(node["falseExpr"], pc, mode, reads, aliases) + ")"
        if t == "AstExprVarargs":
            return "..."
        if t == "AstExprGroup":
            return "(" + self.render_expr(node.get("expr"), pc, mode, reads, aliases) + ")"
        self.missing.append(t)
        return f"--?{t}"

    def render_stmt(self, st, pc, mode, reads, out, aliases, depth=0):
        t = st.get("type")
        pad = "    "
        if t == "AstStatAssign":
            vars_ = st["vars"]
            vals = st.get("values", [])
            for i, var in enumerate(vars_):
                val = vals[i] if i < len(vals) else None
                # control-flow assignments to e / h (and shadows) first
                if var.get("type") == "AstExprLocal":
                    nm = var["local"]["name"]
                    if nm in ("e", "h") or nm in aliases:
                        tgt = self.val(val, pc, mode, reads, aliases) if val is not None else None
                        tstr = self.render_expr(val, pc, mode, reads, aliases) if val is not None else "?"
                        if nm == "h":
                            out.append(f"{pad*depth}-- mode switch: h := {tstr}")
                        elif tgt is not None and int(tgt) != pc:
                            out.append(f"{pad*depth}-- pc := {int(tgt)}  (jump)")
                        elif tgt is not None:
                            out.append(f"{pad*depth}-- pc stays {pc} (re-fetch)")
                        else:
                            out.append(f"{pad*depth}-- pc := {tstr} (dynamic)")
                        continue
                # register store?
                if var.get("type") == "AstExprIndexExpr" and \
                        var["expr"].get("type") == "AstExprGlobal" and \
                        var["expr"].get("global") == "L":
                    iv = self.val(var["index"], pc, mode, reads, aliases)
                    rhs = self.render_expr(val, pc, mode, reads, aliases)
                    vv = self.val(val, pc, mode, reads, aliases)
                    if iv is not None:
                        out.append(f"{pad*depth}r{int(iv)} = {rhs}")
                        if vv is not None:
                            self.regs[int(iv)] = vv
                        else:
                            self.regs.pop(int(iv), None)
                        continue
                # stream array store? (sweep/markers) -> comment
                if var.get("type") == "AstExprIndexExpr" and \
                        var["expr"].get("type") == "AstExprGlobal" and \
                        var["expr"].get("global") in ("M", "V", "C", "j"):
                    g = var["expr"]["global"]
                    iv = self.val(var["index"], pc, mode, reads, aliases)
                    rhs = self.render_expr(val, pc, mode, reads, aliases)
                    out.append(f"{pad*depth}-- stream write {g}[{iv}] = {rhs}")
                    continue
                lhs = self.render_expr(var, pc, mode, reads, aliases)
                rhs = self.render_expr(val, pc, mode, reads, aliases)
                out.append(f"{pad*depth}{lhs} = {rhs}")
            return
        if t == "AstStatLocal":
            names = [v.get("name") for v in st.get("vars", [])]
            vals = st.get("values") or []
            pairs = []
            for i, nm in enumerate(names):
                val = vals[i] if i < len(vals) else None
                if val is None:
                    pairs.append(f"{nm} = nil")
                else:
                    pairs.append(f"{nm} = {self.render_expr(val, pc, mode, reads, aliases)}")
            out.append(f"{pad*depth}local " + ", ".join(pairs))
            return
        if t == "AstStatCompoundAssign":
            var = st["var"]
            if var.get("type") == "AstExprLocal" and (var["local"]["name"] == "e" or var["local"]["name"] in aliases):
                out.append(f"{pad*depth}-- pc adjust ({st['op']} {self.render_expr(st['value'], pc, mode, reads, aliases)})")
                return
            opmap = {"Add": "+", "Sub": "-", "Mul": "*"}
            lhs = self.render_expr(var, pc, mode, reads, aliases)
            out.append(f"{pad*depth}{lhs} = {lhs} {opmap.get(st['op'], st['op'])} " +
                       self.render_expr(st["value"], pc, mode, reads, aliases))
            return
        if t == "AstStatExpr":
            out.append(f"{pad*depth}" + self.render_expr(st["expr"], pc, mode, reads, aliases))
            return
        if t == "AstStatIf":
            cond = self.render_expr(st["condition"], pc, mode, reads, aliases)
            out.append(f"{pad*depth}if {cond} then")
            for s2 in st["thenbody"].get("body", []):
                self.render_stmt(s2, pc, mode, reads, out, aliases, depth + 1)
            eb = st.get("elsebody")
            if eb is not None:
                out.append(f"{pad*depth}else")
                if isinstance(eb, list):
                    for s2 in eb:
                        self.render_stmt(s2, pc, mode, reads, out, aliases, depth + 1)
                else:
                    self.render_stmt(eb, pc, mode, reads, out, aliases, depth + 1)
            out.append(f"{pad*depth}end")
            return
        if t == "AstStatReturn":
            vals = ", ".join(self.render_expr(v, pc, mode, reads, aliases) for v in st.get("list", []))
            out.append(f"{pad*depth}return {vals}")
            return
        if t in ("AstStatNumericFor", "AstStatForIn", "AstStatWhile", "AstStatRepeat"):
            out.append(f"{pad*depth}-- [{t} control in arm]")
            body = st.get("body")
            if isinstance(body, dict):
                for s2 in body.get("body", []):
                    self.render_stmt(s2, pc, mode, reads, out, aliases, depth + 1)
            return
        self.missing.append(t)
        out.append(f"{pad*depth}-- ?stmt {t}")


    def seed_aliases(self, stmts, pc):
        aliases = {}

        def walk(stmts_):
            for s in stmts_:
                t = s.get("type")
                if t == "AstStatLocal":
                    names = [v.get("name") for v in s.get("vars", [])]
                    vals = s.get("values") or []
                    for i, nm in enumerate(names):
                        if i < len(vals) and vals[i].get("type") == "AstExprLocal" \
                                and vals[i]["local"]["name"] == "e":
                            aliases[nm] = str(pc)
                elif t == "AstStatIf":
                    walk(s.get("thenbody", {}).get("body", []))
                    eb = s.get("elsebody")
                    if eb is not None:
                        walk(eb if isinstance(eb, list) else eb.get("body", []))
        walk(stmts)
        return aliases

    def render_stmt_block(self, stmts, pc, mode, reads, out, aliases, depth=1):
        aliases.update(self.seed_aliases(stmts, pc))
        for s2 in stmts:
            self.render_stmt(s2, pc, mode, reads, out, aliases, depth)


def main():
    lift_path, beauty_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
    d = json.load(open(lift_path))
    seq = d["seq"]
    zvals = d["z"]
    fetches = d["fetches"]
    # fetch reads by (arr, idx) with the j-fetch as (12, pc)
    reads_by_i = []
    for f in fetches:
        rd = {}
        for a, k, v in f["reads"]:
            rd[(a, k)] = v
        rd[("j", f["pc"])] = f["j"]
        rd[(12, f["pc"])] = f["j"]
        reads_by_i.append(rd)

    root = vc.load_ast(beauty_path)
    fn = root["body"][0]["values"][0]["body"]
    mode_arms = {}
    open_arms = []   # (mode, lo, hi, holes, stmts)
    for st in fn["body"]:
        if st.get("type") != "AstStatIf":
            continue
        c = st["condition"]
        if c.get("op") != "CompareEq":
            continue
        m = int(c["right"].get("value"))
        for chain, stmts in vc.arm_stmts_of(st):
            op = vc.marker_of_chain(chain)
            if op is not None:
                mode_arms.setdefault((m, op), stmts)
                continue
            # open-ended chain: derive lo/hi/holes from the constraints
            lo = hi = None
            holes = []
            for kind, cv in chain:
                if cv is None:
                    continue
                if kind == "CompareGe":
                    lo = cv if lo is None else max(lo, cv)
                elif kind == "CompareGt":
                    lo = cv + 1 if lo is None else max(lo, cv + 1)
                elif kind == "CompareLe":
                    hi = cv if hi is None else min(hi, cv)
                elif kind == "CompareLt":
                    hi = cv - 1 if hi is None else min(hi, cv - 1)
                elif kind == "CompareNe":
                    holes.append(cv)
            if lo is None and hi is None:
                continue
            if lo is None:
                lo = 0
            if hi is None:
                hi = 200
            open_arms.append((m, lo, hi, holes, stmts))

    def arm_for(m, op):
        if (m, op) in mode_arms:
            return mode_arms[(m, op)]
        if op is None or not isinstance(op, int):
            return None
        for (am, lo, hi, holes, stmts) in open_arms:
            if am == m and lo <= op <= hi and op not in holes:
                return stmts
        return None

    # mode tracking through the sequence
    mode = 43
    recs = []
    for i, (pc, _, op) in enumerate(seq):
        recs.append({"i": i, "pc": pc, "mode": mode, "op": op,
                     "reads": reads_by_i[i]})
        # switch semantics: m43 op>=34 !=35: h=M[e], e=V[e]+1; m15 op3; m40 op79
        rd = reads_by_i[i]
        if mode == 43 and op >= 34 and op != 35:
            nm = rd.get((14, pc))
            npc = rd.get((10, pc), -1) + 1
            mode = nm if nm is not None else mode
        elif mode == 15 and op == 3:
            nm = rd.get((14, pc))
            npc = rd.get((10, pc), -1) + 1
            mode = nm if nm is not None else mode
        elif mode == 40 and op == 79:
            nm = rd.get((12, pc))
            npc = rd.get((11, pc), -1) + 1
            mode = nm if nm is not None else mode

    R = Render(seq, mode_arms, zvals)
    R.arm_for = arm_for
    out = []
    out.append("-- deobfuscated from Luraph v15.0 payload VM trace (5ae reference)")
    out.append("-- executed path only; registers rendered as r<n>")
    out.append("")
    cur_pc = None
    for rec in recs:
        pc, m, op = rec["pc"], rec["mode"], rec["op"]
        rd = rec["reads"]
        if pc != cur_pc:
            out.append(f"-- [[pc {pc} mode {m}]]")
            cur_pc = pc
        stmts = arm_for(m, op)
        if stmts is None:
            out.append(f"    -- op {op}: no arm")
            continue
        aliases = {}
        R.render_stmt_block(stmts, pc, m, rd, out, aliases)
    if R.missing:
        out.append("")
        out.append("-- unrendered node types: " + json.dumps(Counter := {}))
    text = "\n".join(out) + "\n"
    open(out_path, "w").write(text)
    print(f"rendered {len(recs)} instructions -> {out_path}")
    if R.missing:
        from collections import Counter as C2
        print("missing node types:", C2(R.missing).most_common(10))


if __name__ == "__main__":
    main()
