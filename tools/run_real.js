'use strict';
// run_real.js -- instrumented run of a real sample with chunk harvesting loop.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const profile = require('/home/z/my-project/download/luraph-deob/src/versions/v15_1.js');

const samplePath = process.argv[2] || '/home/z/my-project/download/luraph-deob/samples/v15_1/sample_v151_2153b779fa7a87f2.lua';
const maxRuns = parseInt(process.argv[3] || '6', 10);

const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphreal2-'));
const chunks = {};   // key -> instrumented source

let current = instrument(src, profile, { tag: 'main' });
console.log('instrumented: dispatchers=%d entries=%d makers=%d errors=%j', current.dispatchers.length, current.entries.length, current.makers.length, current.errors);

const cfg = { time_budget: 30, spin: 24 };
const mark = 'RUN' + Math.floor(Math.random() * 900 + 100);

let last = null;
for (let run = 1; run <= maxRuns; run++) {
  const t0 = Date.now();
  const res = runHarness({ source: current.patched, cfg, chunks, mark, workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 90000 });
  console.log(`--- run ${run}: exit=${res.exitCode} done=${res.done} killed=${res.killed} ${Date.now() - t0}ms`);
  console.log('  runerr:', res.runerr);
  console.log('  stmts:', res.stmts, 'chunks:', res.chunks.length, 'triggers:', res.triggers.length, 'unscrambled:', res.unscrambled, 'fails:', res.fails.length);
  if (res.fails.length) console.log('  fails:', res.fails);
  console.log('  payloadOut:', res.payloadOut.slice(0, 5));
  console.log('  protos size:', res.protos ? res.protos.length : 0);
  const tr = (res.trace || '').split('\n').filter(Boolean);
  console.log('  trace head:', tr.slice(0, 4).join(' || ').slice(0, 300));
  console.log('  trace tail:', tr.slice(-3).join(' || ').slice(0, 300));
  last = res;

  let newChunks = 0;
  for (const c of res.chunks) {
    if (!chunks[c.key]) {
      console.log(`  CHUNK harvested key=${c.key} len=${c.source.length}`);
      fs.writeFileSync(path.join(wd, `chunk_${c.key}.luau`), c.source, 'latin1');
      const inst = instrument(c.source, profile, { tag: 'chunk:' + c.key });
      console.log('    chunk instrumented: dispatchers=%d entries=%d errors=%j', inst.dispatchers.length, inst.entries.length, inst.errors);
      chunks[c.key] = inst.ok ? inst.patched : c.source;
      newChunks++;
    }
  }
  if (newChunks === 0 && res.chunks.length === 0) break;
  if (res.triggers.length) {
    // trap handling: skip pids via CFG.skip_pids (envlog support TODO)
    console.log('  TRIGGERS:', res.triggers);
  }
}
fs.writeFileSync('/tmp/last_run.json', JSON.stringify({
  protos: last && last.protos ? last.protos.slice(0, 100000) : null,
  strings: last ? last.strings.slice(0, 50) : [],
}, null, 1).slice(0, 120000));
console.log('workdir:', wd);
