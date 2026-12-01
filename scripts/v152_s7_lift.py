#!/usr/bin/env python3
"""v152_s7_lift.py -- full devirtualizer for the script7 mode-112 program.

Same machinery as v152_lift_full.py, adapted to the mode-112 op set:
  dispatch = op 174 (p = i[s[p]]), selector register s[332]=15
  branches = op 152 (p = if i[s[p]] <= b[p] then p else o[p]) on i[8]
  helpers  = H[46]=buffer.writei16, H[115]=buffer.readu16 (probed)
  bit32    = O=bor Q=band G=bxor W=rshift M=lshift
Output: work/zain20m/devirt/script7_v152_20261201_devirt.lua
"""
import json
import re
from collections import Counter

REPO = "/home/z/my-project/Charlie-Deobfuscation"
P = json.load(open(REPO + "/work/zain20m/runs/cap7_v8/parsed.json"))
quads = P["quads"]

J = {int(k): v for k, v in P["arrays"]["j"].items() if isinstance(v, int)}
O_ = {int(k): v for k, v in P["arrays"]["o"].items() if isinstance(v, int)}
S_ = {int(k): v for k, v in P["arrays"]["s"].items() if isinstance(v, int)}
B_ = {int(k): v for k, v in P["arrays"]["b"].items() if isinstance(v, int)}
A_ = {int(k): v for k, v in P["arrays"]["A"].items() if isinstance(v, int)}
T_ = {int(k): v for k, v in P["arrays"]["t"].items() if isinstance(v, int)}
U_ = {int(k): v for k, v in P["arrays"]["u"].items() if isinstance(v, int)}

# verify steady arrays vs executed quads
for p, D in quads[:200000]:
    assert J.get(p) == D, "quad mismatch at %d" % p

# find the cycle period
seq = [q[0] for q in quads]
for period in (100, 200, 250, 300, 400, 500, 550, 600):
    if seq[:period] == seq[period:2 * period] == seq[2 * period:3 * period]:
        CYC = period
        break
else:
    raise SystemExit("no period found")
print("cycle period:", CYC)
CYCLE = seq[:CYC]
# the op column must also be periodic
dseq = [q[1] for q in quads]
assert dseq[:CYC] == dseq[CYC:2 * CYC], "op sequence not periodic"

SEL = S_[332]           # the dispatch selector register
HFN = {46: "buf_write_i16", 73: "buf_write_i8", 115: "buf_read_u16"}
DISP = 332

regs = {}
stmts = []
folded = []
skipped = []


def opnd(arr, p):
    return arr.get(p)


def R(n):
    v = regs.get(n)
    if v is None:
        return ("init", n)
    return v


def rname(sym):
    if sym[0] == "init":
        return "r%d" % sym[1]
    return sym[1]


def W(n, sym):
    regs[n] = sym


def MOV(dst, srcsym, emit, out, p):
    if srcsym[0] == "qfn":
        W(dst, srcsym)
        return
    if srcsym[0] in ("buf", "init"):
        W(dst, srcsym)
        if emit:
            out.append((p, "stmt", "r%d = %s" % (dst, rname(srcsym))))
        return
    W(dst, ("reg", "r%d" % dst))
    if emit:
        out.append((p, "stmt", "r%d = %s" % (dst, rname(srcsym))))


def run_cycle(emit):
    out = []
    i = 0
    while i < CYC:
        p = CYCLE[i]
        u = J[p]
        o, s, b = opnd(O_, p), opnd(S_, p), opnd(B_, p)
        a, t, uu = opnd(A_, p), opnd(T_, p), opnd(U_, p)
        nxt = 1
        if u == 106:
            skipped.append((p, "jump"))
        elif u == 174:
            skipped.append((p, "dispatch"))
        elif u == 146:
            skipped.append((p, "nop"))
        elif u == 152:
            rv = regs.get(s)
            assert rv is not None and rv[0] == "const", \
                "branch at %d: i%d not concrete (%s)" % (p, s, rv)
            take = rv[1] <= b
            folded.append((p, rv[1], b, take, o + 1))
            if not take:
                tgt = o + 1
                j2 = i + 1
                while CYCLE[j2] != tgt:
                    skipped.append((CYCLE[j2], "folded-arm"))
                    j2 += 1
                nxt = j2 - i
        elif u == 173:                    # LOADI: i[b] = o
            if b == 8:
                regs[8] = ("const", o)
                skipped.append((p, "i8=%d" % o))
            else:
                W(b, ("reg", "r%d" % b))
                if emit:
                    out.append((p, "stmt", "r%d = %d" % (b, o)))
        elif u == 179:                    # move: i[s] = i[o]
            MOV(s, R(o), emit, out, p)
        elif u == 42:                     # move-pair (2-slot): i[b],i[b+1]=i[s],i[o]
            MOV(b, R(s), emit, out, p)
            MOV(b + 1, R(o), emit, out, p)
            nxt = 1
        elif u == 159:                    # bxor reg,reg: i[b] = G(i[s], i[o])
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = bit32.bxor(%s, %s)"
                            % (b, rname(R(s)), rname(R(o)))))
        elif u == 33:                     # band A-imm: i[o] = Q(i[b], A[p])
            W(o, ("reg", "r%d" % o))
            if emit:
                out.append((p, "stmt", "r%d = bit32.band(%s, %d)"
                            % (o, rname(R(b)), a)))
        elif u == 137:                    # band reg,imm: i[o] = Q(i[b], s[p])
            W(o, ("reg", "r%d" % o))
            if emit:
                out.append((p, "stmt", "r%d = bit32.band(%s, %d)"
                            % (o, rname(R(b)), s)))
        elif u == 5:                      # bor t-imm: i[b] = O(i[s], t[p])
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = bit32.bor(%s, %d)"
                            % (b, rname(R(s)), t)))
        elif u == 100:                    # bor s-imm: i[b] = O(i[o], s[p])
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = bit32.bor(%s, %d)"
                            % (b, rname(R(o)), s)))
        elif u == 16:                     # rshift imm: i[b] = W(i[s], o[p])
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = bit32.rshift(%s, %d)"
                            % (b, rname(R(s)), o)))
        elif u == 119:                    # lshift imm: i[b] = M(i[s], o[p])
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = bit32.lshift(%s, %d)"
                            % (b, rname(R(s)), o)))
        elif u == 73:                     # add reg,reg: i[b] = i[s] + i[o]
            W(b, ("reg", "r%d" % b))
            if emit:
                out.append((p, "stmt", "r%d = %s + %s"
                            % (b, rname(R(s)), rname(R(o)))))
        elif u == 70:                     # add imm: i[o] = i[s] + b
            W(o, ("reg", "r%d" % o))
            if emit:
                out.append((p, "stmt", "r%d = %s + %d" % (o, rname(R(s)), b)))
        elif u == 139:                    # add u-imm: i[s] = i[o] + u[p]
            W(s, ("reg", "r%d" % s))
            if emit:
                out.append((p, "stmt", "r%d = %s + %d" % (s, rname(R(o)), uu)))
        elif u == 94:                     # mod: i[s] = i[b] % i[o]
            W(s, ("reg", "r%d" % s))
            if emit:
                out.append((p, "stmt", "r%d = %s %% %s"
                            % (s, rname(R(b)), rname(R(o)))))
        elif u == 68:                     # pool load: i[o] = H[b]
            W(o, ("qfn", b))
            skipped.append((p, "hload H%d" % b))
        elif u == 40:                     # vararg call (2-slot)
            m, V, aa = o, s, b
            callee = R(m)
            assert callee[0] == "qfn", "call at %d: callee=%s" % (p, callee)
            args = [R(x) for x in range(m + 1, m + V + 1)]
            anames = ", ".join(rname(x) for x in args)
            if emit:
                out.append((p, "call", "%s(%s)"
                            % (HFN[callee[1]], anames)))
            nxt = 1
        elif u == 85:                     # call2: m=b; i[m]=i[m](i[m+1],i[m+2])
            m = b
            callee = R(m)
            assert callee[0] == "qfn", "call at %d: callee=%s" % (p, callee)
            a1, a2 = R(m + 1), R(m + 2)
            W(m, ("reg", "r%d" % m))
            if emit:
                out.append((p, "stmt", "r%d = %s(%s, %s)"
                            % (m, HFN[callee[1]], rname(a1), rname(a2))))
        else:
            raise SystemExit("unhandled op %d at slot %d" % (u, p))
        i += nxt
    return out


# warm-up passes (i8/i29 threading crosses the cycle boundary), then emit
regs[8] = ("const", 0)
regs[29] = ("qfn", 115)  # loop-entry: slot 337 of the prior iteration
run_cycle(False)
run_cycle(False)
stmts = run_cycle(True)
print("folded branches (unique):")
seen = set()
for p, rv, b, take, tgt in folded:
    key = (p, rv, b, take)
    if key not in seen:
        seen.add(key)
        print("  slot %d: i8=%d <= %d -> %s (else->%d)" % (p, rv, b, take, tgt))
print("skipped slots:", len(skipped))
print("statements:", len(stmts))

# ---------------------------------------------------- dead-store pass
def lhs_of(text):
    m = re.match(r"r(\d+) = ", text)
    return int(m.group(1)) if m else None


def rhs_of(text):
    m = re.match(r"r\d+ = (.+)$", text)
    return m.group(1) if m else text


live = []
n = len(stmts)
for idx, (p, kind, text) in enumerate(stmts):
    if kind != "stmt":
        live.append((p, kind, text))
        continue
    wn = lhs_of(text)
    read_later = False
    for k in range(1, n + 1):
        j2 = (idx + k) % n
        kP, kind2, text2 = stmts[j2]
        if kind2 == "stmt":
            if re.search(r"\br%d\b" % wn, rhs_of(text2)):
                read_later = True
                break
            w2 = lhs_of(text2)
            if w2 == wn:
                break
        else:
            if re.search(r"\br%d\b" % wn, text2):
                read_later = True
                break
    live.append((p, "stmt" if read_later else "dead", text))

out_stmts = [(p, kind, text) for p, kind, text in live if kind != "dead"]

# single-use copy propagation
changed = True
while changed:
    changed = False
    for i in range(len(out_stmts) - 1):
        p1, kind1, text1 = out_stmts[i]
        m = re.match(r"r(\d+) = r(\d+)$", text1)
        if not m:
            continue
        xd, xs = int(m.group(1)), int(m.group(2))
        if xd == xs:
            continue
        kP, kind2, text2 = out_stmts[i + 1]
        rhs2 = rhs_of(text2) if kind2 == "stmt" else text2
        uses = len(re.findall(r"\br%d\b" % xd, rhs2))
        w2 = lhs_of(text2) if kind2 == "stmt" else None
        if uses == 1 and w2 != xd:
            if kind2 == "stmt":
                eq = text2.index("=")
                pre = text2[:eq + 1]
                pad = "" if pre.endswith(" ") else " "
                text3 = pre + pad + re.sub(r"\br%d\b" % xd, "r%d" % xs,
                                           rhs2, count=1)
            else:
                text3 = re.sub(r"\br%d\b" % xd, "r%d" % xs, text2, count=1)
            out_stmts[i + 1] = (kP, kind2, text3)
            del out_stmts[i]
            changed = True
            break

# ------------------------------------------------------------- emit
written = set()
read = set()
for p, kind, text in out_stmts:
    for tok in re.findall(r"\br(\d+)\b", text):
        read.add(int(tok))
    if kind == "stmt":
        w = lhs_of(text)
        if w is not None:
            written.add(w)
read -= {15, 25}   # 15 = the dissolved dispatch selector, 25 = buffer
written -= {15, 25}
inputs = sorted(read - written)
loopcar = sorted(written)
L = []
L.append("local buf_write_i16, buf_write_i8, buf_read_u16 = "
         "buffer.writei16, buffer.writei8, buffer.readu16")
if loopcar:
    L.append("local " + ", ".join("r%d" % x for x in loopcar))
L.append("local buf, " + ", ".join("r%d" % x for x in inputs))
L.append("while true do")
for p, kind, text in out_stmts:
    text = re.sub(r"\br25\b", "buf", text)
    L.append("  " + text)
L.append("end")

out = REPO + "/work/zain20m/devirt/script7_v152_20261201_devirt.lua"
open(out, "w", encoding="latin-1", newline="\n").write("\n".join(L) + "\n")
print("wrote", out, "(%d lines)" % len(L))
for ln in L:
    print("|", ln)
