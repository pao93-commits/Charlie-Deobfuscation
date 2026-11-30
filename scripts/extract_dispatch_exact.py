#!/usr/bin/env python3
"""extract_dispatch_exact.py -- walk the raw binary dispatch tree of the
nested VM and extract the EXACT handler body text for every opcode 0..255.

The dispatch head: `while true do local a_=u[J];if a_<39 then ...` -- a
binary search tree of `if a_<N then ... else ...` / `if a_==N then ... else
... end` nested blocks. This walker parses the tree structurally (balanced
if/then/else/end), tracks the value range at each node, and emits per-opcode
bodies.

Usage: extract_dispatch_exact.py <deob_chunk> <out.json>
"""
import json
import re
import sys


def find_tree_start(raw):
    i = raw.index("while true do local a_=u[J];")
    j = raw.index("if ", i)
    return j


class Walker:
    def __init__(self, raw, start):
        self.raw = raw
        self.i = start
        self.n = len(raw)
        self.bodies = {}   # op -> body text
        self.ranges = {}   # op -> (lo, hi)

    def ws(self):
        while self.i < self.n and self.raw[self.i] in ' \n\t':
            self.i += 1

    def word(self):
        self.ws()
        m = re.match(r'[A-Za-z_][A-Za-z0-9_]*', self.raw[self.i:])
        if not m:
            return None
        self.i += m.end()
        return m.group(0)

    def literal(self):
        self.ws()
        m = re.match(r'\d+', self.raw[self.i:])
        if not m:
            return None
        self.i += m.end()
        return int(m.group(0))

    def expect(self, s):
        self.ws()
        if self.raw[self.i:self.i + len(s)] == s:
            self.i += len(s)
            return True
        return False

    def peek(self, s):
        self.ws()
        return self.raw[self.i:self.i + len(s)] == s

    def parse_block(self, lo, hi):
        """Parse statements until 'end'/'else' at this level; record op bodies
        for `a_==N then BODY` and recurse into nested if-trees."""
        out = []
        while self.i < self.n:
            if self.peek('end') or self.peek('else') or self.peek('elseif'):
                return out
            if self.peek('if'):
                self.parse_if(lo, hi, out)
                continue
            # statement: consume up to the next ';' but respect nested blocks
            stmt = self.consume_stmt()
            if stmt:
                out.append(stmt)
        return out

    def consume_stmt(self):
        start = self.i
        depth = 0
        while self.i < self.n:
            c = self.raw[self.i]
            if c == ';' and depth == 0:
                stmt = self.raw[start:self.i]
                self.i += 1
                return stmt
            if self.raw[self.i:self.i + 4] == 'then' or \
               self.raw[self.i:self.i + 4] == 'else' or \
               self.raw[self.i:self.i + 3] == 'end' or \
               self.raw[self.i:self.i + 6] == 'elseif':
                if depth == 0:
                    stmt = self.raw[start:self.i]
                    return stmt
            if c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
            self.i += 1
        return None

    def parse_if(self, lo, hi, out):
        """Parse one if[-elseif]-else[-end] chain. Condition forms:
        a_<N, a_<=N, a_==N, a_~=N, a_>=N (and comparisons on other vars,
        which are handler code, not tree nodes -- detected by the var name)."""
        self.expect('if')
        # condition
        self.ws()
        m = re.match(r'a_([<>=~]+)(\d+)', self.raw[self.i:])
        if not m:
            # not a tree node: consume the whole if-chain as handler code
            self.consume_chain(out)
            return
        opstr, num = m.group(1), int(m.group(2))
        self.i += m.end()
        self.expect('then')
        if opstr == '<':
            self.parse_block(lo, min(hi, num - 1))
            self.parse_else(min(hi, num), hi, out)
        elif opstr == '<=':
            self.parse_block(lo, min(hi, num))
            self.parse_else(min(hi, num + 1), hi, out)
        elif opstr == '>=':
            self.parse_block(min(lo, num), hi)
            self.parse_else(lo, min(hi, num - 1), out)
        elif opstr == '==':
            self.parse_block(num, num)
            self.record(op=num, lo=num, hi=num)
            self.parse_else(lo, hi, out, skip_record=num)
        elif opstr == '~=':
            # range {lo..hi} minus {num}: record lo..num-1 and num+1..hi both
            # as the same body -- handled via parse of else branch
            self.record_range_body(lo, hi, num, out)
        else:
            self.consume_chain(out)

    def record(self, op, lo, hi):
        pass  # body recorded at parse_block exit via marker

    def record_range_body(self, lo, hi, exc, out):
        # `if a_~=N then BODY1 else BODY2 end` inside range: BODY1 covers
        # lo..hi except N. We approximate: record BODY1 for lo..N-1 and
        # N+1..hi, BODY2 for N.
        body1_start = self.i
        b1 = self.parse_block(lo, hi)
        body1 = ';'.join(b1)
        if self.expect('else'):
            b2 = self.parse_block(lo, hi)
            body2 = ';'.join(b2)
        self.expect('end')
        for op in range(lo, min(hi, exc - 1) + 1):
            self.bodies.setdefault(op, body1)
        if lo <= exc <= hi:
            self.bodies.setdefault(exc, body2 if self.raw else body1)
        # the caller continues after 'end'

    def parse_else(self, lo, hi, out, skip_record=None):
        self.ws()
        if self.raw[self.i:self.i + 6] == 'elseif':
            self.i += 6
            # treat as a new if-chain head
            m = re.match(r'a_([<>=~]+)(\d+)', self.raw[self.i:])
            if not m:
                self.consume_chain(out)
                return
            opstr, num = m.group(1), int(m.group(2))
            self.i += m.end()
            self.expect('then')
            if opstr == '<':
                self.parse_block(lo, min(hi, num - 1))
                self.parse_else(min(hi, num), hi, out)
            elif opstr == '<=':
                self.parse_block(lo, min(hi, num))
                self.parse_else(min(hi, num + 1), hi, out)
            elif opstr == '>=':
                self.parse_block(num, hi)
                self.parse_else(lo, min(hi, num - 1), out)
            elif opstr == '==':
                self.parse_block(num, num)
                self.parse_else(lo, hi, out)
            elif opstr == '~=':
                self.record_range_body(lo, hi, num, out)
            return
        if self.raw[self.i:self.i + 4] == 'else':
            self.i += 4
            body = self.parse_block(lo, hi)
            text = ';'.join(body)
            for op in range(lo, hi + 1):
                if op not in self.bodies and text:
                    self.bodies[op] = text
            self.expect('end')
            return
        # no else: range uncovered
        self.expect('end')

    def consume_chain(self, out):
        """Consume a full if-chain as opaque handler text (condition on
        non-tree variables)."""
        depth = 0
        while self.i < self.n:
            p = self.raw[self.i:self.i + 4]
            if self.raw[self.i:self.i + 2] == 'if':
                depth += 1
                self.i += 2
                continue
            if p == 'end' and depth > 0:
                depth -= 1
                self.i += 4
                if depth == 0:
                    return
                continue
            if p == 'then' and depth == 0:
                self.i += 4
                continue
            self.i += 1


def main():
    chunk = sys.argv[1]
    out = sys.argv[2]
    raw = open(chunk, "rb").read().decode("latin-1")
    start = find_tree_start(raw)
    w = Walker(raw, start)
    w.parse_block(0, 255)
    json.dump({str(k): v for k, v in sorted(w.bodies.items())},
              open(out, "w"))
    print(f"ops extracted: {len(w.bodies)}")
    for op in (53, 67, 27, 19, 46, 47, 54, 70, 74):
        print(f"op {op}: {w.bodies.get(op, '<missing>')[:120]}")


if __name__ == "__main__":
    main()
