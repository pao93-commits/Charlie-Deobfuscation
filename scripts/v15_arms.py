#!/usr/bin/env python3
"""v15_arms.py -- mechanically extract the self-decrypt arms of the v15.0
payload VM from the beautified machine source (luau-ast JSON), and evaluate
them with a mini-interpreter.

For each mode tree (h==43/15/40/86) we walk the nested if-chains dispatching
on the opcode local, and collect every statement sequence whose body calls
v:H0 (the per-instruction decrypt mix). Each arm is executable: the
mini-evaluator interprets locals/assigns/compound-assigns over the four
stream arrays (M, V, C, j) plus the helper set (U=bxor, i=bnot, y=band,
m=bxor, Z=rshift, N=lshift, v:d0=mod 2^32, v:H0=split-multiply mix).

Usage: v15_arms.py <beauty.luau> <out_arms.json>
       v15_arms.py <beauty.luau> <out_arms.json> --check <disasm.txt>
"""
import json
import subprocess
import sys

M32 = 0xFFFFFFFF


def d0(x):
    return int(x) % (1 << 32)


def H0(R, g):
    R = int(R) & M32
    g = int(g) & M32
    o = R & 0xFFFF
    y = R >> 16
    Z = g & 0xFFFF
    U = g >> 16
    return (o * Z + (((o * U + y * Z) & 0xFFFF) << 16)) & M32


def bxor(a, b):
    return (int(a) ^ int(b)) & M32


def band(a, b):
    return (int(a) & int(b)) & M32


def bnot(a, _b=0):
    return (~int(a)) & M32


def rshift(a, b):
    return (int(a) & M32) >> int(b)


def lshift(a, b):
    return (int(a) << int(b)) & M32


HELPERS = {"U": bxor, "i": bnot, "y": band, "m": bxor, "Z": rshift, "N": lshift}


class VMObj:
    def d0(self, x):
        return d0(x)

    def H0(self, a, b):
        return H0(a, b)


class EvalError(Exception):
    pass


class ArmEval:
    """evaluate decrypt-arm statements over the stream arrays"""

    def __init__(self, arrs, pc):
        self.arrs = arrs          # dict name -> dict pc->val
        self.env = {"e": pc}
        self.pc = pc
        self.v = VMObj()
        self.writes = []
        self.reads = []

    # --- expressions ---------------------------------------------------------
    def lname(self, node):
        return node["local"]["name"]

    def ev(self, node):
        t = node["type"]
        if t == "AstExprConstantNumber":
            v = node.get("value")
            iv = int(v)
            return iv if float(v) == iv else float(v)
        if t == "AstExprConstantString":
            return node.get("value", "")
        if t == "AstExprConstantBool":
            return bool(node.get("value"))
        if t == "AstExprConstantNil":
            return None
        if t == "AstExprLocal":
            n = self.lname(node)
            if n in self.env:
                return self.env[n]
            if n in self.arrs:
                return self.arrs[n]      # array object itself (alias binding)
            raise EvalError(f"unbound local {n}")
        if t == "AstExprGlobal":
            g = node["global"]
            if g == "v":
                return self.v
            if g in HELPERS:
                return HELPERS[g]
            if g in self.arrs:
                return self.arrs[g]
            if g in self.env:
                return self.env[g]
            raise EvalError(f"global {g}")
        if t == "AstExprIndexExpr":
            base = self.ev(node["expr"])
            idx = self.ev(node["index"])
            return self.index_val(base, idx, node)
        if t == "AstExprIndexName":
            base = self.ev(node["expr"])
            idx = node["index"]
            if isinstance(base, dict):
                return base.get(idx)
            raise EvalError(f"indexname on {type(base)}")
        if t == "AstExprCall":
            return self.call(node)
        if t == "AstExprBinary":
            op = node["op"]
            if op == "And":
                l = self.ev(node["left"])
                return self.ev(node["right"]) if l else l
            if op == "Or":
                l = self.ev(node["left"])
                return l if l else self.ev(node["right"])
            l = self.ev(node["left"])
            r = self.ev(node["right"])
            return self.binop(op, l, r)
        if t == "AstExprUnary":
            op = node["op"]
            v = self.ev(node.get("expr") or node.get("operand"))
            if op == "Minus":
                return -int(v)
            if op == "Not":
                return not v
            if op == "Len":
                return len(v)
            raise EvalError(f"unary {op}")
        if t == "AstExprGroup":
            return self.ev(node["expr"])
        if t == "AstExprIfElse":
            c = self.ev(node["condition"])
            return self.ev(node["hasThen" if c else "hasElse"]) if ("hasThen" in node or "hasElse" in node) else None
        if t == "AstExprVarargs":
            raise EvalError("varargs in arm")
        raise EvalError(f"expr {t}")

    def index_val(self, base, idx, node=None):
        if isinstance(base, dict) and not isinstance(idx, dict):
            v = base.get(idx, 0)
            if isinstance(node, dict):
                self.reads.append((self.arr_name(node), idx, v))
            return v
        if isinstance(base, (list, tuple)):
            return base[int(idx)]
        if isinstance(base, str):
            return base[int(idx)]
        raise EvalError(f"index on {type(base)}")

    def arr_name(self, index_node):
        ex = index_node["expr"]
        if ex.get("type") == "AstExprGlobal":
            return ex["global"]
        if ex.get("type") == "AstExprLocal":
            n = self.lname(ex)
            # alias resolution: if env holds an array object, find its name
            return self.alias_of(n) or n
        return "?"

    def alias_of(self, name):
        target = self.env.get(name)
        if isinstance(target, dict):
            for an, obj in self.arrs.items():
                if obj is target:
                    return an
        return None

    def binop(self, op, l, r):
        li, ri = int(l), int(r)
        if op == "Add":
            return li + ri
        if op == "Sub":
            return li - ri
        if op == "Mul":
            return li * ri
        if op == "Div":
            if ri == 0:
                raise EvalError("div0")
            return li // ri
        if op == "Mod":
            if ri == 0:
                raise EvalError("mod0")
            m = abs(ri)
            v = li % m
            return v if ri > 0 else (v - m if v != 0 else 0)
        if op == "CompareEq":
            return l == r
        if op == "CompareNe":
            return l != r
        if op == "CompareLt":
            return li < ri
        if op == "CompareLe":
            return li <= ri
        if op == "CompareGt":
            return li > ri
        if op == "CompareGe":
            return li >= ri
        if op == "Concat":
            return str(l) + str(r)
        raise EvalError(f"binop {op}")

    def call(self, node):
        f = node["func"]
        vals = [self.ev(a) for a in node.get("args", [])]
        if f.get("type") in ("AstExprIndexName", "AstExprIndexExpr"):
            base = self.ev(f["expr"])
            idx = f["index"] if f["type"] == "AstExprIndexName" else self.ev(f["index"])
            if isinstance(base, VMObj):
                if idx == "d0":
                    return d0(vals[0])
                if idx == "H0":
                    return H0(vals[0], vals[1])
                raise EvalError(f"v method {idx}")
            raise EvalError(f"call on {type(base)}[{idx}]")
        if f.get("type") == "AstExprLocal":
            n = self.lname(f)
            if n in HELPERS:
                if len(vals) == 1:
                    if n == "i":
                        return HELPERS[n](vals[0], 0)
                    raise EvalError(f"helper {n} needs 2 args")
                return HELPERS[n](vals[0], vals[1])
            raise EvalError(f"call local {n}")
        if f.get("type") == "AstExprGlobal":
            g = f["global"]
            if g in HELPERS:
                if len(vals) == 1:
                    if g == "i":
                        return HELPERS[g](vals[0], 0)
                    raise EvalError(f"helper {g} needs 2 args")
                return HELPERS[g](vals[0], vals[1])
            raise EvalError(f"call global {g}")
        raise EvalError(f"call func {f.get('type')}")

    # --- statements ------------------------------------------------------------
    def value_list(self, values):
        out = []
        for i, vv in enumerate(values or []):
            if i == len(values) - 1 and vv["type"] in ("AstExprCall", "AstExprVarargs"):
                v = self.ev(vv)
                if isinstance(v, (list, tuple)):
                    out.extend(v)
                else:
                    out.append(v)
            else:
                out.append(self.ev(vv))
        return out

    def exec_block(self, block):
        for s in block.get("body", []):
            self.exec_stmt(s)

    def exec_stmt(self, st):
        t = st["type"]
        if t == "AstStatLocal":
            names = [v["name"] for v in st["vars"]]
            vals = self.value_list(st.get("values"))
            for i, n in enumerate(names):
                self.env[n] = vals[i] if i < len(vals) else None
            return
        if t == "AstStatAssign":
            vals = self.value_list(st.get("values"))
            for var, val in zip(st["vars"], vals):
                self.assign(var, val)
            return
        if t == "AstStatCompoundAssign":
            op = st["op"]
            cur = self.ev(st["var"])
            res = self.binop(op, cur, self.ev(st["value"]))
            self.assign(st["var"], res)
            return
        if t == "AstStatExpr":
            self.ev(st["expr"])
            return
        if t == "AstStatIf":
            if self.ev(st["condition"]):
                self.exec_block(st["thenbody"])
            elif st.get("elsebody") is not None:
                eb = st["elsebody"]
                if eb.get("type") == "AstStatIf":
                    self.exec_stmt(eb)
                else:
                    self.exec_block(eb)
            return
        if t == "AstStatWhile":
            while self.ev(st["condition"]):
                self.exec_block(st["body"])
                if self.pc != st.get("_pc0", self.pc):
                    pass
            return
        if t == "AstStatBreak":
            raise _Break()
        if t == "AstStatBlock":
            self.exec_block(st)
            return
        if t == "AstStatNumericFor":
            names = [v["name"] for v in st["vars"]]
            vals = [self.ev(x) for x in st.get("values", [])]
            a = vals[0]
            b = vals[1]
            c = vals[2] if len(vals) > 2 else 1
            i = a
            while (c > 0 and i <= b) or (c < 0 and i >= b):
                self.env[names[0]] = i
                self.exec_block(st["body"])
                i += c
            return
        if t == "AstStatReturn":
            raise _Return(self.value_list(st.get("list")))
        raise EvalError(f"stmt {t}")

    def assign(self, var, val):
        t = var["type"]
        if t == "AstExprLocal":
            self.env[self.lname(var)] = val
            return
        if t == "AstExprIndexExpr":
            idx = self.ev(var["index"])
            ex = var["expr"]
            aname = None
            if ex.get("type") == "AstExprGlobal" and ex["global"] in self.arrs:
                aname = ex["global"]
            elif ex.get("type") == "AstExprLocal":
                aname = self.alias_of(self.lname(ex))
            if aname:
                self.arrs[aname][idx] = int(val) & M32
                self.writes.append((aname, idx, int(val) & M32))
                return
            raise EvalError(f"assign to non-array index (base {ex.get('type')}:{ex.get('global') or (self.lname(ex) if ex.get('type')=='AstExprLocal' else '?')})")
        raise EvalError(f"assign {t}")


class _Break(Exception):
    pass


class _Return(Exception):
    def __init__(self, vals):
        self.vals = vals


# --- arm discovery ------------------------------------------------------------

def load_ast(path):
    if path.endswith(".json"):
        return json.load(open(path))["root"]
    out = subprocess.run(["./bin/luau-ast", path], capture_output=True, text=True, check=True)
    return json.loads(out.stdout)["root"]


def lname(node):
    return node["local"]["name"]


def find_h0_calls(node, out):
    if isinstance(node, dict):
        if node.get("type") == "AstExprCall":
            f = node.get("func")
            if f and f.get("type") in ("AstExprIndexName", "AstExprIndexExpr") \
                    and f.get("index") == "H0":
                out.append(node)
        for k, v in node.items():
            if k in ("location", "luauType", "indexLocation", "argLocation", "varargLocation"):
                continue
            find_h0_calls(v, out)
    elif isinstance(node, list):
        for v in node:
            find_h0_calls(v, out)


CTRL = ("AstStatIf", "AstStatWhile", "AstStatBlock", "AstStatNumericFor",
        "AstStatForIn", "AstStatRepeat", "AstStatDo")


def direct_h0(stmts):
    """H0 calls in the block's own statements, excluding nested control flow"""
    out = []
    for s in stmts:
        if isinstance(s, dict) and s.get("type") in CTRL:
            continue
        find_h0_calls(s, out)
    return out


def cond_consts(cond):
    res = []

    def walk(c):
        if not isinstance(c, dict):
            return
        t = c.get("type")
        if t == "AstExprGroup":
            walk(c.get("expr"))
            return
        if t == "AstExprUnary" and c.get("op") == "Not":
            inner = c.get("expr") or c.get("operand")
            while isinstance(inner, dict) and inner.get("type") == "AstExprGroup":
                inner = inner.get("expr") or inner.get("operand")
            if isinstance(inner, dict) and inner.get("type") == "AstExprBinary" \
                    and str(inner.get("op", "")).startswith("Compare"):
                walk_flipped(inner)
            return
        if t == "AstExprBinary" and c.get("op") in ("And", "Or"):
            walk(c["left"])
            walk(c["right"])
            return
        if t == "AstExprBinary" and str(c.get("op", "")).startswith("Compare"):
            walk_cmp(c)

    def walk_flipped(c):
        l, r = c["left"], c["right"]
        nm, const = None, None
        if l.get("type") == "AstExprLocal" and l["local"]["name"] == "o" \
                and r.get("type") == "AstExprConstantNumber":
            nm, const = flip(str(c["op"])), r.get("value")
        elif r.get("type") == "AstExprLocal" and r["local"]["name"] == "o" \
                and l.get("type") == "AstExprConstantNumber":
            nm, const = str(c["op"]), l.get("value")
        if nm is not None:
            res.append((nm, int(const)))

    def walk_cmp(c):
        l, r = c["left"], c["right"]
        nm, const = None, None
        if l.get("type") == "AstExprLocal" and l["local"]["name"] == "o" \
                and r.get("type") == "AstExprConstantNumber":
            nm, const = str(c["op"]), r.get("value")
        elif r.get("type") == "AstExprLocal" and r["local"]["name"] == "o" \
                and l.get("type") == "AstExprConstantNumber":
            nm, const = flip(str(c["op"])), l.get("value")
        if nm is not None:
            res.append((nm, int(const)))
    walk(cond)
    return res


def flip(op):
    return {"CompareLt": "CompareGt", "CompareGt": "CompareLt",
            "CompareLe": "CompareGe", "CompareGe": "CompareLe"}.get(op, op)


def collect_arms(stmt, chain, out, mode):
    t = stmt.get("type")
    if t == "AstStatIf":
        found = False
        # walk the if/elseif chain: each arm's constraints = own condition +
        # negations of ALL earlier conditions at this level
        negs = []
        cur = stmt
        while cur is not None and cur.get("type") == "AstStatIf":
            consts = cond_consts(cur.get("condition"))
            arm_cons = negs + consts
            body = cur["thenbody"]
            h0 = direct_h0(body.get("body", []))
            if h0:
                # record the WHOLE body block as the arm
                out.append({"mode": mode, "chain": list(chain + arm_cons),
                            "stmts": body.get("body", []), "n_h0": len(h0)})
                found = True
            # always keep descending into nested control flow (deeper arms
            # need their full ancestor chains)
            for s in body.get("body", []):
                if isinstance(s, dict) and s.get("type") in CTRL:
                    if collect_arms(s, chain + arm_cons, out, mode):
                        found = True
            negs = negs + [negate_cmp(c) for c in consts]
            eb = cur.get("elsebody")
            if eb is None:
                cur = None
            elif isinstance(eb, list):
                for s in eb:
                    if collect_arms(s, chain + negs, out, mode):
                        found = True
                cur = None
            elif eb.get("type") == "AstStatIf":
                cur = eb
            else:
                h0b = direct_h0(eb.get("body", []))
                if h0b:
                    out.append({"mode": mode, "chain": list(chain + negs),
                                "stmts": eb.get("body", []), "n_h0": len(h0b)})
                    found = True
                else:
                    for s in eb.get("body", []):
                        if collect_arms(s, chain + negs, out, mode):
                            found = True
                cur = None
        return found
    if t in ("AstStatWhile", "AstStatBlock", "AstStatNumericFor", "AstStatForIn", "AstStatRepeat"):
        found = False
        body = stmt["body"]
        for s in (body if isinstance(body, list) else body.get("body", [])):
            if collect_arms(s, chain, out, mode):
                found = True
        return found
    return False


def negate_cmp(c):
    kind, v = c
    flipmap = {"CompareEq": ("CompareNe", v), "CompareNe": ("CompareEq", v),
               "CompareLt": ("CompareGe", v), "CompareGe": ("CompareLt", v),
               "CompareLe": ("CompareGt", v), "CompareGt": ("CompareLe", v)}
    return flipmap.get(kind, (kind, v))


def marker_of(chain):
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
    arms = []
    for st in fn["body"]:
        if st.get("type") == "AstStatIf":
            cond = st["condition"]
            m = None
            if cond.get("op") == "CompareEq":
                m = int(cond["right"].get("value"))
            for s in st["thenbody"].get("body", []):
                collect_arms(s, [], arms, m)
    # dedupe arms by first-statement location, preferring the longest chain
    best = {}
    for a in arms:
        key = (a["mode"], a["stmts"][0]["location"] if a["stmts"] else None)
        if key not in best or len(a["chain"]) > len(best[key]["chain"]):
            best[key] = a
    merged = list(best.values())
    print(f"raw arms: {len(arms)}, merged decrypt sites: {len(merged)}")
    manifest = []
    for i, a in enumerate(merged):
        mk = marker_of(a["chain"])
        chain_str = " ".join(f"{k.replace('Compare','')}{'!=' if k=='CompareNe' else ''}{c}" if c is not None else k
                             for k, c in a["chain"])
        manifest.append({"id": i, "mode": a["mode"], "marker": mk,
                         "chain": chain_str, "n_h0": a["n_h0"], "stmts": a["stmts"]})
        print(f"  arm {i}: mode={a['mode']} marker={mk} chain=[{chain_str}] n_h0={a['n_h0']} stmts={len(a['stmts'])}")
    json.dump({"arms": manifest}, open(out, "w"), indent=1)
    print(f"wrote {out}")


def run_arm(arm, arrs, pc):
    ev = ArmEval(arrs, pc)
    for s in arm["stmts"]:
        ev.exec_stmt(s)
    return ev


if __name__ == "__main__":
    main()
