'use strict';
// pairsrun.js -- run pairs_probe under our envlog, print ALL payloadOut lines raw.
const fs = require('fs');
const os = require('os');
const path = require('path');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');
const src = fs.readFileSync(process.argv[2] || '/home/z/my-project/scripts/pairs_probe.luau', 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphpair-'));
const res = runHarness({ source: src, cfg: { time_budget: 15 }, chunks: {}, mark: 'PAIRS', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
console.log('runerr:', res.runerr);
for (const l of (res.payloadOut || [])) console.log('OUT:', JSON.stringify(String(l).slice(0, 200)));
