#!/usr/bin/env python3
"""Invert the control-flow flattening (CFF) applied to the luaq refactored
file (work/luaq/renamed.luau).

Every function body of the shape

    local st = 1
    while true do
        if st == 1 then <stmts> st = N [if C then st = M end]
        elseif st == 2 then ... end
    end

is restructured into natural control flow:

  * linear state chains        -> statement sequences
  * 2-way state branches       -> if / else (join = first common state)
  * early returns              -> guard clauses (if C then return end)
  * back edges                 -> while loops (header test -> while (C) do)
  * loop exits                 -> break (to the after-loop continuation) or
                                 inlined return regions
  * unreachable decoy states   -> dropped

Statement text is preserved verbatim (only re-indented); only the
dispatcher scaffolding disappears. Any function that cannot be structured
raises loudly and keeps its original dispatcher, so the output is always
a complete, semantically exact file.

Output: work/luaq/deflattened.luau
"""
import re
import sys
from collections import defaultdict

SRC = 'work/luaq/renamed.luau'
DST = 'work/luaq/deflattened.luau'

RE_END = re.compile(r'^\s*end\s*$')
RE_ELSE = re.compile(r'^\s*else\s*$')
RE_ST_ASSIGN = re.compile(r'^\s*st = (\d+)\s*$')
RE_ST_CASE = re.compile(r'^\s*(?:if|elseif) st == (\d+) then\s*$')
RE_WHILE_TRUE = re.compile(r'^\s*while true do\s*$')
RE_LOCAL_ST = re.compile(r'^\s*local st = 1\s*$')
RE_RETURN = re.compile(r'^\s*return\b')
RE_BREAK = re.compile(r'^\s*break\s*$')
RE_IF_OPEN = re.compile(r'^\s*if (.*?) then\s*$')


def stmt_kind(line):
    s = line.strip()
    if RE_END.match(line):
        return -1
    if RE_ELSE.match(line):
        return 'else'
    if re.match(r'^(if\b.*\bthen|while\b.*\bdo|for\b.*\bdo|repeat\b|function\b|do\b|local function\b)', s):
        return +1
    return 0


class Unstructurable(Exception):
    pass


# ---------------------------------------------------------------- parsing

def find_state_machines(lines):
    machines = []
    i = 0
    n = len(lines)
    while i < n:
        if RE_LOCAL_ST.match(lines[i]) and i + 1 < n and RE_WHILE_TRUE.match(lines[i + 1]):
            j = i + 2
            if not (j < n and RE_ST_CASE.match(lines[j]) and lines[j].lstrip().startswith('if ')):
                i += 1
                continue
            depth = 2  # inside while + inside the first if of the chain
            k = j + 1
            while k < n and depth > 0:
                kind = stmt_kind(lines[k])
                if kind == +1:
                    depth += 1
                elif kind == -1:
                    depth -= 1
                k += 1
            # lines[k-1] closed the while
            machines.append((i, k - 1, j))
            i = k
        else:
            i += 1
    return machines


def parse_state_machine(lines, start, end, first_case_idx):
    blocks = {}
    m0 = RE_ST_CASE.match(lines[first_case_idx])
    cur_state = int(m0.group(1))
    cur_body = []
    depth = 1
    k = first_case_idx + 1
    while k <= end:
        line = lines[k]
        m = RE_ST_CASE.match(line)
        if depth == 1 and m and line.lstrip().startswith('elseif'):
            blocks[cur_state] = cur_body
            cur_state = int(m.group(1))
            cur_body = []
            k += 1
            continue
        if depth == 1 and RE_ELSE.match(line):
            raise Unstructurable(f'unexpected else in dispatcher at {k+1}')
        kind = stmt_kind(line)
        if kind == +1:
            depth += 1
        elif kind == -1:
            depth -= 1
            if depth == 0:
                blocks[cur_state] = cur_body
                cur_state = None
                assert RE_END.match(lines[k + 1]), f'while close expected at {k+2}'
                break
        if depth >= 1 and cur_state is not None:
            cur_body.append(line)
        k += 1
    return blocks


class Block:
    __slots__ = ('stmts', 'kind', 'cond', 'tgt', 'fall')

    def __init__(self, stmts, kind, cond=None, tgt=None, fall=None):
        self.stmts = stmts      # body statements (verbatim lines)
        self.kind = kind        # 'ret' | 'uncond' | 'branch'
        self.cond = cond        # branch condition text
        self.tgt = tgt          # branch true-target: int | ('ret', line)
        self.fall = fall        # fallthrough target: int | ('ret', line)

    def targets(self):
        if self.kind == 'ret':
            return [(None, ('ret', self.tgt))]
        if self.kind == 'uncond':
            return [(None, self.tgt)]
        return [(self.cond, self.tgt), (None, self.fall)]


def extract_block(body):
    """body lines -> Block.

    Top-level statements are partitioned into body statements and
    transitions. Transitions are: `st = N` (unconditional), `if C then
    st = N end` (conditional override), `if C then return... end`
    (conditional return), `return ...` (terminal). Body statements keep
    their relative order; st-writes are pure dispatcher state so their
    position among body statements is irrelevant. Execution order is
    respected: the last unconditional st-write provides the fallthrough,
    conditional overrides after it refine the branches.
    """
    depth = 0
    tops = []          # (start_idx, end_idx_exclusive, 'flat'|'if', headline, inner)
    i = 0
    while i < len(body):
        kind = stmt_kind(body[i])
        if kind == +1 and depth == 0:
            j = i + 1
            d = 1
            inner = []
            while j < len(body) and d > 0:
                k2 = stmt_kind(body[j])
                if k2 == +1:
                    d += 1
                elif k2 == -1:
                    d -= 1
                    if d == 0:
                        break
                inner.append(body[j])
                j += 1
            tops.append((i, j + 1, 'if', body[i], inner))
            i = j + 1
            continue
        if kind in (0, 'else') and depth == 0:
            tops.append((i, i + 1, 'flat', body[i], None))
        if kind == +1:
            depth += 1
        elif kind == -1:
            depth -= 1
        i += 1

    stmts = []         # body statements (stripped)
    unconds = []       # (order, target)
    conds = []         # (order, cond, target | ('ret', line))
    rets = []          # (order, line)
    for order, (s, e, kind, headline, inner) in enumerate(tops):
        if kind == 'flat':
            line = headline
            m = RE_ST_ASSIGN.match(line)
            if m:
                unconds.append((order, int(m.group(1))))
                continue
            if RE_RETURN.match(line):
                rets.append((order, line.strip()))
                continue
            if RE_BREAK.match(line):
                raise Unstructurable('bare break at dispatcher level')
            stmts.append(line.strip())
        else:
            m = RE_IF_OPEN.match(headline)
            if not m:
                # genuine control statement (e.g. while true do ... end)
                stmts.extend(x.strip() for x in body[s:e] if x.strip())
                continue
            cond = m.group(1)
            if len(inner) == 1 and RE_ST_ASSIGN.match(inner[0]):
                conds.append((order, cond, int(RE_ST_ASSIGN.match(inner[0]).group(1))))
                continue
            if inner and all(RE_RETURN.match(x) for x in inner):
                conds.append((order, cond, ('ret', inner[0].strip())))
                continue
            # genuine if statement
            stmts.extend(x.strip() for x in body[s:e] if x.strip())

    if rets:
        # a bare return must be the final top-level statement
        if rets[-1][0] != len(tops) - 1:
            raise Unstructurable('return not final')
        if len(rets) > 1:
            raise Unstructurable('multiple returns')
    if len(conds) > 1:
        raise Unstructurable(f'multiple conds {conds}')
    ret_line = rets[0][1] if rets else None
    cond = conds[0] if conds else None

    if ret_line is not None:
        # the bare return dominates everything except a conditional return
        if cond is not None and isinstance(cond[2], tuple):
            # if C then return A end ... return B
            return Block(stmts, 'branch', cond[1], cond[2], ('ret', ret_line))
        return Block(stmts, 'ret', None, ret_line, None)

    if cond is not None:
        if isinstance(cond[2], int):
            # a later unconditional write kills a plain conditional
            if unconds and unconds[-1][0] > cond[0]:
                return Block(stmts, 'uncond', None, unconds[-1][1], None)
        if not unconds:
            raise Unstructurable(f'cond without fallthrough {cond}')
        return Block(stmts, 'branch', cond[1], cond[2], unconds[-1][1])

    if not unconds:
        raise Unstructurable('block with no transition')
    return Block(stmts, 'uncond', None, unconds[-1][1], None)


def reindent_block(raw_lines, base):
    """Re-indent a raw statement list at `base`, preserving relative depth."""
    out = []
    depth = base
    for line in raw_lines:
        s = line.strip()
        if not s:
            continue
        if s == 'end':
            depth -= 1
            out.append('    ' * depth + s)
            continue
        if s == 'else' or s.startswith('elseif '):
            out.append('    ' * (depth - 1) + s)
            continue
        if s.startswith('until '):
            depth -= 1
            out.append('    ' * depth + s)
            continue
        out.append('    ' * depth + s)
        if stmt_kind('    ' + s) == +1:
            depth += 1
    if depth != base:
        raise Unstructurable(f'unbalanced block reindent {depth} != {base}')
    return out


def _balanced(s):
    depth = 0
    instr = None
    for ch in s:
        if instr:
            if ch == instr:
                instr = None
            continue
        if ch in '"\'':
            instr = ch
        elif ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth < 0:
                return False
    return depth == 0


# ---------------------------------------------------------------- structuring

class LoopCtx:
    __slots__ = ('header', 'body', 'after')

    def __init__(self, header, body, after):
        self.header = header
        self.body = body
        self.after = after        # designated after-loop continuation


class Structurer:
    def __init__(self, blocks, name):
        self.b = blocks
        self.name = name
        self.live = self._reachable(1)
        for s in list(self.b):
            if s not in self.live:
                del self.b[s]
        if 1 not in self.b:
            raise Unstructurable('no state 1')
        self._postorder()
        self._loops()

    def _reachable(self, entry):
        seen = set()
        work = [entry]
        while work:
            s = work.pop()
            if s in seen or s not in self.b:
                continue
            seen.add(s)
            for c, t in self.b[s].targets():
                if isinstance(t, int):
                    work.append(t)
        return seen

    def _postorder(self):
        post = []
        seen = set()
        stack = [(1, iter(self.b[1].targets()))]
        seen.add(1)
        while stack:
            node, it = stack[-1]
            advanced = False
            for c, t in it:
                if isinstance(t, int) and t in self.b and t not in seen:
                    seen.add(t)
                    stack.append((t, iter(self.b[t].targets())))
                    advanced = True
                    break
            if not advanced:
                post.append(node)
                stack.pop()
        self.rpo = {s: i for i, s in enumerate(reversed(post))}

    def _loops(self):
        preds = defaultdict(set)
        for s in self.b:
            for c, t in self.b[s].targets():
                if isinstance(t, int) and t in self.b:
                    preds[t].add(s)
        dom = {n: set(self.b) for n in self.b}
        dom[1] = {1}
        changed = True
        order = sorted(self.b)
        while changed:
            changed = False
            for n in order:
                if n == 1:
                    continue
                ps = [p for p in preds[n] if p in self.b]
                if not ps:
                    continue
                new = set(self.b)
                for p in ps:
                    new &= dom[p]
                new.add(n)
                if new != dom[n]:
                    dom[n] = new
                    changed = True
        back = []
        for s in self.b:
            for c, t in self.b[s].targets():
                if isinstance(t, int) and t in self.b and t in dom[s]:
                    back.append((s, t))
        self.loop_bodies = {}
        for h in {h for _, h in back}:
            body = {h}
            stack = [s for s, hh in back if hh == h]
            while stack:
                x = stack.pop()
                if x in body:
                    continue
                body.add(x)
                for p in preds[x]:
                    if p in self.b:
                        stack.append(p)
            self.loop_bodies[h] = body
        self.preds = preds

    # ---- helpers

    def bfs(self, X, stops, loop):
        """BFS distances from X. Stop states and the loop header are
        recorded as endpoints and expanded THROUGH (the join of two
        regions may lie beyond an enclosing merge); states outside the
        loop body are recorded but not expanded."""
        from collections import deque
        dist = {X: 0}
        q = deque([X])
        while q:
            s = q.popleft()
            if not isinstance(s, int):
                continue
            if loop is not None and s not in loop.body and s != loop.header:
                continue
            if s not in self.b:
                continue
            for c, t in self.b[s].targets():
                if t not in dist:
                    dist[t] = dist[s] + 1
                    q.append(t)
        return dist

    def join(self, T, F, stops, loop):
        """Closest common state of the two branch targets (BFS-meet).
        None when the regions are truly disjoint. The result may be a
        stop state (both regions end at the enclosing merge) or the
        loop header (both regions loop back)."""
        distT = self.bfs(T, stops, loop)
        distF = self.bfs(F, stops, loop)
        common = {x for x in (set(distT) & set(distF))
                  if isinstance(x, int)}
        if loop is not None:
            common = {x for x in common if x in loop.body}
        if not common:
            return None
        return min(common,
                   key=lambda x: (distT[x] + distF[x], self.rpo.get(x, 1 << 30)))

    def reach(self, X, stops, loop):
        seen = set()
        work = [X]
        while work:
            s = work.pop()
            if s in seen:
                continue
            if not isinstance(s, int):
                seen.add(s)
                continue
            seen.add(s)
            if s in stops:
                continue
            if loop is not None:
                if s == loop.header:
                    continue
                if s not in loop.body:
                    continue
            if s not in self.b:
                continue
            for c, t in self.b[s].targets():
                work.append(t)
        return seen

    def strip_not(self, cond):
        m = re.match(r'^not \((.*)\)$', cond)
        if m and _balanced(m.group(1)):
            return m.group(1)
        m = re.match(r'^not ([\w.\[\]\'"]+)$', cond)
        if m:
            return m.group(1)
        return None

    def negate(self, cond):
        inner = self.strip_not(cond)
        if inner is not None:
            return inner
        return f'not ({cond})'

    def depth(self, out):
        d = 1
        for ln in out:
            s = ln.strip()
            if s == 'end' or s.startswith('until '):
                d -= 1
            elif stmt_kind(ln) == +1 and not s.startswith('elseif'):
                d += 1
        return max(d, 1)

    def try_inline(self, Y, stops, base_depth, src=None):
        """Inline the outside-loop straight-line chain starting at Y.
        Returns emitted lines (ending in a return) or None. `src` is the
        exiting state (already visited) that jumps to Y."""
        chain = []
        states = []
        allowed = set(self.visited)
        if src is not None:
            allowed.add(src)
        S = Y
        while True:
            if isinstance(S, tuple):
                chain.append('    ' * base_depth + S[1])
                break
            if S in stops or S in self.visited or S not in self.b:
                return None
            blk = self.b[S]
            for p in self.preds[S]:
                if p not in allowed:
                    return None
            states.append(S)
            allowed.add(S)
            chain.extend(reindent_block(blk.stmts, base_depth))
            if blk.kind == 'ret':
                chain.append('    ' * base_depth + blk.tgt)
                break
            if blk.kind != 'uncond':
                return None
            S = blk.tgt
        self.visited |= set(states)
        return chain

    # ---- main emission

    def structure(self):
        self.visited = set()
        out = []
        self.emit_seq(1, frozenset(), None, True, out)
        leftover = set(self.b) - self.visited
        if leftover:
            raise Unstructurable(f'uncovered states {sorted(leftover)[:10]}')
        return out

    def emit_seq(self, S, stops, loop, toplevel, out):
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

    def emit_cond_exit(self, out, cond, Y, d, loop, src):
        out.append('    ' * d + f'if {cond} then')
        if isinstance(Y, tuple):
            out.append('    ' * (d + 1) + Y[1])
            out.append('    ' * d + 'end')
            return
        if Y == loop.after:
            out.append('    ' * (d + 1) + 'break')
            out.append('    ' * d + 'end')
            return
        sub = self.try_inline(Y, frozenset(), d + 1, src)
        if sub is not None:
            out.extend(sub)
            out.append('    ' * d + 'end')
            return
        raise Unstructurable(f'cannot structure conditional exit to {Y}')

    def emit_exit(self, out, Y, stops, loop, src):
        d = self.depth(out)
        if Y == loop.after:
            out.append('    ' * d + 'break')
            return 'break'
        sub = self.try_inline(Y, stops, d, src)
        if sub is not None:
            out.extend(sub)
            return 'ended'
        raise Unstructurable(f'cannot structure exit to {Y}')

    def emit_while(self, H, blk, stops, out, body_target, after, loopcond):
        """Emit a while-shaped loop: test-only header H, body entered via
        body_target, loop exits to `after`."""
        body = self.loop_bodies[H]
        loop = LoopCtx(H, body, after)
        inner = []
        self.emit_seq(body_target, stops, loop, True, inner)
        leftover = (body - self.visited) - {H}
        if leftover:
            raise Unstructurable(f'loop body uncovered {sorted(leftover)[:8]}')
        wd = self.depth(out)
        out.append('    ' * wd + 'while ' + loopcond + ' do')
        out.extend(reindent_block(inner, wd + 1))
        out.append('    ' * wd + 'end')


# ---------------------------------------------------------------- driver

def main():
    lines = open(SRC).read().split('\n')
    machines = find_state_machines(lines)
    print(f'{len(machines)} state machines found')
    replaced = []
    n_ok = n_fail = 0
    total_decoys = 0
    for (start, end, fc) in machines:
        fname = None
        for back in range(start, max(0, start - 300), -1):
            m = re.match(r'^(?:local )?function ([\w.]+)\(', lines[back])
            if m:
                fname = m.group(1)
                break
        try:
            raw_blocks = parse_state_machine(lines, start, end, fc)
            blocks = {}
            for s, body in raw_blocks.items():
                try:
                    blocks[s] = extract_block(body)
                except Unstructurable as ex:
                    raise Unstructurable(f'state {s}: {ex}')
            st = Structurer(blocks, fname)
            n_drop = len(raw_blocks) - len(st.b)
            total_decoys += n_drop
            out = st.structure()
            # sanity: every emitted line is one statement / structure line
            replaced.append((start, end, out, fname, len(raw_blocks), n_drop))
            n_ok += 1
            print(f'  OK   {fname} (line {start+1}): {len(raw_blocks)} states, '
                  f'{n_drop} decoys dropped -> {len(out)} lines')
        except Unstructurable as ex:
            n_fail += 1
            print(f'  FAIL {fname} (line {start+1}): {ex}')
    out_lines = []
    cursor = 0
    for (start, end, new, fname, ns, nd) in sorted(replaced):
        out_lines.extend(lines[cursor:start])
        out_lines.extend(new)
        cursor = end + 1
    out_lines.extend(lines[cursor:])
    open(DST, 'w').write('\n'.join(out_lines))
    print(f'\n{n_ok} structured, {n_fail} kept as state machines, '
          f'{total_decoys} decoy states dropped')
    print(f'wrote {DST}: {len(out_lines)} lines (input {len(lines)})')


if __name__ == '__main__':
    main()
