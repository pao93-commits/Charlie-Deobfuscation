'use strict';
// debug_raw.js -- run a sample RAW (no instrumentation) in the sandbox.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');

const samplePath = process.argv[2];
const budget = parseInt(process.argv[3] || '20', 10);
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphraw-'));
const res = runHarness({ source: src, cfg: { time_budget: budget, spin: 24, spin_stall: 100000 }, chunks: {}, mark: 'RAW', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: (budget + 30) * 1000 });
console.log(`exit=${res.exitCode} killed=${res.killed} stmts=${res.stmts} runerr=${res.runerr}`);
console.log('ret:', res.ret);
console.log('payloadOut:', res.payloadOut.slice(0, 10));
console.log('trace head:', (res.trace || '').split('\n').filter(Boolean).slice(0, 10).join(' | ').slice(0, 600));
console.log('trace tail:', (res.trace || '').split('\n').filter(Boolean).slice(-4).join(' | ').slice(0, 400));
console.log('strings:', res.strings.length, 'urls:', res.urls.length, 'remotes:', res.remotes.length);
console.log('workdir:', wd);
