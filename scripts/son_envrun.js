'use strict';
// son_envrun.js -- run a sample through the pipeline's own envlog harness
// (rich Roblox env) with a long budget and a preset executor global, and
// report the program's behavior trace. No instrument() patches: zero extra
// frames, so stack-depth decryption keys stay intact.
// usage: node scripts/son_envrun.js <sampleKey> [timeBudget] [preset]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { runHarness } = require(ROOT + '/src/core/runner.js');

const SAMPLES = {
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

const key = process.argv[2];
const tb = parseInt(process.argv[3] || '400', 10);
const preset = process.argv[4] || 'SCRIPT_KEY=PROBEKEY';
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const wd = path.join(RES, 'envrun_' + key);
fs.mkdirSync(wd, { recursive: true });

const t0 = Date.now();
const res = runHarness({
  source: src,
  cfg: { time_budget: tb, spin: 24, spin_stall: 2000000000, devirt: true, preset_globals: preset, executor: 'Wave' },
  chunks: {},
  mark: 'ENVRUN',
  workDir: wd,
  outPath: path.join(wd, 'o.bin'),
  timeoutMs: (tb + 80) * 1000,
});
console.log(`[${key}] took=${((Date.now() - t0) / 1000).toFixed(1)}s done=${res.done} started=${res.started} runerr=${res.runerr ? JSON.stringify(res.runerr).slice(0, 160) : '-'} stall=${res.stall ? JSON.stringify(res.stall) : '-'}`);
console.log(`chunks=${res.chunks.length} protos=${res.protos ? res.protos.length : 0}B stmts=${res.stmts} strings=${res.strings.length} fails=${res.fails.length}`);
for (const s of res.strings.slice(0, 30)) console.log('  STR: ' + String(s).slice(0, 110));
for (const c of res.chunks) {
  console.log(`  CHUNK key=${c.key} len=${c.source.length} head=${JSON.stringify(c.source.slice(0, 100))}`);
  const f = path.join(wd, `chunk_${String(c.key).replace(/\W+/g, '_')}.luau`);
  fs.writeFileSync(f, c.source, 'latin1');
  console.log(`    -> ${f}`);
}
if (res.trace && res.trace.length) {
  const lines = res.trace.split('\n').filter(l => l.trim());
  console.log(`trace lines: ${lines.length}`);
  for (const l of lines.slice(0, 40)) console.log('  ' + l.slice(0, 150));
  fs.writeFileSync(path.join(wd, 'trace.txt'), res.trace, 'latin1');
}
for (const f of res.fails.slice(0, 5)) console.log('  FAIL: ' + String(f).slice(0, 140));
if (res.payloadOut.length) {
  console.log('payloadOut:');
  for (const l of res.payloadOut.slice(0, 15)) console.log('  ' + String(l).slice(0, 140));
}
if (res.stderr) console.log('stderr:', res.stderr.slice(0, 300));
