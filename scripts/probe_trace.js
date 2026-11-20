'use strict';
// probe_trace.js -- one harness run per sample; prints payloadOut + trace + protocol lines
// usage: node scripts/probe_trace.js <sampleKey> [timeBudget]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { runHarness } = require(path.join(ROOT, 'src/core/runner.js'));
const { instrument } = require(path.join(ROOT, 'src/core/instrument.js'));

const SAMPLES = {
  v151_2153b: 'samples/v15_1/sample_v151_2153b779fa7a87f2.lua',
  v151_390ea: 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua',
  v151_cf96: 'samples/v15_1/sample_v151_cf96f658de290478.lua',
  v151_e20f: 'samples/v15_1/sample_v151_e20f3887d419069f.lua',
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

const key = process.argv[2];
const tb = parseInt(process.argv[3] || '12', 10);
if (!SAMPLES[key]) { console.error('unknown sample key', key); process.exit(1); }

const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const ver = key.startsWith('v151') ? require(path.join(ROOT, 'src/versions/v15_1.js'))
  : key.startsWith('v150') ? require(path.join(ROOT, 'src/versions/v15_0.js'))
  : key.startsWith('v152') ? require(path.join(ROOT, 'src/versions/v15_2.js'))
  : key === 'v147' ? require(path.join(ROOT, 'src/versions/v14_7.js'))
  : key === 'v148' ? require(path.join(ROOT, 'src/versions/v14_8.js'))
  : require(path.join(ROOT, 'src/versions/v14_9.js'));

const fs2 = require('fs');
const wd = path.join(RES, `probe_${key}`);
fs2.mkdirSync(wd, { recursive: true });

const inst = instrument(src, ver, { tag: 'main' });
console.log(`instrumented: dispatchers=${inst.dispatchers.length} entries=${inst.entries.length} ok=${inst.ok}`);

const chunks = {};
const cfg = { time_budget: tb, spin: 24, spin_stall: 100000 };
const mark = 'PRB';
const t0 = Date.now();
const res = runHarness({ source: inst.ok ? inst.patched : src, cfg, chunks, mark, workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: (tb + 40) * 1000 });
console.log(`run: exit=${res.exitCode} done=${res.done} killed=${res.killed} ${Date.now() - t0}ms`);
console.log('runerr:', res.runerr);
console.log('stmts:', res.stmts, 'chunks:', res.chunks.length, 'protos:', res.protos ? res.protos.length : 0, 'fails:', res.fails.length);
console.log('payloadOut:', JSON.stringify(res.payloadOut.slice(0, 30)));
console.log('strings:', JSON.stringify((res.strings || []).slice(0, 20)));
const tr = (res.trace || '').split('\n').filter(Boolean);
console.log('trace lines:', tr.length);
console.log('trace head:', tr.slice(0, 10).join(' | ').slice(0, 600));
console.log('trace tail:', tr.slice(-6).join(' | ').slice(0, 600));
if (res.stall) console.log('stall:', JSON.stringify(res.stall));
