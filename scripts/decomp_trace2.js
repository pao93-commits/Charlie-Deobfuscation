'use strict';
// decomp_trace2.js -- trace a loader's state machine OFFLINE with the CAPTURED
// sandbox dump bound as the initial state (buildCaptures over protos.json).
// usage: node scripts/decomp_trace2.js <sampleKey> [machineIdx] [maxIters]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { parse, walk, childKeysOf } = require(path.join(ROOT, 'src/core/ast.js'));
const { LuaSym, fmtVal, truthy } = require(path.join(ROOT, 'src/core/lifter.js'));
const { buildHandlerTable, findHandlerTable, stateLocalNames, buildCaptures } = require(path.join(ROOT, 'src/core/bindings.js'));
const { loadDump, LTable, Buf } = require(path.join(ROOT, 'src/core/dump.js'));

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
const maxIters = parseInt(process.argv[4] || '50000', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

const file = path.join(ROOT, SAMPLES[key]);
const src = fs.readFileSync(file, 'latin1');
const ver = VERSIONS[key.slice(0, 4)] || 'v15_1';
const ast = parse(src, path.dirname(file));
if (!ast.json) { console.error('parse failed'); process.exit(1); }

// VM closures (functions containing while/repeat loops)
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
console.log(`machine ${wantIdx}: params=[${params}] stateLocals=${stLocals.length} loops=${info.loops.length}`);

// captured dump
const protoPath = path.join(RES, `work_sample_${key === 'v150_dispatch' ? 'v150_dispatch' : key}_lua`, 'protos.json');
let dump = null;
for (const cand of [path.join(RES, `work_${SAMPLES[key].split('/').pop().replace('.lua', '')}_lua`, 'protos.json'), protoPath]) {
  if (fs.existsSync(cand)) { dump = loadDump(fs.readFileSync(cand, 'utf8'), new Map()); console.log('dump loaded from', cand, 'ok=' + dump.ok); break; }
}
const found = findHandlerTable(ast.json.root, fn);
const tbl = found ? buildHandlerTable(found.tableNode) : null;
console.log('handler table:', tbl ? 'built' : 'MISSING');

let caps = {};
if (dump && dump.ok) {
  caps = buildCaptures(dump, ast.json, { node: fn, params, dispatchLoops: info.loops });
  const bound = Object.keys(caps).length;
  console.log('buildCaptures bound names:', bound);
  let concrete = 0;
  for (const [k, v] of Object.entries(caps)) {
    if (typeof v === 'number' || typeof v === 'string' || v === null || v instanceof LTable || v instanceof Buf) concrete++;
  }
  console.log('concrete values:', concrete);
}

// run machine
const interp = new LuaSym({ dump: dump || { tables: {}, overrides: new Map() }, emit: () => {} });
interp.pushScope();
params.forEach((p, i) => interp.scopes[0].set(p, i === 0 ? tbl : null));
for (const [k, v] of Object.entries(caps)) {
  if (!params.includes(k)) interp.globals.set(k, v);
}
interp.deadline = Date.now() + 55 * 1000;
interp.maxSteps = 200_000_000;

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
    if (typeof v === 'number' && Number.isInteger(v) && v >= 0 && v < 300) return n;
  }
  return stLocals[0];
})();
console.log('state var:', stateName);
const hist = new Map();
let prevU, transitions = 0;
const t0 = Date.now();
for (let it = 0; it < maxIters; it++) {
  const u = getV(stateName);
  if (typeof u === 'number') { hist.set(u, (hist.get(u) || 0) + 1); if (u !== prevU) transitions++; }
  prevU = u;
  if (loop.type === 'AstStatWhile') {
    const c = interp.eval(loop.condition);
    if (!truthy(c)) { console.log(`iter ${it}: while cond false`); break; }
    const r = interp.execBlock(loop.body, { collectReturns: true });
    if (r && r.length) { console.log(`iter ${it}: RETURN ${r.map(v => fmtVal(v).slice(0, 60)).join(', ')}`); break; }
  } else {
    const r = interp.execBlock(loop.body, { collectReturns: true });
    if (r && r.length) { console.log(`iter ${it}: RETURN`); break; }
    const c = interp.eval(loop.condition);
    if (c === true) { console.log(`iter ${it}: repeat until true`); break; }
  }
  if (interp.errors.length) { console.log(`iter ${it}: error ${interp.errors[interp.errors.length - 1]}`); break; }
  if ((it & 4095) === 0 && Date.now() - t0 > 50000) { console.log(`deadline at iter ${it}`); break; }
}
console.log(`done: steps=${interp.steps} transitions=${transitions} errors=${interp.errors.length} ${((Date.now() - t0) / 1000).toFixed(1)}s`);
console.log('state histogram:', JSON.stringify([...hist.entries()].sort((a, b) => b[1] - a[1]).slice(0, 10)));
for (const [k, v] of interp.globals.entries()) {
  if (typeof v === 'string' && v.length > 200) console.log(`final.${k}: STRING len=${v.length}`);
  if (v instanceof Buf && v.length > 200) console.log(`final.${k}: BUF len=${v.length}`);
  if (v instanceof LTable && v.arr.size > 20) console.log(`final.${k}: TABLE arr=${v.arr.size}`);
}
