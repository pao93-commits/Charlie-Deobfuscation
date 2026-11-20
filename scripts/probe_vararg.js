'use strict';
// probe_vararg.js -- run a v15.2 sample with a synthetic vararg buffer passed
// to the VM entry (:mT(__IN)), tracing env calls + the buffer access pattern.
// usage: node scripts/probe_vararg.js <sampleKey> [sizeKB] [fill]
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
};

const key = process.argv[2];
const sizeKB = parseInt(process.argv[3] || '256', 10);
const fill = process.argv[4] || 'prng';
const tb = parseInt(process.argv[5] || '25', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

let src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
// deterministic pseudo-random fill (xorshift32)
let st = 0x9e3779b9 >>> 0;
const bytes = [];
for (let i = 0; i < sizeKB * 1024; i++) {
  st ^= st << 13; st >>>= 0;
  st ^= st >>> 17;
  st ^= st << 5; st >>>= 0;
  bytes.push(st & 0xff);
}
const bufStr = Buffer.from(bytes).toString('latin1');
// build a Lua-safe string literal: every byte as \ddd decimal escape
let lit = '';
for (const ch of bufStr) {
  const c = ch.charCodeAt(0);
  lit += '\\' + String(c).padStart(3, '0');
}
if (fill === 'zero') bytes.fill(0);

// rewrite entry: :mT(...) -> :mT(__IN)
const entry = /:mT\(\.\.\.\);/;
if (!entry.test(src)) { console.error('no :mT(...) tail'); process.exit(1); }
src = src.replace(entry, ':mT(__IN);');
// prepend the buffer construction after the header comment line
const header = src.indexOf('\n');
const inject = `local __IN = buffer.fromstring("${lit}");\n`;
src = src.slice(0, header + 1) + inject + src.slice(header + 1);

const wd = path.join(RES, 'va_' + key);
fs.mkdirSync(wd, { recursive: true });
const harness = buildHarness({
  source: src,
  cfg: { time_budget: tb, spin: 24, spin_stall: 400000, devirt: true, fp_probe: true, preset_globals: 'SCRIPT_KEY=PROBEKEY', executor: 'Wave' },
  chunks: {},
  mark: 'VA',
  mode: 'run',
});
const hpath = path.join(wd, 'harness_VA.luau');
fs.writeFileSync(hpath, harness);
const t0 = Date.now();
const res = spawnSync(luauPath(), [hpath], { cwd: wd, timeout: (tb + 50) * 1000, maxBuffer: 1024 * 1024 * 1024, env: { ...process.env, LPH_DEOB_OUT: path.join(wd, 'o.bin') } });
const dt = ((Date.now() - t0) / 1000).toFixed(1);
const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
const lines = stdout.split('\n');
const mach = lines.filter(l => l.startsWith('\0VA-'));
console.log(`[${key}] took=${dt}s exit=${res.status} sig=${res.signal} mach=${mach.length}`);
const fpc = mach.filter(l => l.includes('-FPC'));
console.log(`FPC calls: ${fpc.length}`);
for (const l of fpc.slice(0, 60)) console.log('  ' + l.slice(1, 165));
const bt = mach.filter(l => l.includes('-BT '));
if (bt.length) for (const l of mach.slice(mach.findIndex(x => x.includes('-BT ')), 0).concat(bt).slice(0, 1)) { }
const errText = (res.stderr ? res.stderr.toString('latin1') : '').slice(0, 200);
if (errText) console.log('stderr:', errText);
fs.writeFileSync(path.join(wd, 'raw_stdout.txt'), stdout, 'latin1');
console.log('full stdout ->', path.join(wd, 'raw_stdout.txt'));
