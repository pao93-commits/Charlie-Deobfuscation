#!/usr/bin/env python3
"""v148_att4_lift.py -- trace-driven devirtualizer for the v14.9 attachment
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

SEM = {
    21:  ("ge_jump", "if r[B] >= X then pc = d (inverted lt-jump)"),
    26:  ("return_", "close upvalues G; return true, d+1, 2 (VM return)"),
    29:  ("ne_jump", "if r[B] ~= X then pc = d (eq-fallthrough jump)"),
    33:  ("getimport", "r[K] = env[w] (import/global read)"),
    38:  ("loadnil", "r[B..K] = nil"),
    39:  ("settable_reg", "r[d][X] = r[B]"),
    51:  ("setnil", "r[K] = nil"),
    70:  ("scratch_chain", "i = i[c]; c = C; U = X (gettable fragment)"),
    73:  ("import_closure", "cell -> closure materialize into r[d]"),
    77:  ("self_prep", "i = K; c = r[d]; r[i+1] = c; r[i] = c[w]"),
    78:  ("jump", "pc = d (absolute jump)"),
    90:  ("vararg_in", "r[i..i+K-1] = varargs (args to registers)"),
    93:  ("settable_cc", "r[B][C] = X (const-key const-value store)"),
    96:  ("loadk", "r[B] = X (const load)"),
    110: ("ge_jump_inv", "if X >= r[d] then pc = K (inverted le-jump)"),
    118: ("gettable_c", "r[K] = r[B][C]"),
    119: ("scratch_c", "c = K (scratch)"),
    127: ("scratch_store", "U = U[D]; i[c] = U (store fragment)"),
    128: ("nop", "empty arm (no effect)"),
    134: ("scratch_i", "i = r; c = B (fragment)"),
    137: ("scratch_ix", "c = d; i = i[c]; c = X (gettable fragment)"),
    147: ("newtable", "r[d] = {}"),
    151: ("store_scratch", "i[c] = U"),
    167: ("gettable_start", "U = r; D = B; U = U[D] (fragment)"),
    168: ("eq_jump_rr", "if r[d] == r[B] then pc = K (reg-reg eq jump)"),
    174: ("gettable_rr", "r[d] = r[B][r[K]]"),
    186: ("scratch_i2", "i = r (fragment)"),
    192: ("scratch_env", "U = env; D = w (import fetch fragment)"),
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
    lines.append("-- devirtualized executed program (v14.8 attachment round)")
    lines.append(f"-- source: {os.path.basename(sample)} "
                 f"(entry :A, single interpreter loop k=r[E])")
    lines.append(f"-- trace: {len(steps)} executed steps, "
                 f"{len(set(s['op'] for s in steps))} distinct ops")
    lines.append("-- evidence: work/v149/runs/%s_probe1.txt (probe runner,"
                 " bounded, honest task.cancel stop)" % stem)
    lines.append("-- semantics: work/v148/%s_arms.txt (byte-exact op arms)"
                 % stem)
    lines.append("-- note: 'rN' = VM register N; M[] = the machine table; "
                 "env reads E[K] shown with observed values")
    lines.append("")
    reg_at = {}   # register -> last stored value string (for readability)
    for i, s in enumerate(steps):
        role, note = SEM.get(s["op"], ("unknown", "?"))
        # dump columns P,T,K,R,d,t,W == r,B,K,C,w,X,d
        B_, K_, C_, w_, X_, d_ = (fmt_val(s[x]) for x in ("T", "K", "R", "d", "t", "W"))
        arm = arms.get(s["op"])
        armshort = arm[2] if arm else "<arm missing>"
        # readable per-step statement
        desc = []
        nxt = steps[i + 1]["pc"] if i + 1 < len(steps) else "?"
        if s["op"] == 78:
            src_ = d_ if d_ != "nil" else "?"
            tag = "" if d_ != "nil" else "  (target from trace)"
            desc.append(f"pc = {nxt}  (jump; slot value {src_}{tag})")
        elif s["op"] == 33:
            desc.append(f"r{K_} = env[{w_}]   (import/global read)")
        elif s["op"] == 93:
            desc.append(f"r{B_}[{C_}] = {X_}")
        elif s["op"] == 39:
            desc.append(f"r{d_}[{X_}] = r{B_}")
        elif s["op"] == 96:
            desc.append(f"r{B_} = {X_}")
        elif s["op"] == 118:
            desc.append(f"r{K_} = r{B_}[{C_}]")
        elif s["op"] == 174:
            desc.append(f"r{d_} = r{B_}[r{K_}]")
        elif s["op"] == 147:
            desc.append(f"r{d_} = {{}}")
        elif s["op"] == 51:
            desc.append(f"r{K_} = nil")
        elif s["op"] == 38:
            desc.append(f"r[{B_}..{K_}] = nil")
        elif s["op"] == 29:
            desc.append(f"if r{B_} ~= {X_} then pc = {nxt} end  (eq-fallthrough)")
        elif s["op"] == 168:
            desc.append(f"if r{d_} == r{B_} then pc = {nxt} end  (eq-jump)")
        elif s["op"] == 21:
            desc.append(f"if r{B_} >= {X_} then pc = {nxt} end  (ge-jump)")
        elif s["op"] == 110:
            desc.append(f"if {w_} >= r{d_} then pc = {nxt} end  (ge-jump, const lhs)")
        elif s["op"] == 77:
            desc.append(f"i = {K_}; c = r{d_}; r[i+1] = c; r[i] = c[{w_}]  (self-prep)")
        elif s["op"] == 73:
            desc.append(f"import-cell -> closure materialize into r{d_} (env facade)")
        elif s["op"] == 90:
            desc.append(f"r[{B_}..{B_}+{K_}-1] = varargs ({K_} args)")
        elif s["op"] == 26:
            desc.append("close upvalues; RETURN true, i+1, 2")
        elif s["op"] == 128:
            desc.append("NOP (empty arm)")
        elif s["op"] in (70, 119, 127, 134, 137, 151, 167, 186, 192):
            desc.append(note)
        else:
            desc.append(note)
        lines.append(f"step {s['n']:4d} pc={s['pc']:5d} op={s['op']:3d} "
                     f"{role:20s} | {desc[0]}")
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
