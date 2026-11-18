#!/usr/bin/env node
'use strict';
// Diagnose buildCaptures for one sample: which state locals / free names got
// captured values, and what those values look like.
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump } = require(LP + '/src/core/dump.js');
const { parse } = require(LP + '/src/core/ast.js');
const { buildCaptures, stateLocalNames, freeNames } = require(LP + '/src/core/bindings.js');
const fs = require('fs');

const sample = process.argv[2];
const protosJsonPath = process.argv[3];
const src = fs.readFileSync(sample, 'utf8');
const workDir = fs.mkdtempSync('/tmp/diagcap_');
const ast = parse(src, workDir);
const dump = loadDump(fs.readFileSync(protosJsonPath, 'utf8'));
console.log('dump ok:', dump.ok, 'protos:', Object.keys(dump.protos).length, 'tables:', Object.keys(dump.tables).length);

// replicate Program.findVmClosures minimally: use the real one
const { Program } = require(LP + '/src/core/lifter.js');
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);

function describeVal(v) {
  if (v === null || v === undefined) return String(v);
  if (typeof v === 'number' || typeof v === 'string' || typeof v === 'boolean') return JSON.stringify(typeof v === 'string' && v.length > 40 ? v.slice(0, 40) + '…' : v);
  if (v.__closure !== undefined) return `closureStub(lf=${v.__closure})`;
  if (v.__external !== undefined) return `external(${v.__external})`;
  if (v instanceof (require(LP + '/src/core/dump.js').LTable)) return `LTable#${v.id}(arr=${v.arr.size},kv=${v.kv.size})`;
  return typeof v;
}

for (let ci = 0; ci < closures.length; ci++) {
  const vm = closures[ci];
  const params = vm.params || [];
  const names = [...stateLocalNames(vm.node), ...freeNames(vm.node, params)];
  const caps = buildCaptures(dump, ast.json, vm);
  console.log(`\n=== closure ${ci} params=${JSON.stringify(params)} dispatchLoops=${(vm.dispatchLoops || []).length} stateLocals+free=${names.length}`);
  console.log('  names:', names.join(','));
  const got = Object.keys(caps);
  console.log(`  captured (${got.length}/${names.length}):`);
  for (const n of got) console.log(`    ${n} = ${describeVal(caps[n])}`);
  const missing = names.filter(n => !(n in caps));
  console.log('  missing:', missing.join(',') || '(none)');
}
// capture record stats per protoMeta
for (const [seq, meta] of Object.entries(dump.protoMeta || {})) {
  const c = meta.captures;
  if (!c) { console.log(`protoMeta ${seq}: no captures`); continue; }
  const keys = [...c.kv.keys()];
  const qKeys = keys.filter(k => /^q\d+_/.test(k));
  const groups = new Set(qKeys.map(k => /^q(\d+)_/.exec(k)[1]));
  console.log(`\nprotoMeta seq=${seq} maker=${meta.maker} kv=${keys.length} qfields=${qKeys.length} groups=${groups.size}`);
  console.log('  non-q keys:', keys.filter(k => !/^q\d+_/.test(k)).slice(0, 12).join(','));
}
