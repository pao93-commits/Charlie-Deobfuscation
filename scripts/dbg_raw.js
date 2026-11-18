'use strict';
// dbg_raw.js -- run a sample RAW (no instrumentation) in the sandbox, full diagnostics.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const samplePath = process.argv[2];
const budget = parseInt(process.argv[3] || '20', 10);
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphraw-'));
const res = runHarness({ source: src, cfg: { time_budget: budget, spin: 24, spin_stall: 100000, devirt: true }, chunks: {}, mark: 'RAW', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: (budget + 40) * 1000 });
console.log(`exit=${res.exitCode} killed=${res.killed} stmts=${res.stmts} runerr=${res.runerr}`);
console.log('ret:', res.ret);
console.log('runtb:', res.runtb);
console.log('stall:', JSON.stringify(res.stall));
console.log('stalltb:', res.stalltb);
console.log('payloadOut:', res.payloadOut.slice(0, 10));
console.log('protos size:', res.protos ? res.protos.length : 0);
const tr = (res.trace || '').split('\n').filter(Boolean);
console.log('trace head:', tr.slice(0, 6).join(' | ').slice(0, 800));
console.log('trace tail:', tr.slice(-6).join(' | ').slice(0, 800));
console.log('strings:', res.strings.length, 'urls:', res.urls.length, 'remotes:', res.remotes.length, 'fails:', res.fails);
console.log('workdir:', wd);
