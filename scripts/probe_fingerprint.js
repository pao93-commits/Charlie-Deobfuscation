'use strict';
// probe_fingerprint.js -- run one v15.2 sample with probe_reads diagnostics
// to capture the payload's env-probe sequence (utf8/Random/Path2D usage).
// usage: node scripts/probe_fingerprint.js <sampleKey> [tb]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { runHarness } = require(ROOT + '/src/core/runner.js');

const SAMPLES = {
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
};

const key = process.argv[2];
const tb = parseInt(process.argv[3] || '30', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const wd = path.join(RES, 'fp_' + key);
fs.mkdirSync(wd, { recursive: true });

const t0 = Date.now();
const res = runHarness({
  source: src,
  cfg: { time_budget: tb, spin: 24, spin_stall: 400000, devirt: true, probe_reads: true, preset_globals: 'SCRIPT_KEY=PROBEKEY', executor: 'Wave' },
  chunks: {},
  mark: 'FP',
  workDir: wd,
  outPath: path.join(wd, 'o.bin'),
  timeoutMs: (tb + 60) * 1000,
});
console.log(`[${key}] took=${((Date.now() - t0) / 1000).toFixed(1)}s done=${res.done} runerr=${res.runerr ? String(res.runerr).slice(0, 120) : '-'} stall=${res.stall ? JSON.stringify(res.stall) : '-'}`);
console.log(`chunks=${res.chunks.length} protos=${res.protos ? res.protos.length : 0}B stmts=${res.stmts} strings=${res.strings.length} fails=${res.fails.length}`);
// dump raw harness output for the CALL/RD lines
const raw = fs.readFileSync(path.join(wd, 'o.bin'), 'latin1').toString();
const lines = raw.split('\n');
const interesting = lines.filter(l => l.includes('-CALL') || l.includes('-RD') || l.includes('-STR') || l.includes('ENVLOG'));
console.log(`interesting lines: ${interesting.length}`);
for (const l of interesting.slice(0, 200)) console.log('  ' + l.slice(0, 130));
for (const f of res.fails.slice(0, 8)) console.log('  FAIL: ' + String(f).slice(0, 150));
for (const s of res.strings.slice(0, 20)) console.log('  STR: ' + String(s).slice(0, 120));
