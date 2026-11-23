#!/usr/bin/env python3
"""luau_eval.py -- Luau-subset AST evaluator for L2 payload-VM op bodies.
Executes statements/expressions from luau-ast JSON against a scope dict.
Supports: locals, assignment(multi), if/elseif/else, numeric for, while,
repeat, do, return(multi), break(via exception), calls (builtin + python),
indexing, arithmetic/compare/bit32 ops, table constructors, varargs.
"""

class BreakEx(Exception): pass
class ReturnEx(Exception):
    def __init__(self, vals): self.vals = vals

class LuauTable:
    """dict-backed table with Lua-ish semantics (hash part only)."""
    __slots__ = ('h', 'mt')
    def __init__(self): self.h = {}; self.mt = None
    def get(self, k):
        v = self.h.get(k)
        if v is None and self.mt is not None:
            f = self.mt.h.get('__index')
            if callable(f) and not isinstance(f, LuauTable):
                return f(self, k)
            if isinstance(f, LuauTable):
                return f.get(k)
        return v
    def set(self, k, v):
        if self.mt is not None:
            f = self.mt.h.get('__newindex')
            if callable(f) and not isinstance(f, LuauTable):
                f(self, k, v); return
            if isinstance(f, LuauTable):
                f.set(k, v); return
        self.h[k] = v
    def __repr__(self): return f'Tbl{list(self.h)[:8]}'

class PyFn:
    __slots__ = ('fn', 'name')
    def __init__(self, fn, name='pyfn'): self.fn = fn; self.name = name
    def __call__(self, *a): return self.fn(*a)
    def __repr__(self): return f'fn:{self.name}'

class ProtoClosure:
    """payload closure materialized from a proto (run by the VM driver)."""
    __slots__ = ('proto', 'driver', 'upvals')
    def __init__(self, proto, driver, upvals=None):
        self.proto = proto; self.driver = driver; self.upvals = upvals or {}
    def __repr__(self): return f'proto-closure({self.proto})'

class AstClosure:
    """closure created from an AstExprFunction inside an op body.
    Captures the defining scope dict by reference (upvalues read live)."""
    __slots__ = ('fnode', 'scope', 'ev')
    def __init__(self, fnode, scope, ev):
        self.fnode = fnode; self.scope = scope; self.ev = ev
    def __call__(self, *args):
        return self.call(*args)
    def call(self, *args):
        ev = self.ev
        fnode = self.fnode
        names = []
        for a in (fnode.get('args') or []):
            nm = (a.get('local') or {}).get('name') if a.get('local') else None
            if nm is None: nm = a.get('name')
            names.append(nm)
        sc = dict(self.scope)
        varg = list(args[len(names):])
        sc['...'] = varg
        for i, nm in enumerate(names):
            sc[nm] = args[i] if i < len(args) else None
        try:
            body = ((fnode.get('body') or {}).get('body')) or []
            ev.exec_block(body, sc)
            return []
        except ReturnEx as rx:
            return rx.vals
    def __repr__(self): return f'ast-closure({(self.fnode.get("location") or "?")})'

M32 = 0xFFFFFFFF

def to32(x):
    return int(x) & M32

def truthy(v):
    if isinstance(v, list):
        v = v[0] if v else None
    return v is not None and v is not False

# ---------- builtins ----------
def b_create(n):
    t = LuauTable()
    if isinstance(n, (int, float)):
        t.h['#arr'] = int(n)
    return t
def _tget(t, k):
    if isinstance(t, LuauTable): return t.h.get(k)
    if isinstance(t, dict): return t.get(k)
    return None
def _tset(t, k, v):
    if isinstance(t, LuauTable): t.h[k] = v
    elif isinstance(t, dict): t[k] = v
def b_move(src, f, e, t_, dst):
    for i in range(int(f), int(e) + 1):
        _tset(dst, int(t_) + i - int(f), _tget(src, i))
    return dst
def b_pack(*a):
    t = LuauTable()
    for i, v in enumerate(a): t.h[i + 1] = v
    t.h['n'] = len(a)
    return t
def b_unpack(t, i=1, j=None):
    if j is None:
        j = _tget(t, 'n', 0) if False else _tget(t, 'n')
        if j is None: j = 0
    return [_tget(t, x) for x in range(int(i), int(j) + 1)]
def b_concat(t, sep='', i=1, j=None):
    if j is None: j = _tget(t, 'n') or 0
    return str(sep).join(str(_tget(t, x)) for x in range(int(i), int(j) + 1))
def b_insert(t, *a):
    if len(a) == 2:
        t.h[max(t.h.keys(), default=0) + 1] = a[1] if False else a[1]
        t.h[len([x for x in t.h if isinstance(x, int)])] = a[1]
    else:
        pos, v = a[0], a[1]
        n = len([x for x in t.h if isinstance(x, int)])
        for i in range(n, int(pos) - 1, -1):
            t.h[i + 1] = t.h.get(i)
        t.h[int(pos)] = v
def b_sub(s, i, j=None):
    s = str(s); i = int(i)
    if j is None: j = len(s)
    else: j = int(j)
    if i < 0: i = len(s) + i + 1
    if j < 0: j = len(s) + j + 1
    if i < 1: i = 1
    if j > len(s): j = len(s)
    return s[i - 1:j] if i <= j else ''
def b_byte(s, i=1, j=None):
    s = str(s)
    if j is None: j = int(i)
    return [ord(c) for c in s[int(i) - 1:int(j)]]
def b_char(*a): return ''.join(chr(int(c) & 0xFF) for c in a)
def b_rep(s, n): return str(s) * max(0, int(n))
def b_len(*a): pass
def b_format(fmt, *a):
    out = str(fmt); ai = 0
    i = 0
    res = ''
    while i < len(out):
        c = out[i]
        if c == '%':
            spec = out[i + 1]
            if spec == '%': res += '%'; i += 2; continue
            if spec == 'd' or spec == 'i':
                v = a[ai]; ai += 1
                res += str(int(v)); i += 2; continue
            if spec == 's':
                v = a[ai]; ai += 1
                res += (str(v) if not isinstance(v, float) else repr(v)); i += 2; continue
            if spec in 'fge':
                v = a[ai]; ai += 1
                res += (('%.6f' % float(v)) if spec == 'f' else (('%.6g' % float(v))))
                i += 2; continue
            if spec in 'xX':
                v = a[ai]; ai += 1
                res += format(int(v) & M32, 'x' if spec == 'x' else 'X'); i += 2; continue
            if spec == 'q':
                v = a[ai]; ai += 1
                res += '"' + str(v).replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n') + '"'; i += 2; continue
            if spec == 'c':
                v = a[ai]; ai += 1
                res += chr(int(v) & 0xFF); i += 2; continue
        res += c; i += 1
    return res
def b_tostring(v):
    if isinstance(v, str): return v
    if isinstance(v, bool): return 'true' if v else 'false'
    if isinstance(v, float) and v == int(v): return str(int(v))
    if isinstance(v, LuauTable): return 'table: 0x0'
    if isinstance(v, (PyFn, ProtoClosure, AstClosure)): return 'function: 0x0'
    if v is None: return 'nil'
    return str(v)
def b_tonumber(v, base=None):
    if isinstance(v, (int, float)) and not isinstance(v, bool): return v
    if isinstance(v, str):
        try:
            return int(v, int(base) if base else 10) if base else float(v) if ('.' in v or 'e' in v.lower()) else int(v)
        except ValueError:
            try: return int(v, 16) if not base else None
            except Exception: return None
    return None
def b_type(v):
    if v is None: return 'nil'
    if isinstance(v, bool): return 'boolean'
    if isinstance(v, (int, float)): return 'number'
    if isinstance(v, str): return 'string'
    if isinstance(v, LuauTable): return 'table'
    if isinstance(v, (PyFn, ProtoClosure, AstClosure)): return 'function'
    return 'userdata'

class Env:
    """payload environment (getfenv result)."""
    def __init__(self, sim=None):
        self.h = {}
        self.sim = sim
        self.h['print'] = PyFn(self._print, 'print')
        self.h['tostring'] = PyFn(b_tostring, 'tostring')
        self.h['tonumber'] = PyFn(b_tonumber, 'tonumber')
        self.h['type'] = PyFn(b_type, 'type')
        self.h['assert'] = PyFn(self._assert, 'assert')
        self.h['pcall'] = PyFn(self._pcall, 'pcall')
        self.h['error'] = PyFn(self._error, 'error')
        self.h['setmetatable'] = PyFn(self._setmt, 'setmetatable')
        self.h['getmetatable'] = PyFn(self._getmt, 'getmetatable')
        self.h['rawget'] = PyFn(self._rawget, 'rawget')
        self.h['rawset'] = PyFn(self._rawset, 'rawset')
        self.h['select'] = PyFn(self._select, 'select')
        self.h['unpack'] = PyFn(b_unpack, 'unpack')
        self.h['ipairs'] = PyFn(self._ipairs, 'ipairs')
        self.h['pairs'] = PyFn(self._pairs, 'pairs')
        self.h['next'] = PyFn(self._next, 'next')
        self.h['tick'] = PyFn(lambda: 0.0, 'tick')
        self.h['typeof'] = PyFn(b_type, 'typeof')
        self.h['unpack'] = PyFn(b_unpack, 'unpack')
        self.h['select'] = PyFn(self._select, 'select')
        self.h['getfenv'] = PyFn(lambda e=None: self, 'getfenv')
        self.h['setfenv'] = PyFn(lambda f, e=None: f, 'setfenv')
        self.h['rawequal'] = PyFn(lambda a, b: a == b, 'rawequal')
        self.h['rawlen'] = PyFn(length_of, 'rawlen')
        self.h['newproxy'] = PyFn(lambda *a: LuauTable(), 'newproxy')
        self.h['time'] = PyFn(lambda *a: 0.0, 'time')
        self.h['string'] = None  # filled by sim
        self.h['math'] = None
        self.h['table'] = None
        self.h['bit32'] = None
        self.h['buffer'] = None
        self.h['coroutine'] = None
        self.h['os'] = None
    def _print(self, *a):
        s = '\t'.join(b_tostring(v) for v in a)
        if self.sim is not None: self.sim.output.append(s)
        return
    def _assert(self, v, *msg):
        if not truthy(v): raise RuntimeError('assertion failed: ' + ' '.join(b_tostring(m) for m in msg))
        return v
    def _pcall(self, f, *a):
        try:
            r = call_value(f, *a)
            return [True] + list(r)
        except Exception as e:
            return [False, str(e)]
    def _error(self, *a): raise RuntimeError(b_tostring(a[0]) if a else 'error')
    def _setmt(self, t, mt):
        if isinstance(t, LuauTable):
            t.mt = mt
            return t
        return t
    def _getmt(self, t):
        return t.mt if isinstance(t, LuauTable) else None
    def _rawget(self, t, k): return t.h.get(k) if isinstance(t, LuauTable) else None
    def _rawset(self, t, k, v):
        if isinstance(t, LuauTable): t.h[k] = v
        return t
    def _select(self, i, *a):
        i = int(i)
        if i == '#': return len(a)
        return list(a[i - 1:])
    def _ipairs(self, t): return [PyFn(self._inext, 'inext'), t, 0]
    def _inext(self, t, i):
        i = int(i) + 1
        v = t.h.get(i)
        return [v, i] if v is not None else [None, None]
    def _pairs(self, t): return [PyFn(self._nnext, 'nnext'), t, None]
    def _nnext(self, t, k):
        ks = sorted([x for x in t.h if x is not None], key=lambda x: (0, x) if isinstance(x, (int, float)) else (1, str(x)))
        if k is None: idx = 0
        else:
            try: idx = ks.index(k) + 1
            except ValueError: return [None, None]
        if idx >= len(ks): return [None, None]
        return [ks[idx], t.h[ks[idx]]]
    def _next(self, t, k): return self._nnext(t, k)
    def set_lib(self, name, lib): self.h[name] = lib

def call_value(f, *args):
    if isinstance(f, AstClosure):
        return list(f.call(*args) or ())
    if isinstance(f, PyFn):
        return list(f.fn(*args) or ()) if not isinstance(f.fn.__dict__.get('x', None), list) else f.fn(*args)
    if isinstance(f, ProtoClosure):
        return list(f.driver.run_closure(f, *args) or ())
    if callable(f):
        return list(f(*args) or ())
    raise RuntimeError('attempt to call a non-function: ' + repr(f))

# fix call_value for PyFn
def call_value(f, *args):
    if isinstance(f, AstClosure):
        return list(f.call(*args) or ())
    if isinstance(f, PyFn):
        r = f.fn(*args)
        if isinstance(r, list): return r
        if isinstance(f.fn, Env._inext.__class__): return r
        return [r] if r is not None else []
    if isinstance(f, ProtoClosure):
        return list(f.driver.run_closure(f, *args))
    if callable(f):
        r = f(*args)
        return r if isinstance(r, list) else ([r] if r is not None else [])
    raise RuntimeError('attempt to call a non-function: ' + repr(f))

class Evaluator:
    """Executes AST statements against a scope chain (list of dicts)."""
    def __init__(self, sim=None):
        self.sim = sim
        self.bit32 = PyFn(self._bit32tbl, 'bit32') if False else None

    # ---- bit32 library as a LuauTable ----
    def bit32_table(self):
        t = LuauTable()
        for n, f in [('band', band), ('bxor', bxor), ('bor', bor),
                     ('lshift', lshift), ('rshift', rshift),
                     ('bnot', lambda a: (~int(a)) & M32),
                     ('lrotate', lambda a, b: ((int(a) << (int(b) & 31)) | (int(a) >> ((32 - int(b)) & 31))) & M32),
                     ('rrotate', lambda a, b: ((int(a) >> (int(b) & 31)) | (int(a) << ((32 - int(b)) & 31))) & M32),
                     ('countlz', lambda a: 32 - int(a).bit_length() if a else 32),
                     ('countrz', lambda a: (~(int(a) | -int(a).bit_length() - 1 if False else 0) & 0)),
                     ('byteswap', lambda a: int.from_bytes(int(a).to_bytes(4, 'little'), 'big')),
                     ('extract', lambda n, f, w=None: (int(n) >> int(f)) & ((1 << (int(w) if w else 1)) - 1)),
                     ('replace', lambda n, v, f, w=None: None),
                     ]:
            t.h[n] = PyFn(f, 'bit32.' + n)
        return t

    # ---- expression evaluation ----
    def eval(self, node, sc):
        t = node.get('type')
        if t == 'AstExprLocal':
            name = node['local']['name']
            if isinstance(sc, dict):
                return sc.get(name)
            for s in reversed(sc):
                if isinstance(s, dict) and name in s: return s[name]
            return None
        if t == 'AstExprConstantNumber': return node['value']
        if t == 'AstExprConstantString': return node['value']
        if t == 'AstExprConstantBool': return node['value']
        if t == 'AstExprConstantNil': return None
        if t in ('AstExprVararg', 'AstExprVarargs'):
            if isinstance(sc, dict): return sc.get('...')
            for s in reversed(sc):
                if isinstance(s, dict) and '...' in s: return s['...']
            return []
        if t == 'AstExprIndexName':
            obj = self._scalar(self.eval(node['expr'], sc))
            idx = node['index']
            nm = idx['name'] if isinstance(idx, dict) else idx
            return index_get(obj, nm, self)
        if t == 'AstExprGlobal':
            gname = node.get('global') or node.get('name')
            return self.env.h.get(gname, Sym('global:' + str(gname)))
        if t == 'AstExprIndexExpr':
            obj = self._scalar(self.eval(node['expr'], sc))
            key = self._scalar(self.eval(node['index'], sc))
            return index_get(obj, key, self)
        if t == 'AstExprCall':
            return self.eval_call(node, sc)
        if t == 'AstExprIfElse':
            c = self.eval(node['condition'], sc)
            return self.eval(node['trueExpr'], sc) if truthy(c) else self.eval(node['falseExpr'], sc)
        if t == 'AstExprBinary':
            return self.eval_binary(node, sc)
        if t == 'AstExprUnary':
            op = node['op']
            if op == 'Not': return not truthy(self.eval(node['expr'], sc))
            if op == 'Minus':
                v = self.eval(node['expr'], sc)
                if isinstance(v, Sym): return v
                return -v
            if op == 'Len':
                v = self.eval(node['expr'], sc)
                return length_of(v)
            raise NotImplementedError('unary ' + str(op))
        if t == 'AstExprFunction':
            return AstClosure(node, sc, self)
        if t == 'AstExprTable':
            tbl = LuauTable()
            ai = 0
            for item in node.get('items', []):
                if item.get('kind') == 'list' or item.get('key') is None:
                    ai += 1
                    rv = self.eval(item['value'], sc)
                    if isinstance(item['value'], dict) and item['value'].get('type') in ('AstExprCall', 'AstExprVararg', 'AstExprVarargs') and isinstance(rv, list):
                        for v2 in rv:
                            ai += 1
                            tbl.h[ai - 1] = v2
                        ai -= 1
                    else:
                        tbl.h[ai] = rv
                else:
                    kv = self._scalar(self.eval(item['key'], sc))
                    tbl.h[kv] = self._scalar(self.eval(item['value'], sc))
            return tbl
        if t == 'AstExprGroup':
            rv = self.eval(node['expr'], sc)
            # Luau: parens truncate a multi-return to exactly one value; the
            # evaluator represents call results as lists, so a group around a
            # call must yield the first element, not the list itself.
            inner = node.get('expr') or {}
            if isinstance(rv, list) and isinstance(inner, dict) and inner.get('type') in ('AstExprCall', 'AstExprVararg', 'AstExprVarargs'):
                return rv[0] if rv else None
            return rv
        if t == 'AstExprTypeAssertion':
            return self.eval(node['expr'], sc)
        raise NotImplementedError('expr ' + str(t))

    def eval_binary(self, node, sc):
        op = node['op']
        a = self._scalar(self.eval(node['left'], sc))
        b = self._scalar(self.eval(node['right'], sc))
        return self.binop(op, a, b)

    def binop(self, op, a, b):
        sym = isinstance(a, Sym) or isinstance(b, Sym)
        if op in ('CompareEq', 'CompareNe'):
            if sym:
                r = (a == b) if not sym else None
                if r is None: r = Sym('cmp')
            else:
                r = (a == b)
            return r if op == 'CompareEq' else (not r if isinstance(r, bool) else r)
        if sym: return Sym('arith:' + str(op))
        if op == 'Add': return a + b
        if op == 'Sub': return a - b
        if op == 'Mul': return a * b
        if op == 'Div': return a / b
        if op == 'IDiv': return a // b
        if op == 'FloorDiv': return float(a) // float(b) if b else None
        if op == 'Mod': return a - (a // b) * b if b else None
        if op == 'Pow': return a ** b
        if op == 'CompareLt': return a < b
        if op == 'CompareLe': return a <= b
        if op == 'CompareGt': return a > b
        if op == 'CompareGe': return a >= b
        if op == 'Concat': return b_tostring(a) + b_tostring(b)
        if op == 'And': return a if not truthy(a) else b
        if op == 'Or': return a if truthy(a) else b
        raise NotImplementedError('binop ' + str(op))


    @staticmethod
    def _scalar(v):
        """Truncate a call result (list) to its first value for contexts that
        take exactly one value (binary operands, indices, conditions)."""
        if isinstance(v, list):
            return v[0] if v else None
        return v

    def multi_values(self, vals, sc):
        out = []
        n = len(vals)
        for i, v in enumerate(vals):
            rv = self.eval(v, sc)
            is_call = isinstance(v, dict) and v.get('type') in (
                'AstExprCall', 'AstExprVararg', 'AstExprVarargs')
            if isinstance(rv, list) and is_call:
                if i == n - 1:
                    out.extend(rv)      # last-position call expands
                else:
                    out.append(rv[0] if rv else None)  # non-last truncates
            else:
                out.append(rv)
        return out

    def eval_call(self, node, sc):
        fnode = node['func']
        args = []

        argnodes = node.get('args') or []
        arglist = argnodes if isinstance(argnodes, list) else argnodes.get('list', [])
        n_args = len(arglist)
        for i, a in enumerate(arglist):
            rv = self.eval(a, sc)
            is_call = isinstance(a, dict) and a.get('type') in (
                'AstExprCall', 'AstExprVararg', 'AstExprVarargs')
            if isinstance(rv, list) and is_call:
                if i == n_args - 1:
                    args.extend(rv)     # last-position call expands
                else:
                    args.append(rv[0] if rv else None)  # non-last truncates
            else:
                args.append(rv)
        if fnode.get('type') == 'AstExprIndexName':
            obj = self.eval(fnode['expr'], sc)
            idx = fnode['index']
            name = idx['name'] if isinstance(idx, dict) else idx
            if node.get('self'):
                return self.call_method(obj, name, [obj] + args)
            return self.call_method(obj, name, args)
        fv = self.eval(fnode, sc)
        return call_value(fv, *args)


    def call_method(self, obj, name, args):
        if isinstance(obj, LuauTable):
            f = obj.get(name)
            if f is None:
                raise RuntimeError(f'method {name} on {obj}')
            return call_value(f, obj, *args)
        raise RuntimeError(f'method {name} on {type(obj)}')

    # ---- statements ----
    def exec_block(self, stmts, sc):
        for st in stmts:
            self.exec_stmt(st, sc)

    def exec_stmt(self, st, sc):
        t = st.get('type')
        if t == 'AstStatLocal':
            names = [v.get('name') or (v.get('local') or {}).get('name') for v in st.get('vars', [])]
            vals = st.get('values') or []
            if isinstance(vals, dict): vals = vals.get('list', [])
            resolved = self.multi_values(vals, sc)
            for i, nm in enumerate(names):
                sc[nm] = resolved[i] if i < len(resolved) else None
            return
        if t == 'AstStatAssign':
            vs = st.get('vars') or []
            if isinstance(vs, dict): vs = vs.get('list', [])
            vals = st.get('values') or []
            if isinstance(vals, dict): vals = vals.get('list', [])
            resolved = self.multi_values(vals, sc)
            for i, v in enumerate(vs):
                val = resolved[i] if i < len(resolved) else None
                if isinstance(val, list) and not (isinstance(v, dict) and v.get('type') in ('AstExprCall', 'AstExprVararg', 'AstExprVarargs')):
                    pass
                self.assign_to(v, self._scalar(val), sc)
            return
        if t == 'AstStatCompoundAssign':
            op = st['op']
            cur = self._scalar(self.eval(st['var'], sc))
            val = self._scalar(self.eval(st['value'], sc))
            opm = {'Add': 'Add', 'Sub': 'Sub', 'Mul': 'Mul', 'Div': 'Div', 'IDiv': 'IDiv', 'Mod': 'Mod', 'Pow': 'Pow', 'Concat': 'Concat'}
            nv = self.binop(opm.get(op, op), cur, val)
            self.assign_to(st['var'], nv, sc)
            return
        if t == 'AstStatIf':
            c = self.eval(st['condition'], sc)
            if truthy(c):
                self.exec_block(st['thenbody']['body'], sc)
            else:
                eb = st.get('elsebody')
                if eb is not None:
                    if eb.get('type') == 'AstStatIf':
                        self.exec_stmt(eb, sc)
                    else:
                        self.exec_block(eb['body'], sc)
            return
        if t == 'AstStatWhile':
            guard = 0
            while truthy(self.eval(st['condition'], sc)):
                guard += 1
                if guard > 10_000_000: raise RuntimeError('while-loop runaway')
                try:
                    self.exec_block(st['body']['body'], sc)
                except BreakEx:
                    break
            return
        if t == 'AstStatRepeat':
            while True:
                try:
                    self.exec_block(st['body']['body'], sc)
                except BreakEx:
                    break
                if truthy(self.eval(st['condition'], sc)):
                    break
            return
        if t in ('AstStatNumericFor', 'AstStatFor'):
            var = st['var'].get('name') if isinstance(st['var'], dict) else None
            if var is None:
                var = (st['var'].get('local') or {}).get('name')
            a = self.eval(st.get('from', st.get('from_', {})), sc)
            b = self.eval(st['to'], sc)
            step = self.eval(st['step'], sc) if st.get('step') else 1
            iv = a
            while (step > 0 and iv <= b) or (step < 0 and iv >= b):
                sc[var] = iv
                try:
                    self.exec_block(st['body']['body'], sc)
                except BreakEx:
                    break
                iv += step
            return
        if t == 'AstStatForIn':
            names = [v.get('name') or (v.get('local') or {}).get('name') for v in st.get('vars', [])]
            vals = st.get('values') or []
            if isinstance(vals, dict): vals = vals.get('list', [])
            resolved = self.multi_values(vals, sc)
            it_fn = resolved[0] if resolved else None
            tblv = resolved[1] if len(resolved) > 1 else None
            ctrl = resolved[2] if len(resolved) > 2 else None
            guard = 0
            while True:
                guard += 1
                if guard > 10_000_000: raise RuntimeError('forin runaway')
                r = call_value(it_fn, tblv, ctrl)
                v0 = r[0] if len(r) > 0 else None
                v1 = r[1] if len(r) > 1 else None
                if v0 is None: break
                if len(names) == 1: sc[names[0]] = v1
                else:
                    if len(names) > 0: sc[names[0]] = v0
                    if len(names) > 1: sc[names[1]] = v1
                ctrl = v1
                try:
                    self.exec_block(st['body']['body'], sc)
                except BreakEx:
                    break
            return
        if t == 'AstStatDo':
            self.exec_block(st['body']['body'], sc)
            return
        if t == 'AstStatReturn':
            vals = st.get('list') or []
            if isinstance(vals, dict): vals = vals.get('list', [])
            raise ReturnEx(self.multi_values(vals, sc))
        if t in ('AstStatExprStat', 'AstStatExpr'):
            self.eval(st['expr'], sc)
            return
        if t == 'AstStatBreak':
            raise BreakEx()
        if t == 'AstStatLocalFunction' or t == 'AstStatFunction':
            raise NotImplementedError('function decl in op body')
        raise NotImplementedError('stmt ' + str(t))

    def assign_to(self, vnode, val, sc):
        t = vnode.get('type')
        if t == 'AstExprLocal':
            name = vnode['local']['name']
            if isinstance(sc, dict):
                sc[name] = val
                return
            for s in reversed(sc):
                if isinstance(s, dict) and name in s:
                    s[name] = val
                    return
            sc[name] = val
            return
        if t == 'AstExprIndexName':
            obj = self.eval(vnode['expr'], sc)
            index_set(obj, vnode['index']['name'], val, self)
            return
        if t == 'AstExprIndexExpr':
            obj = self.eval(vnode['expr'], sc)
            key = self.eval(vnode['index'], sc)
            index_set(obj, key, val, self)
            return
        raise NotImplementedError('assign ' + str(t))

class Sym:
    __slots__ = ('tag',)
    def __init__(self, tag): self.tag = tag
    def __repr__(self): return f'<{self.tag}>'
    def __eq__(self, other):
        return isinstance(other, Sym) and other.tag == self.tag
    def __hash__(self): return hash(('sym', self.tag))

def length_of(v):
    if isinstance(v, LuauTable):
        ints = [x for x in v.h if isinstance(x, int)]
        return max(ints) if ints else 0
    if isinstance(v, str): return len(v)
    if isinstance(v, list): return len(v)
    return 0

def index_get(obj, key, ev):
    if obj is None:
        if isinstance(key, str) and key == 'bit32':
            return ev.bit32_table()
        if isinstance(obj, Env):
            return obj.h.get(key)
        raise RuntimeError('index on nil: ' + str(key))
    if isinstance(obj, Env):
        return obj.h.get(key)
    if isinstance(obj, Sym): return Sym('field:' + str(key))
    if isinstance(obj, LuauTable): return obj.get(key)
    if isinstance(obj, str):
        if key == 'sub': return PyFn(b_sub, 'string.sub')
        if key == 'byte': return PyFn(b_byte, 'string.byte')
        if key == 'rep': return PyFn(b_rep, 'string.rep')
        if key == 'char': return PyFn(b_char, 'string.char')
        if key == 'len': return PyFn(lambda s: len(s), 'string.len')
        if key == 'format': return PyFn(b_format, 'string.format')
        raise NotImplementedError('string.' + str(key))
    if isinstance(obj, dict):
        return obj.get(key)
    if isinstance(obj, list):
        return obj[int(key) - 1] if isinstance(key, (int, float)) else None
    if hasattr(obj, 'read'):
        return obj.read(key)
    raise RuntimeError('index ' + str(key) + ' on ' + repr(obj))

def index_set(obj, key, val, ev):
    if isinstance(obj, LuauTable): obj.set(key, val); return
    if isinstance(obj, dict): obj[key] = val; return
    if isinstance(obj, list) and isinstance(key, (int, float)):
        obj[int(key) - 1] = val; return
    raise RuntimeError('set ' + str(key) + ' on ' + repr(obj))

# bit ops
def band(*a):
    if any(isinstance(x, Sym) for x in a): return Sym('band')
    r = M32
    for x in a: r &= int(x)
    return r & M32
def bxor(*a):
    if any(isinstance(x, Sym) for x in a): return Sym('bxor')
    r = 0
    for x in a: r ^= int(x)
    return r & M32
def bor(*a):
    if any(isinstance(x, Sym) for x in a): return Sym('bor')
    r = 0
    for x in a: r |= int(x)
    return r & M32
def lshift(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('lsh')
    if int(b) >= 32: return 0
    return (int(a) << int(b)) & M32
def rshift(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('rsh')
    if int(b) >= 32: return 0
    return (int(a) & M32) >> int(b)
