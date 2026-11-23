#!/usr/bin/env python3
"""ast_dump.py -- render luau-ast JSON nodes back to Lua-ish source text.
Usage: ast_dump.py <opsjson> <opnum>
       ast_dump.py --fn <ast.json> <loc-string>"""
import json, sys


class R:
    def __init__(self):
        self.out = []
        self.ind = 0

    def w(self, s):
        self.out.append('  ' * self.ind + s)

    def expr(self, n, prec=0):
        t = n.get('type') if isinstance(n, dict) else None
        if n is None:
            return 'nil'
        if t == 'AstExprLocal':
            return (n.get('local') or {}).get('name') or n.get('name') or '?'
        if t == 'AstExprGlobal':
            return n.get('global') or n.get('name') or '?'
        if t == 'AstExprConstantNumber':
            return str(n.get('value'))
        if t == 'AstExprConstantString':
            v = n.get('value')
            if isinstance(v, str):
                if len(v) < 60 and all(32 <= ord(c) < 127 for c in v):
                    return "'%s'" % v
                return 'str#%d' % len(v)
            return repr(v)
        if t == 'AstExprConstantBool':
            return 'true' if n.get('value') else 'false'
        if t == 'AstExprConstantNil':
            return 'nil'
        if t in ('AstExprVararg', 'AstExprVarargs'):
            return '...'
        if t == 'AstExprIndexName':
            e = self.expr(n.get('expr'), 2)
            idx = n.get('index')
            nm = idx.get('name') if isinstance(idx, dict) else idx
            return '%s.%s' % (e, nm)
        if t == 'AstExprIndexExpr':
            return '%s[%s]' % (self.expr(n.get('expr'), 2),
                               self.expr(n.get('index')))
        if t == 'AstExprCall':
            f = self.expr(n.get('func'), 2)
            args = n.get('args') or []
            if isinstance(args, dict):
                args = args.get('list', [])
            if n.get('self'):
                return '%s:%s(%s)' % (f, '', ', '.join(self.expr(a) for a in args))
            return '%s(%s)' % (f, ', '.join(self.expr(a) for a in args))
        if t == 'AstExprFunction':
            return '<fn@%s>' % json.dumps(n.get('location'))
        if t == 'AstExprBinary':
            opmap = {'Add': '+', 'Sub': '-', 'Mul': '*', 'Div': '/',
                     'Mod': '%', 'Pow': '^', 'Concat': '..',
                     'CompareEq': '==', 'CompareNe': '~=',
                     'CompareLt': '<', 'CompareLe': '<=',
                     'CompareGt': '>', 'CompareGe': '>=',
                     'And': ' and ', 'Or': ' or ', 'IDiv': '//',
                     'FloorDiv': '//'}
            op = opmap.get(n.get('op'), '?%s?' % n.get('op'))
            return '(%s %s %s)' % (self.expr(n.get('left')), op,
                                   self.expr(n.get('right')))
        if t == 'AstExprUnary':
            opmap = {'Not': 'not ', 'Minus': '-', 'Len': '#'}
            return '%s%s' % (opmap.get(n.get('op'), '?'),
                             self.expr(n.get('expr')))
        if t == 'AstExprGroup':
            return '(%s)' % self.expr(n.get('expr'))
        if t == 'AstExprIfElse':
            return '(%s and %s or %s)' % (self.expr(n.get('condition')),
                                          self.expr(n.get('trueExpr')),
                                          self.expr(n.get('falseExpr')))
        if t == 'AstExprTable':
            parts = []
            for it in n.get('items', []) or []:
                k = it.get('key')
                if it.get('kind') == 'list' or k is None:
                    parts.append(self.expr(it.get('value')))
                else:
                    parts.append('[%s]=%s' % (self.expr(k),
                                              self.expr(it.get('value'))))
            return '{%s}' % ', '.join(parts)
        if t == 'AstExprTypeAssertion':
            return self.expr(n.get('expr'))
        return '<?%s>' % t

    def stmt(self, n):
        def blk(x):
            if isinstance(x, list):
                return x
            return (x or {}).get('body')

        t = n.get('type') if isinstance(n, dict) else None
        if t == 'AstStatLocal':
            names = [v.get('name') or (v.get('local') or {}).get('name')
                     for v in n.get('vars', []) or []]
            vals = n.get('values') or []
            if isinstance(vals, dict):
                vals = vals.get('list', [])
            vs = ', '.join(self.expr(v) for v in vals)
            self.w('local %s%s' % (', '.join(names),
                                   (' = ' + vs) if vals else ''))
        elif t == 'AstStatAssign':
            vs = n.get('vars') or []
            if isinstance(vs, dict):
                vs = vs.get('list', [])
            vals = n.get('values') or []
            if isinstance(vals, dict):
                vals = vals.get('list', [])
            self.w('%s = %s' % (', '.join(self.expr(v) for v in vs),
                                ', '.join(self.expr(v) for v in vals)))
        elif t == 'AstStatCompoundAssign':
            opmap = {'Add': '+', 'Sub': '-', 'Mul': '*', 'Concat': '..'}
            self.w('%s %s= %s' % (self.expr(n.get('var')),
                                  opmap.get(n.get('op'), '?'),
                                  self.expr(n.get('value'))))
        elif t == 'AstStatIf':
            self.w('if %s then' % self.expr(n.get('condition')))
            self.ind += 1
            for s2 in (n.get('thenbody') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            eb = n.get('elsebody')
            if eb is not None:
                if isinstance(eb, list) or (isinstance(eb, dict) and eb.get('type') != 'AstStatIf' and 'body' not in eb and eb.get('type') != 'AstStatBlock'):
                    self.w('else')
                    self.ind += 1
                    for s2 in blk(eb):
                        self.stmt(s2)
                    self.ind -= 1
                elif eb.get('type') == 'AstStatIf':
                    self.w('elseif')
                    self.stmt(eb)
                else:
                    self.w('else')
                    self.ind += 1
                    for s2 in blk(eb):
                        self.stmt(s2)
                    self.ind -= 1
            self.w('end')
        elif t == 'AstStatWhile':
            self.w('while %s do' % self.expr(n.get('condition')))
            self.ind += 1
            for s2 in (n.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('end')
        elif t == 'AstStatRepeat':
            self.w('repeat')
            self.ind += 1
            for s2 in (n.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('until %s' % self.expr(n.get('condition')))
        elif t in ('AstStatNumericFor', 'AstStatFor'):
            var = n.get('var')
            vn = (var.get('local') or {}).get('name') if isinstance(var, dict) and var.get('local') else (var.get('name') if isinstance(var, dict) else '?')
            self.w('for %s = %s, %s%s do' % (
                vn, self.expr(n.get('from', n.get('from_'))),
                self.expr(n.get('to')),
                (', ' + self.expr(n.get('step'))) if n.get('step') else ''))
            self.ind += 1
            for s2 in (n.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('end')
        elif t == 'AstStatForIn':
            names = [v.get('name') or (v.get('local') or {}).get('name')
                     for v in n.get('vars', []) or []]
            vals = n.get('values') or []
            if isinstance(vals, dict):
                vals = vals.get('list', [])
            self.w('for %s in %s do' % (', '.join(names),
                                        ', '.join(self.expr(v) for v in vals)))
            self.ind += 1
            for s2 in (n.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('end')
        elif t == 'AstStatDo':
            self.w('do')
            self.ind += 1
            for s2 in (n.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('end')
        elif t == 'AstStatReturn':
            vals = n.get('list') or []
            if isinstance(vals, dict):
                vals = vals.get('list', [])
            self.w('return %s' % ', '.join(self.expr(v) for v in vals))
        elif t in ('AstStatExprStat', 'AstStatExpr'):
            self.w(self.expr(n.get('expr')))
        elif t == 'AstStatBreak':
            self.w('break')
        elif t == 'AstStatFunction' or t == 'AstStatLocalFunction':
            nm = n.get('name')
            nm = nm.get('name') if isinstance(nm, dict) else nm
            fn = n.get('func') or {}
            self.w('function %s(%s)' % (
                nm, ', '.join(self.expr(a) for a in fn.get('args') or [])))
            self.ind += 1
            for s2 in (fn.get('body') or {}).get('body', []) or []:
                self.stmt(s2)
            self.ind -= 1
            self.w('end')
        else:
            self.w('<?stmt %s>' % t)


def render(nodes):
    r = R()
    for n in nodes:
        r.stmt(n)
    return '\n'.join(r.out)


if __name__ == '__main__':
    if sys.argv[1] == '--fn':
        a = json.load(open(sys.argv[2]))
        found = []

        def walk(n):
            if found:
                return
            if isinstance(n, dict):
                if n.get('location') == sys.argv[3] and n.get('type') == 'AstExprFunction':
                    found.append(n)
                    return
                for k, v in n.items():
                    if k == 'location':
                        continue
                    if isinstance(v, dict):
                        walk(v)
                    elif isinstance(v, list):
                        for x in v:
                            if isinstance(x, dict):
                                walk(x)
        walk(a['root'])
        if not found:
            print('not found')
            sys.exit(1)
        fn = found[0]
        args = [(x.get('local') or {}).get('name') or x.get('name') for x in fn.get('args') or []]
        r = R()
        r.w('function(%s)  -- @%s' % (', '.join(args), sys.argv[3]))
        r.ind += 1
        for s in (fn.get('body') or {}).get('body', []) or []:
            r.stmt(s)
        print('\n'.join(r.out))
    else:
        d = json.load(open(sys.argv[1]))
        op = sys.argv[2]
        nodes = d['nodes'].get(str(op))
        if nodes is None:
            print('op %s not present' % op)
            sys.exit(1)
        print(render(nodes))
