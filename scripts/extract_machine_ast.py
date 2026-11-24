#!/usr/bin/env python3
"""extract_machine_ast.py -- AST-based splitter for v15.1 single-file VM chunks.

Parses `return setmetatable({...}[, {...}]):ENTRY()(...)` with luau-ast, then
writes results/machine_<tag>/:
  slots.json    [NN] -> source text of the slot value (e.g. "string.pack")
  fNNN_<name>.lua  named function fields (full source)
  v_<name>.lua     named value fields
  meta.json     entry method, counts, order
Also reports the entry-state initializer (z9-style method) source.

Usage: python3 scripts/extract_machine_ast.py <sample.lua> <tag>
"""
import json, os, subprocess, sys

AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
REPO = '/home/z/my-project/Charlie-Deobfuscation'


def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb


_LINEOFF = {}


def line_offsets(src):
    offs = [0]
    for line in src.split('\n'):
        offs.append(offs[-1] + len(line) + 1)
    return offs


def src_text(src, loc):
    la, ca, lb, cb = loc_span(loc)
    offs = _LINEOFF.setdefault(id(src), line_offsets(src))
    if la >= len(offs):
        return ''
    a = offs[la] + ca
    b = offs[lb] + cb if lb < len(offs) else len(src)
    return src[a:b]


def main():
    sample = sys.argv[1]
    tag = sys.argv[2]
    src = open(sample, encoding='latin1').read()
    outdir = os.path.join(REPO, f'results/machine_{tag}')
    os.makedirs(outdir, exist_ok=True)

    tmp = f'/tmp/_mach_{tag}.luau'
    open(tmp, 'w', encoding='latin1').write(src)
    p = subprocess.run([AST_BIN, tmp], capture_output=True, timeout=300)
    if p.returncode != 0:
        sys.exit('luau-ast failed: ' + p.stderr.decode()[:400])
    root = json.loads(p.stdout.decode())['root']

    # root: block with one statement AstStatReturn -> AstExprCall setmetatable
    def walk_statements(node):
        blk = node['block'] if 'block' in node else node
        for st in blk['body']:
            if st['type'] == 'AstStatReturn':
                return st['list']
        return []

    exprs = walk_statements(root)
    if not exprs:
        sys.exit('no top-level return')
    call = exprs[0]
    if call['type'] != 'AstExprCall':
        sys.exit('top-level not a call: ' + call['type'])
    # walk the func chain down to the setmetatable(...) call and find its table arg
    tbl = None
    node = call
    for _ in range(8):
        if node.get('type') == 'AstExprTable':
            tbl = node
            break
        for a in node.get('args', []):
            if a['type'] == 'AstExprTable':
                tbl = a
                break
        if tbl is not None:
            break
        if node.get('type') == 'AstExprIndexName' or node.get('type') == 'AstExprIndexString':
            node = node.get('expr')
        else:
            node = node.get('func')
        if node is None:
            break
    if tbl is None:
        sys.exit('no table arg found in call chain')

    slots, named, order = {}, {}, []
    for item in tbl['items']:
        k, v = item.get('key'), item.get('value')
        vtxt = src_text(src, v['location']) if v else ''
        if k is None:
            order.append(('pos', None))
            continue
        if k['type'] == 'AstExprConstantNumber':
            slots[int(k['value'])] = vtxt
            order.append(('slot', int(k['value'])))
        elif k['type'] in ('AstExprConstantString', 'AstExprConstantCategory' ):
            keyname = src_text(src, k['location']).strip('\'"')
            order.append(('named', keyname))
            if v and v['type'] == 'AstExprFunction':
                named[keyname] = ('function', vtxt)
            else:
                named[keyname] = ('value', vtxt)
        else:
            order.append(('other', src_text(src, k['location'])))

    with open(os.path.join(outdir, 'slots.json'), 'w') as f:
        json.dump({str(k): v for k, v in sorted(slots.items())}, f, indent=1)

    funcs = []
    for name, (kind, vtxt) in named.items():
        if kind == 'function':
            fn = f'f_{name}.lua'
            open(os.path.join(outdir, fn), 'w', encoding='latin1').write(vtxt)
            funcs.append(name)
        else:
            open(os.path.join(outdir, f'v_{name}.lua'), 'w', encoding='latin1').write(vtxt)

    meta = {
        'entry_candidates': [],
        'func_names': funcs,
        'value_names': [n for n, (k, _) in named.items() if k == 'value'],
        'slot_count': len(slots),
    }
    # entry method: the trailing :NAME()(...) on the outer call -- find in source tail
    import re
    tm = re.search(r'\):([A-Za-z_][A-Za-z0-9_]*)\(\)\(', src[-400:])
    if tm:
        meta['entry_candidates'].append(tm.group(1))
    with open(os.path.join(outdir, 'meta.json'), 'w') as f:
        json.dump(meta, f, indent=1)
    print('slots:', len(slots), 'funcs:', len(funcs), 'values:', len(meta['value_names']))
    print('slot map:')
    for k in sorted(slots):
        print(f'  [{k}] = {slots[k][:60]}')
    print('funcs:', ', '.join(funcs))
    print('values:')
    for n in meta['value_names']:
        t = named[n][1]
        print(f'  {n} = {t[:80]!r}{"..." if len(t) > 80 else ""} ({len(t)} chars)')
    print('entry:', meta['entry_candidates'])
    print('->', outdir)


if __name__ == '__main__':
    main()
