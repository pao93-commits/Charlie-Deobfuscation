'use strict';
// decomp_probe.js -- run the loader's decompressor state machine CONCRETELY
// offline (LuaSym + dump-built handler table) and capture the VM chunk source.
// usage: node scripts/decomp_probe.js <sampleKey> [deadlineSec]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse, walk, childKeysOf } = require(path.join(ROOT, 'src/core/ast.js'));
const { LuaSym, Stepper, fmtVal, isConst, toStr } = require(path.join(ROOT, 'src/core/lifter.js'));
const { buildHandlerTable, findHandlerTable } = require(path.join(ROOT, 'src/core/bindings.js'));
const { stateLocalNames, freeNamesCached } = require(path.join(ROOT, 'src/core/bindings.js'));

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
const VERSIONS = {
  v151: 'v15_1', v150: 'v15_0', v152: 'v15_2', v147: 'v14_7', v148: 'v14_8', v149: 'v14_9',
};

const key = process.argv[2];
const deadlineSec = parseInt(process.argv[3] || '45', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

const file = path.join(ROOT, SAMPLES[key]);
const src = fs.readFileSync(file, 'latin1');
const ver = VERSIONS[key.slice(0, 4)] || 'v15_1';
console.log(`[${key}] parsing ${src.length} bytes (v${ver})...`);
const t0 = Date.now();
const ast = parse(src, path.dirname(file));
if (!ast.json) { console.error('parse failed:', ast.errors); process.exit(1); }
console.log(`parse ok ${((Date.now() - t0) / 1000).toFixed(1)}s`);

// find all functions containing a while/repeat loop (loader state machines)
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
console.log('loader state machines:', byFn.size);

// for each, try the concrete run
let idx = 0;
for (const [fn, info] of byFn) {
  const params = (fn.args || []).map(a => a.name);
  const stLocals = stateLocalNames(fn);
  const body = (fn.body && fn.body.body) || [];
  console.log(`\n=== machine ${idx}: params=[${params}] stateLocals=${stLocals.length} loops=${info.loops.length} body=${body.length}`);
  const found = findHandlerTable(ast.json.root, fn);
  const tbl = found ? buildHandlerTable(found.tableNode) : null;
  console.log('handler table:', tbl ? `built (${tbl.arr.size} arr + ${tbl.kv.size} kv entries)` : 'NOT FOUND');
  if (tbl) {
    for (const [k, v] of tbl.kv.entries()) {
      const d = v && typeof v === 'object' ? (v.__luafn ? 'fn' : v.__unknownRef ? 'unknownRef' : typeof v) : `${typeof v}:${String(v).slice(0, 40)}`;
      console.log(`   [${k}] = ${d}${typeof v === 'string' && v.length > 40 ? ` (len ${v.length})` : ''}`);
    }
  }
  idx++;
  if (idx >= 8) break;
}
