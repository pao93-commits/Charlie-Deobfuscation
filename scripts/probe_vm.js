'use strict';
// probe_vm.js -- parse a sample, find VM closures, dump their prologue/state structure
// usage: node scripts/probe_vm.js <sampleKey>
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse, walk, childKeysOf, normalizeAst } = require(path.join(ROOT, 'src/core/ast.js'));
const { stateLocalNames } = require(path.join(ROOT, 'src/core/bindings.js'));

const SAMPLES = {
  v151_2153b: ['samples/v15_1/sample_v151_2153b779fa7a87f2.lua', 'v15_1'],
  v151_390ea: ['samples/v15_1/sample_v151_390ea6acb88b8f9f.lua', 'v15_1'],
  v150_son: ['samples/v15_0/sample_v150_son.lua', 'v15_0'],
  v150_dispatch: ['samples/v15_0/sample_v150_dispatch.lua', 'v15_0'],
  v147: ['samples/v14_7/sample_v147_a.lua', 'v14_7'],
  v152_1: ['samples/v15_2/sample_v152_1.lua', 'v15_2'],
};

const key = process.argv[2];
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const [file, ver] = SAMPLES[key];
const src = fs.readFileSync(path.join(ROOT, file), 'latin1');
console.log(`parsing ${key} (${src.length} bytes)...`);
const ast = parse(src, path.dirname(path.join(ROOT, file)), { normalize: false });
console.log('parse ok');

// find functions containing while/repeat loops (VM closures)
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
console.log('VM closures:', byFn.size);
let i = 0;
for (const [fn, info] of byFn) {
  const stLocals = stateLocalNames(fn);
  const params = (fn.args || []).map(a => a.name);
  const body = (fn.body && fn.body.body) || [];
  console.log(`\n=== closure ${i}: params=[${params}] stateLocals=[${stLocals}] loops=${info.loops.length} bodyStmts=${body.length}`);
  // print prologue statement types
  const firstLoop = info.loops[0];
  let prologue = true;
  const types = [];
  for (const st of body) {
    if (st === firstLoop) { prologue = false; types.push('<<DISPATCH>>'); continue; }
    if (prologue) types.push(st.type + (st.type === 'AstStatLocal' ? `(${(st.vars||[]).map(v=>v.name)})` : ''));
  }
  console.log('prologue:', types.join(', ').slice(0, 400));
  // where does the dispatch loop get its handler? print the loop's condition + first 3 stmts textually
  const loop = firstLoop;
  const desc = (n, d) => {
    if (!n || d > 2) return '...';
    if (n.type === 'AstExprIndexName') return `${desc(n.expr, d+1)}.${n.name}`;
    if (n.type === 'AstExprIndexBracket') return `${desc(n.expr, d+1)}[...]`;
    if (n.type === 'AstExprLocal') return n.name;
    if (n.type === 'AstExprGlobal') return n.name;
    if (n.type === 'AstExprNumber') return String(n.value);
    if (n.type === 'AstExprCall') return `${desc(n.fn, d+1)}(...)`;
    if (n.type === 'AstExprFunction') return 'fn';
    return n.type.replace('AstExpr', '').replace('AstStat', '');
  };
  if (loop.type === 'AstStatWhile') {
    console.log('while cond:', desc(loop.condition, 0));
    const bl = (loop.body && loop.body.body) || [];
    console.log('loop body stmts:', bl.length, 'first3:', bl.slice(0, 3).map(s => s.type).join(', '));
    if (bl[0] && bl[0].type === 'AstStatLocal') {
      console.log('  first local:', (bl[0].vars||[]).map(v => v.name + '=' + desc((bl[0].values||[])[(bl[0].vars||[]).indexOf(v)], 0)).join(', '));
    }
  } else {
    const bl = (loop.body && loop.body.body) || [];
    console.log('repeat body stmts:', bl.length, 'until:', desc(loop.condition, 0));
  }
  i++;
  if (i >= 6) break;
}
