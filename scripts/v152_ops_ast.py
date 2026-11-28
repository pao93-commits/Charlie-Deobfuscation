#!/usr/bin/env python3
"""v152_ops_ast.py -- AST-driven v15.2 interpreter opcode extractor.

Uses bin/luau-ast JSON (precise byte locations) instead of a hand-rolled
Lua block scanner. Finds the `while true do local DI=h[w]; if DI...` dispatch
loops, resolves the DI range tree into per-opcode arms, and writes
interpn_ops.txt files with verbatim op bodies (sliced from the raw chunk).

Usage: python3 scripts/v152_ops_ast.py <chunk> <outdir> [--chunkjson ast.json]
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AST = os.path.join(REPO, 'bin', 'luau-ast')


def loc_of(node):
    """luau-ast location = 'line,col - line,col'. The chunk is one line, so
    the COLUMN is the byte offset; return (start_col, end_col)."""
    loc = node.get('location', '')
    a, _, b = loc.partition(' - ')
    ac = a.split(',')
    bc = b.split(',')
    return int(ac[1]), int(bc[1])


def stats_of(node):
    """Normalize then/else bodies: AstStatBlock dict -> its body list;
    list -> itself; single stat -> [stat]."""
    if node is None:
        return []
    if isinstance(node, dict):
        if node.get('type') == 'AstStatBlock':
            return node.get('body') or []
        return [node]
    if isinstance(node, list):
        return node
    return []


def slice_stats(src, stats):
    """Source text spanning the first..last statement."""
    if not stats:
        return ''
    s0, _ = loc_of(stats[0])
    _, e0 = loc_of(stats[-1])
    return src[s0:e0]


def is_true(node):
    return node.get('type') == 'AstExprConstantBool' and node.get('value') is True


def while_loops(root):
    out = []

    def rec(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile' and is_true(n.get('condition', {})):
                out.append(n)
            for v in n.values():
                rec(v)
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    return out


def di_cond(node, var):
    """Return (op, n) if the condition is `<var> OP n`, else None."""
    t = node.get('type')
    if t == 'AstExprBinary':
        op = node.get('op')
        left, right = node.get('left', {}), node.get('right', {})
        ln = name_atom(left)
        rn = const_atom(right)
        if ln == var and rn is not None:
            if op in ('CompareGe', 'CompareGt', 'CompareLt', 'CompareLe', 'CompareNe', 'CompareEq'):
                return op, rn
    return None


def name_atom(node):
    if node.get('type') == 'AstExprLocal':
        loc = node.get('local') or {}
        return loc.get('name')
    if node.get('type') == 'AstName':
        return node.get('name')
    return None


def const_atom(node):
    if node.get('type') == 'AstExprConstantNumber':
        return int(node.get('value'))
    return None


def body_arms(src, stat, lo, hi, var='DI'):
    """stat = an AstStatIf. Yield (lo, hi, text-slice) leaves of the dispatch
    tree on `var`."""
    out = []
    cond = stat.get('condition', {})
    tstats = stats_of(stat.get('thenbody') or stat.get('body'))
    estat = stat.get('elsebody')
    c = di_cond(cond, var)
    if c is None:
        # unresolved branch: emit as-is
        if tstats:
            out.append((lo, hi, slice_stats(src, tstats)))
        if estat is not None:
            if estat.get('type') == 'AstStatIf':
                out.extend(body_arms(src, estat, lo, hi))
            else:
                out.append((lo, hi, slice_stats(src, stats_of(estat))))
        return out
    op, n = c
    def emit(stats, a, b):
        if not stats:
            return
        if len(stats) == 1 and stats[0].get('type') == 'AstStatIf':
            out.extend(body_arms(src, stats[0], a, b, var))
        else:
            out.append((a, b, slice_stats(src, stats)))
    if op == 'CompareGe' or op == 'CompareGt':
        split = n if op == 'CompareGe' else n + 1
        emit(tstats, max(lo, split), hi)
        if estat is not None:
            if estat.get('type') == 'AstStatIf':
                out.extend(body_arms(src, estat, lo, split, var))
            else:
                emit(stats_of(estat), lo, split)
    elif op == 'CompareLt' or op == 'CompareLe':
        split = n if op == 'CompareLt' else n + 1
        emit(tstats, lo, min(hi, split))
        if estat is not None:
            if estat.get('type') == 'AstStatIf':
                out.extend(body_arms(src, estat, split, hi, var))
            else:
                emit(stats_of(estat), split, hi)
    elif op == 'CompareEq':
        emit(tstats, n, n + 1)
        if estat is not None:
            if estat.get('type') == 'AstStatIf':
                out.extend(body_arms(src, estat, lo, hi, var))
            else:
                emit(stats_of(estat), lo, hi)
    else:
        # ~= or unknown: emit both parts unresolved
        emit(tstats, lo, hi)
        if estat is not None:
            if estat.get('type') == 'AstStatIf':
                out.extend(body_arms(src, estat, lo, hi, var))
            else:
                emit(stats_of(estat), lo, hi)
    return out


def main():
    chunk = sys.argv[1]
    outdir = sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    ast_path = '/tmp/_v152_ast.json'
    if not os.path.exists(ast_path):
        r = subprocess.run([AST, chunk], capture_output=True)
        if r.returncode != 0:
            sys.exit('luau-ast failed: ' + r.stderr.decode()[:400])
        with open(ast_path, 'wb') as f:
            f.write(r.stdout)
    with open(ast_path) as f:
        root = json.load(f)
    loops = while_loops(root)
    print("while-true loops:", len(loops))
    for li, loop in enumerate(loops):
        blk = loop.get('body')
        if isinstance(blk, dict):
            body = blk.get('body') or []
        elif isinstance(blk, list):
            body = blk
        else:
            body = []
        # expect: a pc-read head: `local DI=h[w];`, `local x,b=h[w];`,
        # `s=h[w];` -- (optional `local`, optional second var)
        head = body[0]
        txt0 = src[loc_of(head)[0]:loc_of(head)[1]]
        m = re.match(r'(?:local )?(\w+)(?:,(\w+))?=(\w+)\[(\w+)\];', txt0)
        if not m:
            continue
        var = m.group(1)
        arms = []
        for st in body[1:]:
            if st.get('type') == 'AstStatIf':
                arms.extend(body_arms(src, st, 0, 256, var))
            else:
                s0, e0 = loc_of(st)
                arms.append((0, 256, src[s0:e0]))
        f = os.path.join(outdir, 'interp%d_ops.txt' % li)
        if len(arms) < 3:
            os.path.exists(f) and os.remove(f)
            continue
        with open(f, 'w') as fh:
            fh.write('-- head: %s\n\n' % txt0)
            for lo_, hi_, text in arms:
                fh.write('== op %d-%d ==\n%s\n\n' % (lo_, hi_ - 1, text.strip()))
        print("interp%d: %d arms -> %s" % (li, len(arms), f))
        # classification
        classes = {}
        for lo_, hi_, text in arms:
            cls = classify(text)
            classes.setdefault(cls, []).append('%d-%d' % (lo_, hi_ - 1))
        for cls, ops in sorted(classes.items()):
            print("   %-24s %s" % (cls, ops[:30]))


def classify(body):
    b = body
    if re.search(r'U\[\w\[\w\]\]\s*=\s*U\[\w\[\w\]\];\s*$', b.strip()) and '//' not in b and '--' not in b:
        return 'move'
    if re.search(r'return', b) and re.search(r'\bw\s*=\s*$', b.strip(), re.M):
        return 'return'
    if re.search(r'U\[\w\[\w\]\]\s*\(', b) or re.search(r'return\s+U\[\w\[\w\]\]\(', b):
        return 'call'
    if re.search(r'\bw\s*=\s*[\w\[\]\+%*/ \-\.]+;\s*$', b.strip()):
        if re.search(r'U\[', b):
            return 'jump+reg'
        return 'jump'
    if re.search(r'U\[\w\[\w\]\]\s*=[^=]', b):
        return 'reg-set'
    return 'other'


if __name__ == '__main__':
    main()
