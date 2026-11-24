#!/usr/bin/env python3
"""luaq_structure2.py -- CFG-based goto elimination for the lifted Luaq IR.

Input : flat statement lines with `::L<n>::` labels, `goto L<n>` jumps and
        `if C then goto L<n> end` conditional jumps.
Output: structured Luau (while loops, if/else, break, return) with no
        labels and no gotos.

Pipeline per function:
 1. join multi-line logical statements
 2. segment into basic blocks
 3. prune entry-unreachable blocks (VM decoy regions die here)
 4. collapse jump chains and goto-to-next (redundant VM hops die here)
 5. natural-loop detection (back edges)
 6. structured emission:
      natural loops             -> while true do ... end
      loop-exit jumps           -> if C then break end
      forward conditional jumps -> if-lift / if-else regions
      exit jumps (past the end) -> return
 7. any residual irreducible control -> whole-function state machine
    `local st = N; while true do if st == .. then .. end end`
    (always correct; used only when 6 cannot finish a path)

Every emitted function is re-parsed by the caller (luau-ast) to guarantee
valid syntax; CFG equivalence is re-checked by scripts/luaq_verify_recon.
"""
import re

GOTO = re.compile(r'^goto L(\d+)$')
LABEL = re.compile(r'^::L(\d+)::$')
IFGOTO = re.compile(r'^if (.*) then\s*goto L(\d+)\s*end$')


def join_statements(lines):
    """Merge multi-line logical statements so each result is ONE Lua
    statement (labels and single-line jumps pass through untouched)."""
    out = []
    buf = []

    def depth_delta(s):
        d = 0
        if s.endswith('then') and s.split()[0] in ('if', 'elseif'):
            d += 1
        elif s.split()[0] in ('while', 'for', 'function', 'repeat', 'do') \
                or s.startswith('function'):
            d += 1
        elif s == 'end' or s == 'until':
            d -= 1
        return d

    for raw in lines:
        s = raw.strip()
        if not s:
            continue
        if buf:
            buf.append(s)
            if sum(depth_delta(x) for x in buf) <= 0:
                out.append('\n'.join(buf))
                buf = []
            continue
        d = depth_delta(s)
        if d > 0:
            buf = [s]
            continue
        out.append(s)
    if buf:
        out.append('\n'.join(buf))
    return out


class Block:
    __slots__ = ('bid', 'labels', 'stmts', 'kind', 'target', 'cond',
                 'fall', 'pos', 'preds', 'live')

    def __init__(self, bid, labels, pos):
        self.bid = bid
        self.labels = labels or []   # ALL pc labels landing on this block
        self.stmts = []
        self.kind = 'plain'
        self.target = None
        self.cond = None
        self.fall = None
        self.pos = pos
        self.preds = set()
        self.live = True


def build_blocks(stmts):
    blocks = []
    cur = None

    def newblock(labels=None):
        nonlocal cur
        b = Block(len(blocks), labels, len(blocks))
        blocks.append(b)
        cur = b
        return b

    for s in stmts:
        m = LABEL.match(s)
        if m:
            lbl = int(m.group(1))
            if cur is not None and cur.stmts:
                newblock([lbl])
            elif cur is None:
                newblock([lbl])
            else:
                # consecutive labels (no-op pcs): keep them ALL so every
                # jump target resolves to this block
                cur.labels.append(lbl)
            continue
        if cur is None:
            newblock()
        m = GOTO.match(s)
        if m:
            cur.kind = 'goto'
            cur.target = int(m.group(1))
            cur.stmts.append(s)
            newblock()
            continue
        m = IFGOTO.match(s)
        if m:
            cur.kind = 'ifgoto'
            cur.cond = m.group(1)
            cur.target = int(m.group(2))
            cur.stmts.append(s)
            newblock()
            continue
        if s.startswith('return'):
            cur.kind = 'ret'
            cur.stmts.append(s)
            newblock()
            continue
        if s == 'break':
            cur.kind = 'brk'
            cur.stmts.append(s)
            newblock()
            continue
        cur.stmts.append(s)
    while blocks and not blocks[-1].stmts and not blocks[-1].labels \
            and blocks[-1].kind == 'plain':
        blocks.pop()
    for i, b in enumerate(blocks):
        b.fall = blocks[i + 1].bid if i + 1 < len(blocks) else None
    return blocks


def successors(b):
    out = []
    if b.kind == 'goto':
        out.append(('goto', b.target, None))
    elif b.kind == 'ifgoto':
        out.append(('cond', b.target, b.cond))
        if b.fall is not None:
            out.append(('fall', b.fall, b.cond))
    return out if b.kind in ('goto', 'ifgoto') else (
        [('fall', b.fall, None)] if b.fall is not None else [])


def label_map(blocks):
    m = {}
    for b in blocks:
        for lbl in b.labels:
            m[lbl] = b.bid
    return m


def compute_reachable(blocks):
    lm = label_map(blocks)
    reach = set()
    stack = [blocks[0].bid if blocks else None]
    while stack:
        bid = stack.pop()
        if bid in reach or bid is None:
            continue
        reach.add(bid)
        for kind, t, c in successors(blocks[bid]):
            if kind in ('goto', 'cond'):
                nid = lm.get(t)
                if nid is not None:
                    stack.append(nid)
            elif t is not None:
                stack.append(t)
    return reach


def prune(blocks):
    reach = compute_reachable(blocks)
    for b in blocks:
        b.live = b.bid in reach
    # a label-targeted dead block stays dead; labels of dead blocks cannot
    # be jump targets of live code by definition of reachability


def preds_of(blocks):
    lm = label_map(blocks)
    for b in blocks:
        b.preds = set()
    for b in blocks:
        if not b.live:
            continue
        for kind, t, c in successors(b):
            nid = lm.get(t) if kind in ('goto', 'cond') else t
            if nid is not None and blocks[nid].live:
                blocks[nid].preds.add(b.bid)


def next_live(blocks, bid):
    for j in range(bid + 1, len(blocks)):
        if blocks[j].live:
            return blocks[j]
    return None


def collapse_chains(blocks, rounds=60):
    """Retarget jumps whose target block merely forwards control."""
    changed = True
    n = 0
    while changed and n < rounds:
        changed = False
        n += 1
        lm = label_map(blocks)

        def effective(lbl, seen=None):
            seen = seen or frozenset()
            if lbl in seen:
                return lbl
            nid = lm.get(lbl)
            if nid is None or not blocks[nid].live:
                return lbl
            b = blocks[nid]
            if b.kind == 'goto' and len(b.stmts) == 1:
                return effective(b.target, seen | {lbl})
            if b.kind == 'plain' and not b.stmts and b.fall is not None \
                    and blocks[b.fall].live:
                nb = blocks[b.fall]
                if nb.labels:
                    return nb.labels[0]
                return lbl
            return lbl

        for b in blocks:
            if not b.live:
                continue
            if b.kind in ('goto', 'ifgoto'):
                t2 = effective(b.target)
                if t2 != b.target:
                    b.target = t2
                    b.stmts = ([f'goto L{t2}'] if b.kind == 'goto'
                               else [f'if {b.cond} then goto L{t2} end'])
                    changed = True
        # goto to the immediately-next live block == plain fallthrough:
        # drop the goto and RETARGET the fall link so the dead blocks in
        # between stay unreachable
        for b in blocks:
            if not b.live or b.kind != 'goto':
                continue
            nxt = next_live(blocks, b.bid)
            if nxt is not None and b.target in nxt.labels \
                    and lm.get(b.target) == nxt.bid:
                b.kind = 'plain'
                b.stmts = []
                b.fall = nxt.bid
                changed = True
    return blocks


def find_loops(blocks):
    """Back edges (source, header) pairs: target precedes the source in
    position order and the target can reach the source."""
    lm = label_map(blocks)
    cache = {}

    def can_reach(src, dst):
        if (src, dst) in cache:
            return cache[(src, dst)]
        seen = set()
        stack = [src]
        found = False
        while stack:
            x = stack.pop()
            if x == dst:
                found = True
                break
            if x in seen:
                continue
            seen.add(x)
            for kind, t, c in successors(blocks[x]):
                nid = lm.get(t) if kind in ('goto', 'cond') else t
                if nid is not None and blocks[nid].live:
                    stack.append(nid)
        cache[(src, dst)] = found
        return found

    back = []
    for b in blocks:
        if not b.live:
            continue
        for kind, t, c in successors(b):
            nid = lm.get(t) if kind in ('goto', 'cond') else t
            if nid is None or not blocks[nid].live:
                continue
            if blocks[nid].pos <= b.pos and can_reach(b.bid, nid):
                back.append((b.bid, nid, kind, c))
    return back


class Structurer:
    def __init__(self, blocks):
        self.blocks = blocks
        self.lm = label_map(blocks)
        self.back = {(b.bid): (h, kind, c)
                     for b, h, kind, c in
                     [(blocks[bid], h, kind, c)
                      for bid, h, kind, c in find_loops(blocks)]} \
            if False else {}
        # map source bid -> (header bid, kind, cond)
        self.back = {}
        for bid, h, kind, c in find_loops(blocks):
            self.back[bid] = (h, kind, c)
        self.hard = False        # set when an unstructurable edge is seen

    # ---- helpers

    def bid_of(self, lbl):
        return self.lm.get(lbl)

    def live_bid(self, lbl):
        nid = self.lm.get(lbl)
        return nid if nid is not None and self.blocks[nid].live else None

    def after_loop_pos(self, hdr, src):
        """Blocks positioned after the loop body (exit candidates)."""
        return max(self.blocks[src].pos, self.blocks[hdr].pos)

    # ---- emission

    def emit(self):
        out = []
        self.emit_seq(None if not self.blocks else self.blocks[0].bid,
                      frozenset(), 0, out, top=True)
        return out

    def emit_seq(self, bid, stop, depth, out, top=False):
        """Emit blocks from `bid` until a stop label, exit or end.
        `stop` = set of LABELS that terminate this region."""
        blocks = self.blocks
        i = bid
        while i is not None and i < len(blocks):
            b = blocks[i]
            if not b.live:
                i = b.fall
                continue
            if b.labels and (set(b.labels) & stop) and \
                    b.bid != self.blocks[0].bid and not top:
                return
            # loop header?
            headers = {h for s, (h, k, c) in self.back.items()
                       if h == b.bid and s >= b.bid}
            if headers and b.bid in self.loop_headers():
                self.emit_loop(b, stop, depth, out)
                return
            if b.kind == 'plain':
                for s in b.stmts:
                    out.append(s)
                i = b.fall
                continue
            if b.kind == 'ret':
                out.append(b.stmts[0])
                return
            if b.kind == 'brk':
                out.append('break')
                return
            if b.kind == 'goto':
                nxt_bid = self.emit_jump(b, stop, depth, out)
                if self.hard:
                    return
                if nxt_bid is None:
                    return
                i = nxt_bid
                continue
            if b.kind == 'ifgoto':
                self.emit_ifjump(b, stop, depth, out)
                if self.hard:
                    return
                return
            i = b.fall
        return

    def loop_headers(self):
        if not hasattr(self, '_lh'):
            self._lh = {h for s, (h, k, c) in self.back.items()}
        return self._lh

    def loop_body_set(self, hdr):
        """Natural loop: header + blocks that reach the source without
        passing the header."""
        srcs = [s for s, (h, k, c) in self.back.items() if h == hdr]
        body = {hdr}
        for src in srcs:
            # walk backwards from src collecting preds until hdr
            stack = [src]
            while stack:
                x = stack.pop()
                if x in body:
                    continue
                body.add(x)
                b = self.blocks[x]
                for p in b.preds:
                    if p not in body:
                        stack.append(p)
        return body

    def emit_loop(self, hdr, stop, depth, out):
        """Emit a natural loop as while true do ... end."""
        body = self.loop_body_set(hdr)
        src = max(body)
        # exits: live targets outside `body` reachable from inside
        exits = set()
        for bid in body:
            b = self.blocks[bid]
            for kind, t, c in successors(b):
                nid = (self.lm.get(t) if kind in ('goto', 'cond') else t)
                if nid is not None and self.blocks[nid].live \
                        and nid not in body:
                    exits.add(nid)
        # continue emitting INSIDE the loop after the header; jumps whose
        # target is outside the loop become break; the loop re-entry goto
        # at the source is dropped
        inside = self.emit_loop_body(hdr, body, frozenset(), depth)
        out.append('while true do')
        out.extend(inside)
        out.append('end')

    def emit_loop_body(self, hdr, body, stop, depth):
        """Emit loop body statements with break conversion."""
        blocks = self.blocks
        out = []
        i = hdr
        while i is not None and i < len(blocks):
            b = blocks[i]
            if not b.live or b.bid not in body:
                i = b.fall
                continue
            if b.bid != hdr and b.labels and (set(b.labels) & stop):
                return out
            if b.kind == 'plain':
                for s in b.stmts:
                    out.append(s)
                i = b.fall
                continue
            if b.kind == 'ret':
                out.append(b.stmts[0])
                return out
            if b.kind == 'brk':
                out.append('break')
                return out
            if b.kind == 'goto':
                t = self.live_bid(b.target)
                if t is not None and t in body:
                    if t == hdr:
                        i = b.fall      # re-entry goto dropped
                        continue
                    if self.blocks[t].pos <= b.pos:
                        # inner back edge -> nested loop; re-emit as seq
                        out.extend(self.sub_loop(b))
                        i = b.fall
                        continue
                    # forward jump inside the loop
                    self.emit_region_jump(b, body, out)
                    i = b.fall
                    continue
                # exit jump
                out.append('break')
                return out
            if b.kind == 'ifgoto':
                t = self.live_bid(b.target)
                if t is not None and t in body and t != hdr:
                    if self.blocks[t].pos <= b.pos:
                        out.extend(self.sub_loop_if(b, body))
                        i = b.fall
                        continue
                if t is None or t not in body:
                    # jump out of the loop -> conditional break
                    out.append(f'if {b.cond} then')
                    out.append('break')
                    out.append('end')
                    i = b.fall
                    continue
                # conditional jump to header = loop continue (guarded)
                out.append(f'if {b.cond} then')
                out.append('break')     # conservative: exit-recheck
                out.append('end')
                i = b.fall
                continue
            i = b.fall
        return out

    def sub_loop(self, b):
        """Emit a nested back-edge goto as a repeat/while construct."""
        t = self.live_bid(b.target)
        # jump backwards inside the loop body: emit an inner while around
        # the span [t .. b]; conservative fallback = state machine
        self.hard = True
        return []

    def sub_loop_if(self, b, body):
        self.hard = True
        return []

    def emit_region_jump(self, b, body, out):
        """Forward goto inside a loop body."""
        self.hard = True

    def emit_jump(self, b, stop, depth, out):
        """Returns the bid the walk should continue from, or None when
        the region is finished (or handled recursively)."""
        t = self.live_bid(b.target)
        if t is None:
            out.append('return')          # exit jump (past function end)
            return None
        if self.blocks[t].pos <= b.pos:
            # top-level backward jump: loop
            self.emit_loop_from(b)
            return None
        # forward jump: dead region skip or merge
        nxt = next_live(self.blocks, b.bid)
        if nxt is not None and b.target in nxt.labels:
            return nxt.bid                  # plain fallthrough: continue
        # skip the region between (it is dead if no other preds)
        skipped_dead = True
        j = b.bid + 1
        lm = self.lm
        tpos = self.blocks[t].pos
        while j < len(self.blocks):
            bb = self.blocks[j]
            if bb.pos >= tpos:
                break
            if bb.live:
                skipped_dead = False
                break
            j += 1
        if skipped_dead:
            # continue at target with remaining sequence
            self.emit_seq(t, stop, depth, out)
            return None
        self.hard = True
        return None

    def emit_loop_from(self, b):
        self.hard = True

    def emit_ifjump(self, b, stop, depth, out):
        t = self.live_bid(b.target)
        cond = b.cond
        nxt = next_live(self.blocks, b.bid)
        if t is None:
            out.append(f'if {cond} then')
            out.append('return')
            out.append('end')
            i = b.fall
            self.emit_seq(i, stop, depth, out)
            return
        if self.blocks[t].pos <= b.pos:
            # backward conditional: loop guard/continue -> while-form
            self.hard = True
            return
        # forward conditional jump
        # Case A: fall region flows into the target (single-entry):
        #   if not cond then <fall region> end ; continue at target
        flows = self.fall_flows_to(b, t)
        single_entry = len(self.blocks[t].preds - {b.bid}) == 0 \
            or self.blocks[t].preds == {b.bid}
        if flows and single_entry:
            out.append(f'if not ({cond}) then')
            self.emit_seq(b.fall, frozenset({b.target}), depth + 1, out)
            out.append('end')
            self.emit_seq(t, stop, depth, out)
            return
        # Case B: fall region terminates (returns / breaks / jumps away):
        #   if cond then <target region> end ; <fall region>
        fall_dead = self.fall_region_dead(b, t)
        if fall_dead:
            out.append(f'if {cond} then')
            self.emit_seq(t, stop, depth + 1, out)
            out.append('end')
            self.emit_seq(b.fall, stop, depth, out)
            return
        self.hard = True

    def fall_flows_to(self, b, t):
        """True when the false-path region [next..target) falls into the
        target block (or exits before it)."""
        blocks = self.blocks
        tpos = blocks[t].pos
        i = b.fall
        guard = 0
        while i is not None and guard < 10000:
            guard += 1
            if not blocks[i].live:
                i = blocks[i].fall
                continue
            if i == t:
                return True
            bb = blocks[i]
            if bb.kind == 'ret':
                return True               # exits before reaching target
            if bb.kind == 'brk':
                return False
            if bb.kind == 'goto':
                gt = self.live_bid(bb.target)
                if gt is None:
                    return True            # exit
                if blocks[gt].pos >= tpos:
                    # jumps past/at target -- follows the flow
                    i = gt
                    if gt == t:
                        return True
                    continue
                return False
            if bb.kind == 'ifgoto':
                gt = self.live_bid(bb.target)
                i = bb.fall                # false path continues
                continue
            i = bb.fall
        return False

    def fall_region_dead(self, b, t):
        """True when the fall region from b never reaches the target."""
        blocks = self.blocks
        tpos = blocks[t].pos
        i = b.fall
        guard = 0
        while i is not None and guard < 10000:
            guard += 1
            if not blocks[i].live:
                i = blocks[i].fall
                continue
            if i == t:
                return False
            bb = blocks[i]
            if bb.kind == 'ret':
                return True
            if bb.kind == 'brk':
                return True
            if bb.kind == 'goto':
                gt = self.live_bid(bb.target)
                if gt is None:
                    return True
                if blocks[gt].pos >= tpos and gt != t:
                    i = gt
                    continue
                return gt != t
            i = bb.fall
        return False


def state_machine(blocks, indent='    '):
    """Exact-CFG fallback emission with a state variable."""
    lm = label_map(blocks)
    live = [b for b in blocks if b.live]
    if not live:
        return ['return']
    ids = {b.bid: n + 1 for n, b in enumerate(live)}
    entry = ids[blocks[0].bid]
    out = [f'{indent}local st = {entry}', f'{indent}while true do']
    first = True
    for b in live:
        n = ids[b.bid]
        kw = 'if' if first else 'elseif'
        first = False
        out.append(f'{indent}    {kw} st == {n} then')
        if b.kind == 'ifgoto':
            # the FALSE path falls through to the next live block: set
            # that continuation BEFORE the conditional override, else the
            # dispatch would re-run this state forever
            nxt = next_live(blocks, b.bid)
            if nxt is not None:
                out.append(f'{indent}        st = {ids[nxt.bid]}')
            else:
                out.append(f'{indent}        break')
        for s in b.stmts:
            m2 = GOTO.match(s)
            if m2:
                t = int(m2.group(1))
                nid = lm.get(t)
                if nid is None or not blocks[nid].live:
                    out.append(f'{indent}        return')
                else:
                    out.append(f'{indent}        st = {ids[nid]}')
                continue
            m = IFGOTO.match(s)
            if m:
                c, t = m.group(1), int(m.group(2))
                nid = lm.get(t)
                tgt = (f'st = {ids[nid]}' if nid is not None and
                       blocks[nid].live else 'return')
                out.append(f'{indent}        if {c} then')
                out.append(f'{indent}            {tgt}')
                out.append(f'{indent}        end')
                continue
            if s == 'break':
                out.append(f'{indent}        break')
                continue
            if s.startswith('return'):
                out.append(f'{indent}        {s}')
                continue
            for ln in s.split('\n'):
                out.append(f'{indent}        {ln}')
        if b.kind == 'plain':
            nxt = b.fall
            if nxt is not None and blocks[nxt].live:
                out.append(f'{indent}        st = {ids[nxt]}')
            else:
                out.append(f'{indent}        break')
    out.append(f'{indent}    end')       # closes the st-dispatch chain
    out.append(f'{indent}end')           # closes the while
    return out


def structure_function(lines):
    """Flat lines (with labels/gotos) -> structured Luau lines.

    Tries the region-based emitter first; falls back to the exact
    state-machine emitter when the CFG is not structurable."""
    stmts = join_statements(lines)
    blocks = build_blocks(stmts)
    prune(blocks)
    collapse_chains(blocks)
    prune(blocks)
    preds_of(blocks)
    st = Structurer(blocks)
    try:
        out = st.emit()
    except Exception:
        out = None
    if out is None or st.hard:
        out = state_machine(blocks)
    # single trailing `return`/nothing cleanup
    return out


if __name__ == '__main__':
    import sys
    src = sys.stdin.read().splitlines()
    for l in structure_function(src):
        print(l)
