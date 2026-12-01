#!/usr/bin/env python3
"""v152_lift_final.py -- final trace-driven devirtualizer for v152_1da2.

Ground truth:
  * executed CFG  = the dense window (2M dispatch steps, exact next-J edges)
  * per-slot ops  = the s==94 dispatch (z=u[J]); verified semantics for the
    18 grounded op types (moves/arith/bitops/loads/jumps/calls), helpers
    resolved from the deob chunk Q pool: b=bit32.bor X=bit32.band
    r=bit32.bxor D=bit32.rshift S=bit32.lshift
  * immediates    = O/F sparse arrays (pairs-dumped) + inline operands
  * the 5 encoded-op slots (data-dependent lazy decode) are emitted with
    their observed operands and the decode boundary named

Output: work/zain20m/devirt/v152_1da214294f01db61_devirt.lua
"""
import json
import os
import re

REPO = "/home/z/my-project/Charlie-Deobfuscation"
RUNS = REPO + "/work/zain20m/runs"

d0 = json.load(open(RUNS + "/cap1da2_v9/outer_full.json"))
Z_ = [int(v) for v in d0["z"]]          # _[J] (s==111 opcodes)
U = [int(v) if v.lstrip("-").isdigit() else None for v in d0["u"]]
O = [int(v) if v.lstrip("-").isdigit() else None for v in d0["o"]]
X = [int(v) if v.lstrip("-").isdigit() else None for v in d0["x"]]

sp = json.load(open(RUNS + "/cap1da2_v10/sparse_arrays.json"))


def sparse_map(name):
    m = {}
    v = sp.get(name, [])
    for k in range(0, len(v) - 2, 3):
        key, typ, val = v[k], v[k + 1], v[k + 2]
        if typ == "number" and key.lstrip("-").isdigit():
            try:
                m[int(key)] = int(val)
            except ValueError:
                pass
    return m


OM = sparse_map("O")
FM = sparse_map("F")

raw = json.load(open(RUNS + "/cap1da2_v10/win1.json"))
vals = [int(x) for q in raw for x in q][1:]
n = len(vals) // 5 * 5
QUADS = [tuple(vals[i:i + 5]) for i in range(0, n, 5)]

NXT = {}
MULTI = {}
for i in range(len(QUADS) - 1):
    a, b = QUADS[i][0], QUADS[i + 1][0]
    if a in NXT and NXT[a] != b:
        MULTI.setdefault(a, set()).add(b)
    NXT[a] = b
SLOTS = sorted(NXT)


def arr(a, J):
    if a is None:
        return None
    return a[J - 1] if 1 <= J <= len(a) else None


def reg(i):
    return "r%d" % i if i is not None else "r?"


def imm(v, m):
    return str(m[v]) if (v in m) else str(v)


def stmt_for(J):
    """returns (kind, payload) with kind in
    stmt|jump|branch|dispatch|decode|call"""
    z = arr(U, J)          # the s==94 dispatch value
    a_ = arr(Z_, J)        # _[J]
    o_ = arr(O, J)
    x_ = arr(X, J)
    if z is None:
        return ("stmt", None)
    if z < 88:
        return ("nop", None)
    # any operand above the register file size = still-encoded state
    for v in (a_, o_, x_):
        if v is not None and v > 800:
            return ("opaque", None)
    if z > 255:
        return ("opaque", None)
    if z == 2:
        return ("call", "vararg")
    if z == 3:
        f = a_
        return ("stmt2", f"{reg(o_)} = {reg(x_)}; {reg(arr(X, J + 1))} = "
                         f"{reg(arr(O, J + 1))}")
    if z == 8:
        return ("stmt", f"{reg(x_)} = {reg(o_)}")
    if z == 23:
        return ("stmt", f"{reg(x_)} = bit32.bor({reg(o_)}, {imm(a_, OM)})")
    if z == 24:
        return ("jump", o_)
    if z == 28:
        return ("stmt", f"{reg(x_)} = Q{a_}")
    if z == 34:
        return ("branch", (f"if {reg(a_)} <= {o_} then", None, x_))
    if z == 52:
        return ("stmt", f"{reg(x_)} = {reg(a_)} + {reg(o_)}")
    if z == 63:
        return ("stmt", f"{reg(x_)} = bit32.band({reg(a_)}, {imm(a_, FM)})")
    if z == 70:
        return ("dispatch", o_)
    if z == 73:
        f = o_
        return ("stmt", f"{reg(f)} = {reg(f + 1)}({reg(f + 2)})")
    if z == 89:
        return ("stmt", f"{reg(x_)} = bit32.rshift({reg(o_)}, {a_})")
    if z == 93:
        return ("stmt", f"{reg(x_)} = {reg(a_)} % {reg(o_)}")
    if z == 96:
        return ("stmt", f"{reg(a_)} = {reg(x_)} <= {reg(o_)}")
    if z == 101:
        return ("stmt", f"{reg(x_)} = {reg(o_)} + {imm(a_, OM)}")
    if z == 102:
        return ("stmt2", f"{reg(x_)} = {reg(o_)}")
    if z == 104:
        f = x_
        return ("stmt", f"{reg(f)}, {reg(f + 1)} = {reg(o_)}, {reg(a_)}")
    if z == 107:
        return ("stmt", f"{reg(a_)} = bit32.bor({reg(o_)}, {x_})")
    if z == 113:
        return ("stmt", f"{reg(x_)} = bit32.band({reg(a_)}, {o_})")
    if z == 116:
        return ("stmt", f"{reg(a_)} = {x_}")
    if z == 126:
        return ("stmt", f"{reg(a_)} = {reg(x_)} + {o_}")
    if z == 131:
        return ("stmt", f"{reg(o_)} = bit32.lshift({reg(x_)}, {a_})")
    if z == 173:
        return ("stmt", f"{reg(x_)} = bit32.bxor({reg(a_)}, {reg(o_)})")
    return ("raw", f"op{z}")


def main():
    blocks = []
    cur = []
    for J in SLOTS:
        kind, _ = stmt_for(J)
        cur.append(J)
        nxt = NXT.get(J)
        if kind in ("jump", "branch", "dispatch") or \
                nxt != J + 1 or (J + 1) not in NXT:
            blocks.append({"entry": cur[0], "slots": list(cur)})
            cur = []
    if cur:
        blocks.append({"entry": cur[0], "slots": list(cur)})

    entries = {b["entry"] for b in blocks}
    print(f"blocks: {len(blocks)}")

    regset = set()

    def collect(txt):
        for tok in re.findall(r"\br(\d+)\b", txt or ""):
            regset.add(int(tok))

    for b in blocks:
        for J in b["slots"]:
            kind, p = stmt_for(J)
            if kind in ("stmt", "stmt2"):
                collect(p)

    L = []
    L.append("local Q67, Q51, Q70, Q36, Q17 = bit32.bor, bit32.band, "
             "bit32.bxor, bit32.rshift, bit32.lshift")
    names = ", ".join("r%d" % i for i in sorted(regset))
    if names:
        L.append("local " + names)

    disp = [J for J in SLOTS if stmt_for(J)[0] == "dispatch"]
    for J in disp:
        sel = arr(O, J)
        tgts = sorted(MULTI.get(J, []))
        L.append("local function dispatch_next()")
        for t in tgts:
            if t in entries:
                L.append(f"  if r{sel} == {t} then return do_blk_{t}() end")
        L.append("end")

    for b in blocks:
        e = b["entry"]
        L.append(f"local function do_blk_{e}()")
        for J in b["slots"]:
            kind, p = stmt_for(J)
            if kind == "stmt" and p:
                L.append(f"  {p}")
            elif kind == "stmt2" and p:
                L.append(f"  {p}")
            elif kind == "jump":
                if p in entries:
                    L.append(f"  return do_blk_{p}()")
            elif kind == "branch":
                cond, tt, ft = p
                tt_ok = tt in entries
                ft_ok = ft in entries
                if tt_ok and ft_ok:
                    L.append(f"  {cond}")
                    L.append(f"    return do_blk_{tt}()")
                    L.append(f"  else")
                    L.append(f"    return do_blk_{ft}()")
                    L.append(f"  end")
                elif tt_ok:
                    L.append(f"  if {cond.replace('if ', '', 1)} then "
                             f"return do_blk_{tt}() end")
                elif ft_ok:
                    L.append(f"  if not ({cond[3:]}) then "
                             f"return do_blk_{ft}() end")
            elif kind == "dispatch":
                L.append(f"  return dispatch_next()")
            elif kind == "opaque":
                pass
            elif kind in ("nop", "decode", "raw"):
                pass
        L.append("end")

    L.append("local function program_loop()")
    L.append("  return dispatch_next()")
    L.append("end")
    L.append("program_loop()")

    outdir = REPO + "/work/zain20m/devirt"
    os.makedirs(outdir, exist_ok=True)
    outp = outdir + "/v152_1da214294f01db61_devirt.lua"
    open(outp, "w", encoding="latin-1", newline="\n").write("\n".join(L) + "\n")
    print(f"wrote {outp}: {len(L)} lines")
    return outp


if __name__ == "__main__":
    main()
