'use strict';
// probe_fp2.js -- raw stdout probe: run one sample under the envlog harness
// and print ALL machine lines (CALL/RD/FAIL/PROTOS/STALL) verbatim.
// usage: node scripts/probe_fp2.js <sampleKey> [tb]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { buildHarness, luauPath } = require(ROOT + '/src/core/runner.js');

const SAMPLES = {
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
};

const key = process.argv[2];
const tb = parseInt(process.argv[3] || '25', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const wd = path.join(RES, 'fp2_' + key);
fs.mkdirSync(wd, { recursive: true });

const harness = buildHarness({
  source: src,
  cfg: { time_budget: tb, spin: 24, spin_stall: 400000, devirt: true, fp_probe: true, preset_globals: 'SCRIPT_KEY=PROBEKEY', executor: 'Wave' },
  chunks: {},
  mark: 'FP2',
  mode: 'run',
});
const hpath = path.join(wd, 'harness_FP2.luau');
fs.writeFileSync(hpath, harness);
const t0 = Date.now();
const res = spawnSync(luauPath(), [hpath], { cwd: wd, timeout: (tb + 420) * 1000, maxBuffer: 1024 * 1024 * 1024, env: { ...process.env, LPH_DEOB_OUT: path.join(wd, 'o.bin') } });
const dt = ((Date.now() - t0) / 1000).toFixed(1);
const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
const lines = stdout.split('\n');
const mach = lines.filter(l => l.startsWith('\0FP2-'));
console.log(`[${key}] took=${dt}s exit=${res.status} sig=${res.signal} lines=${lines.length} mach=${mach.length}`);
const counts = {};
for (const l of mach) {
  const tag = l.split(' ')[0].slice(1).split('-').slice(0, 2).join('-');
  counts[tag] = (counts[tag] || 0) + 1;
}
console.log('machine tags:', JSON.stringify(counts));
for (const l of mach.slice(0, 160)) console.log('  ' + l.slice(1, 150));
const errText = (res.stderr ? res.stderr.toString('latin1') : '').slice(0, 300);
if (errText) console.log('stderr:', errText);
fs.writeFileSync(path.join(wd, 'raw_stdout.txt'), stdout, 'latin1');
console.log('full stdout ->', path.join(wd, 'raw_stdout.txt'));
