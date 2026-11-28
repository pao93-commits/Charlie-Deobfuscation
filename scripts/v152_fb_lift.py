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
            m = re.search(r' R\{(.*)\}', rich)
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
        for key in ('I', 'z', 'w2', 'h', 'j', 'p', 'Y'):
            m = re.search(r'\b%s=([^(]*)\(([^)]*)\)' % key, ln)
            if m:
                fields[key] = (parse_val(m.group(1).strip()), m.group(2))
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
    def __init__(self, steps, dump):
        self.steps = steps
        self.dump = dump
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

    def step(self, st, nxt):
        pc, op, tf = st['pc'], st['op'], st['tf']
        L = 'L%d' % tf
        tag = '[pc=%d op=%d %s]' % (pc, op, L)
        j = self.opv(pc, 'j')
        p = self.opv(pc, 'p')
        Y = self.opv(pc, 'Y')
        h = self.opv(pc, 'h')
        w2 = self.opv(pc, 'w2')
        z = self.opv(pc, 'z')
        npx = nxt['pc'] if nxt else None
        same_pc_next = (nxt is not None and nxt['pc'] == pc)
        post = self.regs_post(st)

        def wr(k):
            # absent register == nil (snapshot records non-nil slots only)
            return post.get(k, None)

        # ---- per (tf, op) emitters (arm texts byte-verified) ----------
        if (tf, op) == (221, 1) or (tf, op) == (37, 0) or (tf, op) == (67, 77):
            self.emit('%s %s, %s = %s, %s' % (tag, _r(j), _r(j + 1) if isinstance(j, int) else 'r?+1', _r(p), _r(Y)))
            self.emit('    -- values: %s = %s ; %s = %s'
                      % (_r(j), lua_repr(wr(j)), _r(j + 1) if isinstance(j, int) else 'r?+1',
                         lua_repr(wr((j + 1) if isinstance(j, int) else -1))))
        elif (tf, op) == (221, 7):
            rv = self.val_of(self.regs_pre(st), Y)
            self.emit('%s pc = %s (= %s) + 1   -- computed jump -> %s'
                      % (tag, _r(Y), lua_repr(rv), npx))
        elif (tf, op) == (37, 4):
            rv = self.val_of(self.regs_pre(st), p)
            self.emit('%s pc = %s (= %s) + 1   -- computed jump -> %s'
                      % (tag, _r(p), lua_repr(rv), npx))
        elif (tf, op) == (67, 133):
            rv = self.val_of(self.regs_pre(st), p)
            self.emit('%s pc = %s (= %s) + 1   -- computed jump -> %s'
                      % (tag, _r(p), lua_repr(rv), npx))
        elif (tf, op) == (221, 24) or (tf, op) == (37, 29) \
                or (tf, op) == (67, 31) or (tf, op) == (67, 100):
            realop = self.opv(pc, 'I')
            self.emit('%s -- instruction decryptor: decodes this slot in '
                      'place; re-executes as op %s'
                      % (tag, realop if realop is not None else '?'))
        elif (tf, op) == (221, 26) or (tf, op) == (221, 65) \
                or (tf, op) == (37, 36) or (tf, op) == (37, 65) \
                or (tf, op) == (67, 66):
            self.emit('%s -- stream self-decryptor: rewrites the instruction '
                      'window; this slot becomes a no-op'
                      % tag)
        elif (tf, op) == (37, 15) or (tf, op) == (67, 140):
            self.emit('%s -- batch operand decryptor: decodes %s slots from '
                      'pc %s on; this slot becomes a no-op'
                      % (tag, lua_repr(p) if p is not None else '?',
                         lua_repr(Y) if Y is not None else '?'))
        elif (tf, op) == (221, 27):
            self.emit('%s %s = pack(%s .. %s)  -- n=%s'
                      % (tag, _r(Y), _r(j), _r(p),
                         (p - j + 1) if isinstance(j, int) and isinstance(p, int) else '?'))
            self.emit('    -- packed: %s' % lua_repr(wr(Y)))
        elif (tf, op) == (221, 30):
            self.emit('%s TF = %s ; pc = %s + 1   -- MODE SWITCH -> loop %s'
                      % (tag, lua_repr(p), lua_repr(Y),
                         'L2' if p == 37 else ('L3' if p == 67 else p)))
        elif (tf, op) == (37, 39):
            self.emit('%s TF = %s ; pc = %s + 1   -- MODE SWITCH -> loop %s'
                      % (tag, lua_repr(p), lua_repr(j),
                         'L3' if p == 67 else p))
        elif (tf, op) == (221, 56):
            self.emit('%s %s = %s   -- value: %s'
                      % (tag, _r(p), _r(j), lua_repr(wr(p))))
        elif (tf, op) == (37, 45) or (tf, op) == (67, 155):
            self.emit('%s %s = %s   -- value: %s'
                      % (tag, _r(Y), _r(p), lua_repr(wr(Y))))
        elif (tf, op) == (221, 59):
            self.emit('%s pc = %s + 1   -- jump -> %s'
                      % (tag, lua_repr(j), npx))
        elif (tf, op) == (37, 59):
            self.emit('%s pc = %s + 1   -- jump -> %s'
                      % (tag, lua_repr(p), npx))
        elif (tf, op) == (67, 131):
            self.emit('%s pc = %s + 1   -- jump -> %s'
                      % (tag, lua_repr(j), npx))
        elif (tf, op) == (37, 3):
            self.emit('%s %s = %s   -- imm' % (tag, _r(p), lua_repr(Y)))
        elif (tf, op) == (67, 3):
            self.emit('%s %s = %s   -- imm' % (tag, _r(j), lua_repr(Y)))
        elif (tf, op) == (221, 77):
            self.emit('%s %s = %s   -- imm' % (tag, _r(Y), lua_repr(p)))
        elif (tf, op) == (37, 4):
            self.emit('%s pc = %s   -- computed jump -> %s'
                      % (tag, _r(p), npx))
        elif (tf, op) == (67, 133):
            self.emit('%s pc = %s   -- computed jump -> %s'
                      % (tag, _r(p), npx))
        elif (tf, op) == (37, 0):
            pass  # handled with load2 above
        elif (tf, op) == (37, 4):
            pass
        elif (tf, op) == (221, 73):
            # Q=j; k={...}; n(k,1,Q-1,Y,r); r[Y+Q-1] = pack(select(Q, ...))
            Q = j
            dest = (Y + Q - 1) if isinstance(Q, int) and isinstance(Y, int) else None
            if isinstance(Q, int) and Q > 1:
                self.emit('%s %s .. %s = program arguments 1..%s'
                          % (tag, _r(Y), _r(Y + Q - 2), Q - 1))
            self.emit('%s %s = pack(program arguments from %s on)'
                      % (tag, _r(dest), Q))
            if dest is not None:
                self.emit('    -- packed: %s' % lua_repr(wr(dest)))
        elif (tf, op) == (67, 20):
            key = h
            self.emit('%s %s = %s%s   -- value: %s'
                      % (tag, _r(j), _r(Y), ident_safe(key)
                         if key is not None else '[?]',
                         lua_repr(wr(j))))
        elif (tf, op) == (67, 35):
            self.emit('%s %s = task   -- Roblox task library' % (tag, _r(Y)))
        elif (tf, op) == (67, 40):
            if isinstance(w2, int) and isinstance(z, int):
                val = (w2 ^ z) & 0xFFFFFFFF
                self.emit('%s %s = bxor(%d, %d) = %d (0x%08X)'
                          % (tag, _r(p), w2, z, val, val))
            else:
                self.emit('%s %s = bxor(%s, %s)'
                          % (tag, _r(p), lua_repr(w2), lua_repr(z)))
        elif (tf, op) == (67, 128):
            self.emit('%s machine[%s] = %s'
                      % (tag, lua_repr(w2), lua_repr(z)))
        elif (tf, op) == (67, 47):
            rv = self.val_of(self.regs_pre(st), Y)
            taken = None
            if isinstance(rv, int) and isinstance(j, int):
                taken = pc if rv <= j else p
            self.emit('%s if %s (= %s) <= %s then continue else pc = %s + 1%s'
                      % (tag, _r(Y), lua_repr(rv), lua_repr(j),
                         lua_repr(p),
                         '' if taken is None else
                         ('   -- fell through' if taken == pc
                          else '   -- jumped to %d' % ((p + 1) if isinstance(p, int) else p))))
        elif (tf, op) == (221, 1):
            pass
        else:
            self.emit('%s -- UNTRANSCRIBED (operands j=%s p=%s Y=%s h=%s '
                      'w=%s z=%s)'
                      % (tag, lua_repr(j), lua_repr(p), lua_repr(Y),
                         lua_repr(h), lua_repr(w2), lua_repr(z)))
        # decoded string-constant evidence: the h/w/z operand columns carry
        # the program's pool strings at executed pcs (batch decryptors decode
        # whole windows; the strings sit in the array slots)
        consts = []
        for key in ('h', 'z', 'w2'):
            v = self.opv(pc, key)
            if isinstance(v, str) and v:
                consts.append((key, v))
        if consts:
            self.emit('    -- pool consts: %s'
                      % ', '.join('%s=%s' % (k, lua_repr(v))
                                  for k, v in consts[:3]))
        # register-diff evidence line for every step (skip the final step:
        # there is no post snapshot -- the honest stop errors mid-arm)
        dr = self.diff_regs(st) if nxt is not None else []
        if dr:
            self.emit('    -- regs: %s' % '; '.join(
                '%s: %s -> %s' % (k, lua_repr(a), lua_repr(b))
                for k, a, b in dr[:6]))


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
    l = Lift(steps, dump)
    l.run()
    # the decoded string-constant pool (h column at executed pcs)
    pool = {}
    for pc, f in dump.items():
        v = f.get('h', (None,))[0]
        if isinstance(v, str) and len(v) >= 2:
            pool.setdefault(v, pc)
    outp = os.path.join(OUT, stem + '_devirt.lua')
    with open(outp, 'w') as fo:
        fo.write('-- devirtualized executed prefix of %s '
                 '(v15.2 family B program VM)\n' % stem)
        fo.write('-- %d executed steps over %d unique pcs; modes L1(tf=221) '
                 'setup / L2(tf=37) decode / L3(tf=67) main\n'
                 % (len(steps), len(set(s['pc'] for s in steps))))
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
