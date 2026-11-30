#!/usr/bin/env python3
"""v15_stateclean.py -- post-devirt residue cleaner (user bar: FULL devirt).

Targets the residue the deflattener/fold passes leave behind in lifted
v15 output:

  1. LCG state chains:  runs of `V = (A*V + B) % 268435456` / copies /
     numeric intermediates that only feed other chain statements, guards
     or nothing.  These are the VM's PRNG state advancement -- pure
     dispatch residue.  A run is removed when nothing it wrote is live at
     that program point (path-aware backward liveness: return/break/
     continue terminate a path, loop bodies get loop-carried fixpoint
     liveness, closures keep their reads live).
  2. do-once while wrappers: `local V = A; while COND do BODY; V = B end`
     where the guard admits A and rejects B, V is mutated by that single
     literal assignment only, and V is not live after the loop -> BODY.
  3. empty blocks: `do end`, `if X then end` (no else), empty `else` arms.

Scope: each top-level do-block is ONE recovered proto body; per-proto
upvN slot numbering restarts at 1, so same-name reads in OTHER sections
are different variables and never block removal.  Everything is
conservative: unknown shapes are left untouched and reported.
bin/luau-ast is run by the caller after the pass.

Usage:
    python3 scripts/v15_stateclean.py IN.luau OUT.luau [--max-rounds 4]
"""
import argparse
import os
import re
import subprocess

REPO = "/home/z/my-project/Charlie-Deobfuscation"
AST = os.path.join(REPO, "bin", "luau-ast")

LCG_MOD = "268435456"

RE_LCG = re.compile(
    r"^([A-Za-z_]\w*)\s*=\s*\(?\s*(\d+)\s*\*\s*([A-Za-z_]\w*)\s*\+\s*(\d+)\s*\)?\s*%\s*"
    + LCG_MOD + r"$")
RE_LCG_REV = re.compile(
    r"^([A-Za-z_]\w*)\s*=\s*\(?\s*([A-Za-z_]\w*)\s*\*\s*(\d+)\s*\+\s*(\d+)\s*\)?\s*%\s*"
    + LCG_MOD + r"$")
RE_LCGSUM = re.compile(
    r"^([A-Za-z_]\w*)\s*=\s*\(\s*([A-Za-z_]\w*)\s*\+\s*([A-Za-z_]\w*)\s*\)\s*%\s*"
    + LCG_MOD + r"$")
RE_LCG_VN = re.compile(
    r"^([A-Za-z_]\w*)\s*=\s*\(\s*([A-Za-z_]\w*)\s*\+\s*(-?\d+)\s*\)\s*%\s*"
    + LCG_MOD + r"$")
RE_LCG_NV = re.compile(
    r"^([A-Za-z_]\w*)\s*=\s*\(\s*(-?\d+)\s*\+\s*([A-Za-z_]\w*)\s*\)\s*%\s*"
    + LCG_MOD + r"$")
RE_COPY = re.compile(r"^([A-Za-z_]\w*)\s*=\s*([A-Za-z_]\w*)$")
RE_CONST = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(-?\d+)$")
RE_MULI = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(\d+)\s*\*\s*([A-Za-z_]\w*)$")
RE_MULI_REV = re.compile(r"^([A-Za-z_]\w*)\s*=\s*([A-Za-z_]\w*)\s*\*\s*(\d+)$")
RE_ADDI = re.compile(r"^([A-Za-z_]\w*)\s*=\s*([A-Za-z_]\w*)\s*\+\s*(-?\d+)$")
RE_ADDI_REV = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(-?\d+)\s*\+\s*([A-Za-z_]\w*)$")
RE_PLUSEQ = re.compile(r"^([A-Za-z_]\w*)\s*\+=\s*(-?\d+)$")

RE_LOCAL_NUM = re.compile(r"^(\s*)local\s+([A-Za-z_]\w*)\s*=\s*(-?\d+)\s*$")
RE_WHILE = re.compile(r"^(\s*)while\s+(.+?)\s+do\s*$")
NAME_RE = re.compile(r"[A-Za-z_]\w*")


def strip_literals(line):
    """Mask strings/long strings so keyword and name scans are safe."""
    out = []
    i, n = 0, len(line)
    while i < n:
        c = line[i]
        if c in "\"'":
            j = i + 1
            while j < n and line[j] != c:
                if line[j] == "\\":
                    j += 1
                j += 1
            i = j + 1
            out.append(" \x00 ")
        elif c == "[" and i + 1 < n and line[i + 1] in "[=":
            m = re.match(r"\[(=*)\[", line[i:])
            j = line.find("]" + m.group(1) + "]", i)
            i = (j + len(m.group(0)) if j >= 0 else n)
            out.append(" \x00 ")
        elif line[i:i + 2] == "--":
            break
        else:
            out.append(c)
            i += 1
    return "".join(out)


def line_delta(line):
    s = strip_literals(line)
    opens = len(re.findall(r"\bthen\b", s)) + len(re.findall(r"\bdo\b", s)) \
        + len(re.findall(r"\bfunction\b", s)) + len(re.findall(r"\brepeat\b", s))
    # `elseif X then` continues the if-chain: its `then` is net-zero
    elseifs = len(re.findall(r"\belseif\b", s))
    closes = len(re.findall(r"\bend\b", s)) + len(re.findall(r"\buntil\b", s))
    return opens - elseifs - closes


class Node:
    """Ordered block node.  items: ('line', text) | ('child', Node)."""
    __slots__ = ("kind", "items", "aux")

    def __init__(self, kind):
        self.kind = kind
        self.items = []
        self.aux = None


def parse_block(lines):
    root = Node("root")
    stack = [root]
    for ln in lines:
        d = line_delta(ln)
        cur = stack[-1]
        if d == 0:
            cur.items.append(("line", ln))
        elif d > 0:
            nd = Node("stmt")
            nd.items.append(("line", ln))
            cur.items.append(("child", nd))
            for _ in range(d):
                stack.append(nd)
        else:
            cur.items.append(("line", ln))
            for _ in range(-d):
                if len(stack) > 1:
                    stack.pop()
    return root


def render(node):
    out = []

    def emit(nd):
        for kind, val in nd.items:
            if kind == "line":
                out.append(val)
            else:
                emit(val)

    emit(node)
    return out


def simple_lines(node):
    out = []
    for kind, val in node.items:
        if kind == "line":
            out.append(val)
        else:
            out += simple_lines(val)
    return out


def names_in(expr):
    return set(NAME_RE.findall(strip_literals(expr)))


CLOSED_ST = ("end", "else", "do", "")


def stmt_read_write(line):
    """(reads, writes) of one simple statement -- conservative."""
    s = strip_literals(line)
    st = s.strip()
    if st in CLOSED_ST or st.startswith("elseif"):
        return set(), set()
    m = re.match(r"^local\s+([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)\s*=\s*(.+)$", st)
    if m:
        outs = set(NAME_RE.findall(m.group(1)))
        return names_in(m.group(2)) - outs, outs
    m = re.match(r"^([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)\s*=\s*(.+)$", st)
    if m and not re.match(r"^(if|while|for|return|do|function)\b", st):
        outs = set(NAME_RE.findall(m.group(1)))
        return names_in(m.group(2)) - outs, outs
    m = re.match(r"^([A-Za-z_]\w*)\s*\+=\s*(.+)$", st)
    if m:
        return {m.group(1)} | names_in(m.group(2)), {m.group(1)}
    return names_in(st), set()


def chain_roles(line):
    st = strip_literals(line).strip()
    if st in CLOSED_ST or st.startswith("elseif"):
        return None
    for rx in (RE_LCG, RE_LCG_REV, RE_LCGSUM, RE_LCG_VN, RE_LCG_NV):
        m = rx.match(st)
        if m:
            return m.group(1), {m.group(2), m.group(3)} - {m.group(1)}
    m = RE_COPY.match(st)
    if m:
        return m.group(1), {m.group(2)}
    m = RE_CONST.match(st)
    if m:
        return m.group(1), set()
    for rx in (RE_MULI, RE_MULI_REV, RE_ADDI, RE_ADDI_REV):
        m = rx.match(st)
        if m:
            g = m.groups()
            return g[0], {g[1], g[-1]} - {g[0]}
    m = RE_PLUSEQ.match(st)
    if m:
        return m.group(1), {m.group(1)}
    return None


def node_header(node):
    if node.items and node.items[0][0] == "line":
        return strip_literals(node.items[0][1]).strip()
    return ""


# ---- liveness engine -----------------------------------------------------

RE_RET = re.compile(r"^return\b")
RE_JUMP = re.compile(r"^(break|continue)$")


def _trim_end(items):
    if items and items[-1][0] == "line" \
            and re.match(r"^\s*end[\s,)}\]]*$",
                         strip_literals(items[-1][1]).strip()):
        return items[:-1]
    return items


def _rev_step(kind, val, live):
    """One reverse-walk step; returns live-before."""
    if kind == "child":
        return transfer_child(val, live)
    st = strip_literals(val).strip()
    if RE_RET.match(st) or RE_JUMP.match(st):
        r, _ = stmt_read_write(val)
        return set(r)
    if chain_roles(val) is not None:
        _, w = stmt_read_write(val)
        return live - set(w)
    r, w = stmt_read_write(val)
    return (live - set(w)) | set(r)


def transfer_seq(items, live):
    for kind, val in reversed(items):
        live = _rev_step(kind, val, live)
    return live


def split_if_arms(items):
    """Split an if-child body into arm item-lists at top-level else/elseif.
    Returns (arms, seps, has_else): arms[i] preceded by seps[i-1] (the
    verbatim `else`/`elseif` line text, None for the first arm)."""
    arms, seps, cur, has_else = [], [], [], False
    for kind, val in items[1:]:
        if kind == "line":
            st = strip_literals(val).strip()
            if st == "else":
                arms.append(cur)
                seps.append(val)
                cur = []
                has_else = True
                continue
            if st.startswith("elseif"):
                arms.append(cur)
                seps.append(val)
                cur = []
                continue
            if re.match(r"^end$", st):
                arms.append(cur)
                return arms, seps, has_else
        cur.append((kind, val))
    arms.append(cur)
    return arms, seps, has_else


def transfer_child(node, live_out):
    if not node.items:
        return live_out
    hs = node_header(node)
    if hs.startswith("while") or hs.startswith("for"):
        body = _trim_end(node.items[1:])
        live = set(live_out)
        for _ in range(12):
            new = transfer_seq(body, live) | names_in(node.items[0][1])
            new |= set(live_out)
            if new == live:
                break
            live = new
        return live
    if re.match(r"^if\b", hs):
        arms, seps, has_else = split_if_arms(node.items)
        merged = set()
        for arm in arms:
            merged |= transfer_seq(arm, set(live_out))
        merged |= names_in(node.items[0][1])
        for sep in seps:
            merged |= names_in(sep)
        if not has_else:
            merged |= set(live_out)
        return merged
    if "function" in hs:
        body = _trim_end(node.items[1:])
        return transfer_seq(body, set(live_out)) | set(live_out) \
            | names_in(node.items[0][1])
    if hs == "do":
        return transfer_seq(_trim_end(node.items[1:]), set(live_out))
    return names_in("\n".join(simple_lines(node))) | set(live_out)


def _loop_end_live(node, live_out):
    """Fixpoint live set at the END of a while/for body (loop-carried)."""
    body = _trim_end(node.items[1:])
    end_live = set(live_out)
    for _ in range(12):
        new = transfer_seq(body, end_live) | names_in(node.items[0][1])
        new |= set(live_out)
        if new == end_live:
            break
        end_live = new
    return end_live


def seq_positional(seq, live_out):
    """{index: live-after-that-item} for an item list."""
    pos = {}
    live = set(live_out)
    for idx in range(len(seq) - 1, -1, -1):
        pos[idx] = set(live)
        live = _rev_step(seq[idx][0], seq[idx][1], live)
    return pos


# ---- transform 1: empty blocks ------------------------------------------

def compound_body(val):
    """Meaningful body items of a compound node (header + closer excluded).
    Child items COUNT as body (a body that is entirely a for/if child is
    NOT empty)."""
    its = list(val.items)
    if its and its[-1][0] == "line" \
            and re.match(r"^\s*end[\s,)}\]]*$",
                         strip_literals(its[-1][1]).strip()):
        its = its[:-1]
    body = its[1:]
    meaning = []
    for k, v in body:
        if k == "child":
            meaning.append(v)
        else:
            st = strip_literals(v).strip()
            if st and not re.match(r"^end[\s,)}\]]*$", st):
                meaning.append(v)
    return meaning


def remove_empty_blocks(node):
    dropped = 0
    for i, (kind, val) in enumerate(node.items):
        if kind != "child":
            continue
        dropped += remove_empty_blocks(val)
        lines = [v for k, v in val.items if k == "line"]
        header = lines[0] if lines else ""
        hs = strip_literals(header).strip()
        body = compound_body(val)
        if re.match(r"^do$", hs) and not body:
            node.items[i] = ("line", "")
            dropped += 1
            continue
        if re.match(r"^if\b", hs) and "else" not in hs and "elseif" not in hs \
                and not body:
            node.items[i] = ("line", "")
            dropped += 1
            continue
        # empty else arm: `if X then A else end` -> `if X then A end`
        # (the else-arm must hold nothing but the closer -- child items count)
        for j, (k2, v2) in enumerate(val.items):
            if k2 == "line" and strip_literals(v2).strip() == "else":
                rest = val.items[j + 1:]
                meaningful = [it for it in rest
                              if not (it[0] == "line"
                                      and (not it[1].strip()
                                           or re.match(r"^\s*end[\s,)}\]]*$",
                                                       strip_literals(it[1]).strip())))]
                if not meaningful:
                    del val.items[j]
                    dropped += 1
                break
    k = 0
    while k < len(node.items) - 1:
        a, b = node.items[k], node.items[k + 1]
        if a[0] == "line" and b[0] == "line" \
                and re.match(r"^\s*do\s*$", a[1]) and re.match(r"^\s*end\s*$", b[1]):
            del node.items[k:k + 2]
        else:
            k += 1
    return dropped


# ---- transform 2: do-once unwrap ----------------------------------------

GUARD_RE = re.compile(
    r"^(not\s*)?\(?\s*([A-Za-z_]\w*)\s*(<=|>=|==|~=|<|>)\s*(-?\d+)\s*\)?$")


def eval_guard(cond, var, val):
    c = cond
    m = re.fullmatch(r"not\s*\(\s*(.+?)\s*\)", c.strip())
    if m:
        inner = eval_guard(m.group(1), var, val)
        if inner is None:
            return None
        return not inner
    m = GUARD_RE.match(c.strip())
    if not m or m.group(2) != var:
        return None
    a, op, b = val, m.group(3), int(m.group(4))
    return {"<=": a <= b, ">=": a >= b, "==": a == b, "~=": a != b,
            "<": a < b, ">": a > b}[op]


def unwrap_do_once(node):
    unwrapped = 0
    for kind, val in node.items:
        if kind == "child":
            unwrapped += unwrap_do_once(val)
    items = node.items
    i = 0
    while i < len(items) - 1:
        a, b = items[i], items[i + 1]
        if a[0] != "line" or b[0] != "child":
            i += 1
            continue
        m = RE_LOCAL_NUM.match(a[1])
        if not m:
            i += 1
            continue
        var, init = m.group(2), int(m.group(3))
        m2 = RE_WHILE.match(b[1].items[0][1] if b[1].items else "")
        if not m2 or var not in m2.group(2):
            i += 1
            continue
        cond = m2.group(2)
        indent = m2.group(1)
        blines = [v for k, v in b[1].items if k == "line"]
        if not blines or line_delta(blines[0]) != 1:
            i += 1
            continue
        body_items = list(b[1].items[1:])
        if not body_items or body_items[-1][0] != "line" \
                or not re.match(r"^\s*end\s*$", body_items[-1][1]):
            i += 1
            continue
        closer = body_items[-1]
        body_items = body_items[:-1]
        body_lines = [v for k, v in body_items if k == "line"]
        if line_delta("\n".join(body_lines)) != 0:
            i += 1
            continue
        muts = [k for k, l in enumerate(body_lines)
                if re.match(r"^\s*" + re.escape(var) + r"\s*=\s*(-?\d+)\s*$", l)]
        plus = [k for k, l in enumerate(body_lines)
                if re.match(r"^\s*" + re.escape(var) + r"\s*\+=\s*(-?\d+)\s*$", l)]
        reads_var = False
        for k, l in enumerate(body_lines):
            if k in muts or k in plus:
                continue
            r, _ = stmt_read_write(l)
            if var in r:
                reads_var = True
        for k, v in body_items:
            if k == "child" and var in names_in("\n".join(simple_lines(v))):
                reads_var = True
        body_txt = "\n".join(body_lines)
        if reads_var or plus or len(muts) != 1 or "break" in body_txt \
                or "continue" in body_txt or "while" in body_txt:
            i += 1
            continue
        newval = int(re.match(r"^\s*" + re.escape(var) + r"\s*=\s*(-?\d+)\s*$",
                              body_lines[muts[0]]).group(1))
        g1 = eval_guard(cond, var, init)
        g2 = eval_guard(cond, var, newval)
        if g1 is not True or g2 is not False:
            i += 1
            continue
        # live after the loop (path-aware): live-after the while child
        pos = seq_positional(items, set())
        live_after = pos.get(i + 1, set())
        if var in live_after:
            i += 1
            continue
        # drop the mutation line, keep everything else in order
        drop_line = body_lines[muts[0]]
        new_body = []
        seen = 0
        for k, v in body_items:
            if k == "line":
                if v == drop_line and seen == muts[0]:
                    seen += 1
                    continue
                seen += 1
            new_body.append((k, v))
        items[i:i + 2] = new_body
        unwrapped += 1
        i = 0
    return unwrapped


# ---- transform 3: LCG chain removal (path-aware liveness) ----------------

def _clean_runs(seq, live_out):
    """Remove chain runs from seq (mutates); returns count removed.
    live_out = live set after the LAST item of seq."""
    removed = 0
    changed = True
    while changed:
        changed = False
        pos = seq_positional(seq, live_out)
        i = 0
        while i < len(seq):
            if seq[i][0] != "line" or chain_roles(seq[i][1]) is None:
                i += 1
                continue
            j = i
            while j < len(seq) and seq[j][0] == "line" \
                    and chain_roles(seq[j][1]) is not None:
                j += 1
            writes = {chain_roles(seq[k][1])[0] for k in range(i, j)}
            live_after = pos[j - 1] if j > 0 else set(live_out)
            if all(w not in live_after for w in writes):
                del seq[i:j]
                removed += j - i
                changed = True
                break
            i = j
    # empty do/end pairs
    k = 0
    while k < len(seq) - 1:
        a, b = seq[k], seq[k + 1]
        if a[0] == "line" and b[0] == "line" \
                and re.match(r"^\s*do\s*$", a[1]) and re.match(r"^\s*end\s*$", b[1]):
            del seq[k:k + 2]
        else:
            k += 1
    return removed


def _arm_live_out(arm):
    """{} when the arm ends in a jump (never falls through), else None
    meaning 'use the caller-supplied live-after'."""
    for kind, val in reversed(arm):
        st = strip_literals(val).strip() if kind == "line" else ""
        if kind == "line" and st:
            if RE_RET.match(st) or RE_JUMP.match(st):
                return set()
            break
        if kind == "child":
            break
    return None


def remove_lcg_chains(node, live_out=None):
    """Remove chain runs whose writes are dead at that program point."""
    removed = 0
    if live_out is None:
        live_out = set()
    hs = node_header(node)
    if re.match(r"^(while|for)\b", hs):
        # body: loop-carried end live (fixpoint), then clean inside
        end_live = _loop_end_live(node, live_out)
        body = list(_trim_end(node.items[1:]))
        removed += _clean_runs(body, end_live)
        # recurse into body children (their live flows within body)
        bpos = seq_positional(body, end_live)
        for idx, (kind, val) in enumerate(body):
            if kind == "child":
                removed += remove_lcg_chains(val, bpos[idx])
        node.items = node.items[:1] + body + node.items[-1:]
        return removed
    if re.match(r"^if\b", hs):
        arms, seps, has_else = split_if_arms(node.items)
        after = set(live_out)
        arm_seq_list = []
        for arm in arms:
            lo = _arm_live_out(arm)
            arm_seq = list(arm)
            removed += _clean_runs(arm_seq, set() if lo is not None else after)
            apos = seq_positional(arm_seq, set() if lo is not None else after)
            for idx, (kind, val) in enumerate(arm_seq):
                if kind == "child":
                    removed += remove_lcg_chains(val, apos[idx])
            arm_seq_list.append(arm_seq)
        # write arms back: header + arm0 + verbatim separators + ... + end
        # (elseif AND else separators live ONLY in seps now)
        rebuilt = [node.items[0]]
        for ai, arm in enumerate(arm_seq_list):
            if ai > 0:
                rebuilt.append(("line", seps[ai - 1]))
            rebuilt += arm
        rebuilt.append(node.items[-1])
        node.items = rebuilt
        return removed
    # generic: clean own runs; recurse children with positional live
    seq = list(node.items)
    removed += _clean_runs(seq, live_out)
    pos = seq_positional(seq, live_out)
    for idx, (kind, val) in enumerate(seq):
        if kind == "child":
            removed += remove_lcg_chains(val, pos[idx])
    node.items = seq
    return removed


# ---- transform 4: dead sections ------------------------------------------

def drop_dead_sections(root):
    dropped = 0
    for i, (kind, val) in enumerate(root.items):
        if kind != "child":
            continue
        lines = simple_lines(val)
        if lines and all(
                chain_roles(l) is not None
                or re.match(r"^\s*(return|do|end)\s*$", l)
                or not l.strip()
                for l in lines):
            root.items[i] = ("line", "")
            dropped += 1
    return dropped


def squeeze_blanks(lines):
    """Drop interior blanks (indented); keep max one top-level blank (a
    section separator)."""
    out = []
    prev_blank = False
    for l in lines:
        if l.strip() == "":
            top = not l.startswith((" ", "\t"))
            if top and not prev_blank and out:
                out.append("")
            prev_blank = True
            continue
        prev_blank = False
        out.append(l)
    while out and out[0].strip() == "":
        out.pop(0)
    while out and out[-1].strip() == "":
        out.pop()
    return out


def ast_ok(lines):
    with open("/tmp/_stateclean_check.luau", "w") as f:
        f.write("\n".join(lines))
    try:
        r = subprocess.run([AST, "/tmp/_stateclean_check.luau"],
                           capture_output=True, timeout=120)
        return r.returncode == 0 and r.stdout.lstrip().startswith(b"{")
    except Exception:
        return False


def clean_text(text, max_rounds=6, verbose=True):
    lines = text.split("\n")
    if lines and lines[-1] == "":
        lines.pop()
    report = []
    for rnd in range(max_rounds):
        root = parse_block(lines)
        n_empty = remove_empty_blocks(root)
        n_unwrap = unwrap_do_once(root)
        # per-section scope: each top-level do-block is its own proto body
        n_chain = 0
        for kind, val in root.items:
            if kind == "child":
                n_chain += remove_lcg_chains(val, set())
        pos_root = seq_positional(root.items, set())
        for idx, (kind, val) in enumerate(root.items):
            if kind == "line" and chain_roles(val) is not None:
                pass
        n_dead = drop_dead_sections(root)
        lines = squeeze_blanks(render(root))
        report.append((rnd, n_empty, n_unwrap, n_chain, n_dead))
        if verbose:
            print(f"round {rnd}: empty={n_empty} unwrap={n_unwrap} "
                  f"chain={n_chain} dead-sections={n_dead}")
        if not (n_empty or n_unwrap or n_chain or n_dead):
            break
    ok = ast_ok(lines)
    if verbose:
        print("luau-ast:", "OK" if ok else "FAIL")
    return ("\n".join(lines).rstrip("\n") + "\n", ok, report)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("infile")
    ap.add_argument("outfile")
    ap.add_argument("--max-rounds", type=int, default=6)
    args = ap.parse_args()
    text = open(args.infile, encoding="utf-8").read()
    final, ok, _ = clean_text(text, args.max_rounds)
    if not ok:
        print("KEEPING INPUT (transform broke syntax)")
        final = text
    with open(args.outfile, "w", encoding="utf-8", newline="\n") as f:
        f.write(final)
    print(f"wrote {args.outfile} ({final.count(chr(10))} lines)")


if __name__ == "__main__":
    main()
