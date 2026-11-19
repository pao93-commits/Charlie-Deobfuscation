'use strict';
// Debug why re-roll did not fire on a repeated run of groups (v149_a closure #7)
const fs = require('fs');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const E = require(LP + '/src/core/emitlua.js');
const saved = JSON.parse(fs.readFileSync('/home/z/my-project/Charlie-Deobfuscation/results/work_sample_v149_a_lua/ir.json', 'utf8'));
const ir = saved.ir;
const meta = { closures: saved.closures || [], dropped: saved.dropped || [], states: saved.states, unresolved: saved.unresolved, real: 0 };

// replicate renderLua's section split
const conv = ir.map(E.convertStatement);
let off = 0;
let sec = null;
const sections = [];
for (const c of meta.closures) {
  const slice = conv.slice(off, off + (c.count || 0));
  off += (c.count || 0);
  const items = [];
  for (const it of slice) if (it && it.kind !== 'drop') items.push(it);
  sections.push({ vmIndex: c.vmIndex, items });
}
const s7 = sections.find(s => s.vmIndex === 7);
console.log('closure 7 items:', s7.items.length);
const red = require(LP + '/src/core/emitlua.js');
// dce is not exported; emulate grouping only
const groups = [];
let cur = null;
for (const it of s7.items) {
  const st = it.vm === undefined || it.vm === null ? -1 : it.vm;
  if (!cur || cur.st !== st) { cur = { st, items: [] }; groups.push(cur); }
  cur.items.push(it);
}
for (const g of groups) {
  if (!g.items.length) continue;
  g.sig = g.items.map(it => (it.kind === 'stmt' ? 'S:' : 'C:') + E.shapeOf(it.text)).join('\n');
}
console.log('groups:', groups.length);
for (let i = 0; i < Math.min(12, groups.length); i++) {
  console.log(`g${i} st=${groups[i].st} sig=${JSON.stringify(groups[i].sig)}`);
}
