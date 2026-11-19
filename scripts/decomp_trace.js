'use strict';
// decomp_trace.js -- manual iteration of the decompressor's state machine loop,
// tracing the state variable transitions to see if it spins or progresses.
// usage: node scripts/decomp_trace.js <sampleKey> [machineIdx] [maxIters]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse, walk, childKeysOf } = require(path.join(ROOT, 'src/core/ast.js'));
const { LuaSym, fmtVal, truthy } = require(path.join(ROOT, 'src/core/lifter.js'));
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
const key = process.argv[2];
const wantIdx = parseInt(process.argv[3] || '0', 10);
const maxIters = parseInt(process.argv[4] || '300000', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

const file = path.join(ROOT, SAMPLES[key]);
const src = fs.readFileSync(file, 'latin1');
const ast = parse(src, path.dirname(file));
if (!ast.json) { console.error('parse failed'); process.exit(1); }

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
const fn = machines[wantIdx];
const info = byFn.get(fn);
const params = (fn.args || []).map(a => a.name);
const stLocals = stateLocalNames(fn);
const found = findHandlerTable(ast.json.root, fn);
const tbl = found ? buildHandlerTable(found.tableNode) : null;

const interp = new LuaSym({ dump: { tables: {}, overrides: new Map() }, emit: () => {} });
interp.pushScope();
params.forEach((p, i) => interp.scopes[0].set(p, i === 0 ? tbl : null));
interp.deadline = Date.now() + 55 * 1000;
interp.maxSteps = 100_000_000;

// run the prologue (statements before the first loop)
const loop = info.loops[0];
const body = (fn.body && fn.body.body) || [];
for (const st of body) { if (st === loop) break; interp.execStmt(st); }

const getV = (n) => {
  for (let i = interp.scopes.length - 1; i >= 0; i--) if (interp.scopes[i].has(n)) return interp.scopes[i].get(n);
  return interp.globals.get(n);
};

const stateName = (() => {
  for (const n of stLocals) {
    const v = getV(n);
    if (typeof v === 'number' && Number.isInteger(v) && v >= 0 && v < 200) return n;
  }
  return stLocals[0];
})(); // 'u' for machine 0
console.log(`machine ${wantIdx}: state var=${stateName}; tracing up to ${maxIters} iterations`);
const hist = new Map();
let prevU = undefined;
let transitions = 0;
let t0 = Date.now();
let ret = null;
for (let it = 0; it < maxIters; it++) {
  const u = getV(stateName);
  if (u !== undefined && typeof u === 'number') {
    hist.set(u, (hist.get(u) || 0) + 1);
    if (u !== prevU) transitions++;
  }
  prevU = u;
  // one loop iteration
  if (loop.type === 'AstStatWhile') {
    const c = interp.eval(loop.condition);
    if (!truthy(c)) { console.log(`iter ${it}: while cond false (${fmtVal(c)})`); break; }
    const r = interp.execBlock(loop.body, { collectReturns: true });
    if (r && r.length) { ret = r; console.log(`iter ${it}: RETURN ${r.map(v => fmtVal(v).slice(0, 60)).join(', ')}`); break; }
  } else {
    const r = interp.execBlock(loop.body, { collectReturns: true });
    if (r && r.length) { ret = r; console.log(`iter ${it}: RETURN`); break; }
    const c = interp.eval(loop.condition);
    if (c === true) { console.log(`iter ${it}: repeat until true`); break; }
  }
  if (interp.errors.length) { console.log(`iter ${it}: interp error ${interp.errors[interp.errors.length-1]}`); break; }
  if ((it & 8191) === 0 && Date.now() - t0 > 50000) { console.log(`deadline at iter ${it}`); break; }
  if (interp.steps > 100_000_000) { console.log(`step limit at iter ${it}`); break; }
}
console.log(`done: iters ran, steps=${interp.steps} transitions=${transitions} errors=${interp.errors.length} ${((Date.now()-t0)/1000).toFixed(1)}s`);
const top = [...hist.entries()].sort((a, b) => b[1] - a[1]).slice(0, 12);
console.log('state histogram (top):', JSON.stringify(top));
const scanAll = (label) => {
  const seen = new Map();
  const add = (k, v) => { if (!seen.has(k)) seen.set(k, v); };
  for (const sc of interp.scopes) for (const [k, v] of sc.entries()) add(k, v);
  for (const [k, v] of interp.globals.entries()) add(k, v);
  for (const [k, v] of seen.entries()) {
    if (typeof v === 'string' && v.length > 200) console.log(`${label}${k}: STRING len=${v.length} head=${JSON.stringify(v.slice(0, 60))}`);
    if (v instanceof Buf && v.length > 200) console.log(`${label}${k}: BUF len=${v.length}`);
    if (v instanceof LTable && v.arr.size > 30) console.log(`${label}${k}: TABLE arr=${v.arr.size} kv=${v.kv.size}`);
    if (v instanceof LTable && v.arr.size <= 30 && v.kv.size <= 30 && v.arr.size + v.kv.size > 0) console.log(`${label}${k}: TABLE(${v.arr.size}+${v.kv.size})`);
  }
};
scanAll('final.');
