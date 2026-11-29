#!/usr/bin/env python3
"""v149_att4_lift.py -- trace-driven devirtualizer for the v14.9 attachment
round (bfa33b1cc040408c class). Emits the executed program as readable Lua.

Inputs: <trace.txt> (__OPDUMP/__REG lines), <arms.txt> (op->arm body),
        <sample.lua> (for the entry/shape header only)
Output: <stem>_devirt.lua -- linear executed-program listing with operands
        inlined from the per-step dump, register-store tracking, pool
        constants as observed values, jumps annotated; honest notes for the
        9 lazy-operand tail steps.

Usage: python3 scripts/v149_att4_lift.py <trace> <arms> <sample> <out>
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# op -> (role, note) derived from the byte-exact arm texts
# operand arrays: P,T,K,R,d,t (all pc-indexed); registers j; pc Q
SEM = {
    6:   ("scratch_b_R", "b <- R[pc] (operand scratch; consumed by a store op)"),
    21:  ("self_prep", "r[d] <- r[P][T]; r[d+1] <- r[P] (method-call prep)"),
    23:  ("scratch_l_K", "l <- K[pc] (operand scratch)"),
    26:  ("store_scratch", "D[l] <- b (finish scratch store)"),
    30:  ("getimport", "r[t] <- E[K] (environment/import slot read)"),
    57:  ("varargprep", "H,u <- table.pack(...) (varargs prep)"),
    62:  ("getenv_K", "b <- E[K] (env read to scratch)"),
    63:  ("setnil", "r[d] <- nil"),
    64:  ("scratch_get_setup", "l <- T[pc]; b <- j; V <- P[pc] (gettable setup)"),
    71:  ("gettable_reg", "r[d] <- r[t][r[P]]"),
    75:  ("scratch_get_setup2", "b <- j; V <- P[pc] (gettable setup)"),
    80:  ("gettable_finish", "b <- b[V]; D[l] <- b"),
    85:  ("ne_jump", "if r[d] ~= R then pc <- t (const compare jump)"),
    91:  ("le_jump_inv", "if r[P] >= K then pc <- t (inverted le-jump)"),
    96:  ("gettable_const", "V <- T[pc]; b <- b[V]; D[l] <- b"),
    112: ("settable_reg", "r[d][T] <- r[P]"),
    126: ("scratch_get_setup3", "D <- j; l <- t[pc]; D <- D[l]"),
    131: ("getglobal_slot", "r[d] <- M[37][P] (machine-slot global read)"),
    134: ("le_jump_inv2", "if r[P] <= K then pc <- t (inverted le-jump)"),
    138: ("jump", "pc <- P (absolute jump)"),
    141: ("scratch_index", "D <- D[l]"),
    150: ("settable_const", "r[t][K] <- R (const store into machine table)"),
    153: ("newtable", "r[t] <- {}"),
    156: ("le_jump", "if r[t] > R then pc <- d (inverted le-jump)"),
    164: ("gettable_const2", "r[d] <- r[P][T]"),
    174: ("varargprep2", "D <- {...}; r[1..t] <- D[1..t] (args to regs)"),
    184: ("scratch_setup4", "D <- j; l <- t[pc]"),
    187: ("call1", "r[P] <- r[P](r[P+1]) (single-arg call)"),
    202: ("loadk", "r[t] <- K (const/immediate load)"),
    205: ("import_materialize", "import-cell unpack into r[d] (env facade)"),
    206: ("scratch_setup5", "D <- j; l <- d[pc]"),
}


def parse_val(s):
    """parse a vrepr value from the dump -> (kind, python-value)"""
    s = s.strip()
    if s == "nil":
        return ("nil", None)
    if s == "true":
        return ("bool", True)
    if s == "false":
        return ("bool", False)
    m = re.fullmatch(r'"((?:[^"\\]|\\.)*)"', s)
    if m:
        return ("str", m.group(1))
    m = re.fullmatch(r"str\((\d+)\)", s)
    if m:
        return ("bigstr", int(m.group(1)))
    m = re.fullmatch(r"tbl\((\d+)\)@(-?\d+)", s)
    if m:
        return ("tbl", (int(m.group(1)), int(m.group(2))))
    m = re.fullmatch(r"buf\((\d+)\)", s)
    if m:
        return ("buf", int(m.group(1)))
    if s == "fn":
        return ("fn", None)
    try:
        return ("num", int(s))
    except ValueError:
        try:
            return ("num", float(s))
        except ValueError:
            return ("raw", s)


def fmt_val(v):
    kind, x = v
    if kind == "nil":
        return "nil"
    if kind == "bool":
        return "true" if x else "false"
    if kind == "str":
        return '"' + x + '"'
    if kind == "bigstr":
        return f"<string {x}B>"
    if kind == "tbl":
        return f"table({x[0]})@{x[1]}"
    if kind == "buf":
        return f"buffer({x}B)"
    if kind == "fn":
        return "<function>"
    if kind == "num":
        return str(x)
    return f"<{kind}:{x}>"


def main():
    tracef, armsf, sample, outf = sys.argv[1:5]
    stem = os.path.basename(outf).split("_")[0]
    # parse trace (merge continuation lines: %q strings may contain real
    # newlines -> an OPDUMP record can span >1 physical line)
    steps = []
    regs = []
    buf = ""
    for rawline in open(tracef, "rb"):
        line = rawline.decode("utf-8", "replace")
        if line.startswith("__OPDUMP "):
            buf = line.rstrip("\n")
            if (buf.count('"') - buf.count('\\"')) % 2 == 1:
                continue  # string continues on the next physical line
        elif buf:
            buf += line.rstrip("\n")
            if (buf.count('"') - buf.count('\\"')) % 2 == 1:
                continue
            line = buf + "\n"
            buf = ""
        m = re.match(r"__OPDUMP (\d+) pc=(-?\d+) op=(-?\d+) "
                     r"P=(.*?) T=(.*?) K=(.*?) R=(.*?) d=(.*?) "
                     r"t=(.*?) W=(.*?)$", line)
        if m:
            n = int(m.group(1))
            if steps and steps[-1]["n"] == n:
                continue  # duplicate from continuation-merge (no trailing NL)
            vals = [parse_val(m.group(i)) for i in range(4, 11)]
            steps.append({
                "n": n, "pc": int(m.group(2)),
                "op": int(m.group(3)),
                "P": vals[0], "T": vals[1], "K": vals[2],
                "R": vals[3], "d": vals[4], "t": vals[5], "W": vals[6],
            })
            continue
        m = re.match(r"__REG (\w+) step(\d+) (.*)$", line)
        if m:
            regs.append((m.group(1), int(m.group(2)), m.group(3)))
    # parse arms
    arms = {}
    txt = open(armsf, "rb").read().decode("utf-8", "replace")
    pat = re.compile(r"===== OP (\d+) steps=\d+ span=\[(\d+),(\d+)\) "
                     r"len=\d+ =====\n(.*?)(?=\n===== OP |\Z)", re.S)
    for m in pat.finditer(txt):
        arms[int(m.group(1))] = (int(m.group(2)), int(m.group(3)),
                                 m.group(4).rstrip("\n"))
    # emit
    lines = []
    lines.append("-- devirtualized executed program (v14.9 attachment round)")
    lines.append(f"-- source: {os.path.basename(sample)} "
                 f"(entry :b, single interpreter loop C=(A[Q]))")
    lines.append(f"-- trace: {len(steps)} executed steps, "
                 f"{len(set(s['op'] for s in steps))} distinct ops")
    lines.append("-- evidence: work/v149/runs/%s_probe1.txt (probe runner,"
                 " bounded, honest task.cancel stop)" % stem)
    lines.append("-- semantics: work/v149/%s_arms.txt (byte-exact op arms)"
                 % stem)
    lines.append("-- note: 'rN' = VM register N; M[] = the machine table; "
                 "env reads E[K] shown with observed values")
    lines.append("")
    reg_at = {}   # register -> last stored value string (for readability)
    for s in steps:
        role, note = SEM.get(s["op"], ("unknown", "?"))
        P, T, K, R, d, t = (fmt_val(s[x]) for x in ("P", "T", "K", "R", "d", "t"))
        arm = arms.get(s["op"])
        armshort = arm[2] if arm else "<arm missing>"
        # readable per-step statement
        desc = []
        if s["op"] == 138:
            desc.append(f"pc = {P}  (jump)")
        elif s["op"] == 6:
            desc.append(f"scratch.b = {R}")
        elif s["op"] == 26:
            desc.append(f"D[l] = scratch.b   (store; b was {fmt_val(s['R'])})")
        elif s["op"] == 30:
            desc.append(f"r{t} = env[{K}]   (import/global read)")
        elif s["op"] == 112:
            desc.append(f"r{d}[{T}] = r{P}")
        elif s["op"] == 150:
            desc.append(f"r{t}[{K}] = {R}   (machine-table store)")
        elif s["op"] == 164:
            desc.append(f"r{d} = r{P}[{T}]")
        elif s["op"] == 71:
            desc.append(f"r{d} = r{t}[r{P}]")
        elif s["op"] == 202:
            desc.append(f"r{t} = {K}")
        elif s["op"] == 153:
            desc.append(f"r{t} = {{}}")
        elif s["op"] == 63:
            desc.append(f"r{d} = nil")
        elif s["op"] == 85:
            desc.append(f"if r{d} ~= {R} then pc = {t} end")
        elif s["op"] == 91:
            desc.append(f"if r{P} >= {K} then pc = {t} end")
        elif s["op"] == 134:
            desc.append(f"if r{P} <= {K} then pc = {t} end")
        elif s["op"] == 156:
            desc.append(f"if r{t} > {R} then pc = {d} end")
        elif s["op"] == 187:
            desc.append(f"r{P} = r{P}(r{int(P) + 1} )  (call)")
        elif s["op"] == 21:
            desc.append(f"r{d} = r{P}[{T}]; r{int(d) + 1} = r{P}  (self prep)")
        elif s["op"] == 174:
            desc.append(f"r[1..{t}] = varargs")
        elif s["op"] == 205:
            desc.append(f"r{d} = import-cell unpack({R})  (env facade)")
        elif s["op"] in (64, 75, 126, 141, 184, 206, 23, 62, 80, 96, 131):
            desc.append(note)
        else:
            desc.append(note)
        lines.append(f"step {s['n']:4d} pc={s['pc']:5d} op={s['op']:3d} "
                     f"{role:20s} | {desc[0]}")
        if P not in ("nil",) and s["op"] not in (138,) and False:
            pass
    # register snapshots section
    lines.append("")
    lines.append("-- register snapshots (probe __REG)")
    for tag, n, body in regs:
        lines.append(f"-- [{tag} step {n}] {body}")
    with open(outf, "w", encoding="utf8", errors="surrogateescape") as fo:
        fo.write("\n".join(lines) + "\n")
    print(f"WROTE {outf}: {len(steps)} steps, {len(regs)} reg snapshots")


if __name__ == "__main__":
    main()
