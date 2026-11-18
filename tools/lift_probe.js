'use strict';
// lift_probe.js -- capture one instrumented run of a sample (protos dump at
// watchdog milestones), then lift its VM closures and print IR concreteness.
// Usage: node tools/lift_probe.js <sample> [maxStates] [maxVisits] [closureIdx]
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const { loadDump, LTable, Buf } = require('/home/z/my-project/download/luraph-deob/src/core/dump.js');
const { Program } = require('/home/z/my-project/download/luraph-deob/src/core/lifter.js');
const { buildCaptures } = require('/home/z/my-project/download/luraph-deob/src/core/bindings.js');
const { parse } = require('/home/z/my-project/download/luraph-deob/src/core/ast.js');

const samplePath = process.argv[2] || 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua';
const maxStates = parseInt(process.argv[3] || '200', 10);
const maxVisits = parseInt(process.argv[4] || '2', 10);
const onlyIdx = process.argv[5] !== undefined ? parseInt(process.argv[5], 10) : null;
const dumpFile = process.argv[6] || null;

// ---- stage 1: capture -------------------------------------------------------
let protosJson;
if (dumpFile && fs.existsSync(dumpFile)) {
  protosJson = fs.readFileSync(dumpFile, 'latin1');
  console.log('using saved dump:', dumpFile, `(${protosJson.length} bytes)`);
} else {
  const src0 = fs.readFileSync(samplePath, 'latin1');
  const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphlift-'));
  const inst = instrument(src0, { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main' });
  console.log('instrumented: dispatchers=%d spin=%d entries=%d', inst.dispatchers.length,
    inst.dispatchers.filter(d => d.spin).length, inst.entries.length);
  const cfg = { time_budget: 8, spin: 24, spin_stall: 200000 };
  const res = runHarness({ source: inst.patched, cfg, chunks: {}, mark: 'LP', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
  console.log('run: exit=%s killed=%s stmts=%d stall=%j protos=%d', res.exitCode, res.killed, res.stmts, res.stall, res.protos ? res.protos.length : 0);
  if (!res.protos) { console.log('NO PROTOS CAPTURED'); process.exit(1); }
  protosJson = res.protos;
  fs.writeFileSync('/tmp/lift_probe_protos.json', protosJson);
  console.log('dump saved: /tmp/lift_probe_protos.json');
}

// ---- stage 2: lift ----------------------------------------------------------
const src = fs.readFileSync(samplePath, 'latin1');
const dump = loadDump(protosJson);
const ast = parse(src, fs.mkdtempSync(path.join(os.tmpdir(), 'lphliftast-')));
console.log('tables:', Object.keys(dump.tables).length, 'protos:', Object.keys(dump.protos).length, 'ast errors:', ast.errors.length);
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates, maxVisits } });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);

const t0 = Date.now();
for (let ci = 0; ci < closures.length; ci++) {
  if (onlyIdx !== null && ci !== onlyIdx) continue;
  const vm = closures[ci];
  const caps = buildCaptures(dump, ast.json, vm);
  try {
    const lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: 50, timeBudgetMs: 25000 });
    const counts = { Set: 0, Call: 0, Return: 0, Unresolved: 0, other: 0 };
    for (const s of lifted.ir) {
      if (s.op === 'Set') {
        if (/__t\d+\[/.test(s.target)) counts.other++;
        else counts.Set++;
      } else if (counts[s.op] !== undefined) counts[s.op]++;
      else counts.other++;
    }
    console.log(`closure ${ci}: params=${vm.params.join(',')} states=${lifted.states} ir=${lifted.ir.length} ` +
      `set=${counts.Set} call=${counts.Call} ret=${counts.Return} unresolved=${counts.Unresolved} tablewr=${counts.other} ${Date.now() - t0}ms`);
    // print the first concrete-looking statements
    let shown = 0;
    for (const s of lifted.ir) {
      if (shown >= 14) break;
      if (s.op === 'Set' && !/__t\d+\[/.test(s.target)) {
        console.log('   ', `${s.declare ? 'local ' : ''}${s.target} = ${s.value}`);
        shown++;
      } else if (s.op === 'Call') {
        console.log('   ', `${s.fn}(${s.args.join(', ')})`);
        shown++;
      } else if (s.op === 'Return') {
        console.log('   ', `return ${(s.values || []).join(', ')}`);
        shown++;
      } else if (s.op === 'Unresolved' && shown < 6) {
        console.log('   ', `-- [unresolved] ${s.text}`);
        shown++;
      }
    }
  } catch (e) { console.log(`closure ${ci}: ERROR ${e.message}`); }
}
