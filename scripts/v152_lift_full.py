#!/usr/bin/env python3
"""v152_lift_full.py -- full devirtualizer for the v152_1da2 s==94 program.

Pipeline:
  1. canonical cycle = the win1 dense-window trace (114 steps/iteration,
     17544 identical iterations -- cycle identity verified)
  2. per-slot semantics = the AST-verified arm table (s94_arms_ast_v10.json)
  3. operands = steady arrays (outer_full, verified 39999/39999 vs win1)
  4. constants = O/F pools (sparse_arrays) + Q helper identities
     (behavioral probes: Q7=readu16 Q22=writeu32 Q31=writei16 Q66=readu8)
  5. cyclic dead-store analysis + single-use inlining + branch folding
     (r17 threading verified: all 12 branches constant in-loop)
  6. dispatch dissolved: op 70 (J=t[28]) -> while/if structure removed by
     folding the state machine to its straight-line executed order

Output: work/zain20m/devirt/v152_1da214294f01db61_devirt.lua
"""
import json
from collections import Counter

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNS = REPO + "/work/zain20m/runs"

# ---------------------------------------------------------------- data
raw = json.load(open(RUNS + "/cap1da2_v10/win1.json"))
flat = [v for q in raw for v in q][1:]
QUADS = [tuple(flat[i:i + 5]) for i in range(0, len(flat) // 5 * 5, 5)]
CYC = 114  # steps per iteration

d0 = json.load(open(RUNS + "/cap1da2_v9/outer_full.json"))
U = [int(v) if str(v).lstrip("-").isdigit() else None for v in d0["u"]]
Z = [int(v) for v in d0["z"]]
O = [int(v) if str(v).lstrip("-").isdigit() else None for v in d0["o"]]
X = [int(v) if str(v).lstrip("-").isdigit() else None for v in d0["x"]]


def opnd(arr, J):
    return arr[J - 1] if 1 <= J <= len(arr) else None


# verify cycle periodicity: the slot sequence repeats
seq = [q[0] for q in QUADS]
assert seq[:CYC] == seq[CYC:2 * CYC] == seq[2 * CYC:3 * CYC], \
    "cycle not periodic"
CYCLE = seq[:CYC]

# verify steady arrays == executed operands on the whole cycle
for J, zz, uu, oo, xx in QUADS[:CYC]:
    assert opnd(Z, J) == zz and opnd(U, J) == uu and \
        opnd(O, J) == oo and opnd(X, J) == xx, "quad mismatch at %d" % J

sp = json.load(open(RUNS + "/cap1da2_v10/sparse_arrays.json"))


def pool(v):
    d = {}
    for i in range(0, len(v) - 2, 3):
        k, t, val = v[i], v[i + 1], v[i + 2]
        if t == "number" and str(k).lstrip("-").isdigit():
            d[int(k)] = int(val)
    return d


OP = pool(sp["O"])
FP = pool(sp["F"])

QFN = {7: "buf_read_u16", 22: "buf_write_u32", 31: "buf_write_i16",
       66: "buf_read_u8"}
BUF = 32  # r32 = the VM data buffer register (read-only in-loop)

# ------------------------------------------------------- symbolic exec
# regs: value = ("expr", text) | ("qfn", key) | ("buf",) | ("init", N)
regs = {}


def R(n):
    if n == BUF:
        return ("buf",)
    v = regs.get(n)
    if v is None:
        return ("init", n)
    return v


def rname(sym):
    if sym[0] == "buf":
        return "buf"
    if sym[0] == "init":
        return "r%d" % sym[1]
    if sym[0] == "qreg":
        return sym[1]
    return sym[1]


stmts = []          # (slot, kind, payload) from the EMIT pass
folded = []         # branch folding record
skipped = []        # dissolved slots


def W(n, sym):
    regs[n] = sym



def MOV(dst, srcsym, emit, out, J):
    """Move: dst register receives srcsym.  qfn sources dissolve into the
    consuming call; immutable sources (buf/inputs) may be referenced
    directly; register sources must be re-tagged to dst (the source reg
    gets overwritten later in the cycle)."""
    if srcsym[0] == "qfn":
        W(dst, srcsym)
        return
    if srcsym[0] == "buf" or srcsym[0] == "init":
        W(dst, srcsym)
        if emit:
            out.append((J, "stmt", "r%d = %s" % (dst, rname(srcsym))))
        return
    W(dst, ("reg", "r%d" % dst))
    if emit:
        out.append((J, "stmt", "r%d = %s" % (dst, rname(srcsym))))


def run_cycle(emit):
    """One symbolic pass over the canonical cycle.  emit=False = warm-up."""
    out = []
    i = 0
    while i < CYC:
        J = CYCLE[i]
        u, _, o, x = opnd(U, J), opnd(Z, J), opnd(O, J), opnd(X, J)
        nxt = 1
        if u == 24:
            skipped.append((J, "jump"))
        elif u == 70:
            skipped.append((J, "dispatch"))
        elif u == 96:
            skipped.append((J, "nop"))
        elif u == 34:
            rv = regs.get(_)
            assert rv is not None and rv[0] == "const", \
                "branch at %d: r17 not concrete (%s)" % (J, rv)
            take = rv[1] <= o
            folded.append((J, rv[1], o, take, x + 1))
            if not take:
                tgt = x + 1
                j = i + 1
                while CYCLE[j] != tgt:
                    skipped.append((CYCLE[j], "folded-arm"))
                    j += 1
                nxt = j - i
        elif u == 116:
            if _ == 28:
                skipped.append((J, "r28"))
            elif _ == 17:
                regs[17] = ("const", x)
                skipped.append((J, "r17"))
            else:
                W(_, ("reg", "r%d" % _))
                if emit:
                    out.append((J, "stmt", "r%d = %d" % (_, x)))
        elif u == 173:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = bit32.bxor(%s, %s)"
                            % (x, rname(R(_)), rname(R(o)))))
        elif u == 63:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = bit32.band(%s, %d)"
                            % (x, rname(R(_)), FP[J])))
        elif u == 23:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = bit32.bor(%s, %d)"
                            % (x, rname(R(o)), OP[J])))
        elif u == 107:
            W(_, ("reg", "r%d" % _))
            if emit:
                out.append((J, "stmt", "r%d = bit32.bor(%s, %d)"
                            % (_, rname(R(o)), x)))
        elif u == 89:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = bit32.rshift(%s, %d)"
                            % (x, rname(R(o)), _)))
        elif u == 131:
            W(o, ("reg", "r%d" % o))
            if emit:
                out.append((J, "stmt", "r%d = bit32.lshift(%s, %d)"
                            % (o, rname(R(x)), _)))
        elif u == 52:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = %s + %s"
                            % (x, rname(R(_)), rname(R(o)))))
        elif u == 126:
            W(_, ("reg", "r%d" % _))
            if emit:
                out.append((J, "stmt", "r%d = %s + %d"
                            % (_, rname(R(x)), o)))
        elif u == 101:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = %s + %d"
                            % (x, rname(R(o)), OP[J])))
        elif u == 93:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = %s %% %s"
                            % (x, rname(R(_)), rname(R(o)))))
        elif u == 113:
            W(x, ("reg", "r%d" % x))
            if emit:
                out.append((J, "stmt", "r%d = bit32.band(%s, %d)"
                            % (x, rname(R(_)), o)))
        elif u == 8:
            MOV(x, R(o), emit, out, J)
        elif u == 28:
            W(x, ("qfn", _))
            skipped.append((J, "qload"))
        elif u == 104:
            skipped.append((J, "movepair"))
            MOV(x, R(o), emit, out, J)
            MOV(x + 1, R(_), emit, out, J)
        elif u == 3:
            if _ == 17:
                regs[17] = ("const", x)
                skipped.append((J, "r17"))
            else:
                W(_, ("reg", "r%d" % _))
                if emit:
                    out.append((J, "stmt", "r%d = %d" % (_, x)))
            # 2-slot op: second statement t[x[J+1]] = t[o[J+1]]
            x2, o2 = opnd(X, J + 1), opnd(O, J + 1)
            MOV(x2, R(o2), emit, out, J)
            nxt = 1
        elif u == 2:
            f, M = _, o
            callee = R(f)
            assert callee[0] == "qfn", "call at %d: callee=%s" % (J, callee)
            args = [R(a) for a in range(f + 1, f + M + 1)]
            anames = ", ".join(rname(a) for a in args)
            if emit:
                out.append((J, "call", "%s(%s)"
                            % (QFN[callee[1]], anames)))
        elif u == 73:
            f = o
            callee = R(f)
            assert callee[0] == "qfn", "call at %d: callee=%s" % (J, callee)
            a1, a2 = R(f + 1), R(f + 2)
            W(f, ("reg", "r%d" % f))
            if emit:
                out.append((J, "stmt", "r%d = %s(%s, %s)"
                            % (f, QFN[callee[1]], rname(a1), rname(a2))))
        elif u == 102:
            MOV(x, R(o), emit, out, J)
            f = opnd(O, J + 1)
            callee = R(f)
            assert callee[0] == "qfn", "call at %d: callee=%s" % (J, callee)
            a1, a2 = R(f + 1), R(f + 2)
            W(f, ("reg", "r%d" % f))
            if emit:
                out.append((J, "stmt", "r%d = %s(%s, %s)"
                            % (f, QFN[callee[1]], rname(a1), rname(a2))))
            nxt = 1
        else:
            raise SystemExit("unhandled op %d at slot %d" % (u, J))
        i += nxt
    return out


# pass 1+2 = warm-up (r17/qfn threading crosses the cycle boundary), pass 3 = emit
regs[17] = ("const", 2)  # loop-entry value: slot 255 of the prior iteration
regs[1] = ("qfn", 31)    # loop-entry value: slot 253 of the prior iteration
run_cycle(False)
run_cycle(False)
stmts = run_cycle(True)

# ---------------------------------------------------- dead-store pass
import re


def lhs_of(text):
    m = re.match(r"r(\d+) = ", text)
    return int(m.group(1)) if m else None


def rhs_of(text):
    m = re.match(r"r\d+ = (.+)$", text)
    return m.group(1) if m else text


live = []
for idx, (J, kind, text) in enumerate(stmts):
    if kind != "stmt":
        live.append((J, kind, text))
        continue
    wn = lhs_of(text)
    # scan forward (wrapping) until the next write to wn; if any RHS reads
    # wn before that, the store is live
    read_later = False
    n = len(stmts)
    for k in range(1, n + 1):
        j2 = (idx + k) % n
        kJ, kind2, text2 = stmts[j2]
        if kind2 == "stmt":
            if re.search(r"\br%d\b" % wn, rhs_of(text2)):
                read_later = True
                break
            w2 = lhs_of(text2)
            if w2 == wn:
                break  # overwritten before any read
        else:
            if re.search(r"\br%d\b" % wn, text2):
                read_later = True
                break
    if read_later:
        live.append((J, kind, text))
    else:
        live.append((J, "dead", text))

# ------------------------------------------------------------- emit
out_stmts = [(J, kind, text) for J, kind, text in live if kind != "dead"]

# single-use copy propagation:  rX = rY  where rX is read exactly once,
# by the immediately following statement, and that statement does not
# write rX  ->  substitute and drop the copy
changed = True
while changed:
    changed = False
    for i in range(len(out_stmts) - 1):
        J, kind, text = out_stmts[i]
        m = re.match(r"r(\d+) = r(\d+)$", text)
        if not m:
            continue
        xd, xs = int(m.group(1)), int(m.group(2))
        if xd == xs:
            continue
        kJ, kind2, text2 = out_stmts[i + 1]
        rhs2 = rhs_of(text2) if kind2 == "stmt" else text2
        uses = len(re.findall(r"\br%d\b" % xd, rhs2))
        w2 = lhs_of(text2) if kind2 == "stmt" else None
        if uses == 1 and w2 != xd:
            text3 = text2.replace("r%d = " % xd, "r%d = " % xd, 1)
            pos = re.search(r"\br%d\b" % xd, rhs2).start()
            if kind2 == "stmt":
                eq = text2.index("=")
                pre = text2[:eq + 1]
                pad = "" if pre.endswith(" ") else " "
                text3 = pre + pad + re.sub(r"\br%d\b" % xd, "r%d" % xs,
                                           rhs2, count=1)
            else:
                text3 = re.sub(r"\br%d\b" % xd, "r%d" % xs, text2, count=1)
            out_stmts[i + 1] = (kJ, kind2, text3)
            del out_stmts[i]
            changed = True
            break
written = set()
read = set()
for J, kind, text in out_stmts:
    for t in re.findall(r"\br(\d+)\b", text):
        read.add(int(t))
    if kind == "stmt":
        w = lhs_of(text)
        if w is not None:
            written.add(w)
read -= {BUF}
written -= {BUF}
inputs = sorted(read - written)
loopcar = sorted(written)
L = []
L.append("local buf_read_u8, buf_read_u16, buf_write_i16, "
         "buf_write_u32 = buffer.readu8, buffer.readu16, "
         "buffer.writei16, buffer.writeu32")
if loopcar:
    L.append("local " + ", ".join("r%d" % n for n in loopcar))
if inputs:
    L.append("local buf, " + ", ".join("r%d" % n for n in inputs))
else:
    L.append("local buf")
L.append("while true do")
for J, kind, text in out_stmts:
    L.append("  " + text)
L.append("end")

print("folded branches (unique):")
seenb = set()
for J, rv, o, take, tgt in folded:
    key = (J, rv, o, take)
    if key not in seenb:
        seenb.add(key)
        print("  slot %d: r17=%d <= %d -> %s (else->%d)" % (J, rv, o, take, tgt))
print("skipped slots: %d" % len(skipped))
print("statements: %d emitted (%d dead-dropped)" %
      (len(out_stmts), len(live) - len(out_stmts)))

out = REPO + "/work/zain20m/devirt/v152_1da214294f01db61_devirt.lua"
open(out, "w", encoding="latin-1", newline="\n").write("\n".join(L) + "\n")
print("wrote", out, "(%d lines)" % len(L))
for ln in L:
    print("|", ln)
print("emitted (slot, kind, text):")
for J, kind, text in out_stmts:
    print("  %4d %s %s" % (J, kind, text))
