'use strict';
// raw4.js -- run sample_v152_4 through the harness once, dump RAW stdout lines
// around any hex-looking prints, to attribute who printed them.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/instrument.js');

const samplePath = process.argv[2] || '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/samples/v15_2/sample_v152_4.lua';
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphraw-'));
const chunks = {};

const inst = instrument(src, { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main' });
const cfg = { time_budget: 12, spin: 24, spin_stall: 20000 };
const res = runHarness({ source: inst.patched, cfg, chunks, mark: 'RAW4', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
console.log('== run: exit=%s killed=%s stmts=%d runerr=%s', res.exitCode, res.killed, res.stmts, res.runerr);
console.log('== chunks harvested:', res.chunks.length, 'strings:', (res.strings || []).length);
for (const s of (res.strings || []).slice(0, 12)) console.log('   STRING:', JSON.stringify(String(s).slice(0, 80)));
const raw = res.stdout || res.output || '';
if (raw) {
  const lines = String(raw).split('\n');
  console.log('== stdout lines:', lines.length);
  const hexish = lines.map((l, i) => [i, l]).filter(([i, l]) => /^[0-9a-f]{8,}$/.test(l.trim()) || l.includes('4c756175') || l.includes('64697370'));
  for (const [i, l] of hexish.slice(0, 10)) {
    console.log('   hex line at', i, ':', JSON.stringify(l.slice(0, 80)));
    for (let j = Math.max(0, i - 2); j <= Math.min(lines.length - 1, i + 2); j++) console.log('     ctx', j, JSON.stringify(lines[j].slice(0, 100)));
  }
} else {
  console.log('== no stdout captured on result object; workdir kept at', wd);
}
