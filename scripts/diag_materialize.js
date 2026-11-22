#!/usr/bin/env node
'use strict';
// Probe materialization for one VM closure: free names, ancestors, what binds.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump } = require(LP + '/src/core/dump.js');
const { parse } = require(LP + '/src/core/ast.js');
const { buildCaptures, closureAnalysis } = require(LP + '/src/core/bindings.js');
const { Program } = require(LP + '/src/core/lifter.js');
const fs = require('fs');

const sample = process.argv[2];
const protosJsonPath = process.argv[3];
const ci = parseInt(process.argv[4] || '10', 10);
const src = fs.readFileSync(sample, 'utf8');
const workDir = fs.mkdtempSync('/tmp/probemat_');
const ast = parse(src, workDir);
const dump = loadDump(fs.readFileSync(protosJsonPath, 'utf8'));
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
const vm = closures[ci];
const analysis = closureAnalysis(vm.node);
const params = vm.params || [];
const caps = buildCaptures(dump, ast.json, vm);
console.log(`closure ${ci} params=${JSON.stringify(params)} dispatchLoops=${vm.dispatchLoops.length}`);

const bound = new Set(params);
for (const st of (vm.node.body && vm.node.body.body) || []) {
  if (st.type === 'AstStatLocal') for (const v of st.vars || st.variables || []) bound.add(v.name);
}
const free = [...analysis.referenced].filter(n => !bound.has(n));
console.log('free names:', free.join(','));

// what did buildCaptures bind?
for (const n of free) {
  const v = caps[n];
  const d = v === undefined ? 'UNBOUND' : v === null ? 'null' : typeof v === 'number' ? String(v)
    : v instanceof (require(LP + '/src/core/dump.js').LTable) ? `T#${v.id}(${v.arr.size},${v.kv.size})`
    : v && v.__closure !== undefined ? `stub(lf=${v.__closure})` : typeof v;
  console.log(`  ${n}: ${d}`);
}

// ancestors and their top-level locals
const chain = program.enclosingChain(vm.node).filter(f => f !== vm.node);
console.log('ancestor chain:', chain.length);
for (const [i, anc] of [...chain].reverse().entries()) {
  const decls = [];
  for (const st of (anc.body && anc.body.body) || []) {
    if (st.type === 'AstStatLocal') for (const v of st.vars || []) if (v && v.name) decls.push(v.name);
    if (st.type === 'AstStatLocalFunction' && st.name) decls.push(st.name.name);
  }
  const hit = decls.filter(n => free.includes(n));
  console.log(`  anc[-${i}] decls=${decls.length} covering free: ${hit.join(',') || '(none)'}`);
}
