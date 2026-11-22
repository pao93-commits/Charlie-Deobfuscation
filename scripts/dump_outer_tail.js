'use strict';
// dump_outer_tail.js (v2) -- find the statement list containing the big
// setmetatable call and dump ALL statements of that function body with source.
// usage: node dump_outer_tail.js <samplePath> <outPath>
const fs = require('fs');
const { spawnSync } = require('child_process');
const { lineOffsets, offsetAt } = require('/home/z/my-project/luraph-deob-master/src/core/ast.js');

const BIN = '/home/z/my-project/luraph-deob-master/bin/luau-ast';
const samplePath = process.argv[2];
const outPath = process.argv[3];
const src = fs.readFileSync(samplePath, 'latin1');
const tmp = '/tmp/ast_outer.luau';
fs.writeFileSync(tmp, src, 'latin1');
const res = spawnSync(BIN, [tmp], { maxBuffer: 512 * 1024 * 1024, timeout: 180000 });
if (res.error || res.status !== 0) { console.error('ast fail', res.error, res.stderr && res.stderr.toString().slice(0, 400)); process.exit(1); }
const json = JSON.parse(res.stdout.toString('latin1'));
const offs = lineOffsets(src);

// generic walk: collect (parentStmtList, stmtIndex) for every setmetatable call
const found = [];
function walkList(list, ctx) {
  if (!Array.isArray(list)) return;
  for (let i = 0; i < list.length; i++) {
    const n = list[i];
    walkNode(n, list, i, ctx);
  }
}
function walkNode(n, list, idx, ctx) {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { walkList(n, ctx); return; }
  if (n.type === 'AstExprCall' && n.func && n.func.type === 'AstExprGlobal' && n.func.global === 'setmetatable') {
    found.push({ list, idx, loc: n.location });
  }
  for (const k of Object.keys(n)) {
    if (k === 'type' || k === 'location') continue;
    const v = n[k];
    if (v && typeof v === 'object') walkNode(v, list, idx, ctx);
  }
}
walkList(json.root.body, 'root');
console.log('setmt calls found:', found.length);
for (const f of found) console.log('  idx', f.idx, 'listlen', f.list.length, 'loc', JSON.stringify(f.loc));
if (!found.length) process.exit(1);
// take the LARGEST setmt (the 240-field ctor)
const big = found.sort((a, b) => (a.loc.end.c - a.loc.start.c < b.loc.end.c - b.loc.start.c ? 1 : -1))[0];
const list = big.list;
const out = [];
for (let i = 0; i < list.length; i++) {
  const st = list[i];
  const loc = st.location;
  let text = '';
  if (loc) {
    const mm = /^(\d+),(\d+) - (\d+),(\d+)$/.exec(String(loc)) || /^(\d+),(\d+)-(\d+),(\d+)$/.exec(String(loc));
    if (mm) {
      const p1 = offsetAt(src, offs, +mm[1], +mm[2]);
      const p2 = offsetAt(src, offs, +mm[3], +mm[4]);
      text = src.slice(p1, p2);
    }
  }
  out.push(`===== stmt ${i} type=${st.type} len=${text.length}\n${text}`);
}
fs.writeFileSync(outPath, out.join('\n'), 'latin1');
console.log('wrote', outPath, 'stmts', list.length, 'total chars', out.join('\n').length);
