#!/usr/bin/env python3
"""trackb_semantic.py -- semantic executed-prefix lift for trackb/v152.

Per step: (op, leaf body, concrete operand values from fbopdump).  The op
handlers render the leaf's SEMANTICS with registers named rN, constants
inlined, and the env-proxy operations resolved to the observed global
names (the string-pool labels, e.g. s9:Magnitude -> the global name).
Bit32 helpers inlined (w=bxor n=band A=rshift I=lshift J=bor).
Branch steps dissolved (the executed path is the linear order).
"""
import json
import re
import sys
from collections import Counter

sys.path.insert(0, "/home/z/my-project/scripts")
from trackb_regen import parse_fbtrace, parse_fbopdump  # noqa: E402
from trackb_render import leaf_for, DIR  # noqa: E402


def slabel(v):
    """s9:Magnitude -> the global/const name Magnitude;  t3 -> None"""
    if v is None:
        return None
    m = re.match(r"^s\d+:(.*)$", v)
    if m:
        return m.group(1)
    return None


def num(v):
    if v is None:
        return None
    m = re.match(r"^-?\d+(\.\d+)?$", v)
    if m:
        return v
    return None


class Renderer:
    def __init__(self):
        self.regs = set()
        self.stmts = []
        self.stats = Counter()
        self.unhandled = Counter()

    def emit(self, text):
        self.stmts.append(text)
        for m in re.finditer(r"\br(\d+)\b", text):
            self.regs.add(int(m.group(1)))
        self.stats["stmt"] += 1

    def rr(self, name, val):
        """register reference for an operand: N[j[_]] -> r<jval>;
        raw F[_]/k[_] -> the constant"""
        n = num(val)
        if n is not None:
            return "r%s" % val, True
        return repr(val), False

    def handle(self, op, leaf, vals, pc):
        def gv(nm):
            return vals.get(nm)

        def rr(nm):
            """N[nm[_]] operand: the register name (nm's value = an index)"""
            v = gv(nm)
            if v is None:
                return None
            if num(v) is not None:
                self.regs.add(int(float(v)))
                return "r%d" % int(float(v))
            return None

        def const(nm):
            v = gv(nm)
            if v is None:
                return None
            if num(v) is not None:
                return v
            lab = slabel(v)
            if lab is not None:
                return repr(lab)
            if v in ("true", "false", "nil"):
                return v
            return None

        txt = leaf
        # --- register-to-register arithmetic/logic patterns
        m = re.match(r"^N\[(\w+)\[_\]\]=(\w+)\[_\]\^N\[(\w+)\[_\]\]$", txt)
        if m:
            a, b, c = rr(m.group(1)), rr(m.group(2)), rr(m.group(3))
            if a and b and c:
                self.emit("%s = %s ^ %s" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=(\w+)\[_\]\+N\[(\w+)\[_\]\]$", txt)
        if m:
            a, b, c = rr(m.group(1)), rr(m.group(2)), rr(m.group(3))
            if a and b and c:
                self.emit("%s = %s + %s" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=N\[(\w+)\[_\]\]\*(\w+)\[_\]$", txt)
        if m:
            a, b, c = rr(m.group(1)), rr(m.group(2)), const(m.group(3))
            if a and b and c:
                self.emit("%s = %s * %s" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=N\[(\w+)\[_\]\]/(\w+)\[_\]$", txt)
        if m:
            a, b, c = rr(m.group(1)), rr(m.group(2)), const(m.group(3))
            if a and b and c:
                self.emit("%s = %s / %s" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=(\w+)\[_\]\+N\[(\w+)\[_\]\]$", txt)
        if m:
            pass
        m = re.match(r"^N\[(\w+)\[_\]\]=n\(N\[(\w+)\[_\]\],(\w+)\[_\]\]\)$", txt)
        if m:
            a, b, c = rr(m.group(1)), rr(m.group(2)), const(m.group(3))
            if a and b and c:
                self.emit("%s = bit32.band(%s, %s)" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=w\((\w+)\[_\],(\w+)\[_\]\]?\)$", txt)
        if m:
            a, b, c = rr(m.group(1)), const(m.group(2)), const(m.group(3))
            if a and b and c:
                self.emit("%s = bit32.bxor(%s, %s)" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=J\((\w+)\[_\],N\[(\w+)\[_\]\]\]\)$", txt)
        if m:
            a, b, c = rr(m.group(1)), const(m.group(2)), rr(m.group(3))
            if a and b and c:
                self.emit("%s = bit32.bor(%s, %s)" % (a, b, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=not N\[(\w+)\[_\]\]$", txt)
        if m:
            a, b = rr(m.group(1)), rr(m.group(2))
            if a and b:
                self.emit("%s = not %s" % (a, b))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=N\[(\w+)\[_\]\]$", txt)
        if m:
            a, b = rr(m.group(1)), rr(m.group(2))
            if a and b:
                self.emit("%s = %s" % (a, b))
                return True
        # eq/ne stores: N[a]=N[b]<op><const-or-reg>
        m = re.match(r"^N\[(\w+)\[_\]\]=N\[(\w+)\[_\]\](==|~=)(\w+)\[_\]$", txt)
        if m:
            a, b, opeq, c = rr(m.group(1)), rr(m.group(2)), \
                m.group(3), const(m.group(4))
            if a and b and c:
                self.emit("%s = %s %s %s" % (a, b, opeq, c))
                return True
        m = re.match(r"^N\[(\w+)\[_\]\]=(\w+)\[_\](==|~=)N\[(\w+)\[_\]\]$", txt)
        if m:
            a, b, opeq, c = rr(m.group(1)), const(m.group(2)), \
                m.group(3), rr(m.group(4))
            if a and b and c:
                self.emit("%s = %s %s %s" % (a, b, opeq, c))
                return True
        # LOADI: N[b]=o (the s94-116 analog)
        m = re.match(r"^N\[(\w+)\[_\]\]=(\w+)\[_\]$", txt)
        if m:
            a, b = rr(m.group(1)), const(m.group(2))
            if a and b is not None:
                self.emit("%s = %s" % (a, b))
                return True
        # call1 with result: N[F]=K(N[r](N[j]))
        m = re.match(r"^N\[(\w+)\[_\]\]=K\(N\[(\w+)\[_\]\]\(N\[(\w+)\[_\]\]"
                     r"\]\)\)$", txt)
        if m:
            a, f, x = rr(m.group(1)), rr(m.group(2)), rr(m.group(3))
            if a and f and x:
                self.emit("%s = %s(%s)" % (a, f, x))
                return True
        # call1 discard: N[F](N[r])
        m = re.match(r"^N\[(\w+)\[_\]\]\(N\[(\w+)\[_\]\]\)$", txt)
        if m:
            f, x = rr(m.group(1)), rr(m.group(2))
            if f and x:
                self.emit("%s(%s)" % (f, x))
                return True
        # call0: N[j]=N[F]()
        m = re.match(r"^N\[(\w+)\[_\]\]=N\[(\w+)\[_\]\]\(\)$", txt)
        if m:
            a, f = rr(m.group(1)), rr(m.group(2))
            if a and f:
                self.emit("%s = %s()" % (a, f))
                return True
        # load-pair: x=j;N[x],N[x+1]=r,F
        m = re.match(r"^x=(\w+)\[_\];N\[x\],N\[x\+(\d+)\]=(\w+)\[_\],"
                     r"(\w+)\[_\]$", txt)
        if m:
            a, off = rr(m.group(1)), m.group(2)
            b, c = const(m.group(3)), const(m.group(4))
            if a and b is not None and c is not None:
                self.emit("%s = %s" % (a, b))
                self.emit("r%s%s = %s" % (int(a[1:]) + int(off),
                                          "", c))
                return True
        # env write: x=h[j];x[N][x[N]]=b
        m = re.match(r"^x=h\[(\w+)\[_\]\];x\[(\d+)\]\[x\[(\d+)\]\]=(\w+)\[_\]$",
                     txt)
        if m:
            nm, a, c, b = const(m.group(1)), m.group(2), m.group(3), \
                const(m.group(4))
            if nm is not None and b is not None:
                self.emit("%s[%s] = %s" % (nm, a, b))
                return True
        # env read: x=h[r];N[F]=x[N][x[N]][N[j]]
        m = re.match(r"^x=h\[(\w+)\[_\]\];N\[(\w+)\[_\]\]=x\[(\d+)\]\["
                     r"x\[(\d+)\]\]\[N\[(\w+)\[_\]\]\]$", txt)
        if m:
            nm, a, i1, i2, k = const(m.group(1)), rr(m.group(2)), \
                m.group(3), m.group(4), rr(m.group(5))
            if nm is not None and a and k:
                self.emit("%s = %s[%s][%s][%s]" % (a, nm, i1, i2, k))
                return True
        # env table set: h[j][N[F]]=N[r]
        m = re.match(r"^h\[(\w+)\[_\]\]\[N\[(\w+)\[_\]\]\]=N\[(\w+)\[_\]\]$",
                     txt)
        if m:
            nm, a, b = const(m.group(1)), rr(m.group(2)), rr(m.group(3))
            if nm is not None and a and b:
                self.emit("%s[%s] = %s" % (nm, a, b))
                return True
        # call with packed args: x,d,t=F,j,r;X=x+d;N[x]=K(N[x](i(N,x+1,X)))
        m = re.match(r"^x,(\w+),t=(\w+)\[_\],(\w+)\[_\],(\w+)\[_\];"
                     r"X=x\+t;N\[x\]=K\(N\[x\]\(i\(N,x\+(\d+),X\)\)\)\)$", txt)
        if m:
            pass
        m = re.match(r"^x,d,t=(\w+)\[_\],(\w+)\[_\],(\w+)\[_\];X=x\+d;"
                     r"N\[x\]=K\(N\[x\]\(i\(N,x\+(\d+),X\)\)\)\)$", txt)
        if m:
            a, f, arg1 = rr(m.group(1)), rr(m.group(2)), rr(m.group(3))
            if a and f and arg1:
                self.emit("%s = %s(%s)" % (a, f, arg1))
                return True
        self.unhandled[re.sub(r"\d+", "N", txt)[:90]] += 1
        return False


def main(sample):
    steps = parse_fbtrace(DIR + sample + "_fbtrace.txt")
    ops = parse_fbopdump(DIR + sample + "_fbopdump.txt")
    L1 = json.load(open(DIR + sample + "_fbL1.json"))
    R = Renderer()
    for st in steps:
        pc, op, tf = st["pc"], st["op"], st["tf"]
        rec = ops.get(tf, {}).get(pc)
        vals = rec["vals"] if rec else {}
        tree = L1.get(str(st["step"]))
        leaf = leaf_for(tree, op) if tree else None
        if leaf is None or leaf.startswith("local pJ;"):
            R.stats["no-leaf"] += 1
            continue
        if "then _ else" in leaf or leaf.startswith("_=if "):
            R.stats["branch"] += 1
            continue
        if re.search(r"d=n\(w\(|pJ=u;u,x,d=|local B,MJ,pJ=|_=j\[_\]$|"
                     r"^_=if |local B=j\[_\];local pJ=", leaf):
            R.stats["dissolved"] += 1
            continue
        ok = R.handle(op, leaf, vals, pc)
        if not ok:
            R.stats["unhandled"] += 1
    print(sample, dict(R.stats))
    for shape, c in R.unhandled.most_common(12):
        print("  x%d %s" % (c, shape))
    reglist = sorted(R.regs)
    lines = ["local " + ", ".join("r%d" % x for x in reglist)]
    lines.extend(R.stmts)
    body = "\n".join(lines) + "\n"
    open(DIR + sample + "_devirt.lua", "w", encoding="latin-1",
         newline="\n").write(body)
    print("wrote %s (%d stmts)" % (sample, len(R.stmts)))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "15aeeebd75513a05")
