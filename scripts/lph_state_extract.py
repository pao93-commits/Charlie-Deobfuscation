#!/usr/bin/env python3
"""lph_state_extract.py -- extract a named field function body from a
single-line Luraph `return setmetatable({...},{}):<main>(...)` sample.

Uses the repo's luau-ast parse (node) to get precise positions of table
entries, then prints the formatted body of the requested slot(s).
usage: lph_state_extract.py <sampleFile> <slotKey> [slotKey...]
"""
import json
import subprocess
import sys

NODE = 'node'
AST_DIR = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob'

EXTRACT_JS = r'''
const AST = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/ast.js');
const fs = require('fs');
const file = process.argv[2] || process.argv[1];
const src = fs.readFileSync(file, 'latin1');
const ast = AST.parse(src, '.');
if (!ast.json) { console.error(JSON.stringify({error: 'parse failed: ' + String(ast.errors)})); process.exit(1); }
// find the outermost table constructor inside `return setmetatable({...})`
function findTables(n, out) {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { for (const c of n) findTables(c, out); return; }
  if (n.type === 'AstExprTable') out.push(n);
  for (const k of Object.keys(n)) {
    const v = n[k];
    if (v && typeof v === 'object') { if (Array.isArray(v)) v.forEach(c => findTables(c, out)); else findTables(v, out); }
  }
}
const tables = [];
findTables(ast.json.root, tables);
// pick the largest table (the state table)
let best = null, bestN = -1;
for (const t of tables) {
  const n = (t.items || []).length;
  if (n > bestN) { bestN = n; best = t; }
}
const entries = [];
for (const item of (best ? best.items : [])) {
  if (item.type === 'AstExprTableItem' && item.key && item.value) {
    let key = null;
    if (item.key.type === 'AstExprConstantNumber') key = String(item.key.value);
    else if (item.key.type === 'AstExprConstantString') key = String(item.key.value);
    if (key !== null) entries.push({ key, kind: item.kind, type: item.value.type, loc: item.value.location });
  }
}
console.log(JSON.stringify({ tableEntries: bestN, entries }));
'''


def loc_to_off(lines_offsets, loc):
    """'2,259 - 2,1115' -> absolute byte offsets using 1-based line/col."""
    a, b = loc.split(' - ')
    ln, col = a.split(','); start = lines_offsets[int(ln) - 1] + int(col) - 1
    ln, col = b.split(','); end = lines_offsets[int(ln) - 1] + int(col) - 1
    return start, end


def main():
    sample = sys.argv[1]
    slots = sys.argv[2:]
    src = open(sample, encoding='latin-1').read()
    lines_offsets = [0]
    for line in src.split('\n'):
        lines_offsets.append(lines_offsets[-1] + len(line) + 1)
    r = subprocess.run([NODE, '-e', EXTRACT_JS, sample], capture_output=True, text=True, timeout=180)
    if r.returncode != 0:
        print('parse error:', r.stderr[:400]); sys.exit(1)
    data = json.loads(r.stdout)
    print(f"state table entries: {data['tableEntries']}")
    bykey = {}
    for e in data['entries']:
        bykey.setdefault(e['key'], []).append(e)
    for slot in slots:
        es = bykey.get(slot)
        if not es:
            print(f'--- slot {slot}: NOT FOUND')
            continue
        for e in es:
            s, t = loc_to_off(lines_offsets, e['loc'])
            body = src[s:t]
            print(f"--- slot {slot} ({e['kind']}, {e['type']}, {t-s} bytes) ---")
            print(body.replace(';', ';\n')[:12000])
            if len(body) > 12000:
                print(f'... [truncated, {len(body)} bytes total]')


if __name__ == '__main__':
    main()
