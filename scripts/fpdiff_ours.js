'use strict';
// fpdiff_ours.js -- run the fingerprint battery under OUR envlog and dump the
// key=value lines to stdout.
const fs = require('fs');
const os = require('os');
const path = require('path');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const battery = fs.readFileSync('/home/z/my-project/scripts/fp_battery.luau', 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphbatt-'));
const res = runHarness({ source: battery, cfg: { time_budget: 20 }, chunks: {}, mark: 'BATT', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 90000 });
const lines = (res.payloadOut || []).map(s => String(s).trim()).filter(s => /^[a-z0-9_]+=/.test(s));
for (const l of lines) console.log(l);
console.error('stmts=%d runerr=%s strings=%d lines=%d', res.stmts, res.runerr, (res.strings || []).length, lines.length);
