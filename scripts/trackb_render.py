#!/usr/bin/env python3
"""trackb_render.py -- render the executed prefix of a trackb/v152 sample
as real Luau (the executed-path lift).

Per step: the leaf body (mode-1 arm; for mode-2 steps, descend the nested
MJ tree too) rendered with concrete operands from fbopdump.  Branch and
decode steps are dissolved (the executed path is linear; their effect is
the flow itself).  Output: <sample>_devirt.lua (pure code, gate-clean).
"""
import json
import re
import sys
from collections import Counter

sys.path.insert(0, "/home/z/my-project/scripts")
from v152_arms_src import depth_walk  # noqa: E402
from trackb_regen import parse_fbtrace, parse_fbopdump  # noqa: E402

DIR = "/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152/"

COND1 = re.compile(r"(?:if|elseif)\s+(?:not\(\s*)?MJ\s*(>=|<=|>|<|==|~=)"
                   r"\s*(\d+)\s*\)?\s*then")


def descend_text(tree, op, var="MJ"):
    cond = re.compile(r"(?:if|elseif)\s+(?:not\(\s*)?%s\s*(>=|<=|>|<|==|~=)"
                      r"\s*(\d+)\s*\)?\s*then" % var)
    pos = 0
    n = len(tree)
    guard = 0
    while pos < n:
        guard += 1
        if guard > 200:
            return tree[pos:pos + 200]
        m = cond.match(tree, pos)
        if not m:
            w, stop = depth_walk(tree, pos, ("else", "elseif", "end"))
            return tree[pos:stop].rstrip(" ;")
        cmpop, val = m.group(1), int(m.group(2))
        take = {"<": op < val, "<=": op <= val, ">": op > val,
                ">=": op >= val, "==": op == val, "~=": op != val}[cmpop]
        w, tpos = depth_walk(tree, m.end(), ("then",))
        nxt = tpos + 4
        w, bend = depth_walk(tree, nxt, ("else", "elseif", "end"))
        if take:
            pos = nxt
            continue
        if w == "else":
            pos = bend + 4
        elif w == "elseif":
            pos = bend
        else:
            pos = bend + 3  # end without else: continue the scan
    return ""


def leaf_for(tree, op):
    leaf = descend_text(tree, op, "MJ")
    if leaf.startswith("local pJ;") or "if MJ>=" in leaf[:200]:
        # the mode-2 interpreter is nested in this arm: descend it too
        i = leaf.find("if MJ>=")
        if i >= 0:
            j = leaf.rfind("end")
            sub = leaf[i:]
            leaf2 = descend_text(sub, op, "MJ")
            if leaf2 and "if MJ>=" not in leaf2[:100]:
                return leaf2
    return leaf


def render_leaf(leaf, vals, pc):
    """substitute concrete operands into the leaf body"""
    if leaf is None:
        return None
    txt = leaf

    def arrval(name):
        v = vals.get(name, "nil(ERR)")
        return v

    # raw operand reads:  j[_] F[_] k[_] r[_] b[_] E[_] p[_] with _ = pc
    for nm in ("j", "F", "k", "r", "b", "E", "p"):
        txt = re.sub(r"\b%s\[_\]" % nm, lambda m, nn=nm: arrval(nn), txt)
    txt = txt.replace("[_]", "[%d]" % pc)
    # register file reads/writes:  N[expr] -> r<expr if numeric>
    def nsub(m):
        inner = m.group(1)
        im = re.match(r"^-?\d+$", inner)
        if im:
            return "r%s" % inner
        return "N[%s]" % inner
    txt = re.sub(r"N\[([^\]]+)\]", nsub, txt)
    return txt


# steps whose leaf = a decode/coroutine/interpreter-nesting arm: dissolved
DISSOLVE_PAT = re.compile(
    r"d=n\(w\(|pJ=u;u,x,d=|local B,MJ,pJ=|local B=j\[_\];local pJ=Z\[B\]|"
    r"x=h\[|^\s*$|_=j\[_\]$")


def main(sample):
    steps = parse_fbtrace(DIR + sample + "_fbtrace.txt")
    ops = parse_fbopdump(DIR + sample + "_fbopdump.txt")
    L1 = json.load(open(DIR + sample + "_fbL1.json"))
    out = []
    regs = set()
    stats = Counter()
    for idx, st in enumerate(steps):
        pc, op, tf = st["pc"], st["op"], st["tf"]
        rec = ops.get(tf, {}).get(pc)
        vals = rec["vals"] if rec else {}
        key = str(st["step"])
        tree = L1.get(key)
        leaf = leaf_for(tree, op) if tree else None
        if leaf is None:
            stats["no-leaf"] += 1
            continue
        if DISSOLVE_PAT.search(leaf):
            stats["dissolved"] += 1
            continue
        if leaf.startswith("_=if ") or leaf.startswith("_=if r") \
                or re.match(r"^_=if ", leaf) or \
                re.match(r"^_=if ", leaf.strip()) or \
                "then _ else " in leaf or "then _ else" in leaf:
            # branch step: its effect is the observed flow; dissolved
            stats["branch"] += 1
            continue
        rendered = render_leaf(leaf, vals, pc)
        rendered = rendered.strip().rstrip(";").strip()
        if not rendered:
            stats["empty"] += 1
            continue
        if re.search(r"\bN\[", rendered):
            stats["unresolved-N"] += 1
            out.append(("RAW", rendered))
            continue
        for m in re.finditer(r"\br(\d+)\b", rendered):
            regs.add(int(m.group(1)))
        out.append(("STMT", rendered))
        stats["stmt"] += 1
    print(sample, dict(stats))
    # emit
    lines = []
    reglist = sorted(regs)
    lines.append("local " + ", ".join("r%d" % x for x in reglist))
    for kind, text in out:
        lines.append(text)
    body = "\n".join(lines) + "\n"
    open(DIR + sample + "_devirt.lua", "w", encoding="latin-1",
         newline="\n").write(body)
    print("wrote %s_devirt.lua (%d lines)" % (sample, len(lines)))
    json.dump(out, open(DIR + sample + "_rendered.json", "w"))
    return out


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "15aeeebd75513a05")
