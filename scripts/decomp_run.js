'use strict';
// decomp_run.js -- CONCRETE offline run of the loader decompressor state machine.
// Runs the machine's while-loop with LuaSym over the AST-derived handler table,
// then scans the final scope for long strings (the reconstructed VM chunk).
// usage: node scripts/decomp_run.js <sampleKey> [machineIdx] [deadlineSec]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse, walk, childKeysOf } = require(path.join(ROOT, 'src/core/ast.js'));
const { LuaSym, fmtVal } = require(path.join(ROOT, 'src/core/lifter.js'));
const { buildHandlerTable, findHandlerTable, stateLocalNames } = require(path.join(ROOT, 'src/core/bindings.js'));
const { LTable, Buf } = require(path.join(ROOT, 'src/core/dump.js'));

const SAMPLES = {
  v151_2153b: 'samples/v15_1/sample_v151_2153b779fa7a87f2.lua',
  v151_390ea: 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua',
  v151_cf96: 'samples/v15_1/sample_v151_cf96f658de290478.lua',
  v151_e20f: 'samples/v15_1/sample_v151_e20f3887d419069f.lua',
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};
const VERSIONS = { v151: 'v15_1', v150: 'v15_0', v152: 'v15_2', v147: 'v14_7', v148: 'v14_8', v149: 'v14_9' };

const key = process.argv[2];
const wantIdx = parseInt(process.argv[3] || '0', 10);
const deadlineSec = parseInt(process.argv[4] || '40', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

const file = path.join(ROOT, SAMPLES[key]);
const src = fs.readFileSync(file, 'latin1');
const t0 = Date.now();
const ast = parse(src, path.dirname(file));
if (!ast.json) { console.error('parse failed:', ast.errors); process.exit(1); }
console.log(`[${key}] parse ok ${((Date.now() - t0) / 1000).toFixed(1)}s`);

const loopChains = new Map();
const stack = [];
const rec = (n) => {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { n.forEach(rec); return; }
  if (n.type === 'AstExprFunction') stack.push(n);
  if (n.type === 'AstStatWhile' || n.type === 'AstStatRepeat') loopChains.set(n, stack.slice());
  for (const k of childKeysOf(n)) {
    const v = n[k];
    if (v && typeof v === 'object') { if (Array.isArray(v)) v.forEach(rec); else rec(v); }
  }
  if (n.type === 'AstExprFunction') stack.pop();
};
rec(ast.json.root);
const byFn = new Map();
for (const [node, chain] of loopChains) {
  const fn = chain[chain.length - 1];
  if (!fn) continue;
  if (!byFn.has(fn)) byFn.set(fn, { node: fn, loops: [] });
  byFn.get(fn).loops.push(node);
}
const machines = [...byFn.keys()];
console.log('machines:', machines.length);
const fn = machines[wantIdx];
if (!fn) { console.error('no machine', wantIdx); process.exit(1); }

const params = (fn.args || []).map(a => a.name);
const stLocals = stateLocalNames(fn);
console.log(`machine ${wantIdx}: params=[${params}] stateLocals=${stLocals.length}`);
const found = findHandlerTable(ast.json.root, fn);
const tbl = found ? buildHandlerTable(found.tableNode) : null;
if (!tbl) { console.error('no handler table'); process.exit(1); }

// concrete interpreter run
const interp = new LuaSym({ dump: { tables: {}, overrides: new Map() }, emit: () => {} });
interp.pushScope();
params.forEach((p, i) => interp.scopes[0].set(p, i === 0 ? tbl : null));
interp.deadline = Date.now() + deadlineSec * 1000;
interp.maxSteps = 50_000_000;
let res;
try {
  res = interp.execBlock(fn.body, { loopGuard: 2_000_000, forGuard: 5_000_000, collectReturns: true });
} catch (e) {
  console.log('EXEC ERROR:', e.message);
}
console.log(`exec done ${((Date.now() - t0) / 1000).toFixed(1)}s steps=${interp.steps} errors=${interp.errors.length}`);
if (interp.errors.length) console.log('errors:', interp.errors.slice(0, 5));

// scan the final scope for long strings (the VM chunk source) and buffers
const scan = (scope, label) => {
  for (const [k, v] of scope.entries()) {
    if (typeof v === 'string' && v.length > 200) console.log(`${label}${k}: STRING len=${v.length} head=${JSON.stringify(v.slice(0, 80))}`);
    if (v instanceof Buf && v.length > 200) console.log(`${label}${k}: BUF len=${v.length} head=${JSON.stringify(v.bytes.slice(0, 40).toString('latin1'))}`);
    if (v instanceof LTable && (v.arr.size + v.kv.size) > 50) {
      let strSum = 0; let maxLen = 0;
      for (const x of v.arr.values()) if (typeof x === 'string') { strSum += x.length; maxLen = Math.max(maxLen, x.length); }
      if (strSum > 500) console.log(`${label}${k}: TABLE arr=${v.arr.size} kv=${v.kv.size} strSum=${strSum} maxLen=${maxLen}`);
      else console.log(`${label}${k}: TABLE arr=${v.arr.size} kv=${v.kv.size}`);
    }
    if (v instanceof LTable && (v.arr.size + v.kv.size) <= 50) console.log(`${label}${k}: = ${fmtVal(v).slice(0, 120)}`);
    else if (v !== undefined && typeof v !== 'object') console.log(`${label}${k}: ${fmtVal(v).slice(0, 120)}`);
  }
};
scan(interp.scopes[0], 'scope0.');
if (interp.globals && interp.globals.size) {
  for (const [k, v] of interp.globals.entries()) {
    if (typeof v === 'string' && v.length > 200) console.log(`global.${k}: STRING len=${v.length} head=${JSON.stringify(v.slice(0, 80))}`);
  }
}
// returns
if (Array.isArray(res)) {
  for (let i = 0; i < res.length; i++) {
    const v = res[i];
    if (typeof v === 'string' && v.length > 200) console.log(`return[${i}]: STRING len=${v.length} head=${JSON.stringify(v.slice(0, 120))}`);
    else console.log(`return[${i}]: ${fmtVal(v).slice(0, 120)}`);
  }
}
