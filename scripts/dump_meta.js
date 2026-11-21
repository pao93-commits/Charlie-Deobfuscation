'use strict';
// dump_meta.js -- dump the setmetatable meta table (args[1]) items with source.
// usage: node dump_meta.js <samplePath> <outPath>
const fs = require('fs');
const { spawnSync } = require('child_process');
const { lineOffsets, offsetAt } = require('/home/z/my-project/luraph-deob-master/src/core/ast.js');

const BIN = '/home/z/my-project/luraph-deob-master/bin/luau-ast';
const samplePath = process.argv[2];
const outPath = process.argv[3];
const src = fs.readFileSync(samplePath, 'latin1');
const tmp = '/tmp/ast_meta.luau';
fs.writeFileSync(tmp, src, 'latin1');
const res = spawnSync(BIN, [tmp], { maxBuffer: 512 * 1024 * 1024, timeout: 180000 });
if (res.error || res.status !== 0) { console.error('ast fail', res.error, res.stderr && res.stderr.toString().slice(0, 400)); process.exit(1); }
const json = JSON.parse(res.stdout.toString('latin1'));
const offs = lineOffsets(src);

const found = [];
(function walk(n) {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { n.forEach(walk); return; }
  if (n.type === 'AstExprCall' && n.func && n.func.type === 'AstExprGlobal' && n.func.global === 'setmetatable') found.push(n);
  for (const k of Object.keys(n)) {
    if (k === 'type' || k === 'location') continue;
    const v = n[k];
    if (v && typeof v === 'object') walk(v);
  }
})(json.root);
if (!found.length) { console.error('none'); process.exit(1); }
const smt = found.sort((a, b) => (b.args[0].location.end.c - b.args[0].location.start.c) - (a.args[0].location.end.c - a.args[0].location.start.c))[0];
const meta = smt.args[1];
console.log('meta type', meta.type, 'items', meta.items ? meta.items.length : 0);
const out = [];
(meta.items || []).forEach((it, i) => {
  const loc = (it.value && it.value.location) || (it.key && it.key.location);
  let text = '';
  if (loc) {
    const mm = /^(\d+),(\d+) - (\d+),(\d+)$/.exec(String(loc)) || /^(\d+),(\d+)-(\d+),(\d+)$/.exec(String(loc));
    if (mm) {
      const p1 = offsetAt(src, offs, +mm[1], +mm[2]);
      const p2 = offsetAt(src, offs, +mm[3], +mm[4]);
      text = src.slice(p1, p2);
    }
  }
  const key = it.key ? (it.key.type === 'AstExprConstantString' ? String(it.key.value) : (it.key.type === 'AstExprConstantNumber' ? '[' + it.key.value + ']' : it.key.type)) : 'arr';
  out.push(`===== meta[${i}] key=${key} vtype=${it.value ? it.value.type : '?'} len=${text.length}\n${text}`);
});
fs.writeFileSync(outPath, out.join('\n'), 'latin1');
console.log('wrote', outPath, out.join('\n').length);
