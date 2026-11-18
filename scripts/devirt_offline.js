#!/usr/bin/env node
'use strict';
// Offline devirt driver: reuses a saved protos.json and runs ONLY the lift
// stage (no sandbox). Fast iteration on lifter changes.
// usage: node devirt_offline.js <sample.lua> <workDir> [--ir N] [--grep pat] [--save out.luau]
const fs = require('fs');
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable, Buf } = require(LP + '/src/core/dump.js');
const { Program } = require(LP + '/src/core/lifter.js');
const { buildCaptures } = require(LP + '/src/core/bindings.js');
const backend = require(LP + '/src/core/backend.js');
const { parse } = require(LP + '/src/core/ast.js');
const { readSource } = require(LP + '/src/core/util.js');

const args = process.argv.slice(2);
const sample = args[0], workDir = args[1];
let irN = 60, grep = null, outPath = null, maxStates = 2000, maxVisits = 2, closuresN = null;
for (let i = 2; i < args.length; i++) {
  if (args[i] === '--ir') irN = parseInt(args[++i], 10);
  else if (args[i] === '--grep') grep = args[++i];
  else if (args[i] === '--save') outPath = args[++i];
  else if (args[i] === '--max-states') maxStates = parseInt(args[++i], 10);
  else if (args[i] === '--max-visits') maxVisits = parseInt(args[++i], 10);
  else if (args[i] === '--closures') closuresN = parseInt(args[++i], 10);
}

const protosJson = fs.readFileSync(path.join(workDir, 'protos.json'), 'utf8');
const dump = loadDump(protosJson);
const src = readSource(sample);
const ast = parse(src, workDir);
console.log('dump ok:', dump.ok, 'tables:', Object.keys(dump.tables).length);

// scope context: sites from the pipeline's instrument stage (saved report)
let scopeCtx = null;
try {
  const { buildScopeContext } = require(LP + '/src/core/pipeline.js');
  const rep = JSON.parse(fs.readFileSync(path.join(workDir, 'report.json'), 'utf8'));
  const sites = (rep.stages.instrument && rep.stages.instrument.sites) || {};
  scopeCtx = buildScopeContext(ast.json, src, sites);
  console.log('scope ctx: sites=', Object.keys(sites).length);
} catch (e) {
  console.log('no scope ctx (' + e.message.slice(0, 60) + ') -- legacy name-overlap binding');
}

const program = new Program({ dump, ast: ast.json, profile: {}, limits: { maxStates, maxVisits } });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);
for (let ci = 0; ci < closures.length; ci++) {
  const vm = closures[ci];
  console.log(`  [${ci}] params=[${vm.params.join(',')}] dispatchLoops=${vm.dispatchLoops.length} bodyStmts=${vm.node.body && vm.node.body.body ? vm.node.body.body.length : '?'}`);
}

let allIr = [], states = 0, unresolved = 0;
const t0 = Date.now();
const hybrid = program.hybridHandlerTable();
for (let ci = 0; ci < closures.length; ci++) {
  const vm = closures[ci];
  if (closuresN !== null && ci !== closuresN) continue;
  const caps = buildCaptures(dump, ast.json, vm, hybrid, scopeCtx ? scopeCtx.scopeFor(vm) : null);
  if (!program.liftBindable(vm, caps)) { console.log(`closure[${ci}]: SKIPPED (call-site params unbound)`); continue; }
  const lifted = program.liftClosure(vm, { args: [], captures: caps }, { timeBudgetMs: 30000 });
  console.log(`closure[${ci}]: states=${lifted.states} ir=${lifted.ir.length} unresolved=${lifted.unresolved} time=${((Date.now()-t0)/1000).toFixed(1)}s`);
  if (lifted.unresolvedList.length) console.log('   unresolved:', lifted.unresolvedList.slice(0, 4));
  allIr.push(...lifted.ir);
  states += lifted.states;
  unresolved += lifted.unresolved;
}
const real = allIr.filter(s => s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')).length;
console.log(`TOTAL: ir=${allIr.length} real=${real} (${(100*real/Math.max(1,allIr.length)).toFixed(1)}%) states=${states} unresolved=${unresolved}`);

const show = grep ? allIr.filter(s => JSON.stringify(s).includes(grep)) : allIr;
console.log(`\n== IR ${grep ? 'matching ' + grep : ''} (${show.length}) first ${irN} ==`);
for (const s of show.slice(0, irN)) {
  console.log(' ', JSON.stringify(s).slice(0, 200));
}
if (outPath) {
  const stmts = [];
  for (const s of allIr) {
    if (!s || typeof s !== 'object') continue;
    if (s.op === 'Set' || s.op === 'Call' || s.op === 'Return' || s.op === 'Unresolved') stmts.push(s);
    else if (s.op === 'GenericFor') stmts.push({ op: 'Unresolved', text: 'generic-for iteration (unresolved)', guard: false });
    else if (s.op === 'SetIndex') stmts.push({ op: 'Unresolved', text: `set index ${s.key} (symbolic)`, guard: false });
    else stmts.push({ op: 'Unresolved', text: JSON.stringify(s).slice(0, 120), guard: false });
  }
  fs.writeFileSync(outPath, '-- Devirtualized by Luraph-Deob (offline driver)\n' + backend.renderProgram(stmts) + '\n');
  console.log('saved:', outPath);
}
