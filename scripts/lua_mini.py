#!/usr/bin/env python3
"""lua_mini.py -- a tree-walking interpreter for the Lua/Luau subset used by
Luraph v15.x loader machines (decompressors, deserializers, dispatchers).

Supported: locals, multiple assignment, if/elseif/else, while, repeat..until,
numeric for, generic for (pairs/ipairs/next), function literals with upvalues
and varargs, method calls, table constructors, string escapes, compound
assignment (+= -= *= /=), Lua value semantics (doubles, floored %, multiple
returns expanding in last position, nil-truthiness, # length).

The host supplies builtins (buffer ops, string ops, bit32, table ops) as a
globals dict; machine tables are plain dicts whose function entries may be
either interpreted closures or Python callables.

Usage:
    import lua_mini
    fn = lua_mini.compile_function(src_text, builtins)
    rets = fn(args...)
"""
import math

M32 = 0xFFFFFFFF


# ---------------- lexer ----------------

KEYWORDS = {'and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for',
            'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat',
            'return', 'then', 'true', 'until', 'while'}
SYMBOLS = ['...', '==', '~=', '<=', '>=', '+=', '-=', '*=', '/=', '%=', '^=',
           '..', '//', '::', '+', '-', '*', '/', '%', '^', '#', '<', '>', '=',
           '(', ')', '{', '}', '[', ']', ';', ':', ',', '.']


class Tok:
    __slots__ = ('kind', 'val', 'pos')

    def __init__(self, kind, val, pos):
        self.kind, self.val, self.pos = kind, val, pos

    def __repr__(self):
        return f'{self.kind}:{self.val!r}'


def lex(src):
    toks = []
    i, n = 0, len(src)
    while i < n:
        c = src[i]
        if c in ' \t\r\n':
            i += 1
            continue
        if src.startswith('--', i):
            j = src.find('\n', i)
            if src.startswith('--[[', i):
                k = src.find(']]', i + 4)
                i = (k + 2) if k >= 0 else n
            else:
                i = (j + 1) if j >= 0 else n
            continue
        if c.isdigit() or (c == '.' and i + 1 < n and src[i + 1].isdigit()):
            j = i
            hexnum = src.startswith(('0x', '0X'), i)
            if hexnum:
                j = i + 2
                while j < n and src[j] in '0123456789abcdefABCDEF':
                    j += 1
                val = int(src[i:j], 16)
            else:
                while j < n and (src[j].isdigit() or src[j] == '.'):
                    j += 1
                if j < n and src[j] in 'eE':
                    j += 1
                    if j < n and src[j] in '+-':
                        j += 1
                    while j < n and src[j].isdigit():
                        j += 1
                val = float(src[i:j])
            toks.append(Tok('num', val, i))
            i = j
            continue
        if c.isalpha() or c == '_':
            j = i
            while j < n and (src[j].isalnum() or src[j] == '_'):
                j += 1
            w = src[i:j]
            toks.append(Tok('kw' if w in KEYWORDS else 'name', w, i))
            i = j
            continue
        if c in '"\'':
            q = c
            j = i + 1
            buf = []
            while j < n:
                ch = src[j]
                if ch == '\\':
                    nx = src[j + 1]
                    mp = {'n': '\n', 't': '\t', 'r': '\r', 'a': '\a', 'b': '\b',
                          'f': '\f', 'v': '\v', '\\': '\\', '"': '"', "'": "'",
                          '\n': '\n'}
                    if nx in mp:
                        buf.append(mp[nx])
                        j += 2
                    elif nx == 'x':
                        buf.append(chr(int(src[j + 2:j + 4], 16)))
                        j += 4
                    elif nx.isdigit():
                        buf.append(chr(int(src[j + 1:j + 4].ljust(3, ' ')[:3], 10) & 0xFF) if src[j+1:j+4].isdigit() else '')
                        k = j + 1
                        digits = ''
                        while k < n and len(digits) < 3 and src[k].isdigit():
                            digits += src[k]
                            k += 1
                        buf[-1] = chr(int(digits) & 0xFF)
                        j = k
                    elif nx == 'z':
                        k = j + 1
                        while k < n and src[k] in ' \t\r\n':
                            k += 1
                        j = k
                    else:
                        buf.append(nx)
                        j += 2
                    continue
                if ch == q:
                    j += 1
                    break
                buf.append(ch)
                j += 1
            toks.append(Tok('str', ''.join(buf), i))
            i = j
            continue
        if src.startswith('[', i):
            m = 0
            k = i
            while k < n and src[k] == '[':
                k += 1
                m += 1
            if m >= 1 and k < n and src[k] == '=':
                # long string [=[...]=] etc.
                eq = 0
                k = i + 1
                while k < n and src[k] == '=':
                    eq += 1
                    k += 1
                if k < n and src[k] == '[':
                    closer = ']' + '=' * eq + ']'
                    j = src.find(closer, k + 1)
                    body = src[k + 1:j]
                    if body.startswith('\n'):
                        body = body[1:]
                    toks.append(Tok('str', body, i))
                    i = j + len(closer)
                    continue
        for sym in SYMBOLS:
            if src.startswith(sym, i):
                toks.append(Tok('sym', sym, i))
                i += len(sym)
                break
        else:
            raise SyntaxError(f'unexpected char {c!r} at {i}')
    toks.append(Tok('eof', None, n))
    return toks


# ---------------- parser (precedence-climbing) ----------------

class Parser:
    def __init__(self, toks):
        self.toks = toks
        self.i = 0

    def peek(self, k=0):
        return self.toks[min(self.i + k, len(self.toks) - 1)]

    def next(self):
        t = self.toks[self.i]
        self.i += 1
        return t

    def accept(self, kind, val=None):
        t = self.peek()
        if t.kind == kind and (val is None or t.val == val):
            return self.next()
        return None

    def expect(self, kind, val=None):
        t = self.accept(kind, val)
        if t is None:
            raise SyntaxError(f'expected {val or kind}, got {self.peek()!r} at {self.peek().pos}')
        return t

    def block(self, terminators=()):
        stmts = []
        while True:
            t = self.peek()
            if t.kind == 'eof':
                break
            if t.kind == 'kw' and t.val in terminators:
                break
            if t.kind == 'sym' and t.val == ';':
                self.next()
                continue
            st = self.statement()
            if st is not None:
                stmts.append(st)
            if self.accept('kw', 'return'):
                exprs = self.exprlist_opt()
                stmts.append(('return', exprs))
                # optional ';'
                self.accept('sym', ';')
                break
        return stmts

    def exprlist_opt(self):
        if self.peek().kind in ('kw', 'sym') and (
                (self.peek().kind == 'kw' and self.peek().val in ('end', 'else', 'elseif', 'until', 'do')) or
                (self.peek().kind == 'sym' and self.peek().val == ';')):
            return []
        return self.exprlist()

    def exprlist(self):
        exprs = [self.expr()]
        while self.accept('sym', ','):
            exprs.append(self.expr())
        return exprs

    def statement(self):
        t = self.peek()
        if t.kind == 'kw':
            if t.val == 'local':
                self.next()
                if self.accept('kw', 'function'):
                    name = self.expect('name').val
                    fn = self.funcbody()
                    return ('localfunc', name, fn)
                names = [self.expect('name').val]
                while self.accept('sym', ','):
                    names.append(self.expect('name').val)
                exprs = []
                if self.accept('sym', '='):
                    exprs = self.exprlist()
                return ('local', names, exprs)
            if t.val == 'if':
                return self.ifstmt()
            if t.val == 'while':
                self.next()
                cond = self.expr()
                self.expect('kw', 'do')
                body = self.block(('end',))
                self.expect('kw', 'end')
                return ('while', cond, body)
            if t.val == 'repeat':
                self.next()
                body = self.block(('until',))
                self.expect('kw', 'until')
                cond = self.expr()
                return ('repeat', body, cond)
            if t.val == 'for':
                self.next()
                name = self.expect('name').val
                if self.accept('sym', '='):
                    a = self.expr()
                    self.expect('sym', ',')
                    b = self.expr()
                    c = None
                    if self.accept('sym', ','):
                        c = self.expr()
                    self.expect('kw', 'do')
                    body = self.block(('end',))
                    self.expect('kw', 'end')
                    return ('fornum', name, a, b, c, body)
                names = [name]
                while self.accept('sym', ','):
                    names.append(self.expect('name').val)
                self.expect('kw', 'in')
                exprs = self.exprlist()
                self.expect('kw', 'do')
                body = self.block(('end',))
                self.expect('kw', 'end')
                return ('forin', names, exprs, body)
            if t.val == 'function':
                self.next()
                target = self.expect('name').val
                idx = []
                while True:
                    if self.accept('sym', '.'):
                        idx.append(('.', self.expect('name').val))
                    elif self.accept('sym', ':'):
                        idx.append((':', self.expect('name').val))
                        break
                    else:
                        break
                fn = self.funcbody()
                return ('funcdecl', target, idx, fn)
            if t.val == 'do':
                self.next()
                body = self.block(('end',))
                self.expect('kw', 'end')
                return ('do', body)
            if t.val == 'break':
                self.next()
                return ('break',)
            if t.val == 'return':
                self.next()
                exprs = self.exprlist_opt()
                self.accept('sym', ';')
                return ('return', exprs)
        # expression statement: assignment or call
        e = self.suffixed()
        if isinstance(e, tuple) and e[0] in ('call', 'methcall'):
            return ('exprstat', e)
        # assignment
        targets = [e]
        while self.accept('sym', ','):
            targets.append(self.suffixed())
        op = self.peek()
        compound = None
        if op.kind == 'sym' and op.val in ('+=', '-=', '*=', '/=', '%='):
            self.next()
            compound = op.val
            rhs = [self.expr()]
        else:
            self.expect('sym', '=')
            rhs = self.exprlist()
        return ('assign', targets, rhs, compound)

    def ifstmt(self):
        self.expect('kw', 'if')
        cond = self.expr()
        self.expect('kw', 'then')
        body = self.block(('else', 'elseif', 'end'))
        clauses = [(cond, body)]
        while True:
            t = self.accept('kw', 'elseif')
            if t:
                c2 = self.expr()
                self.expect('kw', 'then')
                b2 = self.block(('else', 'elseif', 'end'))
                clauses.append((c2, b2))
                continue
            t = self.accept('kw', 'else')
            if t:
                b3 = self.block(('end',))
                clauses.append((None, b3))
            self.expect('kw', 'end')
            break
        return ('if', clauses)

    def funcbody(self):
        params = []
        vararg = False
        self.expect('sym', '(')
        if not self.accept('sym', ')'):
            while True:
                t = self.peek()
                if t.kind == 'name':
                    params.append(self.next().val)
                    if self.accept('sym', ','):
                        continue
                    self.expect('sym', ')')
                    break
                if t.kind == 'sym' and t.val == '...':
                    self.next()
                    vararg = True
                    self.expect('sym', ')')
                    break
                raise SyntaxError(f'bad param {t!r}')
        body = self.block(('end',))
        self.expect('kw', 'end')
        return (params, vararg, body)

    # ---- expressions ----
    def expr(self):
        return self.binary(0)

    BINOPS = {
        'or': (1, 'or'), 'and': (2, 'and'),
        '<': (3, 'cmp'), '>': (3, 'cmp'), '<=': (3, 'cmp'), '>=': (3, 'cmp'),
        '~=': (3, 'cmp'), '==': (3, 'cmp'),
        '..': (4, 'concat'),  # right assoc handled below
        '+': (5, 'arith'), '-': (5, 'arith'),
        '*': (6, 'arith'), '/': (6, 'arith'), '%': (6, 'arith'),
        '//': (6, 'arith'), '^': (8, 'arith'),
    }

    def binary(self, minp):
        left = self.unary()
        while True:
            t = self.peek()
            if t.kind != 'sym' and not (t.kind == 'kw' and t.val in ('and', 'or')):
                break
            info = self.BINOPS.get(t.val)
            if info is None:
                break
            prec, _kind = info
            if prec < minp:
                break
            op = self.next().val
            if op == '..':
                right = self.binary(prec)      # right assoc
            elif op == '^':
                right = self.binary(prec - 1)  # right assoc in Lua
            else:
                right = self.binary(prec + 1)
            left = ('binop', op, left, right)
        return left

    def unary(self):
        t = self.peek()
        if t.kind == 'kw' and t.val == 'not':
            self.next()
            return ('unop', 'not', self.unary())
        if t.kind == 'sym' and t.val == '-':
            self.next()
            return ('unop', '-', self.unary())
        if t.kind == 'sym' and t.val == '#':
            self.next()
            return ('unop', '#', self.unary())
        return self.suffixed()

    def ifexpr(self):
        self.expect('kw', 'if')
        clauses = []
        cond = self.expr()
        self.expect('kw', 'then')
        v = self.expr()
        clauses.append((cond, v))
        while self.accept('kw', 'elseif'):
            c2 = self.expr()
            self.expect('kw', 'then')
            v2 = self.expr()
            clauses.append((c2, v2))
        self.expect('kw', 'else')
        ve = self.expr()
        return ('ifexpr', clauses, ve)

    def primary(self):
        t = self.peek()
        if t.kind == 'kw' and t.val == 'if':
            return self.ifexpr()
        if t.kind == 'num':
            self.next()
            return ('num', t.val)
        if t.kind == 'str':
            self.next()
            return ('str', t.val)
        if t.kind == 'kw' and t.val in ('nil', 'true', 'false'):
            self.next()
            return ('const', t.val)
        if t.kind == 'kw' and t.val == 'function':
            self.next()
            return ('func', self.funcbody())
        if t.kind == 'sym' and t.val == '...':
            self.next()
            return ('vararg',)
        if t.kind == 'sym' and t.val == '(':
            self.next()
            e = self.expr()
            self.expect('sym', ')')
            return ('paren', e)
        if t.kind == 'sym' and t.val == '{':
            return self.tablector()
        if t.kind == 'name':
            self.next()
            return ('name', t.val)
        raise SyntaxError(f'unexpected token {t!r} in expression at {t.pos}')

    def tablector(self):
        self.expect('sym', '{')
        items = []
        while True:
            t = self.peek()
            if t.kind == 'sym' and t.val == '}':
                self.next()
                break
            if self.accept('sym', '['):
                k = self.expr()
                self.expect('sym', ']')
                self.expect('sym', '=')
                v = self.expr()
                items.append(('kv', k, v))
            else:
                e = self.expr()
                if self.accept('sym', '='):
                    # name = value
                    if e[0] == 'name':
                        v = self.expr()
                        items.append(('kv', ('str', e[1]), v))
                    else:
                        raise SyntaxError('bad table field')
                else:
                    items.append(('item', e))
            if not (self.accept('sym', ',') or self.accept('sym', ';')):
                t = self.peek()
                if t.kind == 'sym' and t.val == '}':
                    self.next()
                    break
                raise SyntaxError(f'expected , or }} in table at {t.pos}')
        return ('table', items)

    def suffixed(self):
        e = self.primary()
        while True:
            t = self.peek()
            if t.kind == 'sym' and t.val == '.':
                self.next()
                name = self.expect('name').val
                e = ('index', e, ('str', name))
            elif t.kind == 'sym' and t.val == '[':
                self.next()
                k = self.expr()
                self.expect('sym', ']')
                e = ('index', e, k)
            elif t.kind == 'sym' and t.val == ':':
                self.next()
                name = self.expect('name').val
                args = self.callargs()
                e = ('methcall', e, name, args)
            elif t.kind == 'sym' and t.val == '(':
                args = self.callargs()
                e = ('call', e, args)
            elif t.kind == 'str' and e[0] in ('name', 'index', 'call', 'methcall', 'paren'):
                e = ('call', e, [('str', t.val)])
                self.next()
            elif t.kind == 'sym' and t.val == '{':
                tbl = self.tablector()
                e = ('call', e, [tbl])
            else:
                break
        return e

    def callargs(self):
        self.expect('sym', '(')
        args = []
        t = self.peek()
        if t.kind == 'sym' and t.val == ')':
            self.next()
            return args
        args = self.exprlist()
        self.expect('sym', ')')
        return args


# ---------------- runtime ----------------

class LuaTable:
    """Dict-backed table with 1-based array convenience."""
    __slots__ = ('hash', 'mt')

    def __init__(self):
        self.hash = {}
        self.mt = None

    def get(self, k):
        return self.hash.get(k)

    def set(self, k, v):
        if v is None:
            self.hash.pop(k, None)
        else:
            self.hash[k] = v

    def length(self):
        n = 0
        while (n + 1) in self.hash:
            n += 1
        return n


class Env:
    __slots__ = ('vars', 'parent')

    def __init__(self, parent=None):
        self.vars = {}
        self.parent = parent

    def get(self, name):
        e = self
        while e is not None:
            if name in e.vars:
                return e.vars[name]
            e = e.parent
        raise NameError(f'undefined local {name}')

    def set_existing(self, name, v):
        e = self
        while e is not None:
            if name in e.vars:
                e.vars[name] = v
                return
            e = e.parent
        raise NameError(f'assign to undefined local {name}')

    def declare(self, name, v=None):
        self.vars[name] = v


class LuaFunction:
    __slots__ = ('params', 'vararg', 'body', 'env', 'name', 'interp')

    def __init__(self, params, vararg, body, env, interp, name='<anon>'):
        self.params, self.vararg, self.body = params, vararg, body
        self.env, self.interp, self.name = env, interp, name

    def __call__(self, *args):
        return self.interp.call(self, list(args))


class BreakEx(Exception):
    pass


class ReturnEx(Exception):
    def __init__(self, vals):
        self.vals = vals


class Interp:
    def __init__(self, builtins):
        self.g = builtins

    def call(self, fn, args):
        if isinstance(fn, LuaFunction):
            env = Env(fn.env)
            for i, p in enumerate(fn.params):
                env.declare(p, args[i] if i < len(args) else None)
            if fn.vararg:
                env.declare('...', tuple(args[len(fn.params):]))
            try:
                self.exec_block(fn.body, env)
            except ReturnEx as r:
                return r.vals
            return []
        # python callable
        r = fn(*args)
        if isinstance(r, list):
            return r
        if isinstance(r, tuple):
            return list(r)
        return [r]

    def exec_block(self, stmts, env):
        for st in stmts:
            # Lua scoping: each `local`/`local function` opens a new scope
            # layer covering the rest of the block; closures created later
            # capture the later variable.
            if st[0] in ('local', 'localfunc'):
                env = Env(env)
            self.exec(st, env)

    def exec(self, st, env):
        kind = st[0]
        if kind == 'local':
            _, names, exprs = st
            vals = self.eval_multi(exprs, env, len(names))
            for n, v in zip(names, vals):
                env.declare(n, v)
        elif kind == 'localfunc':
            _, name, fn = st
            env.declare(name, None)
            env.vars[name] = LuaFunction(fn[0], fn[1], fn[2], env, self, name)
        elif kind == 'assign':
            _, targets, rhs, compound = st
            if compound:
                cur = self.eval(targets[0], env)
                v = self.eval(rhs[0], env)
                op = compound[0]
                if op == '+':
                    nv = arith('+', cur, v)
                elif op == '-':
                    nv = arith('-', cur, v)
                elif op == '*':
                    nv = arith('*', cur, v)
                elif op == '/':
                    nv = arith('/', cur, v)
                elif op == '%':
                    nv = arith('%', cur, v)
                else:
                    raise NotImplementedError(compound)
                self.assign(targets[0], nv, env)
            else:
                vals = self.eval_multi(rhs, env, len(targets))
                for t, v in zip(targets, vals):
                    self.assign(t, v, env)
        elif kind == 'if':
            _, clauses = st
            for cond, body in clauses:
                if cond is None or truthy(self.eval(cond, env)):
                    self.exec_block(body, Env(env))
                    return
        elif kind == 'while':
            _, cond, body = st
            while truthy(self.eval(cond, env)):
                try:
                    self.exec_block(body, Env(env))
                except BreakEx:
                    break
        elif kind == 'repeat':
            _, body, cond = st
            while True:
                e2 = Env(env)
                try:
                    self.exec_block(body, e2)
                except BreakEx:
                    break
                if truthy(self.eval(cond, e2)):
                    break
        elif kind == 'fornum':
            _, name, a, b, c, body = st
            av = self.eval(a, env)
            bv = self.eval(b, env)
            cv = self.eval(c, env) if c is not None else 1.0
            iv = av
            while (cv > 0 and iv <= bv) or (cv < 0 and iv >= bv):
                e2 = Env(env)
                e2.declare(name, iv)
                try:
                    self.exec_block(body, e2)
                except BreakEx:
                    break
                iv += cv
        elif kind == 'forin':
            _, names, exprs, body = st
            it, ctrl, closing = self.eval_multi(exprs, env, 3)
            while True:
                results = self.call_iter(it, ctrl, closing)
                if len(results) < len(names):
                    results = results + [None] * (len(names) - len(results))
                if results[0] is None:
                    break
                e2 = Env(env)
                for n, v in zip(names, results):
                    e2.declare(n, v)
                try:
                    self.exec_block(body, e2)
                except BreakEx:
                    break
                ctrl = results[1] if len(results) > 1 else None
        elif kind == 'funcdecl':
            _, target, idx, fn = st
            # build a.b.c or a:b
            val = LuaFunction(fn[0], fn[1], fn[2], env, self)
            if not idx:
                env.set_existing(target, val)
                return
            tbl = self.eval(('name', target), env)
            for kind2, name in idx[:-1]:
                tbl = index(tbl, name)
            lastkind, lastname = idx[-1]
            if lastkind == ':':
                # method: implicit self
                orig = (fn[0], fn[1], fn[2])
                val = LuaFunction(['self'] + orig[0], orig[1], orig[2], env, self)
            index(tbl, lastname, setto=val)
        elif kind == 'do':
            _, body = st
            self.exec_block(body, Env(env))
        elif kind == 'break':
            raise BreakEx()
        elif kind == 'return':
            _, exprs = st
            vals = self.eval_multi(exprs, env, -1)
            raise ReturnEx(vals)
        elif kind == 'exprstat':
            _, e = st
            self.eval(e, env)
        else:
            raise NotImplementedError(kind)

    def call_iter(self, it, ctrl, closing):
        if isinstance(it, LuaFunction) or callable(it):
            return it(ctrl, closing) if not isinstance(it, LuaFunction) else self.call(it, [ctrl, closing])
        raise TypeError('bad iterator')

    def assign(self, target, v, env):
        k = target[0]
        if k == 'name':
            env.set_existing(target[1], v)
        elif k == 'index':
            tbl = self.eval(target[1], env)
            key = self.eval(target[2], env)
            index(tbl, key, setto=v)
        else:
            raise NotImplementedError(f'assign to {k}')

    def eval_multi(self, exprs, env, want):
        vals = []
        for i, e in enumerate(exprs):
            if i == len(exprs) - 1:
                v = self.eval(e, env, multi=True)
                if isinstance(v, tuple):
                    vals.extend(v)
                elif isinstance(v, list) and e[0] in ('call', 'methcall'):
                    vals.extend(v)
                else:
                    vals.append(v)
            else:
                vals.append(self.eval(e, env))
        if want >= 0:
            while len(vals) < want:
                vals.append(None)
            vals = vals[:want]
        return vals

    def eval(self, e, env, multi=False):
        k = e[0]
        if k == 'num':
            return e[1]
        if k == 'str':
            return e[1]
        if k == 'const':
            return {'nil': None, 'true': True, 'false': False}[e[1]]
        if k == 'vararg':
            va = env.get('...')
            return va if multi else (va[0] if va else None)
        if k == 'name':
            v = env.get(e[1])
            return v
        if k == 'index':
            tbl = self.eval(e[1], env)
            key = self.eval(e[2], env)
            return index(tbl, key)
        if k == 'call':
            fn = self.eval(e[1], env)
            args = self.eval_args(e[2], env)
            r = self.call(fn, args)
            return r if multi else (r[0] if r else None)
        if k == 'methcall':
            obj = self.eval(e[1], env)
            mname = e[2]
            fn = index(obj, mname)
            args = self.eval_args(e[3], env)
            r = self.call(fn, [obj] + args)
            return r if multi else (r[0] if r else None)
        if k == 'paren':
            v = self.eval(e[1], env)
            return v
        if k == 'binop':
            return self.eval_binop(e, env)
        if k == 'unop':
            op = e[1]
            v = self.eval(e[2], env)
            if op == 'not':
                return not truthy(v)
            if op == '-':
                return -v
            if op == '#':
                if isinstance(v, (str, bytes)):
                    return len(v)
                if isinstance(v, LuaTable):
                    return v.length()
                if isinstance(v, dict):
                    n = 0
                    while (n + 1) in v:
                        n += 1
                    return n
                raise TypeError('# on ' + str(type(v)))
        if k == 'func':
            params, vararg, body = e[1]
            return LuaFunction(params, vararg, body, env, self)
        if k == 'table':
            return self.eval_table(e[1], env)
        if k == 'ifexpr':
            _, clauses, ve = e
            for cond, v2 in clauses:
                if truthy(self.eval(cond, env)):
                    return self.eval(v2, env)
            return self.eval(ve, env)
        if k == 'paren':
            pass
        raise NotImplementedError(f'eval {k}')

    def eval_table(self, items, env):
        t = LuaTable()
        idx = 1
        for it in items:
            if it[0] == 'kv':
                key = self.eval(it[1], env)
                v = self.eval(it[2], env)
                t.set(key if not isinstance(key, float) or key % 1 else int(key), v)
            else:
                v = self.eval(it[1], env) if len(it) > 1 else None
                if it[0] == 'item':
                    v = self.eval(it[1], env)
                    if isinstance(it[1], tuple) and it[1][0] in ('call', 'vararg'):
                        mv = self.eval(it[1], env, multi=True)
                        if isinstance(mv, tuple):
                            for x in mv:
                                t.set(idx, x)
                                idx += 1
                            continue
                        if isinstance(mv, list):
                            for x in mv:
                                t.set(idx, x)
                                idx += 1
                            continue
                    t.set(idx, v)
                    idx += 1
        return t

    def eval_args(self, args, env):
        vals = []
        for i, a in enumerate(args):
            if i == len(args) - 1:
                v = self.eval(a, env, multi=True)
                if isinstance(a, tuple) and a[0] in ('call', 'methcall', 'vararg'):
                    if isinstance(v, (tuple, list)):
                        vals.extend(v)
                    else:
                        vals.append(v)
                else:
                    vals.append(v)
            else:
                vals.append(self.eval(a, env))
        return vals

    def eval_binop(self, e, env):
        op = e[1]
        if op == 'and':
            v = self.eval(e[2], env)
            return self.eval(e[3], env) if truthy(v) else v
        if op == 'or':
            v = self.eval(e[2], env)
            return v if truthy(v) else self.eval(e[3], env)
        a = self.eval(e[2], env)
        b = self.eval(e[3], env)
        if op in ('+', '-', '*', '/', '%', '^', '//'):
            return arith(op, a, b)
        if op == '..':
            return tostr(a) + tostr(b)
        if op == '==':
            return eq(a, b)
        if op == '~=':
            return not eq(a, b)
        if op == '<':
            return a < b
        if op == '>':
            return a > b
        if op == '<=':
            return a <= b
        if op == '>=':
            return a >= b
        raise NotImplementedError(op)


# ---- value helpers ----

def truthy(v):
    return v is not None and v is not False


def eq(a, b):
    return a is b if (a is None or isinstance(a, bool)) else a == b


def tostr(v):
    if isinstance(v, str):
        return v
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if v is None:
        return 'nil'
    if isinstance(v, float):
        if v == int(v) and abs(v) < 1e15:
            return str(int(v))
        return repr(v)
    if isinstance(v, LuaTable):
        return 'table: 0x%08x' % id(v)
    if isinstance(v, bytearray):
        return bytes(v).decode('latin1')
    return str(v)


def arith(op, a, b):
    if isinstance(a, str):
        a = float(a)
    if isinstance(b, str):
        b = float(b)
    if op == '+':
        return a + b
    if op == '-':
        return a - b
    if op == '*':
        return a * b
    if op == '/':
        return a / b
    if op == '%':
        return a - math.floor(a / b) * b
    if op == '^':
        return a ** b
    if op == '//':
        return math.floor(a / b) if b != 0 else None
    raise NotImplementedError(op)


def index(tbl, key, setto=None):
    if isinstance(tbl, LuaTable):
        if isinstance(key, float) and key == int(key):
            key = int(key)
        if setto is not None:
            tbl.set(key, setto)
            return None
        v = tbl.get(key)
        return v
    if isinstance(tbl, dict):
        if isinstance(key, float) and key == int(key):
            key = int(key)
        if setto is not None:
            tbl[key] = setto
            return None
        return tbl.get(key)
    if isinstance(tbl, (list,)):
        if setto is not None:
            tbl[int(key) - 1] = setto
            return None
        return tbl[int(key) - 1]
    if isinstance(tbl, str):
        if setto is not None:
            raise TypeError('string index assign')
        if key == 'len':
            return len(tbl)
        raise TypeError(f'no member {key} on string')
    if setto is not None:
        raise TypeError(f'index assign on {type(tbl)}')
    if tbl is None:
        raise TypeError(f'attempt to index nil with {key!r}')
    raise TypeError(f'attempt to index {type(tbl)} with {key!r}')


# ---------------- compile entry ----------------

_INTERP = None


def get_interp(builtins):
    global _INTERP
    if _INTERP is None:
        _INTERP = Interp(builtins)
    return _INTERP


def compile_function(src, builtins, name='<fn>'):
    """Compile `function(...) ... end` source into a callable."""
    toks = lex(src)
    p = Parser(toks)
    # expect 'function' ... or an expression
    body = None
    vararg = False
    params = []
    if p.peek().kind == 'kw' and p.peek().val == 'function':
        p.next()
        # skip dotted name if present (function a.b.c)
        if p.peek().kind == 'name':
            p.next()
            while True:
                if p.accept('sym', '.'):
                    p.expect('name')
                elif p.accept('sym', ':'):
                    params.insert(0, 'self')
                    p.expect('name')
                    break
                else:
                    break
        params2, vararg, body = p.funcbody()
        params.extend(params2)
    else:
        body = p.block()
    interp = get_interp(builtins)
    env = Env()
    return LuaFunction(params, vararg, body, env, interp, name)
