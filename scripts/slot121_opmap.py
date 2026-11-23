#!/usr/bin/env python3
"""slot121_opmap.py -- extract the per-opcode dispatcher bodies of the 5e5dcf
payload VM executor (slot121) via luau-ast, using the d033 recursive
nm-dispatch walk: an if/elseif chain over `B<29`, `B>=21`, `B==26` style
conditions partitions the pc-number line; each leaf body is the semantics of
one opcode (or an inclusive range when a leaf lacks a width-1 condition).

Writes results/deser_5e5dcf/opmap.json {op: body_source} and prints a table.
"""
import json, os, re, subprocess, sys

AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
REPO = '/home/z/my-project/Charlie-Deobfuscation'
SRC = os.path.join(REPO, 'results/deser_5e5dcf/slot121.lua')

COND_OPS = {'CompareGe': 'ge', 'CompareGt': 'gt', 'CompareLt': 'lt',
            'CompareLe': 'le', 'CompareEq': 'eq', 'CompareNe': 'ne'}


def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb


def main():
    src = open(SRC, encoding='latin1').read()
    tmp = '/tmp/_slot121.luau'
    # slot121 is an anonymous function -- wrap to make it parseable
    open(tmp, 'w', encoding='latin1').write('local F = ' + src)
    p = subprocess.run([AST_BIN, tmp], capture_output=True, timeout=300)
    if p.returncode != 0:
        sys.exit('luau-ast failed: ' + p.stderr.decode()[:400])
    root = json.loads(p.stdout.decode())['root']

    offs = [0]
    for line in src.split('\n'):
        offs.append(offs[-1] + len(line) + 1)

    def txt(loc):
        la, ca, lb, cb = loc_span(loc)
        return src[offs[la] + ca:offs[lb] + cb]

    # find the innermost `while true do` block whose body starts with
    # `local B=N[T];` -- the VM loop. Walk all AstStatWhile nodes.
    loops = []

    def walk(node):
        if isinstance(node, dict):
            if node.get('type') == 'AstStatWhile':
                loops.append(node)
            for kk, vv in node.items():
                if kk == 'location':
                    continue
                if isinstance(vv, dict):
                    walk(vv)
                elif isinstance(vv, list):
                    for x in vv:
                        if isinstance(x, dict):
                            walk(x)
        elif isinstance(node, list):
            for x in node:
                walk(x)
    walk(root)
    vm = None
    for lo in loops:
        body = lo.get('body', {})
        btxt = txt(body.get('location', ''))
        if 'B=N[T]' in btxt:
            vm = lo
    if vm is None:
        sys.exit('VM loop not found')

    def num_of(node):
        if node and node.get('type') == 'AstExprConstantNumber':
            return node.get('value')
        return None

    def cond_of(cond):
        """Return (op, value) if cond is (B cmp NUM); else None."""
        if not cond or cond.get('type') != 'AstExprBinary':
            return None
        op = cond.get('op')
        l, r = cond.get('left'), cond.get('right')
        if l and l.get('type') == 'AstExprLocal' and r:
            v = num_of(r)
            if v is not None and op in COND_OPS:
                return (COND_OPS[op], v)
        if r and r.get('type') == 'AstExprLocal' and l:
            v = num_of(l)
            if v is not None:
                m = {'lt': 'gt', 'le': 'ge', 'gt': 'lt', 'ge': 'le'}
                if COND_OPS.get(op) in m:
                    return (m[COND_OPS[op]], v)
        return None

    def varname(node):
        if node and node.get('type') == 'AstExprLocal':
            return node.get('name')  # luau-ast may not carry name; fallback text
        return txt(node.get('location', '')) if node else None

    opmap = {}

    def else_stmts(else_b):
        if else_b is None:
            return []
        if isinstance(else_b, list):
            return else_b
        b = else_b.get('body')
        if isinstance(b, list):
            return b
        if isinstance(b, dict) and isinstance(b.get('body'), list):
            return b.get('body')
        return [else_b]

    def visit_block(body_nodes, lo, hi):
        """Walk statements; if-chain patterns: AstStatIf nodes."""
        for st in body_nodes:
            if st.get('type') == 'AstStatIf':
                cond = st.get('condition')
                c = cond_of(cond)
                then_b = st.get('body', {}).get('body', [])
                else_b = st.get('elsebody')
                if c:
                    op, v = c
                    # width of this arm: conditions chain; treat as partition
                    if op in ('eq',):
                        if then_b:
                            visit_block(then_b, v, v)
        
                    elif op == 'lt':
                        if then_b:
                            visit_block(then_b, lo, min(hi, v - 1))
                        if else_b is not None:
                            visit_block(else_stmts(else_b), max(lo, v), hi)
                    elif op == 'le':
                        if then_b:
                            visit_block(then_b, lo, min(hi, v))
                        if else_b is not None:
                            visit_block(else_stmts(else_b), max(lo, v + 1), hi)
                    elif op == 'ge':
                        if then_b:
                            visit_block(then_b, max(lo, v), hi)
                        if else_b is not None:
                            visit_block(else_stmts(else_b), lo, min(hi, v - 1))
                    elif op == 'gt':
                        if then_b:
                            visit_block(then_b, max(lo, v + 1), hi)
                        if else_b is not None:
                            visit_block(else_stmts(else_b), lo, min(hi, v))
                    elif op == 'ne':
                        # B ~= v : then = not-v range, else = v
                        if then_b:
                            visit_block(then_b, lo, hi)
                        if else_b is not None:
                            visit_block(else_stmts(else_b), v, v)
                else:
                    # non-numerical condition: treat whole subtree as one body
                    visit_block(then_b, lo, hi)
                    if else_b is not None:
                        visit_block(else_stmts(else_b), lo, hi)
            elif st.get('type') == 'AstStatBlock':
                visit_block(st.get('block', {}).get('body', []), lo, hi)
            else:
                # plain statement: record as body of current range
                key = lo if lo == hi else f'{lo}-{hi}'
                t = txt(st.get('location', ''))
                if key not in opmap:
                    opmap[key] = t

    vm_body = vm.get('body', {}).get('body', [])
    # skip the first statements (counter/probe), find the real dispatch:
    # the op dispatch starts at the first AstStatIf
    start = 0
    for idx, st in enumerate(vm_body):
        if st.get('type') == 'AstStatIf' and 'B' in txt(st.get('condition', {}).get('location', '')):
            start = idx
            break
    visit_block(vm_body[start:], 0, 300)
    json.dump(opmap, open(os.path.join(REPO, 'results/deser_5e5dcf/opmap.json'), 'w'), indent=0)
    print('ops mapped:', len(opmap))
    for k in sorted(opmap, key=lambda x: (str(type(x)), str(x))):
        print(f'op {k}: {opmap[k][:100]}')


if __name__ == '__main__':
    main()
