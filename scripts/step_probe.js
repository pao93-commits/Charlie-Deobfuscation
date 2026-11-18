#!/usr/bin/env node
'use strict';
// Focused stepper probe: run ONE stepOnce on a closure and dump res/locals/
// write deltas so the state-walk stall can be attributed precisely.
// usage: node step_probe.js <sample.lua> <workDir> <closureIndex>
const fs = require('fs');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable, Buf } = require(LP + '/src/core/dump.js');
const { Program } = require(LP + '/src/core/lifter.js');
const { buildCaptures } = require(LP + '/src/core/bindings.js');
const { parse } = require(LP + '/src/core/ast.js');
const { readSource } = require(LP + '/src/core/util.js');

const sample = process.argv[2], workDir = process.argv[3], ci = parseInt(process.argv[4], 10);
const dump = loadDump(fs.readFileSync(workDir + '/protos.json', 'utf8'));
const src = readSource(sample);
const ast = parse(src, workDir);
const program = new Program({ dump, ast: ast.json, profile: {}, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
const vm = closures[ci];
console.log(`closure[${ci}] params=[${vm.params.join(',')}] loops=${vm.dispatchLoops.length}`);
console.log('stateLocals:', program.stateLocals);
const caps = buildCaptures(dump, ast.json, vm);
const materialized = program.materializeUpvalues(vm, caps);
console.log('captures keys:', Object.keys(materialized).slice(0, 20).join(','));

const stepper = new (require(LP + '/src/core/lifter.js').Stepper)({ sourceAst: ast.json, vmClosure: vm, dump, profile: {} });
const state = { args: [], captures: materialized, locals: null };
const cursors = new Map();
const consider = (v, d) => {
  if (!v || d > 2) return;
  if (v instanceof LTable) { if (!cursors.has(v)) cursors.set(v, (v.writes || []).length); if (v.arr.size + v.kv.size <= 512) { for (const x of v.arr.values()) consider(x, d + 1); for (const x of v.kv.values()) consider(x, d + 1); } }
};
for (const v of Object.values(state.captures)) consider(v, 0);
console.log('tracked tables:', cursors.size);
const r = stepper.stepOnce(state, {});
console.log('res.done:', r.res && r.res.done, 'res.returns:', r.res && r.res.returns ? r.res.returns.length : null);
console.log('ir:', r.ir.length, 'unresolved:', r.unresolved, 'errors:', r.errors.slice(0, 2));
console.log('locals:', JSON.stringify(Object.fromEntries(Object.entries(r.locals || {}).map(([k, v]) => {
  let d;
  if (v instanceof LTable) d = `t${v.id}`;
  else if (v instanceof Buf) d = `b${v.id}`;
  else if (v && v.__symbolic) d = String(v).slice(0, 40);
  else d = JSON.stringify(v);
  return [k, d];
})), null, 0).slice(0, 600));
let deltas = 0;
for (const [t, cur] of cursors) {
  const w = t.writes || [];
  if (w.length > cur) { deltas += w.length - cur; console.log(`  writes t${t.id}: +${w.length - cur} (last key=${String(w[w.length - 1][0])})`); }
}
console.log('total write deltas:', deltas);
