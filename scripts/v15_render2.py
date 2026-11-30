#!/usr/bin/env python3
"""v15_render2.py -- render the statically walked v15.0 program IR as
structured, readable Luau (Stage B of the devirtualizer).

Operand substitution (fetch-time values; z/X/c/H are aliases of C/M/j/V):
  L[X[e]]          -> r{X[pc]}             register variable
  V[e] C[e] M[e]   -> resolved value       (trace override > fullstate)
  z[e] X[e] c[e]   -> C[pc] M[pc] j[pc]    alias arrays
  v[N]             -> stdlib slot name     (machine-table stdlib map)
  e / q            -> pc
Helper calls (f/D/Q/t/r/p) keep their names -- the output preamble defines
them exactly as the VM machine table does.

Control flow: basic blocks from the CFG, natural if/while structuring with
goto-free rendering; DYNJUMP nodes become traced dispatch comments-free
`pc` tail calls are rendered as explicit control flow.

Usage: v15_render2.py --program <devirt_program.json> --state <fullstate>
                      --slots <slots.txt> --out <out.devirt.luau>
"""
import json
import os
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_subset as ls
from v15_beauty_parse import render_cond_text

REPO = "/home/z/my-project/Charlie-Deobfuscation"
ARR_NAME = {10: "V", 11: "C", 12: "j", 14: "M"}


def parse_slots(path):
    """v[N] -> stdlib name from the slots dump"""
    slots = {}
    for line in open(path, encoding="latin1"):
        m = re.match(r"v\[(\d+)\] = (.+)", line.strip())
        if m:
            slots[int(m.group(1))] = m.group(2).strip()
    return slots


class Subst:
    """operand substitution with fetch-time values"""

    def __init__(self, state, overrides, pc, mode, slots):
        self.pc = pc
        self.mode = mode
        self.slots = slots
        self.q_alias = False
        self.arr = {}
        for nm in ("j", "M", "V", "C"):
            base = {int(k): v for k, v in state[nm].items()}
            ov = overrides.get(nm, {})
            merged = dict(base)
            merged.update(ov)
            self.arr[nm] = merged

    def val(self, name, idx):
        """resolve ARR[name][idx] to a python value"""
        v = self.arr.get(name, {}).get(idx)
        if isinstance(v, str) and v.startswith("n"):
            try:
                return int(float(v[1:]))
            except ValueError:
                return None
        return v

    def reg(self, arrname, idx):
        v = self.val(arrname, idx)
        if isinstance(v, (int, float)) and v == int(v):
            return f"r{int(v)}"
        return f"r[{arrname}[{idx}?]]" if v is None else f"r{v}"

    def expr(self, e):
        t = e.get("t")
        if t == "Name":
            n = e["name"]
            if n == "e" or (n == "q" and getattr(self, "q_alias", False)):
                return str(self.pc)
            if n in ("L",):
                return "L"
            if n in ("z",):
                return "C"       # alias
            if n in ("X",):
                return "M"       # alias
            if n in ("c",) and self.mode in (40, 86):
                return "j"       # alias (mode 40/86 contexts)
            if n in ("H",):
                return "V"       # alias
            return n
        if t == "Number":
            v = e["v"]
            return str(int(v)) if float(v).is_integer() else str(v)
        if t == "String":
            return json.dumps(e["v"])
        if t == "Bool":
            return "true" if e["v"] else "false"
        if t == "Nil":
            return "nil"
        if t == "Vararg":
            return "..."
        if t == "Index":
            obj, key = e.get("obj", {}), e.get("key", {})
            # register reads L[...] -> rN
            if obj.get("t") == "Name" and obj.get("name") == "L":
                r = self.lval(e)
                if r:
                    return r
            # stream-array reads: M[e], V[e], C[e], j[e], z[e], X[e], H[e], c[e]
            if obj.get("t") == "Name":
                on = obj["name"]
                if on in ("M", "V", "C", "j", "z", "X", "H", "c"):
                    alias = {"z": "C", "X": "M", "H": "V", "c": "j"}.get(on, on)
                    kv = self._keyval(key)
                    if kv is not None:
                        v = self.val(alias, kv)
                        if v is not None and not isinstance(v, str):
                            return str(v)
                        if isinstance(v, str) and v.startswith("t#"):
                            return v
                        return f"{alias}[{kv}]"
                    return f"{alias}[{self.expr(key)}]"
            return f"{self.expr(obj)}[{self.expr(key)}]"
        if t == "Binop":
            sym = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/", "Mod": "%",
                   "Eq": "==", "Ne": "~=", "Lt": "<", "Le": "<=", "Gt": ">",
                   "Ge": ">=", "And": "and", "Or": "or", "Cat": "..",
                   "Band": "band", "Bxor": "bxor", "Bor": "bor"}.get(e["op"], e["op"])
            l, r = self.expr(e["l"]), self.expr(e["r"])
            if sym in ("and", "or", "==", "~=", "<", "<=", ">", ">=", ".."):
                return f"({l} {sym} {r})"
            return f"({l} {sym} {r})"
        if t == "Unop":
            sym = {"Not": "not ", "Neg": "-", "Len": "#", "Bnot": "~"}.get(e["op"], e["op"])
            return f"({sym}{self.expr(e['e'])})"
        if t == "IfElse":
            return f"(if {self.expr(e['cond'])} then {self.expr(e['a'])} else {self.expr(e['b'])})"
        if t == "Call":
            fn = e.get("fn", {})
            args = e.get("args", [])
            # v[N] stdlib call
            if fn.get("t") == "Index" and fn.get("obj", {}).get("t") == "Name" \
                    and fn["obj"]["name"] == "v" and fn.get("key", {}).get("t") == "Number":
                slot = int(fn["key"]["v"])
                nm = self.slots.get(slot, f"v{slot}")
                nm = self._clean_stdlib(nm)
                return f"{nm}({', '.join(self.expr(a) for a in args)})"
            if fn.get("t") == "Method" and fn.get("name") in ("d0", "H0"):
                return f"{fn['name']}({', '.join(self.expr(a) for a in e.get('args', []))})"
            return f"{self.expr(fn)}({', '.join(self.expr(a) for a in args)})"
        if t == "Method":
            return f"{self.expr(e['obj'])}:{e['name']}({', '.join(self.expr(a) for a in e.get('args', []))})"
        if t == "Table":
            items = e.get("items", [])
            if not items:
                return "{}"
            parts = []
            for it in items[:8]:
                if it.get("key") is not None:
                    parts.append(f"[{self.expr(it['key'])}]={self.expr(it['value'])}")
                else:
                    parts.append(self.expr(it["value"]))
            return "{" + ", ".join(parts) + "}"
        if t == "Function":
            return "<closure>"
        return f"<{t}>"

    def _clean_stdlib(self, nm):
        nm = re.sub(r"^FUNC@.*", "machinefn", nm)
        return nm

    def _keyval(self, key):
        if key.get("t") == "Binop":
            l = key.get("l", {})
            r = key.get("r", {})
            if l.get("t") == "Name" and (l.get("name") == "e"
                    or (l.get("name") == "q" and getattr(self, "q_alias", False))):
                if r.get("t") == "Number":
                    d = int(r["v"]) if float(r["v"]).is_integer() else r["v"]
                    if key.get("op") == "Add":
                        return self.pc + d
                    if key.get("op") == "Sub":
                        return self.pc - d
            return None
        if key.get("t") == "Name" and (key.get("name") == "e"
                or (key.get("name") == "q" and getattr(self, "q_alias", False))):
            return self.pc
        if key.get("t") == "Number":
            v = key["v"]
            return int(v) if float(v).is_integer() else v
        return None

    def lval(self, e):
        """L[...] -> register name"""
        if e.get("t") == "Index" and e.get("obj", {}).get("t") == "Name" \
                and e["obj"]["name"] == "L":
            key = e.get("key", {})
            kv = self._keyval(key)
            if kv is not None:
                return f"r{kv}"
            # L[V[e]] style: resolve the stream-array value -> register index
            if key.get("t") == "Index" and key.get("obj", {}).get("t") == "Name" \
                    and key["obj"]["name"] in ("M", "V", "C", "j", "z", "X", "H", "c"):
                alias = {"z": "C", "X": "M", "H": "V", "c": "j"}.get(
                    key["obj"]["name"], key["obj"]["name"])
                kv2 = self._keyval(key.get("key", {}))
                if kv2 is not None:
                    v = self.val(alias, kv2)
                    if isinstance(v, int):
                        return f"r{v}"
            return f"L[{self.expr(key)}]"
        return None

    def target_regs(self, e):
        """a var/expr list -> register targets"""
        out = []
        if e.get("t") == "Index" and e.get("obj", {}).get("t") == "Name" \
                and e["obj"]["name"] == "L":
            r = self.lval(e)
            if r:
                out.append(r)
                return out
        out.append(self.expr(e))
        return out


def render_stmt(st, S):
    """render one statement AST to Luau text lines"""
    t = st.get("t")
    out = []
    if t == "Assign":
        lhs = []
        for v in st.get("vars", []):
            r = S.lval(v)
            lhs.append(r if r else S.expr(v))
        rhs = [S.expr(v) for v in st.get("values", [])]
        out.append(f"{', '.join(lhs)} = {', '.join(rhs)}")
    elif t == "Local":
        names = st.get("names", [])
        vals = [S.expr(v) for v in st.get("values", [])]
        if vals:
            out.append(f"local {', '.join(names)} = {', '.join(vals)}")
        else:
            out.append(f"local {', '.join(names)}")
    elif t == "Compound":
        var = S.expr(st.get("var", {}))
        sym = {"Add": "+", "Sub": "-", "Mul": "*", "Div": "/", "Mod": "%"}.get(
            st.get("op"), st.get("op"))
        out.append(f"{var} {sym}= {S.expr(st.get('value', {}))}")
    elif t == "ExprStat":
        out.append(S.expr(st.get("expr", {})))
    elif t == "If":
        first = True
        for cond, body in st.get("branches", []):
            if cond is None:
                out.append("else")
            else:
                out.append(("if " if first else "elseif ") + S.expr(cond) + " then")
            first = False
            for s2 in body:
                out.extend("    " + l for l in render_stmt(s2, S))
            if cond is None:
                break
        out.append("end")
    elif t == "Return":
        vals = [S.expr(v) for v in st.get("values", [])]
        out.append(f"return {', '.join(vals)}" if vals else "return")
    elif t == "While":
        out.append(f"while {S.expr(st['cond'])} do")
        for s2 in st["body"]:
            out.extend("    " + l for l in render_stmt(s2, S))
        out.append("end")
    elif t == "NumFor":
        step = f", {S.expr(st['step'])}" if st.get("step") else ""
        out.append(f"for {st['var']} = {S.expr(st['start'])}, {S.expr(st['stop'])}{step} do")
        for s2 in st["body"]:
            out.extend("    " + l for l in render_stmt(s2, S))
        out.append("end")
    elif t == "GenFor":
        exprs = ", ".join(S.expr(e) for e in st.get("exprs", []))
        out.append(f"for {', '.join(st['names'])} in {exprs} do")
        for s2 in st["body"]:
            out.extend("    " + l for l in render_stmt(s2, S))
        out.append("end")
    elif t == "Break":
        out.append("break")
    elif t == "Continue":
        out.append("continue")
    elif t == "Do":
        out.append("do")
        for s2 in st["body"]:
            out.extend("    " + l for l in render_stmt(s2, S))
        out.append("end")
    else:
        out.append(f"-- <{t}>")
    return out


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--program", required=True)
    ap.add_argument("--state", required=True)
    ap.add_argument("--overrides", required=True, help="fetch-time overrides json")
    ap.add_argument("--ops", required=True)
    ap.add_argument("--slots", required=True)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    prog = json.load(open(args.program))["program"]
    state = json.load(open(args.state))
    overrides = json.load(open(args.overrides))
    ops = json.load(open(args.ops))["ops"]
    slots = parse_slots(args.slots)

    lines = []
    for k, instr in sorted(prog.items(), key=lambda kv: (int(kv[0].split('@')[0]), int(kv[0].split('@')[1]))):
        pc, mode = int(k.split('@')[0]), int(k.split('@')[1])
        op = instr.get("op")
        lines.append(f"[[pc {pc} mode {mode} op {op} {instr['class']}]]")
        body = ops.get(str(mode), {}).get(str(op)) if op is not None else None
        if body is None:
            lines.append("  <UNDEFINED>")
            continue
        S = Subst(state, overrides, pc, mode, slots)
        pre = body.get("pre", [])
        stmts = body.get("body") or []
        skip_decrypt = instr["class"] in ("DECRYPT", "SWITCH", "RETURN", "CLOSURE")
        for st in pre + stmts:
            rendered = render_stmt(st, S)
            if not rendered:
                continue
            txt = rendered[0]
            # drop decrypt residue lines
            if re.search(r"v:d0|v:H0|\bW\(|\bK\(", txt):
                continue
            if instr["class"] in ("DECRYPT",):
                continue
            if any(st2.get("t") == "Assign" and render_cond_text(st2.get("vars", [{}])[0]) == "e"
                   and st2 in [] for st2 in []):
                pass
            for l in rendered:
                lines.append("  " + l)
        if instr.get("class") == "JUMP":
            lines.append(f"  goto pc{instr['succ'][0][0]}")
        elif instr.get("class") == "DYNJUMP":
            lines.append(f"  goto dyn[{', '.join(str(s[0]) for s in instr['succ'])}]")
        elif instr.get("class") == "COND":
            c = instr.get("cond", {})
            lines.append(f"  if {c.get('cond')} then goto pc{c.get('then')}+1 else goto next")
        elif instr.get("class") == "SWITCH":
            lines.append(f"  switch -> mode {instr['succ'][0][1]} pc {instr['succ'][0][0]}")
        elif instr.get("class") == "RETURN":
            lines.append("  return")
    open(args.out, "w").write("\n".join(lines) + "\n")
    print(f"rendered {len(lines)} lines -> {args.out}")


if __name__ == "__main__":
    main()
