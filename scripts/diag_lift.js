#!/usr/bin/env node
'use strict';
// Run the actual lift for a sample's VM closures and summarize IR op kinds +
// unresolved regions, to see where concretization fails.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable } = require(LP + '/src/core/dump.js');
const { parse } = require(LP + '/src/core/ast.js');
const { buildCaptures, healStubSlots } = require(LP + '/src/core/bindings.js');
const { Program } = require(LP + '/src/core/lifter.js');
const fs = require('fs');

const sample = process.argv[2];
const protosJsonPath = process.argv[3];
const src = fs.readFileSync(sample, 'utf8');
const workDir = fs.mkdtempSync('/tmp/diaglift_');
const ast = parse(src, workDir);
const dump = loadDump(fs.readFileSync(protosJsonPath, 'utf8'));
const healed = healStubSlots(dump, ast.json);
console.log('healed lf:0 slots:', healed);
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);

const opkinds = {};
const perClosure = [];
const unresolvedTexts = [];
let total = 0;
for (let ci = 0; ci < closures.length; ci++) {
  const vm = closures[ci];
  const caps = buildCaptures(dump, ast.json, vm);
  let lifted;
  try {
    lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: 400, timeBudgetMs: 20000 });
  } catch (e) {
    console.log(`closure ${ci}: LIFT ERROR ${e.message}`);
    continue;
  }
  console.log(`closure ${ci}: loops=${(vm.dispatchLoops || []).length} ir=${lifted.ir.length} states=${lifted.states} unresolved=${lifted.unresolved}`);
  const kinds = {};
  for (const s of lifted.ir) {
    total++;
    opkinds[s.op] = (opkinds[s.op] || 0) + 1;
    kinds[s.op] = (kinds[s.op] || 0) + 1;
    if (s.op === 'Unresolved' && unresolvedTexts.length < 100000) unresolvedTexts.push(`[c${ci}] ` + s.text);
  }
  if (lifted.ir.length > 0) perClosure.push({ ci, kinds, ir: lifted.ir.length });
}
console.log('\ntotal IR:', total);
console.log('op kinds:', JSON.stringify(opkinds));
console.log('\nfirst unresolved texts:');
for (const u of unresolvedTexts) console.log('  -', u.slice(0, 140));
