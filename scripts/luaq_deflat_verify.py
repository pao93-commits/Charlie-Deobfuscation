#!/usr/bin/env python3
"""Rigorous verification of the CFF inversion: bisimulation equivalence.

For every state machine in renamed.luau we build two labeled transition
systems over the SAME statement language:

  side A  the original dispatcher semantics: per reachable state, the
          statement chain + the transition (uncond edge / branch test /
          return). Genuine nested control statements inside a state body
          are parsed with the same structural parser as side B.

  side B  the deflattened function body parsed back into structured IR
          (stmt / if / while / break / continue / return) and lowered to
          the same node/edge shape.

Two systems are equivalent when there is a bisimulation relating their
entries: statement nodes must carry identical text, test nodes must ask
the same condition (textually, or negated with swapped edges), and all
successors must be related. Cycles are handled co-inductively.

This proves the inversion preserved the exact control-flow semantics of
every function -- not just the ones the execution driver reaches.
"""
import re
import sys

sys.path.insert(0, 'scripts')
from luaq_deflatten import (find_state_machines, parse_state_machine,
                            extract_block, Structurer, Unstructurable,
                            stmt_kind, SRC, DST)

RE_IF = re.compile(r'^if (.*?) then\s*$')
RE_WHILE = re.compile(r'^while (.*?) do\s*$')


def negate_text(c):
    m = re.match(r'^not \((.*)\)$', c)
    if m:
        return m.group(1)
    m = re.match(r'^not ([\w.\[\]\'"]+)$', c)
    if m:
        return m.group(1)
    return f'not ({c})'


# ------------------------------------------------------------- IR parsing

def parse_items(lines):
    """Structured-statement IR from a list of stripped source lines."""
    items = []
    stack = []            # ('if', then_items, else_items|None, cond) | ('while', body, cond)
    for ln in lines:
        s = ln.strip()
        if not s:
            continue
        m = RE_WHILE.match(s)
        if m:
            stack.append(['while', m.group(1), []])
            continue
        m = RE_IF.match(s)
        if m:
            stack.append(['if', m.group(1), [], None])
            continue
        if s == 'else':
            top = stack[-1]
            top[3] = []
            continue
        if s == 'end':
            top = stack.pop()
            if top[0] == 'while':
                item = ('while', top[1], top[2])
            else:
                item = ('if', top[1], top[2], top[3])
            if stack:
                stack[-1][2].append(item)
            else:
                items.append(item)
            continue
        if s == 'break':
            item = ('break',)
        elif s == 'continue':
            item = ('continue',)
        elif s.startswith('return'):
            item = ('return', s)
        else:
            item = ('stmt', s)
        if stack:
            top = stack[-1]
            if top[0] == 'if' and top[3] is not None:
                top[3].append(item)
            else:
                top[2].append(item)
        else:
            items.append(item)
    assert not stack, f'unbalanced parse: {stack}'
    return items


# ------------------------------------------------------------- node graph

class Node:
    __slots__ = ('kind', 'label', 'succ')

    def __init__(self, kind, label=None):
        self.kind = kind        # 'stmt' | 'test' | 'end'
        self.label = label      # stmt text / condition text
        self.succ = []          # for stmt: [next]; test: [cond_edge, fall_edge]


class Builder:
    def __init__(self):
        self.nodes = []

    def new(self, kind, label=None):
        n = Node(kind, label)
        self.nodes.append(n)
        return n

    def build_items(self, items, nxt, loop=None):
        """Returns the entry node for `items`; exits connect to nxt.
        loop = (test_node, after_node) for break/continue."""
        entries = []
        cur_next = nxt
        chain = []          # list of (node, [targets])
        for it in reversed(items):
            cur_next = self.build_item(it, cur_next, loop)
        return cur_next

    def build_item(self, it, nxt, loop):
        k = it[0]
        if k == 'stmt':
            n = self.new('stmt', it[1])
            n.succ = [nxt]
            return n
        if k == 'return':
            n = self.new('stmt', it[1])
            e = self.new('end')
            n.succ = [e]
            return n
        if k == 'break':
            return loop[1]         # edge straight to after-loop
        if k == 'continue':
            return loop[0]         # edge to the loop test
        if k == 'if':
            _, cond, then_i, else_i = it
            after = nxt
            t_entry = self.build_items(then_i, after, loop) if then_i else after
            f_entry = self.build_items(else_i, after, loop) if else_i else after
            t = self.new('test', cond)
            t.succ = [t_entry, f_entry]
            return t
        if k == 'while':
            _, cond, body = it
            t = self.new('test', cond)
            b_entry = self.build_items(body, t, (t, nxt)) if body else t
            t.succ = [b_entry, nxt]
            return t
        raise ValueError(k)


def build_side_b(fn_lines):
    """Function body lines (deflattened) -> entry node."""
    b = Builder()
    return b, b.build_items(parse_items(fn_lines), b.new('end'))


def build_side_a(machine_blocks, live):
    """Dispatcher semantics -> entry node (state 1). Each state's entry
    is a transparent goto node so cyclic references stay valid."""
    b = Builder()
    entries = {}

    def state_entry(S):
        if isinstance(S, tuple):
            # ('ret', line): return statement then end
            n = b.new('stmt', S[1])
            n.succ = [b.new('end')]
            return n
        if S in entries:
            return entries[S]
        g = b.new('goto')
        entries[S] = g
        blk = machine_blocks[S]
        items = parse_items(blk.stmts)
        if blk.kind == 'ret':
            head = b.build_items(items + [('return', blk.tgt)], None)
        elif blk.kind == 'uncond':
            head = b.build_items(items, state_entry(blk.tgt))
        else:
            t_entry = state_entry(blk.tgt)
            f_entry = state_entry(blk.fall)
            t = b.new('test', blk.cond)
            t.succ = [t_entry, f_entry]
            head = b.build_items(items, t)
        g.succ = [head]
        return g

    return b, state_entry(1)


# ------------------------------------------------------------- bisimulation

class Bisim:
    def __init__(self):
        self.ok = set()
        self.bad = set()
        self.stack = set()

    def check(self, a, bnode):
        key = (id(a), id(bnode))
        if key in self.ok or key in self.stack:
            return True
        if key in self.bad:
            return False
        self.stack.add(key)
        res = self._check(a, bnode)
        self.stack.discard(key)
        (self.ok if res else self.bad).add(key)
        return res

    def _check(self, a, b):
        while a.kind == 'goto':
            a = a.succ[0]
        if a.kind != b.kind:
            return False
        if a.kind == 'end':
            return True
        if a.kind == 'stmt':
            if a.label != b.label:
                return False
            return self.check(a.succ[0], b.succ[0])
        # test nodes
        if a.label == b.label:
            return (self.check(a.succ[0], b.succ[0]) and
                    self.check(a.succ[1], b.succ[1]))
        # negated condition with swapped edges
        if negate_text(a.label) == b.label or negate_text(b.label) == a.label:
            return (self.check(a.succ[0], b.succ[1]) and
                    self.check(a.succ[1], b.succ[0]))
        return False


# ------------------------------------------------------------- driver

def extract_function(lines, name):
    """Return the body statement lines of `function name(...)`."""
    start = None
    for i, ln in enumerate(lines):
        if re.match(rf'^(?:local )?function {re.escape(name)}\(', ln):
            start = i + 1
            break
    assert start is not None, name
    depth = 0
    body = []
    for ln in lines[start:]:
        s = ln.strip()
        if s == 'end' and depth == 0:
            return body
        body.append(s)
        k = stmt_kind('    ' + s)
        if k == +1:
            depth += 1
        elif k == -1:
            depth -= 1
    raise ValueError(f'function {name} end not found')


def main():
    flat = open(SRC).read().split('\n')
    defl = open(DST).read().split('\n')
    machines = find_state_machines(flat)
    print(f'verifying {len(machines)} machines by bisimulation')
    n_ok = n_fail = 0
    for (start, end, fc) in machines:
        fname = None
        fstart = None
        for back in range(start, max(0, start - 300), -1):
            m = re.match(r'^(?:local )?function ([\w.]+)\(', flat[back])
            if m:
                fname = m.group(1)
                fstart = back
                break
        raw = parse_state_machine(flat, start, end, fc)
        blocks = {}
        for s, body in raw.items():
            blocks[s] = extract_block(body)
        st = Structurer(blocks, fname)
        live_blocks = st.b          # decoys dropped
        _, a_entry = build_side_a(live_blocks, set(live_blocks))
        # side B: the function's body minus the unchanged pre-machine prefix
        prefix = [x.strip() for x in flat[fstart + 1:start] if x.strip()]
        fn_body = extract_function(defl, fname)
        assert fn_body[:len(prefix)] == prefix, \
            f'{fname}: prefix mismatch\n{fn_body[:len(prefix)]}\n{prefix}'
        emitted = fn_body[len(prefix):]
        _, b_entry = build_side_b(emitted)
        bis = Bisim()
        if bis.check(a_entry, b_entry):
            n_ok += 1
            print(f'  BISIM OK   {fname}: {len(live_blocks)} states equivalent')
        else:
            n_fail += 1
            print(f'  BISIM FAIL {fname}')
    print(f'\n{n_ok} equivalent, {n_fail} failures')
    return 0 if n_fail == 0 else 1


if __name__ == '__main__':
    sys.exit(main())
