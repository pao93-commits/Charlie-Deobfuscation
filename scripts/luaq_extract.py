#!/usr/bin/env python3
"""luaq_extract.py -- AST-driven structural extractor for Luaq v2.8.1 payloads.

Input : upload/luaq_sample.txt  (single-line `return({...}):H()(...)`)
Output: work/luaq/parts/        (exact source slices of every table item)
       work/luaq/parts/manifest.json
       work/luaq/accessors.json (slot -> (params, returned LIB.MEMBER))

The outer table has 19 items:
  [187..230] = 14 env-accessor closures up front + 3 more ([131],[142],[149])
  after the bootstrap, each `function(p,o,b,...) return LIB.MEMBER; end`
  ["H"]      = the VM bootstrap (313 KB) -- serialiser, crypto, VM loop
  [29]       = the "kit factory" (292 KB) -- builds the 58-value runtime kit
               (string/table/math/bit32 helpers + the encrypted payload blobs)

Uses bin/luau-ast (the official Luau parser) as the structural ground truth,
so slicing is exact even with 271 KB encrypted blobs in long-bracket strings.
"""
import json, pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent   # repo root
SAMPLE = ROOT / 'upload' / 'luaq_sample.txt'
OUT = ROOT / 'work' / 'luaq' / 'parts'
AST_CACHE = ROOT / 'work' / 'luaq' / 'ast.json'

def col2off(base, col):
    return base + col

def loc_to_span(loc, base):
    # "2,14 - 2,66"  (line 2, 0-based cols; whole payload is one line)
    a, b = loc.split(' - ')
    ca = int(a.split(',')[1]); cb = int(b.split(',')[1])
    return col2off(base, ca), col2off(base, cb)

def main():
    src = SAMPLE.read_text(encoding='utf-8', errors='replace')
    OUT.mkdir(parents=True, exist_ok=True)

    if AST_CACHE.exists():
        ast = json.loads(AST_CACHE.read_text())
    else:
        raw = subprocess.run([str(ROOT / 'bin' / 'luau-ast'), str(SAMPLE)],
                             capture_output=True, text=True).stdout
        ast = json.loads(raw)
        AST_CACHE.parent.mkdir(parents=True, exist_ok=True)
        AST_CACHE.write_text(raw)

    # return ( {...} ):H()(...)
    tbl = ast['root']['body'][0]['list'][0]['func']['func']['expr']['expr']
    base = src.find('return({')

    manifest = []
    for i, item in enumerate(tbl['items']):
        key = item.get('key')
        if key is None:
            slot = None; kind = 'array'
        elif key['type'] == 'AstExprConstantNumber':
            slot = int(key['value']); kind = 'slot'
        elif key['type'] == 'AstExprConstantString':
            slot = key['value']; kind = 'named'
        else:
            raise SystemExit(f'unexpected key type {key["type"]}')
        val = item['value']
        s, e = loc_to_span(val['location'], base)
        text = src[s:e]
        fname = f'item_{i:02d}' + (f'_slot{slot}' if isinstance(slot, int) else f'_{slot}') + ('.luau' if val['type'] == 'AstExprFunction' else '.part.luau')
        (OUT / fname).write_text(text, encoding='utf-8')
        manifest.append({'index': i, 'kind': kind, 'slot': slot,
                         'valtype': val['type'], 'src_span': [s, e],
                         'len': e - s, 'file': fname})

    (OUT / 'manifest.json').write_text(json.dumps(manifest, indent=1))

    # decode accessors: function(params) return X.Y; end
    acc = {}
    for m in manifest:
        if m['kind'] != 'slot':
            continue
        text = (OUT / m['file']).read_text()
        g = re.match(
            r'^function\(([^)]*)\)\s*return\s+([A-Za-z_][A-Za-z0-9_]*)\.([A-Za-z_][A-Za-z0-9_]*)\s*;?\s*end\s*$',
            text)
        if g:
            params = [p for p in g.group(1).split(',') if p.strip()]
            acc[m['slot']] = {'params': params,
                              'lib_pos': None, 'lib': None, 'member': g.group(3),
                              'param_name': g.group(2)}
            # which positional arg holds the library
            acc[m['slot']]['lib_pos'] = params.index(g.group(2)) + 1
        else:
            acc[m['slot']] = {'raw': text[:120], 'note': 'non-simple accessor'}
    (ROOT / 'work' / 'luaq' / 'accessors.json').write_text(json.dumps(acc, indent=1))

    print(f'{len(manifest)} items extracted')
    for m in manifest:
        extra = ''
        if m['kind'] == 'slot' and isinstance(acc.get(m['slot']), dict) and 'member' in acc[m['slot']]:
            a = acc[m['slot']]
            extra = f"  -> arg#{a['lib_pos']} . {a['member']}"
        print(f"  {m['kind']:>5} [{m['slot']}] len={m['len']:>7}{extra}")
    print('accessors:', len(acc))
    # tail after the closing brace of the table
    last_end = manifest[-1]['src_span'][1]
    tail = src[last_end:]
    (OUT / 'TAIL.txt').write_text(tail)
    print('tail:', repr(tail[:120]))

if __name__ == '__main__':
    main()
