#!/usr/bin/env node
'use strict';
// diag_pipe.js -- stage-by-stage pipeline timing for a replay sample:
// run0(quiet capture) -> replay run1 (protos) -> parse(chunk) -> lifter.
const fs = require('fs');
const path = require('path');
const { runHarness, longBracket } = require('/home/z/my-project/luraph-deob-restored/src/core/runner.js');
const { instrument } = require('/home/z/my-project/luraph-deob-restored/src/core/instrument.js');
const { loadDump } = require('/home/z/my-project/luraph-deob-restored/src/core/dump.js');
const { parse } = require('/home/z/my-project/luraph-deob-restored/src/core/ast.js');
const { Program } = require('/home/z/my-project/luraph-deob-restored/src/core/lifter.js');

const src = fs.readFileSync(process.argv[2], 'latin1');
const profile = { dispatch: { whileTrue: true, repeatFalse: true } };
const workDir = fs.mkdtempSync('/tmp/lphpipe-');
const t0 = Date.now();
const log = m => console.error(`[${((Date.now() - t0) / 1000).toFixed(1)}s] ${m}`);

// run0
log('run0 quiet capture...');
const quiet = runHarness({ source: src, cfg: { time_budget: 25, executor: 'Wave', compliance: true, devirt: true }, chunks: {}, mark: 'Q', workDir, outPath: path.join(workDir, 'out0.bin'), timeoutMs: 20000 });
log(`run0 done: chunks=${quiet.chunks.length} replay=${quiet.replay ? quiet.replay.key : 'none'}`);
const key = quiet.replay && quiet.replay.key;
const raw = quiet.chunks.find(c => c.key === key);
if (!raw || !quiet.replay) { log('NO CAPTURE'); process.exit(1); }
const ci = instrument(raw.source, profile, { tag: 'chunk:' + key });
log(`chunk instrumented ok=${ci.ok} dispatchers=${ci.dispatchers.length}`);
const instChunk = ci.ok ? ci.patched : raw.source;
const bufArg = quiet.replay.args.args.find(a => a.t === 'buffer' && a.hex && a.len > 512);
const replaySource = 'local __VMHEX = ' + JSON.stringify(bufArg.hex) + '\n'
  + 'local __VMBIN = (__VMHEX:gsub("(..)", function(c) return string.char(tonumber(c, 16)) end))\n'
  + 'local __VMBUF = buffer.fromstring(__VMBIN)\n'
  + 'local __VMCHUNK = loadstring(' + longBracket(instChunk) + ', "=vmchunk")\n'
  + 'if not __VMCHUNK then error("replay: VM chunk failed to compile", 0) end\n'
  + 'return __VMCHUNK(__VMBUF)\n';

log('run1 (replay, budget 30s)...');
const run1 = runHarness({ source: replaySource, cfg: { time_budget: 30, spin: 24, spin_stall: 200000, executor: 'Wave', compliance: true, devirt: true }, chunks: {}, mark: 'R1', workDir, outPath: path.join(workDir, 'out1.bin'), timeoutMs: 60000 });
log(`run1 done: exit=${run1.exitCode} killed=${run1.killed} stmts=${run1.stmts} chunks=${run1.chunks.length} protos=${run1.protos ? 'YES(' + run1.protos.length + 'B)' : 'no'} ret=${run1.ret || '-'} runerr=${run1.runerr || '-'} force=${run1.force ? 'YES' : 'no'}`);
if (!run1.protos) { log('NO PROTOS'); process.exit(1); }

log('loadDump...');
const dump = loadDump(run1.protos, new Map());
log(`dump ok=${dump.ok} protos=${Object.keys((dump.protos || {})).length} tables=${Object.keys((dump.tables || {})).length}`);

log('parse chunk AST (107KB)...');
const ast = parse(raw.source, workDir);
log(`parse ok=${Boolean(ast.json)} `);

log('lifter Best-of-1...');
const program = new Program({ dump, ast: ast.json, profile, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
log(`VM closures found=${closures.length}`);
let ir = [], states = 0, unresolved = 0;
const t1 = Date.now();
try {
  for (const vm of closures.slice(0, 3)) {
    const lifted = program.liftClosure(vm, { args: [], captures: {} }, { iters: 400, timeBudgetMs: 30000 });
    if (lifted && lifted.ir) { ir = ir.concat(lifted.ir); states += lifted.states || 0; unresolved += lifted.unresolved || 0; }
    log(`lifted ${vm.name || '?'} in ${((Date.now() - t1) / 1000).toFixed(1)}s ir=${(lifted && lifted.ir || []).length}`);
  }
} catch (e) { log('lifter error: ' + e.message); }
log('DONE');
