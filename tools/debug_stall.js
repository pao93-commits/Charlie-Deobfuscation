'use strict';
// debug_stall.js -- replay the real v15.1 sample with aggressive stall detection
// to find where the instrumented chunk spins: prints every protocol line.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const profile = require('/home/z/my-project/download/luraph-deob/src/versions/v15_1.js');

const samplePath = process.argv[2] || '/home/z/my-project/download/luraph-deob/samples/v15_1/sample_v151_2153b779fa7a87f2.lua';
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphdbg-'));
const chunks = {};

const inst = instrument(src, profile, { tag: 'main' });
console.log('main: dispatchers=%d spin=%d entries=%d', inst.dispatchers.length,
  inst.dispatchers.filter(d => d.spin).length, inst.entries.length);

// run 1: harvest chunk
const cfg = { time_budget: 12, spin: 24, spin_stall: 100000 };
let res = runHarness({ source: inst.patched, cfg, chunks, mark: 'DBG', workDir: wd, outPath: path.join(wd, 'o1.bin'), timeoutMs: 40000 });
console.log('run1: exit=%s killed=%s chunks=%d', res.exitCode, res.killed, res.chunks.length);
for (const c of res.chunks) {
  const ci = instrument(c.source, profile, { tag: 'chunk:' + c.key });
  console.log('chunk %s len=%d dispatchers=%d spin=%d entries=%d', c.key, c.source.length,
    ci.dispatchers.length, ci.dispatchers.filter(d => d.spin).length, ci.entries.length);
  fs.writeFileSync(path.join(wd, 'chunk_raw.luau'), c.source, 'latin1');
  fs.writeFileSync(path.join(wd, 'chunk_inst.luau'), ci.patched, 'latin1');
  chunks[c.key] = ci.ok ? ci.patched : c.source;
}

// run 2: replay with instrumented chunk, watch stall traceback
const cfg2 = { time_budget: 12, spin: 24, spin_stall: 30000 };
res = runHarness({ source: inst.patched, cfg: cfg2, chunks, mark: 'DBG2', workDir: wd, outPath: path.join(wd, 'o2.bin'), timeoutMs: 60000 });
console.log('run2: exit=%s killed=%s stmts=%d runerr=%s', res.exitCode, res.killed, res.stmts, res.runerr);
console.log('run2 fails:', res.fails);
console.log('run2 payloadOut:', res.payloadOut.slice(0, 8));
if (res.runtb) console.log('run2 traceback:', res.runtb.slice(0, 1200));
// STALLTB arrives as a FAIL line; dump raw protocol lines from the harness output
const hb = fs.readFileSync(path.join(wd, 'harness_DBG2.luau'), 'latin1');
console.log('workdir:', wd);
