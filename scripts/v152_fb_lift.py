#!/usr/bin/env python3
"""v152_fb_lift.py -- DEVIRTUALIZE the v15.2 FAMILY B executed prefix
(5569e537fd1553ef first; the other family-B samples follow).

Inputs (ground-truth artifacts):
  <stem>_fbtrace.txt    __PB <n> <pc> <op> <tf> | X=.. S=.. T=.. R{n=..|rK=v|..}
  <stem>_fbopdump.txt   __OP <stash> <pc> I=.. z=.. w2=.. h=.. j=.. p=.. Y=..
  <stem>_fbL{1,2,3}.json  per-loop op -> arm text (byte-verified)

Output: <stem>_devirt.lua -- the executed prefix as readable Lua with real
operands/registers/constants, decryptor steps annotated, jumps resolved
against the actual control flow (the trace's own next-pc).
"""
import json
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, 'work', 'trackb', 'v152')


def parse_val(s):
    """Decode the probe's __val encoding."""
    if s.startswith('s') and ':' in s:
        n, _, rest = s.partition(':')
        n = int(n[1:])
        if rest.endswith('..TRUNC'):
            rest = rest[:-7]
        out = []
        i = 0
        while i < len(rest):
            c = rest[i]
            if c == '\\' and i + 3 < len(rest) and rest[i + 1] == 'x':
                out.append(chr(int(rest[i + 2:i + 4], 16)))
                i += 4
            else:
                out.append(c)
                i += 1
        v = ''.join(out)
        return v if len(v) == n else v + ('' if len(v) >= n else '?')
    if s in ('true', 'false'):
        return s == 'true'
    if s == 'fn':
        return '<function>'
    if s.startswith('t') and s[1:].isdigit():
        return '<table#%s>' % s[1:]
    if s.endswith('?') and s[:-1] in ('nil', 'userdata', 'thread',
                                      'vector', 'buffer'):
        return None if s[:-1] == 'nil' else '<%s>' % s[:-1]
    try:
        f = float(s)
        if f == int(f) and abs(f) < 2 ** 53:
            return int(f)
        return f
    except ValueError:
        return s


def parse_trace(path):
    steps = []
    for ln in open(path):
        ln = ln.rstrip('\n')
        if not ln.startswith('__PB '):
            continue
        head, _, rich = ln.partition(' | ')
        p = head.split()
        n, pc, op, tf = int(p[1]), int(p[2]), int(p[3]), int(p[4])
        X = S = T = None
        regs = {}
        if rich:
            m = re.search(r'X=(\S+)', rich)
            if m:
                X = parse_val(m.group(1))
            m = re.search(r' S=(\S+)', rich)
            if m:
                S = parse_val(m.group(1))
            m = re.search(r'R\{(.*)\}', rich)
            if m:
                for item in m.group(1).split('|'):
                    if item.startswith('n='):
                        continue
                    km = re.match(r'r(?:\[(\w+)\]|(\d+))=(.*)$', item)
                    if km:
                        k = km.group(1) if km.group(1) else int(km.group(2))
                        regs[k] = parse_val(km.group(2) and km.group(3)
                                            or km.group(3))
        steps.append({'n': n, 'pc': pc, 'op': op, 'tf': tf, 'X': X,
                      'S': S, 'T': T, 'regs': regs})
    return steps


def parse_opdump(path):
    ops = {}
    for ln in open(path):
        if not ln.startswith('__OP '):
            continue
        p = ln.split()
        if p[1] != '1':
            continue  # stash 1 = the interpreter instance that ran
        pc = int(p[2])
        fields = {}
        for m in re.finditer(r'(\w+)=([^(]*)\(([^)]*)\)', ln):
            fields[m.group(1)] = (parse_val(m.group(2).strip()),
                                  m.group(3))
        ops[pc] = fields
    return ops


def lua_repr(v):
    if isinstance(v, str):
        s = v.replace('\\', '\\\\').replace('"', '\\"')
        s = s.replace('\n', '\\n').replace('\r', '\\r').replace('\t', '\\t')
        return '"%s"' % s
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if v is None:
        return 'nil'
    return str(v)


def ident_safe(v):
    if isinstance(v, str) and re.match(r'^[A-Za-z_]\w*$', v):
        return '.%s' % v
    return '[%s]' % lua_repr(v)


class Lift:
    # operand-array dump key names per build (the generic stash dumps the
    # interpreter's own array variables, names differ per build)
    OPKEYS = {
        # att4: 15aeeebd75513a05 (celsius chunk): dump columns F j r k b E sJ
        '15aeeebd75513a05': ['F', 'j', 'r', 'k', 'b', 'E', 'sJ'],
        # att4: fb22d7e487fceab2 (bf_main chunk): dump columns I p a j x t E u
        'fb22d7e487fceab2': ['I', 'p', 'a', 'j', 'x', 't', 'E', 'u'],
        # att4: 3708a45d8b57c469 (BloxFruits): dump columns G V P T Z S F u
        '3708a45d8b57c469': ['G', 'V', 'P', 'T', 'Z', 'S', 'F', 'u'],
        # att4: 281533c6e10aa575 = 5 loops in 2 pcvar groups (Q loader / c
        # program); dump columns F G L y m C q n (+ __REG)
        '281533c6e10aa575': ['F', 'G', 'L', 'y', 'm', 'C', 'q', 'n'],
        # att4: f4185968c47329c4 = FOUR-loop h-pcvar VM; dump columns
        # U(opcode L1/L3) j p s R K u c (+ i = regfile via __REG)
        'f4185968c47329c4': ['U', 'j', 'p', 's', 'R', 'K', 'u', 'c'],
        '5569e537fd1553ef': ['I', 'p', 'j', 'Y', 'h', 'w', 'z', 'U'],
        'aba1f1ef5b0cf302': ['l', 'Y', 's', 'a', 'u', 't', 'E', 'i'],
        'af47cc614d349e10': ['f', 'V', 'a', 'I', 'Z', 'w', 'v', 'B'],
        'ec572d807889632c': ['E', 'e', 'n', 'o', 'Z', 'w', 'T', 'O'],
    }

    def __init__(self, steps, dump, stem):
        self.steps = steps
        self.dump = dump
        self.stem = stem
        self.opkeys = self.OPKEYS.get(
            stem, ['I', 'p', 'j', 'Y', 'h', 'w', 'z', 'U'])
        self.lines = []

    def opv(self, pc, key):
        f = self.dump.get(pc, {})
        if key in f:
            return f[key][0]
        return None

    def emit(self, s):
        self.lines.append(s)

    def run(self):
        for i, st in enumerate(self.steps):
            nxt = self.steps[i + 1] if i + 1 < len(self.steps) else None
            self.step(st, nxt)

    def regs_pre(self, st):
        return st['regs']

    def regs_post(self, st):
        idx = st['n']
        for s2 in self.steps:
            if s2['n'] == idx + 1:
                return s2['regs']
        return {}

    def diff_regs(self, st):
        pre = self.regs_pre(st)
        post = self.regs_post(st)
        out = []
        for k in sorted(set(post) | set(pre), key=lambda x: str(x)):
            a, b = pre.get(k), post.get(k)
            if a != b:
                out.append((k, a, b))
        return out

    def val_of(self, regs, k):
        # absent register == nil (the snapshot records only non-nil slots)
        return regs.get(k, None)

    # per-sample semantic tables: (tf, op) -> (role, operand keys...)
    SEM = {
        '15aeeebd75513a05': {
            # tf=1 (head local MJ=G[_]): opcode G, operands F/j/r/k/b/E
            (1, 9): ('cjump', 'j'),
            (1, 13): ('pooldec',),
            (1, 21): ('move', 'j', 'r'),
            (1, 46): ('load2', 'F', 'j', 'r'),
            (1, 51): ('cjump', 'j'),
            (1, 57): ('pack', 'F', 'j', 'F'),
            (1, 104): ('switch', 'F', 'r'),
            (1, 106): ('pooldec',),
            (1, 114): ('instrdec',),
            (1, 122): ('imm', 'F', 'r'),
            (1, 126): ('varargs', 'F', 'j'),
            # tf=2 (head local M=G[_]): opcode G, operands F/j/r/k/b/E
            (2, 5): ('xload', 'F', 'sJ', 'k'),
            (2, 17): ('cacherestore', 'j'),
            (2, 18): ('streamdec',),
            (2, 19): ('cjump', 'r'),
            (2, 25): ('move', 'j', 'F'),
            (2, 26): ('sub', 'F', 'r', 'j'),
            (2, 63): ('machstore', 'k', 'b'),
            (2, 66): ('bxor', 'F', 'E', 'k'),
            (2, 81): ('lejump', 'r', 'j', 'F'),
            (2, 90): ('cacheload', 'F'),
            (2, 98): ('instrdec',),
            (2, 99): ('cjump', 'F'),
            (2, 117): ('getfield', 'F', 'r', 'E'),
            (2, 144): ('machstore2', 'r'),
            (2, 153): ('norm', 'r', 'j'),
        },
        'fb22d7e487fceab2': {
            # tf=1 (head local Is=I[Z]): opcode I, operands p/a/j/x/t/E
            (1, 2): ('load2', 'a', 'p', 'j'),
            (1, 7): ('varargs', 'j', 'p'),
            (1, 29): ('switch', 'a', 'p'),
            (1, 36): ('switch', 'a', 'p'),
            (1, 60): ('cjump', 'j'),
            (1, 80): ('imm', 'j', 'a'),
            (1, 104): ('pooldec',),
            (1, 121): ('load2', 'j', 't', 'x'),
            (1, 150): ('instrdec',),
            (1, 152): ('jump', 'a'),
            (1, 166): ('streamdec',),
            (1, 169): ('pooldec',),
            # tf=2 (head local V=a[Z]): opcode a, operands j/p/I/u/x/t
            (2, 13): ('imm', 'p', 'I'),
            (2, 15): ('instrdec',),
            (2, 21): ('jump', 'j'),
            (2, 38): ('pooldec',),
            (2, 46): ('pooldec',),
            (2, 59): ('callv', 'I', 'j'),
            (2, 92): ('callv', 'I', 'j'),
            (2, 116): ('cjump', 'I'),
            (2, 122): ('instrdec',),
            (2, 167): ('streamdec',),
            (2, 187): ('switch', 'p', 'I'),
            (2, 196): ('load2', 'j', 'I', 'p'),
            # tf=3 (head local V=I[Z]): opcode I, operands p/a/j/x/t/E
            (3, 20): ('lejump', 'a', 'p', 'j'),
            (3, 63): ('move', 'p', 'a'),
            (3, 79): ('instrdec',),
            (3, 94): ('switch', 'j', 'p'),
            (3, 104): ('jump', 'j'),
            (3, 113): ('load2', 'j', 'a', 'p'),
            (3, 129): ('streamdec',),
            # tf=4 (head local V=I[Z]): opcode I, operands a/j/p/x/t/E
            (4, 9): ('pooldec',),
            (4, 12): ('machstore', 'x', 'E'),
            (4, 22): ('lejump', 'j', 'a', 'p'),
            (4, 30): ('jump', 'a'),
            (4, 42): ('getfield', 'j', 'a', 'x'),
            (4, 127): ('imm', 'j', 'a'),
            (4, 159): ('xload', 'a', 'y', 'x'),
            (4, 160): ('cjump', 'p'),
            (4, 184): ('bxor', 'j', 'x', 't'),
        },
        '3708a45d8b57c469': {
            # tf=1 (head local pn=G[p]): opcode G, operands V/P/T/S/F
            (1, 9): ('pooldec',),
            (1, 21): ('pooldec',),
            (1, 22): ('varargs', 'V', 'T'),
            (1, 31): ('imm', 'P', 'V'),
            (1, 32): ('move', 'V', 'P'),
            (1, 44): ('cjump', 'P'),
            (1, 49): ('switch', 'P', 'V'),
            (1, 53): ('streamdec',),
            (1, 54): ('instrdec',),
            (1, 55): ('load2', 'P', 'V', 'T'),
            (1, 71): ('jump', 'V'),
            (1, 73): ('pack', 'P', 'V', 'T'),
            # tf=2 (head local v=P[p]): opcode P, operands T/G/V
            (2, 11): ('pooldec',),
            (2, 16): ('pooldec',),
            (2, 27): ('pooldec',),
            (2, 34): ('jump', 'G'),
            (2, 45): ('cjump', 'V'),
            (2, 75): ('move', 'G', 'T'),
            (2, 78): ('instrdec',),
            (2, 84): ('load2', 'V', 'G', 'T'),
            (2, 90): ('pooldec',),
            # tf=3 (head local v=T[p]): opcode T, operands P/G/V/S/F/u
            (3, 9): ('instrdec',),
            (3, 12): ('streamdec',),
            (3, 37): ('move', 'G', 'V'),
            (3, 53): ('machstore', 'u', 'S'),
            (3, 56): ('jump', 'P'),
            (3, 71): ('pooldec',),
            (3, 104): ('cjump', 'P'),
            (3, 123): ('load2', 'P', 'G', 'V'),
            (3, 131): ('xload', 'G', 's', 'F'),
            (3, 135): ('getfield', 'V', 'G', 'S'),
            (3, 142): ('imm', 'G', 'P'),
            (3, 146): ('lejump', 'V', 'P', 'G'),
            (3, 150): ('bxor', 'V', 'S', 'u'),
        },
        '281533c6e10aa575': {
            # tf=3 (head local qB=F[c]): opcode F, operands y/L/G/j
            (3, 16): ('load2', 'y', 'G', 'L'),
            (3, 20): ('varargs', 'G', 'y'),
            (3, 36): ('instrdec',),
            (3, 46): ('pooldec',),
            (3, 48): ('switch', 'L', 'G'),
            (3, 54): ('move', 'y', 'L'),
            (3, 61): ('streamdec',),
            (3, 67): ('streamdec',),
            (3, 69): ('pooldec',),
            (3, 74): ('cjump', 'y'),
            (3, 83): ('jump', 'y'),
            (3, 86): ('imm', 'G', 'L'),
            # tf=4 (head local q=G[c]): opcode G, operands y/F/L
            (4, 0): ('load2', 'y', 'L', 'F'),
            (4, 2): ('streamdec',),
            (4, 5): ('pooldec',),
            (4, 16): ('cjump', 'y'),
            (4, 18): ('pooldec',),
            (4, 28): ('switch', 'L', 'y'),
            (4, 29): ('imm', 'y', 'L'),
            (4, 31): ('move', 'y', 'F'),
            (4, 68): ('instrdec',),
            (4, 78): ('jump', 'y'),
            # tf=5 (head local q=G[c]): opcode G, operands y/F/L/n/m/h/hB
            (5, 2): ('xload', 'y', 'hB', 'm'),
            (5, 12): ('pooldec',),
            (5, 19): ('machstore', 'C', 'm'),
            (5, 37): ('lejump', 'F', 'y', 'L'),
            (5, 51): ('cjump', 'F'),
            (5, 52): ('load2', 'y', 'L', 'F'),
            (5, 72): ('imm', 'F', 'y'),
            (5, 74): ('instrdec',),
            (5, 91): ('streamdec',),
            (5, 94): ('getfield', 'F', 'y', 'm'),
            (5, 106): ('jump', 'L'),
            (5, 121): ('bxor', 'y', 'n', 'm'),
            (5, 150): ('move', 'F', 'y'),
        },
        'f4185968c47329c4': {
            # tf=1 (head local oQ=U[h]): opcode U, operands j/p/s
            (1, 0): ('move', 'p', 's'),
            (1, 5): ('pooldec',),
            (1, 12): ('load2', 's', 'p', 'j'),
            (1, 21): ('pooldec',),
            (1, 37): ('cjump', 'p'),
            (1, 50): ('pack', 'p', 's', 'j'),
            (1, 52): ('move', 'p', 's'),
            (1, 55): ('streamdec',),
            (1, 66): ('instrdec',),
            (1, 67): ('streamdec',),
            (1, 68): ('jump', 's'),
            (1, 72): ('varargs', 'j', 's'),
            (1, 80): ('switch', 'j', 'p'),
            # tf=2 (head local S=p[h]): opcode p, operands j/s/U
            (2, 4): ('pooldec',),
            (2, 9): ('load2', 'U', 'j', 's'),
            (2, 13): ('move', 's', 'U'),
            (2, 33): ('instrdec',),
            (2, 35): ('cjump', 's'),
            (2, 39): ('switch', 'U', 'j'),
            (2, 49): ('jump', 'U'),
            (2, 52): ('imm', 'j', 'U'),
            (2, 60): ('streamdec',),
            (2, 80): ('pooldec',),
            # tf=3 (head local S,g=U[h]): opcode U, operands s/K/j/u/p/R
            (3, 23): ('streamdec',),
            (3, 27): ('streamdec',),
            (3, 43): ('jump', 'j'),
            (3, 50): ('instrdec',),
            (3, 57): ('cjump', 'p'),
            (3, 60): ('load2', 'p', 'j', 's'),
            (3, 68): ('imm', 's', 'j'),
            (3, 72): ('bxor', 'j', 'K', 'R'),
            (3, 87): ('machload', 'j', 'K'),
            (3, 91): ('lejump', 's', 'p', 'j'),
            (3, 113): ('move', 's', 'j'),
            (3, 134): ('getfield', 's', 'j', 'K'),
            (3, 144): ('pooldec',),
            (3, 145): ('machstore', 'u', 'K'),
        },
        '5569e537fd1553ef': {
            (221, 1): ('load2', 'j', 'p', 'Y'),
            (37, 0): ('load2', 'j', 'p', 'Y'),
            (67, 77): ('load2', 'j', 'p', 'Y'),
            (221, 7): ('cjump', 'Y'),
            (37, 4): ('cjump', 'p'),
            (67, 133): ('cjump', 'p'),
            (221, 24): ('instrdec',),
            (37, 29): ('instrdec',),
            (67, 31): ('instrdec',),
            (67, 100): ('instrdec',),
            (221, 26): ('streamdec',),
            (221, 65): ('streamdec',),
            (37, 36): ('streamdec',),
            (37, 65): ('streamdec',),
            (67, 66): ('streamdec',),
            (37, 15): ('batchdec', 'p', 'Y'),
            (67, 140): ('batchdec', 'p', 'Y'),
            (221, 27): ('pack', 'j', 'p', 'Y'),
            (221, 30): ('switch', 'p', 'Y'),
            (37, 39): ('switch', 'p', 'j'),
            (221, 56): ('move', 'p', 'j'),
            (37, 45): ('move', 'Y', 'p'),
            (67, 155): ('move', 'Y', 'p'),
            (221, 59): ('jump', 'j'),
            (37, 59): ('jump', 'p'),
            (67, 131): ('jump', 'j'),
            (37, 3): ('imm', 'p', 'Y'),
            (67, 3): ('imm', 'j', 'Y'),
            (221, 77): ('imm', 'Y', 'p'),
            (221, 73): ('varargs', 'j', 'Y'),
            (67, 20): ('getfield', 'j', 'Y', 'h'),
            (67, 35): ('taskload', 'Y'),
            (67, 40): ('bxor', 'p', 'w', 'z'),
            (67, 128): ('machstore', 'w', 'z'),
            (67, 47): ('lejump', 'Y', 'j', 'p'),
        },
        'aba1f1ef5b0cf302': {
            (234, 1): ('varargs', 's', 'a'),
            (234, 5): ('streamdec',),
            (234, 7): ('switch', 's', 'Y'),
            (234, 9): ('move', 'a', 'Y'),
            (234, 28): ('batchdec', 'Y', 'a'),
            (234, 36): ('load2', 's', 'Y', 'a'),
            (234, 54): ('imm', 'Y', 'a'),
            (234, 61): ('jump', 'a'),
            (234, 67): ('streamdec',),
            (234, 69): ('cjump', 'a'),
            (234, 76): ('instrdec',),
            (140, 10): ('streamdec',),
            (140, 20): ('jump', 'l'),
            (140, 25): ('imm', 'Y', 'a'),
            (140, 26): ('streamdec',),
            (140, 43): ('batchdec', 'l', 'a'),
            (140, 45): ('move', 'a', 'Y'),
            (140, 56): ('load2', 'Y', 'l', 'a'),
            (140, 61): ('cjump', 'Y'),
            (140, 65): ('instrdec',),
            (140, 71): ('switch', 'Y', 'a'),
            (16, 9): ('move', 'l', 'a'),
            (16, 19): ('streamdec',),
            (16, 20): ('lejump', 'l', 'a', 'Y'),
            (16, 47): ('instrdec',),
            (16, 56): ('switch', 'a', 'l'),
            (16, 73): ('cjump', 'Y'),
            (16, 81): ('jump', 'a'),
            (16, 120): ('load2', 'l', 'a', 'Y'),
            (16, 125): ('streamdec',),
            (16, 131): ('imm', 'a', 'l'),
            (16, 135): ('batchdec', 'Y', 'l'),
        },
        'af47cc614d349e10': {
            (2, 9): ('streamdec',),
            (2, 16): ('varargs', 'V', 'a'),
            (2, 25): ('instrdec',),
            (2, 27): ('streamdec',),
            (2, 45): ('move', 'a', 'I'),
            (2, 58): ('load2', 'V', 'a', 'I'),
            (2, 65): ('switch', 'I', 'V'),
            (2, 68): ('jump', 'I'),
            (2, 80): ('imm', 'I', 'V'),
            (2, 82): ('cjump', 'a'),
            (3, 11): ('machload', 'a', 'Z'),
            (3, 19): ('getfield', 'f', 'I', 'w'),
            (3, 20): ('imm', 'a', 'w'),
            (3, 26): ('cjump', 'I'),
            (3, 33): ('imm', 'f', 'a'),
            (3, 54): ('streamdec',),
            (3, 66): ('addimm', 'I', 'f', 'a'),
            (3, 89): ('bxor', 'a', 'Z', 'B'),
            (3, 91): ('machstore', 'I', 'f'),
            (3, 103): ('machstore', 'Z', 'w'),
            (3, 104): ('lejump', 'I', 'a', 'f'),
            (3, 112): ('jump', 'I'),
            (3, 122): ('eqbool', 'I', 'f', 'a'),
            (3, 127): ('truthyjump', 'f', 'I', 'a'),
        },
        'ec572d807889632c': {
            (217, 2): ('batchdec', 'o', 'n'),
            (217, 5): ('instrdec',),
            (217, 12): ('batchdec', 'o', 'n'),
            (217, 17): ('load2', 'n', 'o', 'e'),
            (217, 30): ('getfield', 'e', 'n', 'o'),
            (217, 33): ('switch', 'e', 'o'),
            (217, 43): ('streamdec',),
            (217, 46): ('pack', 'o', 'e', 'n'),
            (217, 47): ('varargs', 'n', 'e'),
            (217, 51): ('cjump', 'o'),
            (217, 61): ('imm', 'n', 'o'),
            (217, 64): ('jump', 'e'),
            (217, 70): ('move', 'o', 'e'),
            (10, 0): ('batchdec', 'E', 'o'),
            (10, 5): ('streamdec',),
            (10, 12): ('jump', 'E'),
            (10, 23): ('imm', 'E', 'e'),
            (10, 29): ('instrdec',),
            (10, 48): ('move', 'E', 'o'),
            (10, 51): ('load2', 'E', 'e', 'o'),
            (10, 62): ('cjump', 'e'),
            (10, 76): ('streamdec',),
            (10, 80): ('batchdec', 'E', 'o'),
            (206, 33): ('load2', 'E', 'n', 'e'),
            (206, 42): ('lejump', 'E', 'e', 'n'),
            (206, 46): ('move', 'e', 'n'),
            (206, 57): ('machstore', 'O', 'T'),
            (206, 63): ('streamdec',),
            (206, 75): ('getfield', 'e', 'E', 'Z'),
            (206, 77): ('batchdec', 'E', 'n'),
            (206, 102): ('instrdec',),
            (206, 129): ('taskload', 'E'),
            (206, 135): ('cjump', 'e'),
            (206, 136): ('bxor', 'n', 'T', 'O'),
            (206, 153): ('jump', 'n'),
            (206, 166): ('imm', 'n', 'E'),
        },
    }

    def step(self, st, nxt):
        pc, op, tf = st['pc'], st['op'], st['tf']
        L = 'L%d' % tf
        tag = '[pc=%d op=%d %s]' % (pc, op, L)
        V = {k: self.opv(pc, k) for k in self.opkeys}
        j, p, Y = V.get('j'), V.get('p'), V.get('Y')
        h, w2, z = V.get('h'), V.get('w'), V.get('z')
        npx = nxt['pc'] if nxt else None
        post = self.regs_post(st)

        def wr(k):
            # absent register == nil (snapshot records non-nil slots only)
            return post.get(k, None)

        sem = self.SEM.get(self.stem, {}).get((tf, op))
        if sem is None:
            self.emit('%s -- UNTRANSCRIBED (operands %s)'
                      % (tag, ' '.join('%s=%s' % (k, lua_repr(v))
                                       for k, v in sorted(V.items())
                                       if v is not None)))
            diffs = self.diff_regs(st)
            if diffs:
                self.emit('    -- observed register changes: %s'
                          % '; '.join('%s: %s -> %s'
                                      % (_r(k), lua_repr(a2), lua_repr(b2))
                                      for k, a2, b2 in diffs))
        else:
            role, keys = sem[0], sem[1:]
            a = [V.get(k) for k in keys]
            if role == 'load2':
                d1, s1, s2 = a
                self.emit('%s %s, %s = %s, %s' % (tag, _r(d1), _r(d1 + 1)
                         if isinstance(d1, int) else 'r?+1', _r(s1), _r(s2)))
                self.emit('    -- values: %s = %s ; %s = %s'
                          % (_r(d1), lua_repr(wr(d1)), _r(d1 + 1)
                             if isinstance(d1, int) else 'r?+1',
                             lua_repr(wr((d1 + 1) if isinstance(d1, int)
                                        else -1))))
            elif role == 'move':
                d, sr = a
                self.emit('%s %s = %s   -- value: %s'
                          % (tag, _r(d), _r(sr), lua_repr(wr(d))))
            elif role == 'imm':
                d, v = a
                if v is not None and not isinstance(v, (int, float, str,
                                                        bool)):
                    self.emit('%s %s = <stream key reg %s>'
                              % (tag, _r(d), lua_repr(v)))
                else:
                    self.emit('%s %s = %s   -- imm'
                              % (tag, _r(d), lua_repr(v)))
            elif role == 'jump':
                self.emit('%s pc = %s + 1   -- jump -> %s'
                          % (tag, lua_repr(a[0]), npx))
            elif role == 'cjump':
                rv = self.val_of(self.regs_pre(st), a[0])
                self.emit('%s pc = %s (= %s) + 1   -- computed jump -> %s'
                          % (tag, _r(a[0]), lua_repr(rv), npx))
            elif role == 'lejump':
                rk, imm, els = a
                rv = self.val_of(self.regs_pre(st), rk)
                taken = None
                if isinstance(rv, int) and isinstance(imm, int):
                    taken = pc if rv <= imm else els
                self.emit('%s if %s (= %s) <= %s then continue else '
                          'pc = %s + 1%s'
                          % (tag, _r(rk), lua_repr(rv), lua_repr(imm),
                             lua_repr(els),
                             '' if taken is None else
                             ('   -- fell through' if taken == pc
                              else '   -- jumped to %d'
                              % ((els + 1) if isinstance(els, int)
                                 else els))))
            elif role == 'switch':
                mv, dest = a
                self.emit('%s TF = %s ; pc = %s + 1   -- MODE SWITCH -> '
                          'loop %s'
                          % (tag, lua_repr(mv), lua_repr(dest),
                             'L2' if mv == 37 else ('L3' if mv == 67 else mv)))
            elif role == 'instrdec':
                realop = self.opv(pc, 'I')
                self.emit('%s -- instruction decryptor: decodes this slot '
                          'in place; re-executes as op %s'
                          % (tag, realop if realop is not None else '?'))
            elif role == 'streamdec':
                self.emit('%s -- stream self-decryptor: rewrites the '
                          'instruction window; this slot becomes a no-op'
                          % tag)
            elif role == 'cacheload':
                self.emit('%s cached.rJ = %s   -- register cache load'
                          % (tag, _r(a[0])))
            elif role == 'cacherestore':
                self.emit('%s %s = cached.rJ   -- restore cached value'
                          % (tag, _r(a[0])))
            elif role == 'machstore2':
                self.emit('%s machine[%s] = <pool proxy>   -- machine store'
                          % (tag, _r(a[0])))
            elif role == 'sub':
                d, xk, yk = a
                xv = V.get(xk) if isinstance(V.get(xk), (int, float)) else None
                yv = V.get(yk) if isinstance(V.get(yk), (int, float)) else None
                if xv is not None and yv is not None:
                    self.emit('%s %s = %s - %s = %s'
                              % (tag, _r(d), xv, yv, xv - yv))
                else:
                    self.emit('%s %s = %s - %s'
                              % (tag, _r(d), _r(xk), _r(yk)))
            elif role == 'norm':
                d, srck = a
                v = V.get(srck) if isinstance(V.get(srck), (int, float)) else None
                if v is not None:
                    iv = v - v % 1
                    self.emit('%s %s = normalize(%s) = %s   -- float->int '
                              '(x - x%%1, NaN -> 0)' % (tag, _r(d), v, iv))
                else:
                    self.emit('%s %s = normalize(%s)   -- float->int'
                              % (tag, _r(d), _r(srck)))
            elif role == 'callv':
                d, base = a
                self.emit('%s %s = %s(table.unpack(%s, 1, %s.n))   -- call '
                          '(varargs unpack)' % (tag, _r(d), _r(base),
                                                _r(base), _r(base)))
            elif role == 'xload':
                d, base, idx = a
                self.emit('%s %s = %s[%s]   -- cross-group array load'
                          % (tag, _r(d), base, _r(idx)))
            elif role == 'pooldec':
                self.emit('%s -- constant-pool region decryptor: decodes a '
                          'varint length from the pool at the operand '
                          'offset, decrypts that region (4-wide XOR + tail), '
                          'then REWRITES this slot (it re-executes as the '
                          'rewritten opcode)' % tag)
            elif role == 'batchdec':
                cnt, frm = a
                self.emit('%s -- batch operand decryptor: decodes %s slots '
                          'from pc %s on; this slot becomes a no-op'
                          % (tag, lua_repr(cnt), lua_repr(frm)))
            elif role == 'pack':
                lo, hi, d = a
                self.emit('%s %s = pack(%s .. %s)  -- n=%s'
                          % (tag, _r(d), _r(lo), _r(hi),
                             (hi - lo + 1) if isinstance(lo, int)
                             and isinstance(hi, int) else '?'))
                self.emit('    -- packed: %s' % lua_repr(wr(d)))
            elif role == 'varargs':
                Q, d = a
                dest = (d + Q - 1) if isinstance(Q, int) \
                    and isinstance(d, int) else None
                if isinstance(Q, int) and Q > 1:
                    self.emit('%s %s .. %s = program arguments 1..%s'
                              % (tag, _r(d), _r(d + Q - 2), Q - 1))
                self.emit('%s %s = pack(program arguments from %s on)'
                          % (tag, _r(dest), Q))
                if dest is not None:
                    self.emit('    -- packed: %s' % lua_repr(wr(dest)))
            elif role == 'getfield':
                d, base, key = a
                self.emit('%s %s = %s%s   -- value: %s'
                          % (tag, _r(d), _r(base),
                             ident_safe(key) if key is not None else '[?]',
                             lua_repr(wr(d))))
            elif role == 'taskload':
                self.emit('%s %s = task   -- Roblox task library'
                          % (tag, _r(a[0])))
            elif role == 'bxor':
                d, xk, yk = a
                xv, yv = V.get(xk), V.get(yk)
                if isinstance(xv, int) and isinstance(yv, int):
                    val = (xv ^ yv) & 0xFFFFFFFF
                    self.emit('%s %s = bxor(%d, %d) = %d (0x%08X)'
                              % (tag, _r(d), xv, yv, val, val))
                else:
                    self.emit('%s %s = bxor(%s, %s)'
                              % (tag, _r(d), lua_repr(xv), lua_repr(yv)))
            elif role == 'machstore':
                self.emit('%s machine[%s] = %s'
                          % (tag, lua_repr(a[0]), lua_repr(a[1])))
            elif role == 'machload':
                d, k = a
                self.emit('%s %s = machine[%s]   -- value: %s'
                          % (tag, _r(d), lua_repr(k),
                             lua_repr(wr(d))))
            elif role == 'addimm':
                d, sr, imm = a
                self.emit('%s %s = %s + %s   -- value: %s'
                          % (tag, _r(d), _r(sr), lua_repr(imm),
                             lua_repr(wr(d))))
            elif role == 'eqbool':
                d, sr, imm = a
                rv = self.val_of(self.regs_pre(st), sr)
                if isinstance(rv, int) and isinstance(imm, int):
                    self.emit('%s %s = (%s == %s) = %s'
                              % (tag, _r(d), _r(sr), lua_repr(imm),
                                 'true' if rv == imm else 'false'))
                else:
                    self.emit('%s %s = (%s == %s)'
                              % (tag, _r(d), _r(sr), lua_repr(imm)))
            elif role == 'truthyjump':
                rk, tk, fk = a
                rv = self.val_of(self.regs_pre(st), rk)
                taken = None
                if rv is not None:
                    taken = V.get(tk) if rv else V.get(fk)
                self.emit('%s if %s then pc = %s + 1 else pc = %s + 1%s'
                          % (tag, _r(rk), lua_repr(V.get(tk)),
                             lua_repr(V.get(fk)),
                             '' if taken is None else
                             '   -- -> %d' % ((taken + 1)
                                              if isinstance(taken, int)
                                              else taken)))
            else:
                self.emit('%s -- role %s unhandled' % (tag, role))
        # decoded string-constant evidence
        consts = []
        for key in self.opkeys:
            v = V.get(key)
            if isinstance(v, str) and v and key not in ('__REG',):
                consts.append((key, v))
        if consts:
            self.emit('    -- pool consts: %s'
                      % ', '.join('%s=%s' % (k, lua_repr(v))
                                  for k, v in consts[:3]))
        # register-diff evidence (skip final step: no post snapshot)
        dr = self.diff_regs(st) if nxt is not None else []
        if dr:
            self.emit('    -- regs: %s' % '; '.join(
                '%s: %s -> %s' % (k, lua_repr(aa), lua_repr(bb))
                for k, aa, bb in dr[:6]))


def _r(k):
    if k is None:
        return 'r?'
    if isinstance(k, int):
        return 'r%d' % k
    return 'r[%s]' % lua_repr(k)


def main():
    stem = sys.argv[1] if len(sys.argv) > 1 else '5569e537fd1553ef'
    steps = parse_trace(os.path.join(OUT, stem + '_fbtrace.txt'))
    dump = parse_opdump(os.path.join(OUT, stem + '_fbopdump.txt'))
    print('steps:', len(steps), ' opdump pcs:', len(dump))
    l = Lift(steps, dump, stem)
    l.run()
    # the decoded string-constant pool (h column at executed pcs)
    pool = {}
    for pc, f in dump.items():
        for key, (v, _t) in f.items():
            if isinstance(v, str) and len(v) >= 2 and key != '__REG':
                pool.setdefault(v, pc)
    outp = os.path.join(OUT, stem + '_devirt.lua')
    with open(outp, 'w') as fo:
        fo.write('-- devirtualized executed prefix of %s '
                 '(v15.2 family B program VM)\n' % stem)
        tfs = []
        for s2 in steps:
            if s2['tf'] not in tfs:
                tfs.append(s2['tf'])
        fo.write('-- %d executed steps over %d unique pcs; modes (in order '
                 'of first entry): %s\n'
                 % (len(steps), len(set(s2['pc'] for s2 in steps)),
                    ', '.join('tf=%d' % t for t in tfs)))
        fo.write('-- honest stop: r58 = task.cancel -- task is nil in the '
                 'CLI sandbox (anti-tamper boundary; LESSONS 24)\n')
        fo.write('-- ground truth: per-step probes (pc/op/TF + register '
                 'snapshots) + post-stop operand dump; jump targets '
                 'resolved from the trace itself\n\n')
        fo.write('-- DECODED PROGRAM STRING CONSTANTS (%d unique, h-column '
                 'of the operand arrays):\n' % len(pool))
        for v, pc in sorted(pool.items(), key=lambda t: t[1]):
            fo.write('--   pc %-5d %s\n' % (pc, lua_repr(v)))
        fo.write('\n')
        for ln in l.lines:
            fo.write(ln + '\n')
    print('wrote', outp, '(%d lines, %d pool strings)'
          % (len(l.lines), len(pool)))


if __name__ == '__main__':
    main()
