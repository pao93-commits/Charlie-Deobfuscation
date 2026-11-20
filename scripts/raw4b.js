'use strict';
// raw4b.js -- A/B: who leaks "disp@main@..." into the payload's string mixer?
//   mode=raw     : run the UNPATCHED source (no harness patches at all)
//   mode=nospin  : patched, but spin patches disabled (no ZSPIN.s writes)
//   mode=full    : normal patch (baseline, shows the leak)
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/instrument.js');

const samplePath = process.argv[3] || '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/samples/v15_2/sample_v152_4.lua';
const mode = process.argv[2] || 'full';
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphab-'));
const chunks = {};

let patched = src;
if (mode !== 'raw') {
  const inst = instrument(src, { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main', spinPatches: mode === 'nospin' ? false : undefined });
  patched = inst.patched;
}
const cfg = { time_budget: process.env.TB ? +process.env.TB : 12, spin: 24, spin_stall: 20000, readu8_tb: true, chunk_vararg_hex: process.env.VARHEX || '' };
const res = runHarness({ source: patched, cfg, chunks, mark: 'AB4', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: process.env.TO ? +process.env.TO : 60000 });
console.log(`[${mode}] exit=%s stmts=%d runerr=%s chunks=%d strings=%d`, res.exitCode, res.stmts, res.runerr, res.chunks.length, (res.strings || []).length);
console.log('payloadOut head:', (res.payloadOut||[]).slice(0,10));
console.log('stderr:', String(res.stderr||'').slice(0,400));
console.log('FAILS:'); for (const f of (res.fails||[]).slice(0,10)) console.log('  FAIL:', String(f).slice(0,300).replace(/\n/g, ' | '));
// re-run the saved harness directly to see raw protocol lines (STR tracebacks)
const { spawnSync } = require('child_process');
const bin = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau';
const sp = spawnSync(bin, [path.join(wd, 'harness_AB4.luau')], { cwd: wd, timeout: 60000, maxBuffer: 1 << 30 });
const rawOut = (sp.stdout || '').toString('latin1');
const ls = rawOut.split('\n');
for (let i = 0; i < ls.length; i++) {
  if (ls[i].includes('-NILR8 ') || ls[i].includes('-STR ') || ls[i].includes('-API ') || ls[i].includes('-FPC ')) {
    for (let j = i; j < Math.min(ls.length, i + 8); j++) console.log('  RAW', JSON.stringify(ls[j].slice(0, 160)));
    console.log('  ---');
  }
}
for (const s of (res.strings || []).slice(0, 14)) console.log('   ', JSON.stringify(String(s).slice(0, 70)));
if (res.stall) console.log('    stall:', JSON.stringify(res.stall));
