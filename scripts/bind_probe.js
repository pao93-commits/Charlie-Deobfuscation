#!/usr/bin/env node
'use strict';
// Offline binding probe for the CURRENT lifter API: replays the pipeline's
// devirt stage against a saved protos.json (no sandbox) and reports per-closure
// binding coverage (how many capture fields bound, what got concrete values).
// usage: node bind_probe.js <sample.lua> <workDir> [closureIndex]
const fs = require('fs');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable, Buf } = require(LP + '/src/core/dump.js');
const { Program } = require(LP + '/src/core/lifter.js');
const { buildCaptures } = require(LP + '/src/core/bindings.js');
const { parse } = require(LP + '/src/core/ast.js');
const { readSource } = require(LP + '/src/core/util.js');

const sample = process.argv[2], workDir = process.argv[3];
const only = process.argv[4] !== undefined ? parseInt(process.argv[4], 10) : null;

const dump = loadDump(fs.readFileSync(workDir + '/protos.json', 'utf8'));
const src = readSource(sample);
const ast = parse(src, workDir);
console.log('dump ok:', dump.ok, 'tables:', Object.keys(dump.tables).length);

const program = new Program({ dump, ast: ast.json, profile: {}, limits: { maxStates: 400, maxVisits: 1 } });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);

const start = only !== null ? only : 0;
const end = only !== null ? only + 1 : closures.length;
for (let ci = start; ci < end && ci < closures.length; ci++) {
  const vm = closures[ci];
  const caps = buildCaptures(dump, ast.json, vm);
  let bound = 0, total = 0, concreteTables = 0, concreteScalars = 0;
  if (caps instanceof Map) {
    for (const [k, v] of caps) {
      total++;
      if (v !== undefined && v !== null) { bound++; if (v instanceof LTable) concreteTables++; else if (!(v && v.__symbolic)) concreteScalars++; }
    }
  } else if (caps && typeof caps === 'object') {
    for (const [k, v] of Object.entries(caps)) {
      total++;
      if (v !== undefined && v !== null) { bound++; if (v instanceof LTable) concreteTables++; else if (!(v && v.__symbolic)) concreteScalars++; }
    }
  }
  console.log(`[${ci}] params=[${vm.params.join(',')}] loops=${vm.dispatchLoops.length} captures: total=${total} bound=${bound} tables=${concreteTables} scalars=${concreteScalars}`);
  const lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: 200, timeBudgetMs: 15000 });
  console.log(`     lift: states=${lifted.states} ir=${lifted.ir.length} unresolved=${lifted.unresolved}`);
}
