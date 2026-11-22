'use strict';
// list_states.js -- parse a Luraph sample and list the state-table fields
// (names, kinds, sizes) via the repo's own Lua parser.
// usage: node scripts/list_states.js <sampleRelPath> <outJson>
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse } = require(ROOT + '/src/core/ast.js');

const rel = process.argv[2];
const out = process.argv[3];
const src = fs.readFileSync(path.join(ROOT, rel), 'latin1');
const t0 = Date.now();
const ast = parse(src, '/tmp');
const dt = ((Date.now() - t0) / 1000).toFixed(1);
if (!ast.json) { console.error('parse failed', ast.error); process.exit(1); }
console.log(`parsed in ${dt}s`);

// walk: ReturnStatement -> CallExpr setmetatable(TableConstructor, {}):Ms()(...)
function find(n, d) {
  d = d || 0;
  if (!n || d > 12) return null;
  if (n.type === 'AstExprCall' && n.func && n.func.type === 'AstExprIndexName' && n.func.index === 'setmetatable') return n;
  for (const k of Object.keys(n)) {
    const v = n[k];
    if (Array.isArray(v)) {
      for (const c of v) { const r = find(c, d + 1); if (r) return r; }
    } else if (v && typeof v === 'object') {
      const r = find(v, d + 1); if (r) return r;
    }
  }
  return null;
}
const call = find(ast.json);
if (!call) { console.error('no setmetatable call found'); process.exit(1); }
const tableCtor = call.args[0];
if (!tableCtor || tableCtor.type !== 'AstExprTable') { console.error('arg0 not a table: ' + (tableCtor && tableCtor.type)); process.exit(1); }
console.log('table fields:', tableCtor.items.length);
const fields = [];
for (const it of tableCtor.items) {
  let name = null, kind = '?', size = 0;
  if (it.key && it.key.type === 'AstExprConstantString') name = it.key.value;
  else if (it.key && it.key.type === 'AstExprConstantNumber') name = '[' + it.key.value + ']';
  const v = it.value;
  if (v) {
    size = JSON.stringify(v).length;
    kind = v.type ? v.type.replace('AstExpr', '') : '?';
  }
  fields.push({ name, kind, size });
}
fs.writeFileSync(out, JSON.stringify(fields, null, 1));
const fns = fields.filter(f => f.kind === 'Function');
console.log(`functions: ${fns.length}`);
for (const f of fns.sort((a, b) => b.size - a.size).slice(0, 40)) console.log(`  ${String(f.name).padEnd(10)} ${f.size}`);
console.log('total fields:', fields.length, 'named:', fields.filter(f => f.name).length);
