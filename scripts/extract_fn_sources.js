'use strict';
// extract_fn_sources.js -- write each named state-table function's SOURCE TEXT
// to files (using AST locations), plus a slot-number -> global map.
// usage: node scripts/extract_fn_sources.js <sampleRelPath> <outDir>
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const { lineOffsets, offsetAt } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/ast.js');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

const rel = process.argv[2];
const outDir = process.argv[3];
const src = fs.readFileSync(path.join(ROOT, rel), 'latin1');
const tmp = '/tmp/ast_states.luau';
fs.writeFileSync(tmp, src, 'latin1');
const res = spawnSync(ROOT + '/bin/luau-ast', [tmp], { maxBuffer: 512 * 1024 * 1024, timeout: 120000 });
const json = JSON.parse(res.stdout.toString('latin1'));
const offs = lineOffsets(src);

const ret = json.root.body[0];
const outer = ret.list[0];
function walkToSetmt(n) {
  let cur = n;
  for (let i = 0; i < 10 && cur; i++) {
    if (cur.func && cur.func.type === 'AstExprGlobal' && cur.func.global === 'setmetatable') return cur;
    cur = cur.func || cur.expr;
  }
  return null;
}
const smt = walkToSetmt(outer);
const ctor = smt.args[0];

fs.mkdirSync(outDir, { recursive: true });
const slotMap = {};
let idx = 0;
for (const it of ctor.items) {
  const loc = (it.value && it.value.location) || (it.key && it.key.location);
  if (!loc) continue;
  // location format: "l1,c1 - l2,c2"
  const mm = /^(\d+),(\d+) - (\d+),(\d+)$/.exec(String(loc));
  if (!mm) continue;
  const l1 = +mm[1], c1 = +mm[2], l2 = +mm[3], c2 = +mm[4];
  const p1 = offsetAt(src, offs, l1, c1);
  const p2 = offsetAt(src, offs, l2, c2);
  const text = src.slice(p1, p2);
  let name = 'anon' + idx;
  if (it.key) {
    if (it.key.type === 'AstExprConstantString') name = String(it.key.value);
    else if (it.key.type === 'AstExprConstantNumber') name = 'slot_' + it.key.value;
  }
  // slot map for [N]=global
  if (name && name.startsWith('slot_') && it.value && it.value.type === 'AstExprGlobal') {
    slotMap[name.slice(5)] = it.value.global;
  }
  // extract simple exprs too (strings/tables/calls)
  if (it.value && (it.value.type === 'AstExprConstantString' || it.value.type === 'AstExprTable' || it.value.type === 'AstExprCall' || it.value.type === 'AstExprConstantNumber' || it.value.type === 'AstExprGlobal')) {
    fs.writeFileSync(path.join(outDir, `${String(idx).padStart(3, '0')}_${name}.lua`), text, 'latin1');
  } else {
    fs.writeFileSync(path.join(outDir, `${String(idx).padStart(3, '0')}_${name}.lua`), text, 'latin1');
  }
  idx++;
}
fs.writeFileSync(path.join(outDir, '_slotmap.json'), JSON.stringify(slotMap, null, 1));
console.log('wrote', idx, 'fields; slotmap:', JSON.stringify(slotMap));
// list buffer-referencing functions
const files = fs.readdirSync(outDir).filter(f => f.endsWith('.lua') && !f.startsWith('_'));
const bufRef = [];
for (const f of files) {
  const t = fs.readFileSync(path.join(outDir, f), 'latin1');
  if (/buffer\.(readu32|writeu32|readu8|fromstring|tostring|len)/.test(t) || /\[108\]|\[13\]|\[89\]/.test(t)) bufRef.push([f, t.length]);
}
console.log('buffer-ref files:', bufRef.map(x => x[0] + '(' + x[1] + ')').join(', '));
