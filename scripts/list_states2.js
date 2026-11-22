'use strict';
// list_states2.js -- extract state-table fields from a Luraph sample via luau-ast.
// usage: node scripts/list_states2.js <sampleRelPath> <outJson>
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

const rel = process.argv[2];
const outPath = process.argv[3];
const src = fs.readFileSync(path.join(ROOT, rel), 'latin1');
fs.mkdirSync('/tmp', { recursive: true });
const tmp = '/tmp/ast_states.luau';
fs.writeFileSync(tmp, src, 'latin1');
const t0 = Date.now();
const res = spawnSync(ROOT + '/bin/luau-ast', [tmp], { maxBuffer: 512 * 1024 * 1024, timeout: 120000 });
const json = JSON.parse(res.stdout.toString('latin1'));
const dt = ((Date.now() - t0) / 1000).toFixed(1);

const ret = json.root.body[0]; // AstStatReturn
const outer = ret.list[0];     // Call: ENTRY(...)  (the VM entry call)
const inner = outer.func;      // Call: Ms()(...)   or IndexName :mT(...)
// find the setmetatable call by walking down .func/.expr
function walkToSetmt(n, d) {
  let cur = n;
  for (let i = 0; i < 10 && cur; i++) {
    if (cur.func && cur.func.type === 'AstExprGlobal' && cur.func.global === 'setmetatable') return cur;
    cur = cur.func || cur.expr;
  }
  return null;
}
const smt = walkToSetmt(outer) || walkToSetmt(inner);
if (!smt) { console.error('setmetatable not found'); process.exit(1); }
const ctor = smt.args[0];
console.log(`parsed ${dt}s; ctor items: ${ctor.items.length}`);
const fields = [];
for (const it of ctor.items) {
  let name = null;
  if (it.key) {
    if (it.key.type === 'AstExprConstantString') name = String(it.key.value);
    else if (it.key.type === 'AstExprConstantNumber') name = '[' + it.key.value + ']';
    else name = '?' + it.key.type;
  }
  const v = it.value || null;
  let kind = 'null', size = 0, extra = '';
  if (v) {
    kind = v.type;
    size = JSON.stringify(v).length;
    if (v.type === 'AstExprFunction') {
      extra = 'params=' + (v.args ? v.args.length : '?');
    } else if (v.type === 'AstExprConstantString') {
      extra = 'strlen=' + String(v.value).length;
    } else if (v.type === 'AstExprCall') {
      extra = 'call:' + (v.func && (v.func.global || (v.func.index && v.func.index.value) || (v.func.index && v.func.index.name) || '?'));
    } else if (v.type === 'AstExprTable') {
      extra = 'items=' + v.items.length;
    }
  }
  fields.push({ name, kind, size, extra });
}
fs.writeFileSync(outPath, JSON.stringify(fields, null, 1));
const fns = fields.filter(f => f.kind === 'AstExprFunction');
console.log(`function fields: ${fns.length}`);
for (const f of fns.sort((a, b) => b.size - a.size).slice(0, 30)) console.log(`  ${String(f.name).padEnd(12)} ${String(f.size).padStart(8)}  ${f.extra}`);
const strs = fields.filter(f => f.kind === 'AstExprConstantString').sort((a, b) => b.size - a.size).slice(0, 8);
console.log('string fields (top):');
for (const s of strs) console.log(`  ${String(s.name).padEnd(12)} ${s.extra}`);
const calls = fields.filter(f => f.kind === 'AstExprCall').slice(0, 12);
console.log('call fields:', calls.length, calls.slice(0, 6).map(c => c.name + '=' + c.extra).join(', '));
const tbls = fields.filter(f => f.kind === 'AstExprTable');
console.log('table fields:', tbls.length, tbls.map(t => String(t.name) + '(items=' + t.extra + ')').slice(0, 10).join(', '));
console.log('total fields:', fields.length, 'named:', fields.filter(f => f.name && f.name !== 'null').length);
