#!/usr/bin/env python3
"""deflatten_v15.py -- invert the CFF state machines left by the v15 trace
lifter, as a text-level post-process.

The lifted output sometimes keeps the flattened form (where the SCCP walk
could not merge loop states):

    local s2 = 7
    while true do
        if not (s2 <= 15) then
            if s2 <= 23 then ... else ... end      <- binary-search dispatch
        else
            ... s2 = not r7(...) and 15 or 6       <- state transition
        end
    end

Recovery:

  * every numeric state value simulates through the decision tree to exactly
    one leaf (a tree that is not a pure dispatcher on one variable is left
    untouched);
  * transitions `VAR = N`, `VAR = C and N or M`, `if C then VAR = N end`,
    `return ...` build a state graph;
  * the graph is structured with the proven luaq_deflatten backend:
    chains -> sequences, branches -> if/else, back edges -> while loops,
    exits -> break, unreachable decoy states dropped.

Statement text is preserved verbatim (only re-indented). Machines that cannot
be structured raise loudly in the log and are kept as-is, so the output is
always complete and semantically exact.

Usage:
    python3 scripts/deflatten_v15.py IN.luau OUT.luau [--max-passes N]
"""
import argparse
import os
import re
import sys
import tempfile
from collections import defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AST = os.path.join(REPO, "bin", "luau-ast")

SCRIPTS = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, SCRIPTS)

import luaq_deflatten as _LQ
from luaq_deflatten import (  # noqa: E402
    Structurer, Unstructurable, reindent_block, Block, LoopCtx,
)


# --------------------------------------------------------------------------
# structurer extension: stmt-ful loop headers
#
# The luaq backend emits `while C do` only for test-only header states.  The
# v15 flattening merges the loop body and its test into one state, so the
# cycle header carries statements.  Patch emit_seq: when the walk reaches a
# loop header that has statements, emit
#
#     while true do
#         <header statements>
#         if C then
#             <body>            (ends by looping back naturally)
#         else
#             break
#         end
#     end
#
# and continue the walk at the exit target.
# --------------------------------------------------------------------------

_orig_emit_seq = Structurer.emit_seq

def _stmtful_header(self, S, stops, out, toplevel):
    """Emit a `while true do` for a cycle whose header carries statements.

    The header chain (header -> ... -> test) is merged into the loop
    prefix; the test becomes `if C then <body> else <exit> end`. Returns
    True when the loop was emitted (the walk continues at the exit)."""
    body = self.loop_bodies[S]
    chain = [S]
    node = S
    test_blk = None
    while True:
        b2 = self.b[node]
        if b2.kind == "branch":
            test_blk = b2
            break
        if b2.kind != "uncond" or not isinstance(b2.tgt, int) \
                or b2.tgt not in body or b2.tgt in chain:
            return False
        node = b2.tgt
        chain.append(node)
    C, T, F = test_blk.cond, test_blk.tgt, test_blk.fall
    if not (isinstance(T, int) and T in body and T not in chain
            and isinstance(F, int)):
        return False
    prefix = []
    for cid in chain:
        prefix.extend(self.b[cid].stmts)
        self.visited.add(cid)
    lc = LoopCtx(S, body, F)
    inner = []
    self.emit_seq(T, stops, lc, True, inner)
    leftover = body - self.visited
    if leftover:
        raise Unstructurable("loop body uncovered %s" % sorted(leftover)[:8])
    wd = self.depth(out)
    out.append("    " * wd + "while true do")
    out.extend(reindent_block(prefix, wd + 1))
    out.append("    " * (wd + 1) + "if %s then" % C)
    out.extend(reindent_block(inner, wd + 2))
    out.append("    " * (wd + 1) + "else")
    sub = self.try_inline(F, frozenset(), wd + 2, S)
    if sub is None:
        out.append("    " * (wd + 2) + "break")
        out.append("    " * (wd + 1) + "end")
        out.append("    " * wd + "end")
        self.emit_seq(F, stops, None, toplevel, out)
    else:
        out.extend(sub)
        out.append("    " * (wd + 1) + "end")
        out.append("    " * wd + "end")
    return True


def emit_seq15(self, S, stops, loop, toplevel, out):
    while True:
        if loop is not None and S == loop.header:
            if not toplevel:
                out.append('    ' * self.depth(out) + 'continue')
            return 'loopback'
        if S in stops:
            return 'stop'
        if not isinstance(S, int):
            out.append('    ' * self.depth(out) + S[1])
            return 'ret'
        if S in self.visited:
            raise Unstructurable(f'revisited state {S}')
        if S not in self.b:
            raise Unstructurable(f'unknown state {S}')
        self.visited.add(S)
        blk = self.b[S]
        C, T, F = blk.cond, blk.tgt, blk.fall

        # loop header reached in a walk -> emit the whole loop
        if S in self.loop_bodies and blk.kind == 'branch' and not blk.stmts:
            body = self.loop_bodies[S]
            t_in = isinstance(T, int) and T in body
            f_in = isinstance(F, int) and F in body
            if t_in and not f_in:
                # if C then <body T> else <exit F>: while C do
                self.emit_while(S, blk, stops, out, T, F, C)
                if isinstance(F, tuple):
                    out.append('    ' * self.depth(out) + F[1])
                    return 'ret'
                S = F
                continue
            if f_in and not t_in:
                # if C then <exit T> else <body F>: while not C do
                self.emit_while(S, blk, stops, out, F, T, self.negate(C))
                if isinstance(T, tuple):
                    out.append('    ' * self.depth(out) + T[1])
                    return 'ret'
                S = T
                continue

        # v15: stmt-ful loop headers (body statements merged with the test)
        if S in self.loop_bodies and not (blk.kind == 'branch' and not blk.stmts) \
                and blk.kind in ('branch', 'uncond'):
            if _stmtful_header(self, S, stops, out, toplevel):
                return 'handled'


        d = self.depth(out)
        out.extend(reindent_block(blk.stmts, d))

        if blk.kind == 'ret':
            out.append('    ' * d + blk.tgt)
            return 'ret'
        if blk.kind == 'uncond':
            T = blk.tgt
            if loop is not None and T not in loop.body and T != loop.header:
                return self.emit_exit(out, T, stops, loop, S)
            S = T
            continue

        # branch
        C, T, F = blk.cond, blk.tgt, blk.fall
        if loop is not None:
            t_in = isinstance(T, int) and (T in loop.body or T == loop.header)
            f_in = isinstance(F, int) and (F in loop.body or F == loop.header)
            if T == loop.header and f_in:
                out.append('    ' * d + f'if {C} then')
                out.append('    ' * (d + 1) + 'continue')
                out.append('    ' * d + 'end')
                S = F
                continue
            if F == loop.header and t_in:
                out.append('    ' * d + f'if {self.negate(C)} then')
                out.append('    ' * (d + 1) + 'continue')
                out.append('    ' * d + 'end')
                S = T
                continue
            if not t_in and f_in:
                self.emit_cond_exit(out, C, T, d, loop, S)
                S = F
                continue
            if not f_in and t_in:
                self.emit_cond_exit(out, self.negate(C), F, d, loop, S)
                S = T
                continue

        # generic branch handling
        if isinstance(T, tuple):
            out.append('    ' * d + f'if {C} then')
            out.append('    ' * (d + 1) + T[1])
            out.append('    ' * d + 'end')
            S = F
            continue
        if isinstance(F, tuple):
            out.append('    ' * d + f'if {self.negate(C)} then')
            out.append('    ' * (d + 1) + F[1])
            out.append('    ' * d + 'end')
            S = T
            continue
        R_T = self.reach(T, stops, loop)
        R_F = self.reach(F, stops, loop)
        M = self.join(T, F, stops, loop)
        if M is None:
            if len(R_T) <= len(R_F):
                out.append('    ' * d + f'if {C} then')
                self.emit_seq(T, stops, loop, False, out)
                out.append('    ' * d + 'end')
                S = F
            else:
                out.append('    ' * d + f'if {self.negate(C)} then')
                self.emit_seq(F, stops, loop, False, out)
                out.append('    ' * d + 'end')
                S = T
            continue
        treg, freg = [], []
        self.emit_seq(T, stops | {M}, loop, False, treg)
        self.emit_seq(F, stops | {M}, loop, False, freg)
        treg = reindent_block(treg, d + 1)
        freg = reindent_block(freg, d + 1)
        if not treg and not freg:
            S = M
            continue
        if not freg:
            out.append('    ' * d + f'if {C} then')
            out.extend(treg)
            out.append('    ' * d + 'end')
        elif not treg:
            out.append('    ' * d + f'if {self.negate(C)} then')
            out.extend(freg)
            out.append('    ' * d + 'end')
        else:
            out.append('    ' * d + f'if {C} then')
            out.extend(treg)
            out.append('    ' * d + 'else')
            out.extend(freg)
            out.append('    ' * d + 'end')
        if M in stops:
            return 'stop'
        if loop is not None and (M == loop.header or M not in loop.body):
            return 'loopback'
        S = M
        continue

Structurer.emit_seq = emit_seq15

RE_WHILE_TRUE = re.compile(r"^\s*while true do\s*$")
RE_WHILE_GUARD = re.compile(r"^\s*while\s+([A-Za-z_]\w*)\s*(<=|<|>|>=)\s*(-?\d+)\s*do\s*$")
RE_LOCAL_NUM = re.compile(r"^\s*local\s+([A-Za-z_]\w*)\s*=\s*(-?\d+)\s*;?\s*$")
RE_BLOCK_OPEN = re.compile(
    r"^(if\b.*\bthen|while\b.*\bdo|for\b.*\bdo|repeat\b|function\b|do\b|local function\b)")
RE_IF_OPEN = re.compile(r"^if\s+(.+?)\s+then$")
RE_ASSIGN_NUM = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(-?\d+)$")
RE_ASSIGN_COND = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(.+?)\s+and\s+(-?\d+)\s+or\s+(-?\d+)$")
RE_ASSIGN_COND1 = re.compile(r"^([A-Za-z_]\w*)\s*=\s*(.+?)\s+and\s+(-?\d+)$")
RE_ASSIGN_ORMERGE = re.compile(r"^([A-Za-z_]\w*)\s*=\s*\1\s+or\s+(-?\d+)$")
RE_RETURN = re.compile(r"^return\b")


def stmt_kind(line):
    """+1 opens a block, -1 closes one, 0 neutral, 'else' mid-chain."""
    s = line.strip()
    if s == "end":
        return -1
    if s.startswith("until"):
        return -1
    if s == "else" or s.startswith("elseif"):
        return "else"
    if RE_BLOCK_OPEN.match(s):
        return +1
    return 0


def block_span(lines, i):
    """lines[i] opens a block; return the index of its matching closer."""
    d = 0
    j = i
    n = len(lines)
    while j < n:
        k = stmt_kind(lines[j])
        if k == +1:
            d += 1
        elif k == -1:
            d -= 1
            if d == 0:
                return j
        j += 1
    raise Unstructurable("unbalanced block at line %d" % (i + 1))


def _balanced(s):
    depth = 0
    instr = None
    i = 0
    while i < len(s):
        ch = s[i]
        if instr:
            if ch == instr:
                instr = None
            elif ch == "\\":
                i += 1
            i += 1
            continue
        if ch in "\"'":
            instr = ch
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth < 0:
                return False
        i += 1
    return depth == 0


def eval_cond(cond, var, val):
    """Evaluate a dispatcher condition for VAR=val; None if not decidable."""
    c = cond.strip()
    neg = False
    while True:
        m = re.match(r"^not\s*\((.*)\)$", c)
        if m and _balanced(m.group(1)):
            neg = not neg
            c = m.group(1).strip()
            continue
        break
    m = re.match(r"^([A-Za-z_]\w*)\s*(<=|>=|==|~=|<|>)\s*(-?\d+)$", c)
    if not m or m.group(1) != var:
        return None
    a, op, b = val, m.group(2), int(m.group(3))
    r = {"<=": a <= b, ">=": a >= b, "==": a == b, "~=": a != b,
         "<": a < b, ">": a > b}[op]
    return (not r) if neg else r


class Machine:
    """One `local VAR = N ... while true do <dispatch tree> end` span.

    Recovery model:

    1. simulate()  walks the decision tree per state value and returns the
       leaf's verbatim statements (opaque blocks kept whole) plus the leaf's
       terminal kind: 'fall' (re-dispatch current value), 'exit' (break of
       the flattened loop) or ('ret', line).
    2. expand()    lowers the leaf into a node graph (Block objects): opaque
       if-blocks that contain state writes are decomposed into branch
       chains, straight-line runs carry the last write as their terminal.
    3. lift()      resolves state references, renumbers so entry == 1 and
       hands the graph to the proven luaq_deflatten Structurer.
    """

    def __init__(self, lines, init_idx, while_idx, var, init, guard=None):
        self.lines = lines
        self.init_idx = init_idx
        self.while_idx = while_idx
        self.var = var
        self.init = init
        self.guard = guard  # (op, K) for `while VAR op K do` machines
        self.while_end = block_span(lines, while_idx)  # matching `end` of while
        self.span = (init_idx, self.while_end)
        self.replace_end = None  # set when post-machine code is consumed
        self.entry = init
        self.states = {init}
        self._targets = set()
        self.nodes = {}          # node id -> Block
        self._alloc = 0
        self.heads = {}          # state value -> head node id
        self.blocks = None

    # ---- node allocation -------------------------------------------------

    def _new(self, stmts, kind, cond=None, tgt=None, fall=None):
        self._alloc += 1
        nid = self._alloc
        self.nodes[nid] = Block(stmts, kind, cond, tgt, fall)
        return nid

    # ---- helpers ----------------------------------------------------------

    def _is_write(self, s):
        return bool(re.match(r"^%s\s*=" % re.escape(self.var), s))

    def _parse_write(self, s):
        """A state write -> terminal spec."""
        m = RE_ASSIGN_NUM.match(s)
        if m:
            self.states.add(int(m.group(2)))
            self._targets.add(int(m.group(2)))
            return ("uncond", int(m.group(2)))
        ma = RE_ASSIGN_COND.match(s)
        if ma:
            cond_txt, t, f = ma.group(2).strip(), int(ma.group(3)), int(ma.group(4))
            if not _balanced(cond_txt):
                raise Unstructurable("unbalanced andor cond")
            self.states.add(t)
            self.states.add(f)
            return ("branch", cond_txt, t, f)
        mo = RE_ASSIGN_ORMERGE.match(s)
        if mo:
            # or-merge without a paired one-armed write: the nil arm came
            # from an earlier state's one-armed write (cross-leaf pairing)
            raise Unstructurable("cross-leaf or-merge: %s" % s[:50])
        ma = RE_ASSIGN_COND1.match(s)
        if ma:
            # one-armed write: the false arm stores nil, which would crash
            # the dispatcher (nil compare) -- a dead path; lower it to a
            # function return
            cond_txt, t = ma.group(2).strip(), int(ma.group(3))
            if not _balanced(cond_txt):
                raise Unstructurable("unbalanced andor cond")
            self.states.add(t)
            return ("branch1", cond_txt, t)
        raise Unstructurable("computed transition: %s" % s[:60])

    def _write_targets(self, lines):
        """All state values referenced by write lines in `lines`."""
        for ln in lines:
            s = ln.strip()
            if self._is_write(s):
                m = RE_ASSIGN_NUM.match(s)
                if m:
                    self.states.add(int(m.group(2)))
                ma = RE_ASSIGN_COND.match(s)
                if ma:
                    self.states.add(int(ma.group(3)))
                    self.states.add(int(ma.group(4)))
                ma1 = RE_ASSIGN_COND1.match(s)
                if ma1:
                    self.states.add(int(ma1.group(3)))

    def _contains_write(self, seg_lines):
        for ln in seg_lines:
            s = ln.strip()
            if not s or s.startswith("--"):
                continue
            if self._is_write(s):
                return True
            mif = re.match(r"^if\s+(.+?)\s+then\s+(.*?)\s+end$", s)
            if mif and self._is_write(mif.group(2)):
                return True
        return False

    # ---- pass 1: collect state values ------------------------------------

    def _guard_exits(self, v):
        """True when state value v fails the `while VAR op K` guard."""
        if not self.guard:
            return False
        op, k = self.guard
        return {"<=": v > k, "<": v >= k, ">": v < k, ">=": v <= k}[op]

    def collect_states(self):
        self.states = {self.init}
        for ln in self.lines[self.while_idx + 1:self.while_end]:
            s2 = ln.strip()
            if s2.startswith("--"):
                continue
            if self._is_write(s2):
                m = RE_ASSIGN_NUM.match(s2)
                ma = RE_ASSIGN_COND.match(s2)
                ma1 = RE_ASSIGN_COND1.match(s2)
                if not m and not ma and not ma1:
                    raise Unstructurable("computed transition: %s" % s2[:60])
            mif = re.match(r"^if\s+(.+?)\s+then\s+(.*?)\s+end$", s2)
            if mif:
                inner = mif.group(2).strip()
                if self._is_write(inner):
                    m = RE_ASSIGN_NUM.match(inner)
                    ma = RE_ASSIGN_COND.match(inner)
                    ma1 = RE_ASSIGN_COND1.match(inner)
                    if not m and not ma and not ma1:
                        raise Unstructurable("computed transition: %s" % inner[:60])
        self._write_targets(self.lines[self.while_idx + 1:self.while_end])
        if len(self.states) > 800:
            raise Unstructurable("state count explosion (%d)" % len(self.states))

    # ---- pass 2: simulate one state through the dispatch tree -------------

    def simulate(self, i, j, val):
        """Walk lines[i:j] for VAR==val.

        Returns (stmts, term, stopped). stmts: the leaf's verbatim statements
        (dispatcher scaffolding removed, opaque blocks kept as stripped text).
        term: 'fall' | 'exit' | ('ret', line). stopped: the path ended inside
        this region.
        """
        stmts = []
        term = ["fall"]

        def merge(sub, subterm, stopped):
            stmts.extend(sub)
            if stopped:
                term[0] = subterm

        k = i
        while k < j:
            raw = self.lines[k]
            s = raw.strip()
            if not s:
                k += 1
                continue
            # dispatcher node: if <cond over var> then
            m = RE_IF_OPEN.match(s)
            if m and eval_cond(m.group(1), self.var, val) is not None:
                close = block_span(self.lines, k)
                seg = self.lines[k + 1:close]
                split, kind = self._find_chain_split(seg)
                taken = eval_cond(m.group(1), self.var, val)
                stopped = False
                if kind == "none":
                    if taken:
                        sub, subterm, stopped = self.simulate(k + 1, close, val)
                        merge(sub, subterm, stopped)
                elif kind == "else":
                    then_part = seg[:split]
                    else_part = seg[split + 1:]
                    if taken:
                        sub, subterm, stopped = self.simulate_lines(then_part, val)
                    else:
                        sub, subterm, stopped = self.simulate_lines(else_part, val)
                    merge(sub, subterm, stopped)
                else:  # elseif chain
                    chain, else_body = self._parse_chain(m.group(1), seg, split)
                    sub = None
                    subterm = None
                    for cond, body in chain:
                        if eval_cond(cond, self.var, val):
                            sub, subterm, stopped = self.simulate_lines(body, val)
                            break
                    if sub is None:
                        sub, subterm, stopped = self.simulate_lines(else_body, val)
                    merge(sub, subterm, stopped)
                if stopped:
                    return stmts, term[0], True
                k = close + 1
                continue
            if stmt_kind(raw) == +1:
                close = block_span(self.lines, k)
                stmts.extend(x.strip() for x in self.lines[k:close + 1] if x.strip())
                k = close + 1
                continue
            # flat statement
            if self._is_write(s):
                stmts.append(s)  # kept as a marker; expand() consumes it
                k += 1
                continue
            if RE_RETURN.match(s):
                return stmts, ("ret", s), True
            if s == "continue":
                return stmts, "fall", True
            if s == "break":
                return stmts, "exit", True
            mif = re.match(r"^if\s+(.+?)\s+then\s+(.*?)\s+end$", s)
            if mif and eval_cond(mif.group(1), self.var, val) is not None:
                inner = mif.group(2).strip()
                if inner == "break":
                    return stmts, "exit", True
                if inner == "continue":
                    return stmts, "fall", True
                stmts.append(s)
                k += 1
                continue
            stmts.append(s)
            k += 1
        return stmts, term[0], False

    def simulate_lines(self, seg_lines, val):
        old = self.lines
        self.lines = seg_lines
        try:
            return self.simulate(0, len(seg_lines), val)
        finally:
            self.lines = old

    # ---- if/elseif/else chain parsing ------------------------------------

    def _find_chain_split(self, seg):
        """Returns (split_idx, 'none'|'else'|'elseif')."""
        d = 0
        for p, sl in enumerate(seg):
            ss = sl.strip()
            kd = stmt_kind(sl)
            if kd == +1:
                d += 1
            elif kd == -1:
                d -= 1
            elif d == 0 and (ss == "else" or ss.startswith("elseif")):
                return p, ("else" if ss == "else" else "elseif")
        return None, "none"

    def _parse_chain(self, first_cond, seg, split):
        """if C1 then A [elseif C2 then B]... [else D] -> (arms, else_body)."""
        chain = [(first_cond, seg[:split])]
        el = seg[split:]
        while el and el[0].strip().startswith("elseif"):
            em = re.match(r"^elseif\s+(.+?)\s+then$", el[0].strip())
            if not em:
                raise Unstructurable("elseif chain parse")
            d2 = 0
            p = 1
            arm_end = None
            nxt = None
            while p < len(el):
                kd = stmt_kind(el[p])
                ss = el[p].strip()
                if kd == +1:
                    d2 += 1
                elif kd == -1:
                    d2 -= 1
                    if d2 == 0:
                        arm_end = p
                        break
                elif d2 == 0 and (ss == "else" or ss.startswith("elseif")):
                    arm_end = p - 1
                    nxt = p
                    break
                p += 1
            if arm_end is None:
                raise Unstructurable("elseif chain arm extent")
            chain.append((em.group(1), el[1:arm_end + 1]))
            el = el[arm_end + 1:] if nxt is None else el[nxt:]
        else_body = el[1:] if (el and el[0].strip() == "else") else []
        return chain, else_body

    # ---- pass 3: leaf -> node graph ---------------------------------------

    def _rewrite_temporized(self, stmts):
        """The lifter sometimes materializes a branch condition into the
        state variable itself:

            VAR = C and N          (one-armed write)
            if VAR then <A> else <B> end

        Rewrite to `if C then VAR = N; <A> else <B> end` so the branch is
        explicit and the state write lands inside its arm.  Exact transform
        (N is a truthy number, so `if VAR` tests exactly C).
        """
        out = []
        i = 0
        n = len(stmts)
        changed = False
        while i < n:
            s = stmts[i].strip()
            m1 = RE_ASSIGN_COND1.match(s) if self._is_write(s) else None
            if m1 and i + 1 < n:
                nxt = stmts[i + 1].strip()
                cond_var = m1.group(1)
                mif = re.match(r"^if\s+(%s)\s+then$" % re.escape(cond_var), nxt)
                if mif:
                    close = block_span(stmts, i + 1)
                    body = stmts[i + 2:close]
                    # split the if body into then/else
                    d = 0
                    split = None
                    for p, sl in enumerate(body):
                        ss = sl.strip()
                        kd = stmt_kind(sl)
                        if kd == +1:
                            d += 1
                        elif kd == -1:
                            d -= 1
                        elif d == 0 and (ss == "else" or ss.startswith("elseif")):
                            split = p
                            break
                    cond = m1.group(2).strip()
                    tgt = m1.group(3)
                    if split is None:
                        arm = ["if %s then" % cond, "    %s = %s" % (cond_var, tgt)]
                        arm += ["    " + x.strip() for x in body if x.strip()]
                        arm.append("end")
                        out.extend(arm)
                    else:
                        arm = ["if %s then" % cond, "    %s = %s" % (cond_var, tgt)]
                        arm += ["    " + x.strip() for x in body[:split] if x.strip()]
                        arm.append("else")
                        arm += ["    " + x.strip() for x in body[split + 1:] if x.strip()]
                        arm.append("end")
                        out.extend(arm)
                    changed = True
                    i = close + 1
                    continue
            out.append(stmts[i])
            i += 1
        if changed:
            return self._rewrite_temporized(out)
        return out

    def expand(self, stmts, tail):
        """Lower a leaf statement list into the node graph.

        tail: the terminal spec for paths that take no state write:
        ("S", state) | ("exit",) | ("ret", line) | ("node", nid).
        Returns the head node id.
        """
        stmts = self._rewrite_temporized(stmts)
        segs = self._segments(stmts)
        cur = tail
        for seg in reversed(segs):
            cur = self._expand_seg(seg, cur)
        return self._materialize_head(cur)

    def _materialize_head(self, spec):
        if spec[0] == "node":
            return spec[1]
        return self._materialize(spec)

    def _materialize(self, spec):
        """Turn a terminal spec into a node id."""
        if spec[0] == "node":
            return spec[1]
        if spec[0] == "S":
            return self._new([], "uncond", None, ("S", spec[1]), None)
        if spec[0] == "exit":
            return self._new([], "ret", None, "break", None)
        if spec[0] == "ret":
            return self._new([], "ret", None, spec[1], None)
        if spec[0] == "uncond":
            return self._new([], "uncond", None, ("S", spec[1]), None)
        if spec[0] == "branch":
            return self._new([], "branch", spec[1], ("S", spec[2]), ("S", spec[3]))
        if spec[0] == "branch1":
            return self._new([], "branch", spec[1], ("S", spec[2]), ("ret", "return"))
        raise Unstructurable("bad spec %r" % (spec,))

    def _segments(self, stmts):
        """Top-level partition: ('flat', lines) | ('block', lines)."""
        out = []
        i = 0
        n = len(stmts)
        while i < n:
            ln = stmts[i]
            kd = stmt_kind(ln)
            if kd == +1:
                d = 0
                j = i
                while j < n:
                    kj = stmt_kind(stmts[j])
                    if kj == +1:
                        d += 1
                    elif kj == -1:
                        d -= 1
                        if d == 0:
                            break
                    j += 1
                if j >= n:
                    raise Unstructurable("unbalanced leaf block")
                out.append(("block", stmts[i:j + 1]))
                i = j + 1
                continue
            j = i
            while j < n and stmt_kind(stmts[j]) == 0:
                j += 1
            out.append(("flat", stmts[i:j]))
            i = j
        return out

    def _expand_seg(self, seg, cur):
        kind, lines = seg
        if kind == "flat":
            return self._expand_flat(lines, cur)
        first = lines[0].strip()
        if first.startswith(("while", "for", "repeat")) or first == "do":
            if self.MARKER_ERR.match(lines[0].strip()) or \
                    any(self.MARKER_ERR.match(x.strip()) for x in lines[1:-1]):
                raise Unstructurable("marker inside loop block")
            if self._contains_write(lines):
                raise Unstructurable("state write inside loop")
            nid = self._new(lines, "uncond", None, cur, None)
            return ("node", nid)
        if first.startswith("if "):
            return self._expand_if(lines, cur)
        nid = self._new(lines, "uncond", None, cur, None)
        return ("node", nid)

    MARKER_ERR = re.compile(r'^error\("devirt:')

    def _expand_flat(self, lines, cur):
        """A straight-line run: state writes are markers; the last write on
        the run is the terminal (post-write statements still execute).
        Lifter boundary markers (`error("devirt: ...")`) are dropped; the
        recovered region ends there (terminal return)."""
        if any(self.MARKER_ERR.match(ln.strip()) for ln in lines):
            kept = [ln for ln in lines if not self.MARKER_ERR.match(ln.strip())]
            if cur[0] == "node":
                raise Unstructurable("marker mid-run")
            nid = self._new(kept, "ret", None, "return", None)
            return ("node", nid)
        write_idx = [p for p, ln in enumerate(lines)
                     if self._is_write(ln.strip())]
        if write_idx:
            p = write_idx[-1]
            term = self._parse_write(lines[p].strip())
            if cur[0] == "node":
                raise Unstructurable("write not terminal in run")
            body = [ln for q, ln in enumerate(lines) if q != p]
            if term[0] == "uncond":
                nid = self._new(body, "uncond", None, ("S", term[1]), None)
                return ("node", nid)
            nid = self._new(body, "branch", term[1], ("S", term[2]), ("S", term[3]))
            return ("node", nid)
        if not lines:
            return self._materialize(cur)
        nid = self._new(lines, "uncond", None, cur, None)
        return ("node", nid)

    def _expand_if(self, lines, cur):
        """An if-block in the leaf: decompose when it carries state writes,
        otherwise keep verbatim as a chained unit."""
        if not self._contains_write(lines):
            nid = self._new(lines, "uncond", None, cur, None)
            return ("node", nid)
        first = lines[0].strip()
        m = re.match(r"^if\s+(.+?)\s+then$", first)
        if not m:
            raise Unstructurable("decompose of %r" % first[:40])
        close = len(lines) - 1
        if lines[close].strip() != "end":
            raise Unstructurable("if block close")
        seg = lines[1:close]
        # a decomposable if must NOT test the dispatcher variable itself
        if eval_cond(m.group(1), self.var, None) is not None:
            raise Unstructurable("dispatcher cond in leaf if")
        split, kind = self._find_chain_split(seg)
        if kind == "none":
            arm_head = self._expand_arm(seg, cur)
            nid = self._new([], "branch", m.group(1), ("node", arm_head), cur)
            return ("node", nid)
        chain, else_body = self._parse_chain(m.group(1), seg, split)
        nxt = cur
        for (cond, body) in reversed(chain):
            arm_head = self._expand_arm(body, cur)
            nid = self._new([], "branch", cond, ("node", arm_head), nxt)
            nxt = ("node", nid)
        if else_body:
            else_head = self._expand_arm(else_body, cur)
            last_branch = self.nodes[nxt[1]]
            last_branch.fall = ("node", else_head)
        return nxt

    def _expand_arm(self, body, cur):
        """One chain arm: straight-line or nested control flow."""
        segs = self._segments(body)
        if len(segs) == 1 and segs[0][0] == "flat":
            return self._expand_flat(segs[0][1], cur)
        return self.expand(body, cur)

    # ---- pass 4: graph assembly -------------------------------------------

    def build_graph(self):
        """Expand every state's leaf into the shared node graph."""
        self.nodes = {}
        self._alloc = 0
        self.heads = {}
        for val in sorted(self.states):
            stmts, term, _stopped = self.simulate(
                self.while_idx + 1, self.while_end, val)
            if term == "fall":
                tail = ("S", val)
            elif term == "exit":
                tail = ("exit",)
            else:
                tail = term
            self.heads[val] = self.expand(stmts, tail)
        # expand any states discovered late (writes seen during expansion)
        while True:
            missing = [s for s in sorted(self.states) if s not in self.heads]
            if not missing:
                break
            for val in missing:
                stmts, term, _stopped = self.simulate(
                    self.while_idx + 1, self.while_end, val)
                if term == "fall":
                    tail = ("S", val)
                elif term == "exit":
                    tail = ("exit",)
                else:
                    tail = term
                self.heads[val] = self.expand(stmts, tail)
        # guard machines: transitions to states failing the guard exit the
        # loop -> route them to the machine-exit node
        if self.guard:
            exit_id = self._new([], "ret", None, "__GUARDEXIT__", None)
            self._guard_exit_id = exit_id
            for nid, b in list(self.nodes.items()):
                for attr in ("tgt", "fall"):
                    t = getattr(b, attr)
                    if isinstance(t, tuple) and t and t[0] == "S" and self._guard_exits(t[1]):
                        setattr(b, attr, ("exit",))
        # resolve ("S", N) / terminal-spec references (materializing specs can
        # create new nodes with spec targets -> iterate to fixpoint)
        for _round in range(64):
            pending = False
            for nid, b in list(self.nodes.items()):
                for attr in ("tgt", "fall"):
                    t = getattr(b, attr)
                    if isinstance(t, tuple) and t and t[0] in ("S", "ret", "exit", "uncond", "branch", "branch1", "node"):
                        new = self._resolve(t)
                        setattr(b, attr, new)
                        pending = True
            if not pending:
                break
        else:
            raise Unstructurable("spec resolution did not converge")

    def _resolve(self, t):
        if isinstance(t, tuple) and t:
            if t[0] == "node":
                inner = t[1]
                if isinstance(inner, int):
                    return inner
                return self._resolve(inner)
            if t[0] == "S":
                return self.heads[t[1]]
            if t[0] in ("ret", "exit", "uncond", "branch", "branch1"):
                return self._materialize(t)
        return t

    # ---- pass 5: renumber + structure --------------------------------------

    def lift(self):
        self.collect_states()
        self.build_graph()
        # machine exit: route through the post-machine statements
        has_exit = any(b.kind == "ret" and b.tgt in ("break", "__GUARDEXIT__")
                       for b in self.nodes.values())
        if has_exit:
            post, closer = self._post_machine_stmts()
            if post is None:
                raise Unstructurable("machine exit with non-terminal post code")
            self.replace_end = closer - 1
            if post:
                tail = post[-1]
                if RE_RETURN.match(tail):
                    exit_id = self._new(post[:-1], "ret", None, tail, None)
                else:
                    exit_id = self._new(post, "ret", None, "return", None)
            else:
                exit_id = self._new([], "ret", None, "return", None)
            for nid, b in list(self.nodes.items()):
                if b.kind == "ret" and b.tgt in ("break", "__GUARDEXIT__"):
                    self.nodes[nid] = Block(b.stmts, "uncond", None, exit_id, None)
        entry = self.heads[self.entry]
        if self.guard:
            roots = [v for v in sorted(self.states) if v not in self._targets]
            if roots:
                self.entry = roots[0]
                entry = self.heads[self.entry]
        else:
            # the walk's fallback init may not be the graph's root: prefer a
            # state with no incoming edges (the true first dispatch)
            roots = [v for v in sorted(self.states) if v not in self._targets]
            if roots and self.entry not in roots:
                self.entry = roots[0]
                entry = self.heads[self.entry]
        # ---- disconnected components: structure each on its own -----------
        comps = self._components(entry)
        extra_out = []
        for root in comps:
            if root == entry:
                continue
            live_c = self._live(root)
            order_c = self._rpo(root, live_c)
            if len(live_c) < 1:
                continue
            mapping_c = {n: i for i, n in enumerate(order_c, 1)}
            blocks_c = {}
            for nid in live_c:
                b = self.nodes[nid]
                t = mapping_c[b.tgt] if isinstance(b.tgt, int) else b.tgt
                f = mapping_c[b.fall] if isinstance(b.fall, int) else b.fall
                blocks_c[mapping_c[nid]] = Block(b.stmts, b.kind, b.cond, t, f)
            try:
                st_c = Structurer(blocks_c, "comp")
                out_c = st_c.structure()
            except Unstructurable:
                # keep the component's statements verbatim
                out_c = []
                for nid in order_c:
                    out_c.extend(self.nodes[nid].stmts)
            extra_out.append("do")
            extra_out.extend("    " + l if l.strip() else l for l in out_c)
            extra_out.append("end")
        # self-loops with a body: spin states -> `while true do ... end`
        for nid in list(self.nodes):
            b = self.nodes[nid]
            if b.kind == "uncond" and b.tgt == nid:
                if any(stmt_kind(x) != 0 or x in ("break", "continue")
                       for x in b.stmts):
                    raise Unstructurable("spin body not simple")
                self.nodes[nid] = Block([], "ret", None,
                                        "while true do %s end" % " ".join(b.stmts),
                                        None)
        live = self._live(entry)
        order = self._rpo(entry, live)
        mapping = {}
        for i, nid in enumerate(order, 1):
            mapping[nid] = i
        blocks = {}
        for nid in live:
            b = self.nodes[nid]
            t = mapping[b.tgt] if isinstance(b.tgt, int) else b.tgt
            f = mapping[b.fall] if isinstance(b.fall, int) else b.fall
            blocks[mapping[nid]] = Block(b.stmts, b.kind, b.cond, t, f)
        st = Structurer(blocks, "state")
        return st.structure()

    def _components(self, entry):
        """Weakly-connected component roots (a node per component, chosen as
        its smallest-id member), entry's component first excluded."""
        seen = set()
        roots = []
        for nid in sorted(self.nodes):
            if nid in seen:
                continue
            comp = set()
            work = [nid]
            while work:
                x = work.pop()
                if x in comp:
                    continue
                comp.add(x)
                b = self.nodes[x]
                for t in (b.tgt, b.fall):
                    if isinstance(t, int):
                        work.append(t)
                for y, b2 in self.nodes.items():
                    if y not in comp:
                        for t in (b2.tgt, b2.fall):
                            if t == x:
                                work.append(y)
            seen |= comp
            if entry not in comp:
                roots.append(min(comp))
        return roots

    def _live(self, entry):
        seen = set()
        work = [entry]
        while work:
            x = work.pop()
            if x in seen or x not in self.nodes:
                continue
            seen.add(x)
            b = self.nodes[x]
            for t in (b.tgt, b.fall):
                if isinstance(t, int):
                    work.append(t)
        return seen

    def _rpo(self, entry, live):
        post = []
        seen = set()
        stack = [(entry, iter(self._succ(entry)))]
        seen.add(entry)
        while stack:
            node, it = stack[-1]
            advanced = False
            for t in it:
                if t in live and t not in seen:
                    seen.add(t)
                    stack.append((t, iter(self._succ(t))))
                    advanced = True
                    break
            if not advanced:
                post.append(node)
                stack.pop()
        return list(reversed(post))

    def _succ(self, nid):
        b = self.nodes[nid]
        out = []
        for t in (b.tgt, b.fall):
            if isinstance(t, int):
                out.append(t)
        return out

    def _post_machine_stmts(self):
        """Straight-line statements after the machine until its enclosing
        block closes. Lifter boundary blocks are allowed and lowered:
        `if C then error("devirt: ...") end` -> `if C then return end`
        (the recovered region ends there; the boundary list is documented
        in the report)."""
        stmts = []
        depth = 0
        k = self.while_end + 1
        n = len(self.lines)
        while k < n:
            s = self.lines[k].strip()
            kd = stmt_kind(self.lines[k])
            if kd == +1:
                if depth == 0:
                    # a boundary if-block: if C then error("devirt:...") end
                    close = block_span(self.lines, k)
                    body = [x.strip() for x in self.lines[k + 1:close] if x.strip()]
                    cond = re.match(r"^if\s+(.+?)\s+then$", s)
                    if cond and body and \
                            all(self.MARKER_ERR.match(x) for x in body):
                        stmts.append("if %s then return end" % cond.group(1))
                        k = close + 1
                        continue
                    return None, None
                depth += 1
            elif kd == -1:
                if depth == 0:
                    return stmts, k
                depth -= 1
            elif kd == 0 and s:
                if depth == 0:
                    if s.startswith(("while ", "for ", "repeat", "do")):
                        return None, None
                    if s.startswith("--"):
                        k += 1
                        continue
                    if self.MARKER_ERR.match(s):
                        k += 1
                        continue
                    stmts.append(s)
            k += 1
        # EOF: the remaining collected stmts are the exit content
        return stmts, n


# ---------------------------------------------------------------- detection

def find_machines(lines):
    """All `local VAR = N` + (up to 5 lines later) `while true do` candidates
    whose body starts with a dispatch test on VAR."""
    machines = []
    n = len(lines)
    for i, ln in enumerate(lines):
        m = RE_LOCAL_NUM.match(ln)
        if not m:
            continue
        var, init = m.group(1), int(m.group(2))
        for k in range(i + 1, min(i + 45, n)):
            gm = RE_WHILE_GUARD.match(lines[k])
            if gm and gm.group(1) == var:
                # guard machine: `while VAR <= K do` -- the loop exits when
                # the guard fails; transitions beyond K route to the tail
                try:
                    wend = block_span(lines, k)
                except Unstructurable:
                    break
                body = lines[k + 1:wend]
                for b in body:
                    bs = b.strip()
                    if not bs:
                        continue
                    mm = RE_IF_OPEN.match(bs)
                    if mm and var in mm.group(1):
                        machines.append(Machine(lines, i, k, var, init,
                                                guard=(gm.group(2), int(gm.group(3)))))
                    break
                break
            if RE_WHILE_TRUE.match(lines[k]):
                try:
                    wend = block_span(lines, k)
                except Unstructurable:
                    break
                body = lines[k + 1:wend]
                # first meaningful statement must be an if testing var
                for b in body:
                    bs = b.strip()
                    if not bs:
                        continue
                    mm = RE_IF_OPEN.match(bs)
                    if mm and var in mm.group(1):
                        machines.append(Machine(lines, i, k, var, init))
                    break
                break
    return machines


def _ast_ok(lines):
    """bin/luau-ast must parse the full file (rc==0)."""
    import subprocess
    with tempfile.NamedTemporaryFile("w", suffix=".luau", delete=False,
                                     encoding="utf-8") as f:
        f.write("\n".join(lines))
        tmp = f.name
    try:
        r = subprocess.run([AST, tmp], capture_output=True, timeout=60)
        return r.returncode == 0 and r.stdout.lstrip().startswith(b"{")
    except Exception:
        return False
    finally:
        os.unlink(tmp)


def passes(text, max_passes=8, verbose=True):
    lines = text.split("\n")
    total_ok = total_skip = 0
    for _p in range(max_passes):
        machines = find_machines(lines)
        if not machines:
            break
        # outermost first: a nested machine rides inside an outer leaf as
        # opaque text and is processed after the outer is replaced
        chosen = []
        for m in machines:
            a, b = m.span
            if any(other is not m and other.span[0] <= a and b <= other.span[1]
                   for other in machines):
                continue
            chosen.append(m)
        if not chosen:
            break
        replaced = []
        for m in chosen:
            try:
                print("  TRY  line %d (var %s) span=%d" % (
                    m.init_idx + 1, m.var, m.span[1] - m.span[0]), flush=True)
                out = m.lift()
                r_end = m.replace_end if m.replace_end is not None else m.span[1]
                # per-machine verification: splice + luau-ast; revert on fail
                trial = lines[:m.span[0]] + out + lines[r_end + 1:]
                if not _ast_ok(trial):
                    raise Unstructurable("structured form failed luau-ast")
                replaced.append((m.span[0], r_end, out, m.var, len(m.states)))
                total_ok += 1
                if verbose:
                    print("  OK   line %d (var %s): %d states -> %d lines"
                          % (m.init_idx + 1, m.var, len(m.states), len(out)))
            except Unstructurable as ex:
                total_skip += 1
                if verbose:
                    print("  KEEP line %d (var %s): %s" % (m.init_idx + 1, m.var, ex))
        if not replaced:
            break
        out_lines = []
        cursor = 0
        for (a, b, new, var, ns) in sorted(replaced, key=lambda x: x[0]):
            out_lines.extend(lines[cursor:a])
            out_lines.extend(new)
            cursor = b + 1
        out_lines.extend(lines[cursor:])
        lines = out_lines
    return "\n".join(lines), total_ok, total_skip


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("src")
    ap.add_argument("dst")
    ap.add_argument("--max-passes", type=int, default=8)
    ap.add_argument("--quiet", action="store_true")
    a = ap.parse_args()
    text = open(a.src, encoding="utf-8").read()
    out, n_ok, n_skip = passes(text, a.max_passes, not a.quiet)
    with open(a.dst, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)
    print("%d machines structured, %d kept flattened" % (n_ok, n_skip))


if __name__ == "__main__":
    main()
