'use strict';
// at_compliance.js -- run the reconstructed anti-tamper script through the
// harness env and report how far the env checks get (AT-CRASH markers).
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const src = fs.readFileSync(process.argv[2] || '/tmp/at_test.luau', 'utf8');
const mark = 'AT1';
const workDir = '/home/z/my-project/Charlie-Deobfuscation/results/at_compliance';
fs.mkdirSync(workDir, { recursive: true });
const outPath = path.join(workDir, 'out.bin');
const res = runHarness({
  source: src,
  cfg: { time_budget: 30, spin_stall: 2000000 },
  chunks: {},
  mark,
  workDir,
  outPath,
  timeoutMs: 120000,
});
console.log('exitCode:', res.exitCode, 'done:', res.done, 'runerr:', res.runerr);
const out = (res.payloadOut || []).join('\n');
const lines = out.split('\n');
const push = lines.filter(l => l.startsWith('\0AT-PUSH'));
const crash = lines.filter(l => l.startsWith('\0AT-CRASH'));
const fp = lines.filter(l => l.startsWith('\0AT-FINGERPRINT'));
console.log('pushes:', push.length, 'fingerprintBegin:', fp.length, 'crashes:', crash.length);
if (crash.length) console.log('FIRST CRASH:', crash[0]);
console.log('pushes (first 40):', push.slice(0, 40).join(' '));
if (push.length > 40) console.log('pushes (last 10):', push.slice(-10).join(' '));
// also raw payloadOut tail for context
console.log('--- payload tail ---');
console.log(lines.slice(-12).join('\n'));
