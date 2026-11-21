#!/usr/bin/env python3
"""d033_astsplit.py -- split the chunk VM table entries using the real Luau AST.

The AST JSON from luau-ast nests deeply without child arrays, so this uses an
object-position trick: every node has a `location` "startCol,endCol" on line 0
(the file is a single line), letting us slice the original source per node.
"""
import json
import sys

AST = '/tmp/d033_ast.json'
SRC = '/home/z/my-project/work/d033/chunk_source.luau'

src = open(SRC, encoding='latin-1').read()
ast = json.load(open(AST, encoding='latin-1'))


def loc(node):
    a, b = node['location'].split(' - ')
    return int(a.split(',')[1]), int(b.split(',')[1])


def find_node(node, pred, out):
    if pred(node):
        out.append(node)
    for v in node.values():
        if isinstance(v, dict):
            find_node(v, pred, out)
        elif isinstance(v, list):
            for x in v:
                if isinstance(x, dict):
                    find_node(x, pred, out)


# locate the outer table constructor: AstExprTable
tables = []
find_node(ast['root'], lambda n: n.get('type') == 'AstExprTable', tables)
print('tables found:', len(tables))
tbl = max(tables, key=lambda t: loc(t)[1] - loc(t)[0])
a, b = loc(tbl)
print('outer table span:', a, b, 'len', b - a + 1)

items = tbl['items']
print('items:', len(items))
out = []
for it in items:
    key_node = it.get('key')
    val_node = it['value']
    if key_node is not None:
        ka, kb = loc(key_node)
        key = src[ka:kb + 1]
    else:
        key = '<pos>'
    va, vb = loc(val_node)
    val = src[va:vb + 1]
    out.append((key, val))
    vt = val_node.get('type')
    print('%-12s %-18s len=%d' % (key, vt, len(val)))

json.dump(out, open('/home/z/my-project/work/d033/entries.json', 'w'))
print('saved entries.json')
