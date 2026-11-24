#!/usr/bin/env python3
"""luaq_lift2.py -- the complete Luaq v2.8.1 payload lifter (session 3).

Per instruction:
 1. replays the handler's read-program (from luaq_semgen specs), binding
    locals / scratch slots / E-lists / zigzag values from the decoded
    operand values;
 2. symbolically executes the handler core with recursive-descent parsing,
    substituting:
      p[o[X]] / p[X]      -> register r<n>          (p = register array)
      p[i] on scratch     -> scratch slot value
      o[X]                -> regmap -> register index
      I(b, X, G)          -> materialized constant literal
      O[X]                -> constant table access (literal)
      u[expr]             -> env[...] global access
      t(b, I, G, list, u) -> closure#<child>(captures)
      H(...) / N(...)     -> table.pack / table.unpack
      k=k+X / k=X         -> jump bookkeeping (goto at instruction end)
 and dropping VM plumbing (if not E then return; F.f errors; reentry
 checks; list-builder loops -- already replayed).

Output: work/luaq/lifted2.luau (comment-free register-level source)
        work/luaq/dump/lifted_ir.json (per-instruction statement IR)
"""
import json, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_lift import materialize, lu

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
prog = json.load(open(D / 'program.json'))
SPECS = json.load(open(ROOT / 'work' / 'luaq' / 'handler_specs.json'))

M32 = 0xFFFFFFFF


def bxor(*a):
    r = 0
    for x in a:
        r ^= (int(x) & M32)
    return r


def zigzag(v):
    v = int(v)
    return v // 2 if v % 2 == 0 else -((v + 1) // 2)


TOKRE = re.compile(r'\d+\.?\d*(?:[eE][-+]?\d+)?|[A-Za-z_]\w*|'
                   r'==|~=|<=|>=|\.\.\.|//|\.\.|[-+*/%^#<>=(){}\[\];,\.]')

BIN_PR = {'or': 1, 'and': 2, '==': 3, '~=': 3, '<': 4, '<=': 4, '>': 4,
          '>=': 4, '..': 5, '+': 6, '-': 6, '*': 7, '/': 7, '//': 7,
          '%': 7, '^': 8}


def tokenize(s):
    toks, i = [], 0
    while i < len(s):
        if s[i].isspace():
            i += 1
            continue
        m = TOKRE.match(s, i)
        if not m:
            return None, i
        toks.append(m.group(0))
        i = m.end()
    return toks, len(s)


class LiftError(Exception):
    pass


# proto pid -> set of wrapped-constant cell indices that are WRITTEN
# somewhere in that proto (two-pass: pass 1 collects, pass 2 renders
# reads of those cells as K{n}[1] accesses instead of literals)
WRITTEN = {}


class Exec:
    """Symbolic executor of one instruction's handler core."""

    def __init__(self, proto, ins, spec):
        self.p = proto
        self.ins = ins
        self.spec = spec
        self.ops = {int(k): int(v) for k, v in ins['ops'].items()}
        self.rm = ins['regmap']
        self.pc = ins['pc']
        self.env = {}
        self.scr = {}            # scratch array name -> {slot: value}
        self.emit = []
        self.k = self.pc + 1     # VM pc register
        self.k_events = []       # (cond|None, delta|abs)
        self.returned = False
        self.err = None
        self.toks = []
        self.i = 0
        self.depth = 0

    # -------------------------------------------------- read-program replay
    def replay(self):
        kcur = None
        for cmd in self.spec.get('readprog', []):
            c = cmd[0]
            if c == 'read':
                _, pos, tgt = cmd
                v = self.ops.get(int(pos))
                if v is None:
                    continue
                self.bind(tgt, ('raw', v))
            elif c == 'zz':
                _, pos, tgt = cmd
                v = self.ops.get(int(pos))
                if v is None:
                    continue
                self.bind(tgt, ('imm', zigzag(v)))
            elif c == 'cursor':
                _, tgt, off = cmd
                if kcur is not None and kcur in self.ops:
                    self.bind(tgt, ('raw', self.ops[kcur]))
                kcur = (kcur or 0) + 1
            elif c == 'listdirect':
                _, cpos, arr, slot = cmd
                cnt = int(self.ops.get(int(cpos), 0))
                items = [self.scr.get(arr, {}).get(i)
                         for i in range(1, cnt + 1)]
                items = [('raw', 0) if it is None else it for it in items]
                if slot:
                    self.bind_slot(slot, ('list', items))
            elif c == 'kset':
                kcur = int(cmd[1])
            elif c == 'list':
                _, cpos, start, step, slot = cmd
                cnt = int(self.ops.get(int(cpos), 0))
                if step == 2:
                    # pair list: (mode, index) pairs
                    items = [('pair', self.ops[start + 2 * j],
                              self.ops[start + 2 * j + 1])
                             for j in range(cnt)]
                else:
                    items = [('raw', self.ops[start + j * step])
                             for j in range(cnt)]
                if slot:
                    self.bind_slot(slot, ('list', items))
                kcur = start + cnt * step

    def bind(self, tgt, val):
        if tgt and re.fullmatch(r'\w+\[\d+\]', tgt):
            arr, slot = tgt[:-1].split('[')
            self.scr.setdefault(arr, {})[int(slot)] = val
        elif tgt:
            self.env[tgt] = val

    def bind_slot(self, slot, val):
        arr, num = slot[:-1].split('[')
        self.scr.setdefault(arr, {})[int(num)] = val

    # -------------------------------------------------- values
    def numval(self, name):
        """Numeric value of a bound local (raw/imm/idx/expr-numeric)."""
        v = self.env.get(name)
        if v is None:
            raise LiftError(f'unbound {name}')
        if v[0] in ('raw', 'imm', 'idx'):
            return int(v[1])
        raise LiftError(f'non-numeric {name}={v}')

    def konst(self, idx):
        c = materialize(self.p, int(idx))
        return lu(c) if not isinstance(c, tuple) else f'K{idx}'

    def regidx(self, raw):
        raw = int(raw)
        if 0 < raw <= len(self.rm):
            return self.rm[raw - 1]
        return raw

    # -------------------------------------------------- token utilities
    def peek(self, o=0):
        j = self.i + o
        return self.toks[j] if j < len(self.toks) else None

    def at(self, t):
        return self.peek() == t

    def eat(self, t=None):
        cur = self.peek()
        if t is not None and cur != t:
            raise LiftError(f'expected {t!r} got {cur!r} @ {self.i}')
        self.i += 1
        return cur

    # -------------------------------------------------- core execution
    def run(self):
        core = self.spec['core']
        # strip a leading structural `end;` inherited from the extraction;
        # trailing structural ends are skipped by the depth-0 stmts loop
        core = re.sub(r'^(end\s*;\s*)+', '', core)
        toks, _ = tokenize(core)
        if toks is None:
            raise LiftError('tokenize failed')
        self.toks = toks
        self.len = len(toks)
        self.stmts()
        # jump bookkeeping -> final goto
        if not self.returned and isinstance(self.k, int) \
                and self.k != self.pc + 1:
            self.emit.append(f'goto L{self.k}')

    def stmts(self):
        while self.i < len(self.toks):
            if self.at(';'):
                self.eat(';')
                continue
            if self.at('end'):
                if self.depth == 0:
                    # structural wrapper end (extraction noise): skip
                    self.eat('end')
                    continue
                break
            if self.at('elseif') or self.at('else'):
                break
            if not self.stmt():
                break

    def stmt(self):
        t = self.peek()
        if t is None:
            return False
        mark = len(self.emit)
        ipos = self.i
        try:
            if t == 'local':
                self.eat('local')
                self.local_()
            elif t == 'if':
                self.if_()
            elif t == 'while':
                self.while_()
            elif t == 'do':
                self.eat('do')
                saved = dict(self.env)
                self.depth += 1
                self.stmts()
                self.depth -= 1
                self.env = saved
                self.eat('end')
            elif t == 'for':
                self.for_()
            elif t == 'return':
                self.eat('return')
                vals = []
                if self.peek() not in (';', 'end', None):
                    vals.append(self.exp())
                    while self.at(','):
                        self.eat(',')
                        vals.append(self.exp())
                self.emit.append('return ' + ', '.join(self.render(v)
                                                        for v in vals))
                self.returned = True
            elif t == 'break':
                self.eat('break')
                self.emit.append('break')
            else:
                self.exprstmt()
        except (LiftError, TypeError, ValueError, IndexError) as e:
            # fault-tolerant per-statement recovery: skip to the next ';'
            self.emit = self.emit[:mark]
            self.emit.append(f'VMSTMT{self.ins["magic"]}_{self.pc} = nil')
            while self.i < len(self.toks) and self.toks[self.i] != ';':
                self.i += 1
        return True

    def _listitem_holder(self, holder):
        """Resolve a listitem holder to its ('list', items) value."""
        if isinstance(holder, tuple) and holder[0] == 'list':
            return holder
        if isinstance(holder, tuple) and len(holder) == 2 \
                and isinstance(holder[0], str):
            return self.scr.get(holder[0], {}).get(holder[1])
        if isinstance(holder, str):
            return self.env.get(holder)
        return None

    def _listitem_target(self, holder):
        """Resolve holder for MUTATION (env dict or scr dict slot)."""
        if isinstance(holder, tuple) and holder[0] == 'list':
            return ('list_obj', holder)
        if isinstance(holder, tuple) and len(holder) == 2 \
                and isinstance(holder[0], str):
            return ('scr', holder[0], holder[1])
        if isinstance(holder, str):
            return ('env', holder)
        return None

    def eval_static(self, val):
        """Fold statically-decidable nodes: #list -> length, E -> true,
        not <folded> -> negation, scrval -> unwrap."""
        if isinstance(val, tuple) and val[0] == 'scrval':
            return self.eval_static(val[3])
        if isinstance(val, tuple) and val[0] == 'un' and val[1] == '#':
            if isinstance(val[2], tuple) and val[2][0] == 'name':
                lv = self.env.get(val[2][1])
                if lv and lv[0] == 'list':
                    return ('imm', len(lv[1]))
            return val
        if isinstance(val, tuple) and val[0] == 'un' and val[1] == 'not':
            inner = self.eval_static(val[2])
            if isinstance(inner, tuple) and inner[0] == 'imm' \
                    and isinstance(inner[1], bool):
                return ('imm', not inner[1])
            return ('un', 'not', inner)
        if isinstance(val, tuple) and val[0] == 'name':
            if val[1] == 'E' and 'E' not in self.env:
                return ('imm', True)     # the VM alive flag
            v = self.env.get(val[1])
            if v is not None:
                return v
        return val

    def local_(self):
        names = [self.eat()]
        while self.at(','):
            self.eat(',')
            names.append(self.eat())
        vals = []
        if self.at('='):
            self.eat('=')
            vals.append(self.exp())
            while self.at(','):
                self.eat(',')
                vals.append(self.exp())
        for n, v in zip(names, vals):
            # values come back as symbolic nodes from exp()
            self.env[n] = self.eval_static(v)
        for n in names[len(vals):]:
            self.env[n] = ('imm', None)

    def if_(self):
        self.eat('if')
        k0 = self.k
        branches = []
        cond = self.eval_static(self.exp())
        self.eat('then')
        mark = len(self.emit)
        self.depth += 1
        self.stmts()
        self.depth -= 1
        kb = self.k
        self.k = k0
        branches.append((cond, self.emit[mark:], kb))
        self.emit = self.emit[:mark]
        while self.at('elseif'):
            self.eat('elseif')
            c2 = self.exp()
            self.eat('then')
            m2 = len(self.emit)
            self.depth += 1
            self.stmts()
            self.depth -= 1
            kb = self.k
            self.k = k0
            branches.append((c2, self.emit[m2:], kb))
            self.emit = self.emit[:m2]
        els = None
        ke = k0
        if self.at('else'):
            self.eat('else')
            m3 = len(self.emit)
            self.depth += 1
            self.stmts()
            self.depth -= 1
            els = self.emit[m3:]
            ke = self.k
            self.k = k0
            self.emit = self.emit[:m3]
        self.eat('end')
        self.resolve_if(branches, els, k0, ke)

    def cond_static(self, cond):
        """True/False if cond is a decidable immediate."""
        if not isinstance(cond, tuple):
            return None
        if cond[0] == 'imm' and isinstance(cond[1], bool):
            return cond[1]
        if cond[0] == 'un' and cond[1] == 'not' and isinstance(cond[2], tuple) \
                and cond[2][0] == 'imm':
            v = cond[2][1]
            if isinstance(v, bool):
                return not v
            return None
        if cond[0] != 'bin':
            return None
        op, a, b = cond[1], cond[2], cond[3]
        a = self.eval_static(a)
        b = self.eval_static(b)
        if not (isinstance(a, tuple) and a[0] in ('imm', 'raw')
                and isinstance(b, tuple) and b[0] in ('imm', 'raw')
                and isinstance(a[1], (int, float))
                and isinstance(b[1], (int, float))):
            return None
        x, y = a[1], b[1]
        try:
            return {'==': x == y, '~=': x != y, '<': x < y, '<=': x <= y,
                    '>': x > y, '>=': x >= y}[op]
        except TypeError:
            return None

    def resolve_if(self, branches, els, k0=0, ke=None):
        # statically decidable chain?
        for cond, body, kb in branches:
            sv = self.cond_static(cond)
            if sv is True:
                self.emit.extend(b for b in body if b != 'PLUMBING')
                if kb != k0:
                    self.emit.append(f'goto L{kb}')
                return
            if sv is False:
                continue
            break
        # emit as real conditional -- keep only meaningful statements
        out = []
        first = True
        for cond, body, kb in branches:
            ctext = self.render(cond)
            if ctext == 'true':
                self.emit.extend(b for b in body if b != 'PLUMBING')
                if kb != k0:
                    self.emit.append(f'goto L{kb}')
                return
            if ctext == 'false':
                continue
            keep = [b for b in body if b.startswith(('goto', 'r', 'return'))
                    or b == 'break' or b.startswith('while')
                    or b.startswith('if ')]
            if not keep:
                # branch with no emitted body: it still diverges control
                # when it updated k -- that is the conditional JUMP
                if kb != k0:
                    out.append(('elseif ' if not first else 'if ') + ctext
                               + ' then\ngoto L' + str(kb))
                    first = False
                continue
            # branch with a real body: run it, and jump to the branch's
            # own continuation if it diverges from the fallthrough k0
            body2 = list(keep)
            if kb != k0 and not body2[-1].startswith(('goto', 'return')) \
                    and body2[-1] != 'break':
                body2.append(f'goto L{kb}')
            out.append(('elseif ' if not first else 'if ') + ctext
                       + ' then\n' + '\n'.join(body2))
            first = False
        if els:
            keep = [b for b in els if b.startswith(('goto', 'r', 'return'))
                    or b == 'break' or b.startswith('while')
                    or b.startswith('if ')]
            if keep:
                body2 = list(keep)
                if ke is not None and ke != k0 and not body2[-1].startswith(
                        ('goto', 'return')) and body2[-1] != 'break':
                    body2.append(f'goto L{ke}')
                out.append('else\n' + '\n'.join(body2))
            elif ke is not None and ke != k0:
                out.append('else\ngoto L' + str(ke))
        if out:
            self.emit.append('\n'.join(out) + '\nend')

    def while_(self):
        self.eat('while')
        cond = self.exp()
        self.eat('do')
        mark = len(self.emit)
        self.depth += 1
        self.stmts()
        self.depth -= 1
        self.eat('end')
        body = self.emit[mark:]
        self.emit = self.emit[:mark]
        ctext = 'true' if (isinstance(cond, tuple) and cond[0] == 'name'
                           and cond[1] == 'E') else self.render(cond)
        self.emit.append('while ' + ctext + ' do\n' +
                         '\n'.join(body) + '\nend')

    def for_(self):
        self.eat('for')
        var = self.eat()
        if self.at('='):
            self.eat('=')
            a = self.exp()
            self.eat(',')
            b = self.exp()
            step = None
            if self.at(','):
                self.eat(',')
                step = self.exp()
            self.eat('do')
            # unroll `for X=1,#NAME` loops over known lists (pair/list
            # handling); skip builder loops with cursor reads
            if isinstance(b, tuple) and b[0] == 'un' and b[1] == '#' \
                    and isinstance(b[2], tuple) and b[2][0] == 'name':
                lname = b[2][1]
                lv = self.env.get(lname)
                if lv and lv[0] == 'list':
                    # find the body extent by token scan, then replay per item
                    d = 1
                    j = self.i
                    while j < len(self.toks):
                        t = self.toks[j]
                        if t in ('do', 'if', 'for', 'while', 'function',
                                 'repeat'):
                            d += 1
                        elif t == 'end':
                            d -= 1
                            if d == 0:
                                break
                        j += 1
                    body_start = self.i
                    body_stop = j           # at the matching 'end'
                    self.i = j + 1
                    saved = dict(self.env)
                    for n, it in enumerate(lv[1], 1):
                        self.env = dict(saved)
                        self.env[var] = ('imm', n)
                        self.i = body_start
                        mark = len(self.emit)
                        self.depth += 1
                        try:
                            self.stmts()
                        except Exception:
                            self.depth -= 1
                            self.i = body_stop + 1
                            self.emit = self.emit[:mark]
                            break
                        self.depth -= 1
                        self.i = body_stop + 1
                        self.emit = self.emit[:mark]
                    self.env = saved
                    return
            self.skip_block()
            return
        # generic for / other forms: skip
        self.eat('do')
        self.skip_block()

    def skip_block(self):
        # the enclosing block's `do`/`if` has already been consumed: the
        # matching `end` closes it, so start at depth 1
        d = 1
        while self.i < len(self.toks):
            t = self.peek()
            if t in ('do', 'if', 'for', 'while', 'function', 'repeat',
                     'elseif', 'else'):
                if t not in ('elseif', 'else'):
                    d += 1
                self.i += 1
            elif t == 'end':
                d -= 1
                self.i += 1
                if d == 0:
                    return
            else:
                self.i += 1

    def exprstmt(self):
        # assignment (incl. multi) or call statement
        lhs = [self.exp()]
        while self.at(','):
            self.eat(',')
            lhs.append(self.exp())
        if self.at('='):
            self.eat('=')
            rhs = [self.exp()]
            while self.at(','):
                self.eat(',')
                rhs.append(self.exp())
            for lh, rh in zip(lhs, rhs):
                self.assign(lh, rh)
            return
        if len(lhs) == 1:
            txt = self.render(lhs[0])
            if txt and not self.is_plumbing(txt):
                self.emit.append(txt)
        # multi-value expression statement (rare): drop

    def is_plumbing(self, txt):
        return (txt.startswith('F.f(') or txt == 'q()' or txt == 'A(1)'
                or txt.startswith('P()') or txt.startswith('V()'))

    def assign(self, lhs, rhs):
        # wrapped-constant cell write: O[E][1] = value  ->  K{E}[1] = value
        if isinstance(lhs, tuple) and lhs[0] == 'oconst1':
            x = lhs[1]
            WRITTEN.setdefault(self.p['pid'], set()).add(x)
            self.emit.append(f'K{x}[1] = {self.render(rhs)}')
            return
        # k bookkeeping
        if isinstance(lhs, tuple) and lhs[0] == 'name' and lhs[1] == 'k':
            if isinstance(rhs, tuple) and rhs[0] == 'bin' and rhs[1] == '+' \
                    and isinstance(rhs[2], tuple) and rhs[2][0] == 'name' \
                    and rhs[2][1] == 'k':
                # k = k + X
                x = rhs[3]
                if x[0] == 'imm':
                    self.k += x[1]
                elif x[0] in ('raw', 'imm'):
                    self.k += x[1]
                else:
                    xv = self.numval(x[1]) if x[0] == 'name' else None
                    self.k += xv if xv is not None else 0
            else:
                # k = <absolute value>
                if rhs[0] in ('imm', 'raw'):
                    self.k = int(rhs[1])
                elif rhs[0] == 'name':
                    self.k = self.numval(rhs[1])
                elif rhs[0] == 'idx':
                    self.k = int(rhs[1])
                else:
                    raise LiftError(f'k = {rhs}')
            return
        # register assignment: p[o[X]] = e / p[X] = e
        if isinstance(lhs, tuple) and lhs[0] == 'reg':
            self.emit.append(f'r{lhs[1]} = {self.render(rhs)}')
            return
        # scratch-slot value assignment: U[57]=o[U[57]] remaps
        if isinstance(lhs, tuple) and lhs[0] == 'scrval':
            self.scr.setdefault(lhs[1], {})[lhs[2]] = rhs
            return
        # scratch-slot assignment
        if isinstance(lhs, tuple) and lhs[0] == 'scr':
            self.scr.setdefault(lhs[1], {})[lhs[2]] = rhs
            return
        # plain-name local assignment (shadow/retain)
        if isinstance(lhs, tuple) and lhs[0] == 'name':
            n = lhs[1]
            rhs = self.eval_static(rhs)
            # self-referencing assignment (V=V+P): render eagerly against
            # the OLD value to avoid a render cycle
            def _has_name(node, nm):
                if not isinstance(node, tuple):
                    return False
                if node[0] == 'name' and node[1] == nm:
                    return True
                return any(_has_name(x, nm) for x in node[1:]
                           if isinstance(x, tuple))
            if _has_name(rhs, n):
                self.env[n] = ('imm', self.render(rhs))
            else:
                self.env[n] = rhs
            return
        # list-item mutation (remap loops): p[i]=o[p[i]]
        if isinstance(lhs, tuple) and lhs[0] == 'listitem':
            holder, i = lhs[1], lhs[2]
            tgt = None
            if isinstance(holder, tuple) and holder[0] == 'list':
                tgt = holder
            elif isinstance(holder, tuple) and len(holder) == 2:
                tgt = self.scr.get(holder[0], {}).get(holder[1])
            elif isinstance(holder, str):
                tgt = self.env.get(holder)
            if tgt is not None and tgt[0] == 'list':
                if isinstance(rhs, tuple) and rhs[0] in ('idx', 'raw', 'imm'):
                    tgt[1][i - 1] = rhs
                return
            return
        # table writes / other: render textually
        # local table accumulation: o[G] = <value> with o a table ctor local
        if isinstance(lhs, tuple) and lhs[0] == 'index' \
                and isinstance(lhs[1], tuple) and lhs[1][0] == 'name':
            bv = self.env.get(lhs[1][1])
            if bv is not None and bv[0] == 'table':
                bv[1].append(('item', rhs))
                return
        txt = self.render(lhs)
        self.emit.append(f'{txt} = {self.render(rhs)}')

    # -------------------------------------------------- expressions
    def exp(self, min_bp=0):
        t = self.peek()
        if t in ('-', 'not', '#'):
            self.eat()
            e = self.exp(9)
            node = ('un', t, e)
        else:
            node = self.primary()
        # postfix
        while True:
            nt = self.peek()
            if nt == '(':
                args = self.parse_args()
                node = self.postcall(node, args)
            elif nt == '[':
                self.eat('[')
                idx = self.exp()
                self.eat(']')
                node = self.postindex(node, idx)
            elif nt == '.':
                self.eat('.')
                fld = self.eat()
                node = ('field', node, fld)
            else:
                break
        # binary operators
        while True:
            op = self.peek()
            if op in BIN_PR and BIN_PR[op] >= min_bp:
                self.eat()
                rhs = self.exp(BIN_PR[op] + 1)
                node = ('bin', op, node, rhs)
            else:
                break
        return node

    def parse_args(self):
        self.eat('(')
        args = []
        if not self.at(')'):
            args.append(self.exp())
            while self.at(','):
                self.eat(',')
                args.append(self.exp())
        self.eat(')')
        return args

    def primary(self):
        t = self.peek()
        if t == '(':
            self.eat('(')
            e = self.exp()
            self.eat(')')
            return e
        if t == '{':
            return self.tablector()
        if t is None:
            raise LiftError('eof')
        self.eat()
        if re.fullmatch(r'\d+\.?\d*(?:[eE][-+]?\d+)?', t):
            return ('imm', float(t) if ('.' in t or 'e' in t or 'E' in t)
                    else int(t))
        if t in ('nil', 'true', 'false'):
            return ('imm', {'nil': None, 'true': True, 'false': False}[t])
        return ('name', t)

    def tablector(self):
        self.eat('{')
        fields = []
        while not self.at('}'):
            k = self.exp()
            if self.at('='):
                self.eat('=')
                v = self.exp()
                fields.append(('pair', k, v))
            else:
                fields.append(('item', k))
            if self.at(','):
                self.eat(',')
            elif self.at(';'):
                self.eat(';')
        self.eat('}')
        return ('table', fields)

    # -------------------------------------------------- postfix semantics
    def postcall(self, node, args):
        # callee forms we know: H/N (pack/unpack), t (closure factory),
        # F.f/F.s/F.j (kit), registers, expressions
        if isinstance(node, tuple) and node[0] == 'name':
            n = node[1]
            if n == 'H':
                return ('pack', args)
            if n == 'N':
                return ('unpack', args)
            if n == 't':
                return self.closure(args)
            if n == 'I':
                # const materializer I(b, X, G)
                if len(args) >= 2:
                    try:
                        idx = self.numval_node(args[1])
                        return ('imm', self.konst(idx))
                    except Exception:
                        return ('imm', 'ICONST')
                return ('imm', 'ICONST')
            if n in ('F.f', 'F.s', 'F.j'):
                return ('kitcall', n, args)
            if n in ('A', 'V', 'q', 'M', 'X', 'B', 'T'):
                return ('plumbing',)
            if n == 'o' and len(args) == 2:
                # o(x, y) = bxor(x, y) -- computed-jump target crypto
                try:
                    return ('imm', bxor(self.numval_node(args[0]),
                                        self.numval_node(args[1])) & M32)
                except Exception:
                    return ('call', node, args)
            if n == 'l' and len(args) == 2:
                # l(x, y) = pV(x, y) -- integrity hash
                try:
                    return ('imm', pV(self.numval_node(args[0]),
                                      self.numval_node(args[1])) & M32)
                except Exception:
                    return ('call', node, args)
            if n == 'o':
                # o(...) regmap call -- rare; treat as index
                return ('call', node, args)
        # register / expression callee
        return ('call', node, args)

    def closure(self, args):
        # t(b, I, G, captures, u): child index from I; captures from the
        # 4th arg -- a locally accumulated table/list of register or
        # constant refs
        child = None
        if len(args) >= 2:
            try:
                child = self.numval_node(args[1])
            except Exception:
                child = None
        if child is None:
            return ('closure', 0, [])
        caps = []
        if len(args) >= 4 and isinstance(args[3], tuple) \
                and args[3][0] == 'name':
            cv = self.env.get(args[3][1])
            if cv and cv[0] == 'table':
                for f in cv[1]:
                    if isinstance(f, tuple) and f[0] == 'item':
                        caps.append(self.render(f[1]))
                    else:
                        caps.append(self.render(f))
        return ('closure', child, caps)

    def postindex(self, node, idx):
        # list / table base indexing -> listitem nodes (mutable references)
        if isinstance(node, tuple) and node[0] == 'list' \
                and isinstance(idx, tuple) and idx[0] == 'imm':
            i = int(idx[1])
            if 0 < i <= len(node[1]):
                return ('listitem', node, i)
            return ('scr', 'L', i)
        # O-const wrapper: O[E][1] is a wrapped-constant CELL access.
        # Reads resolve to the constant (inlined, or K{n}[1] when the cell
        # is written somewhere in the proto); assignment targets keep the
        # cell form so the write lands in the wrapper table.
        if isinstance(node, tuple) and node[0] == 'oconst' \
                and isinstance(idx, tuple) and idx[0] == 'imm' \
                and int(idx[1]) == 1:
            return ('oconst1', node[1])
        # pair base indexing: PAIR[1] -> mode, PAIR[2] -> index
        if isinstance(node, tuple) and node[0] == 'pair' \
                and isinstance(idx, tuple) and idx[0] == 'imm':
            i = int(idx[1])
            if i == 1:
                return ('imm', node[1])
            if i == 2:
                return ('raw', node[2])
            return ('imm', None)
        # base-name resolution: local bindings shadow built-ins
        if isinstance(node, tuple) and node[0] == 'name':
            n = node[1]
            val = self.env.get(n)
            if val is not None and val[0] == 'pair':
                # pair-valued local: PAIR[1] -> mode, PAIR[2] -> index
                if isinstance(idx, tuple) and idx[0] == 'imm':
                    i = int(idx[1])
                    if i == 1:
                        return ('imm', val[1])
                    if i == 2:
                        return ('raw', val[2])
                return ('imm', None)
            if val is not None and val[0] == 'list':
                # list-valued local: resolve the item index
                i = None
                if isinstance(idx, tuple) and idx[0] == 'imm':
                    i = int(idx[1])
                elif isinstance(idx, tuple) and idx[0] == 'raw':
                    i = int(idx[1])
                elif isinstance(idx, tuple) and idx[0] == 'idx':
                    i = int(idx[1])
                elif isinstance(idx, tuple) and idx[0] == 'name':
                    iv = self.env.get(idx[1])
                    if iv and iv[0] in ('imm', 'raw'):
                        i = int(iv[1])
                    elif iv and iv[0] == 'idx':
                        i = None
                    elif iv and iv[0] == 'pair':
                        i = None
                if i is not None:
                    items = val[1]
                    if 0 < i <= len(items):
                        return ('listitem', n, i)
                    return ('scr', n, i)
                return ('scr', n, 0)
            if n == 'p' and 'p' not in self.env:
                # register array
                if isinstance(idx, tuple) and idx[0] == 'idx':
                    return ('reg', int(idx[1]))
                if isinstance(idx, tuple) and idx[0] in ('imm', 'raw'):
                    v = int(idx[1])
                    if 'p' in self.spec.get('scratch', []):
                        sv = self.scr.get('p', {}).get(v)
                        return sv if sv is not None else ('scr', 'p', v)
                    return ('reg', v)
                if isinstance(idx, tuple) and idx[0] in ('listitem', 'scr'):
                    # index resolved through a list/scratch slot
                    x = self.numval_node(idx)
                    if 'p' in self.spec.get('scratch', []):
                        sv = self.scr.get('p', {}).get(x)
                        return sv if sv is not None else ('scr', 'p', x)
                    return ('reg', self.regidx(x)) if False else ('reg', x)
                if isinstance(idx, tuple) and idx[0] == 'name':
                    v = self.env.get(idx[1])
                    if v is None:
                        raise LiftError(f'p[{idx[1]}] unbound')
                    if v[0] == 'idx':
                        return ('reg', int(v[1]))
                    if v[0] in ('raw', 'imm'):
                        iv = int(v[1])
                        if 'p' in self.spec.get('scratch', []):
                            sv = self.scr.get('p', {}).get(iv)
                            return sv if sv else ('scr', 'p', iv)
                        return ('reg', iv)
                    if v[0] == 'list':
                        return ('scr', 'p', 0)
                    raise LiftError(f'p[{idx[1]}]={v}')
                raise LiftError('p[?]')
            if n == 'o' and 'o' not in self.env:
                x = self.numval_node(idx)
                return ('idx', self.regidx(x))
            if n == 'O' and 'O' not in self.env:
                x = self.numval_node(idx)
                return ('oconst', x)   # O[E] wrapper; [1] unwraps
            if n == 'u' and 'u' not in self.env:
                return ('global', idx)
            if n == 'k' and 'k' not in self.env:
                x = self.numval_node(idx)
                return ('imm', x)
            # scratch arrays (E/Q/I/U...): return slot-value nodes that
            # carry their slot for assignment mutation
            if n in self.scr:
                if isinstance(idx, tuple) and idx[0] == 'imm':
                    v = self.scr[n].get(int(idx[1]))
                    if v is not None:
                        return ('scrval', n, int(idx[1]), v)
                    return ('scr', n, int(idx[1]))
                if isinstance(idx, tuple) and idx[0] == 'name':
                    iv = self.env.get(idx[1])
                    if iv and iv[0] in ('imm', 'raw'):
                        v = self.scr[n].get(int(iv[1]))
                        if v is not None:
                            return ('scrval', n, int(iv[1]), v)
                return ('scr', n, 0)
        # nested index: node[idx]
        return ('index', node, idx)

    def numval_node(self, node):
        if isinstance(node, tuple):
            if node[0] in ('imm', 'raw', 'idx'):
                return int(node[1])
            if node[0] == 'scrval':
                v = node[3]
                if isinstance(v, tuple) and v[0] in ('imm', 'raw', 'idx'):
                    return int(v[1])
                raise LiftError(f'non-numeric scrval {node}')
            if node[0] == 'name':
                return self.numval(node[1])
            if node[0] == 'listitem':
                holder, i = node[1], node[2]
                tgt = None
                if isinstance(holder, tuple) and holder[0] == 'list':
                    tgt = holder
                elif isinstance(holder, tuple) and len(holder) == 2:
                    tgt = self.scr.get(holder[0], {}).get(holder[1])
                elif isinstance(holder, str):
                    tgt = self.env.get(holder)
                if tgt is not None and tgt[0] == 'list' and 0 < i <= len(tgt[1]):
                    it = tgt[1][i - 1]
                    if isinstance(it, tuple) and it[0] in ('imm', 'raw', 'idx'):
                        return int(it[1])
                    raise LiftError(f'non-numeric listitem {node}')
                raise LiftError(f'bad listitem {node}')
            if node[0] == 'scr':
                v = self.scr.get(node[1], {}).get(node[2])
                if v and v[0] in ('imm', 'raw', 'idx'):
                    return int(v[1])
                raise LiftError(f'non-numeric scr {node}')
            if node[0] == 'bin' and node[1] == '+':
                return self.numval_node(node[2]) + self.numval_node(node[3])
            if node[0] == 'un' and node[1] == '#':
                lv = self.env.get(self.render(node[2]))
                if lv and lv[0] == 'list':
                    return len(lv[1])
                raise LiftError(f'non-numeric len {node}')
        raise LiftError(f'non-numeric node {node}')

    # -------------------------------------------------- rendering
    def render(self, node):
        if isinstance(node, str):
            return node
        if node is None:
            return 'nil'
        k = node[0]
        if k == 'imm':
            v = node[1]
            if v is None:
                return 'nil'
            if v is True:
                return 'true'
            if v is False:
                return 'false'
            if isinstance(v, str):
                return v  # pre-rendered (const literal)
            return repr(v) if not float(v).is_integer() else str(int(v))
        if k == 'raw':
            return str(int(node[1]))
        if k == 'oconst1':
            x = int(node[1])
            if x in WRITTEN.get(self.p['pid'], set()):
                return f'K{x}[1]'
            return self.konst(x)
        if k == 'idx':
            return f'r{int(node[1])}'
        if k == 'reg':
            return f'r{int(node[1])}'
        if k == 'name':
            n = node[1]
            v = self.env.get(n)
            if v is not None and isinstance(v, tuple):
                if v[0] == 'imm' and not isinstance(v[1], (int, float)):
                    if v[1] is None:
                        return 'nil'
                    return self.render(v)
                return self.render(v)
            if n == 'E' and 'E' not in self.env:
                return 'true'      # alive flag
            if n == 'W':
                return 'varargs'
            if n == 'b':
                return 'PROTO'
            if n in ('Q',):
                return 'Q'
            return n
        if k == 'bin':
            op, a, b = node[1], node[2], node[3]
            return f'{self.render(a)} {op} {self.render(b)}'
        if k == 'un':
            op, a = node[1], node[2]
            if op == '-':
                return f'-{self.render(a)}'
            inner = self.render(a)
            if isinstance(a, tuple) and a[0] == 'bin':
                inner = f'({inner})'
            return f'{op} {inner}'
        if k == 'index':
            return f'{self.render(node[1])}[{self.render(node[2])}]'
        if k == 'field':
            return f'{self.render(node[1])}.{node[2]}'
        if k == 'global':
            key = self.render(node[1])
            return f'env[{key}]'
        if k == 'call':
            return self.render_call(node[1], node[2])
        if k == 'pack':
            return 'table.pack(' + ', '.join(self.render(a)
                                             for a in node[1]) + ')'
        if k == 'unpack':
            return 'table.unpack(' + ', '.join(self.render(a)
                                               for a in node[1]) + ')'
        if k == 'kitcall':
            nm = {'F.f': 'kit_f', 'F.s': 'kit_s', 'F.j': 'kit_j'}[node[1]]
            return f'{nm}(' + ', '.join(self.render(a) for a in node[2]) + ')'
        if k == 'closure':
            if len(node) > 2 and node[2]:
                return f'closure#{node[1]}(' + ', '.join(node[2]) + ')'
            return f'closure#{node[1]}'
        if k == 'table':
            parts = []
            for f in node[1]:
                if isinstance(f, tuple) and f[0] == 'pair':
                    parts.append(f'{self.render(f[1])} = {self.render(f[2])}')
                elif isinstance(f, tuple) and f[0] == 'item':
                    parts.append(self.render(f[1]))
                else:
                    parts.append(self.render(f))
            return '{' + ', '.join(parts) + '}'
        if k == 'scrval':
            return self.render(node[3])
        if k == 'scr':
            return f'SCR_{node[1]}_{node[2]}'
        if k == 'scrlist':
            return f'SCRLIST_{node[1]}_{node[2]}'
        if k == 'listitem':
            holder = node[1]
            tgt = None
            if isinstance(holder, tuple) and holder[0] == 'list':
                tgt = holder
            elif isinstance(holder, tuple) and len(holder) == 2:
                tgt = self.scr.get(holder[0], {}).get(holder[1])
            elif isinstance(holder, str):
                tgt = self.env.get(holder)
            if tgt is not None and tgt[0] == 'list' \
                    and 0 < node[2] <= len(tgt[1]):
                return self.render(tgt[1][node[2] - 1])
            return f'LI_{holder}_{node[2]}'
        if k == 'plumbing':
            return 'PLUMBING'
        if k == 'len':
            return f'#{self.render(node[1])}'
        return f'?{node}'

    def render_call(self, callee, args):
        argsrc = ', '.join(self.render(a) for a in args)
        return f'{self.render(callee)}({argsrc})'


NOOP_MAGICS = {15569, 37669, 54016}    # integrity checks, never jump


def lift_ins(proto, ins, spec):
    if ins['magic'] in NOOP_MAGICS:
        ex = Exec(proto, ins, spec)
        ex.replay()
        return ex                    # emits nothing: validated no-op
    ex = Exec(proto, ins, spec)
    ex.replay()
    try:
        ex.run()
    except Exception as e:
        ex.err = f'{type(e).__name__}: {e}'
        ex.emit.append(f'VMRAW{ins["magic"]}_P{ins["pc"]} = nil')
    return ex


def one_pass():
    out_lines = []
    ir = []
    for p in prog['protos']:
        name = p['name'].replace('.', '_')
        out_lines.append(f'local function P_{name}(env, ...)')
        if p['T'] > 0:
            out_lines.append('    local ' + ', '.join(
                f'r{i}' for i in range(1, p['T'] + 1)))
        irp = []
        for ins in sorted(p['instructions'], key=lambda x: x['pc']):
            spec = SPECS.get(str(ins['magic']))
            if spec is None or 'error' in spec:
                ex = Exec(p, ins, {'readprog': [], 'core': '', 'scratch': []})
                ex.emit.append(f'VMRAW{ins["magic"]}_P{ins["pc"]} = nil')
                ex.err = 'no spec'
            else:
                ex = lift_ins(p, ins, spec)
            stmts = [s for s in ex.emit if s and s != 'PLUMBING']
            irp.append({'pc': ins['pc'], 'magic': ins['magic'],
                        'stmts': stmts, 'err': ex.err})
            if not stmts:
                continue
            out_lines.append(f'    ::L{ins["pc"]}::')
            for s in stmts:
                for ln in s.split('\n'):
                    out_lines.append(f'        {ln}')
        out_lines.append('end')
        out_lines.append('')
        ir.append({'pid': p['pid'], 'name': p['name'], 'ins': irp,
                   'cells': sorted(WRITTEN.get(p['pid'], set()))})
    return out_lines, ir


def main():
    # pass 1: collect wrapped-constant cells that are written (side effect
    # of the assign() oconst1 branch); pass 2 re-renders reads of those
    # cells as K{n}[1] accesses
    global WRITTEN
    WRITTEN = {}
    one_pass()
    ncells = sum(len(v) for v in WRITTEN.values())
    out_lines, ir = one_pass()
    src = '\n'.join(out_lines)
    (ROOT / 'work' / 'luaq' / 'lifted2.luau').write_text(src)
    json.dump(ir, open(D / 'lifted_ir.json', 'w'), indent=1)
    total = sum(len(x['ins']) for x in ir)
    errs = sum(1 for x in ir for i in x['ins'] if i['err'])
    empty = sum(1 for x in ir for i in x['ins'] if not i['stmts'])
    print(f'wrote lifted2.luau: {len(src)} bytes; {total} instructions, '
          f'{errs} errors, {empty} empty (no-op), '
          f'{len(WRITTEN)} protos with {ncells} written cells')
    if errs:
        from collections import Counter
        c = Counter(i['magic'] for x in ir for i in x['ins'] if i['err'])
        print('error magics:', dict(c.most_common(15)))


if __name__ == '__main__':
    main()
