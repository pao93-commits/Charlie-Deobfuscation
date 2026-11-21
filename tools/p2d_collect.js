'use strict';
// p2d_collect.js -- run a payload once with Path2D record mode ON and save the
// collected answers (model or engine) as replay records (cfg.p2d shape).
// Usage: node tools/p2d_collect.js <payload.luau> <out-records.json> [timeBudget]
const fs = require('fs');
const path = require('path');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const payloadPath = process.argv[2];
const outPath = process.argv[3];
const budget = Number(process.argv[4] || 30);
if (!payloadPath || !outPath) {
  console.error('usage: node tools/p2d_collect.js <payload.luau> <out-records.json> [timeBudget]');
  process.exit(2);
}
const source = fs.readFileSync(payloadPath, 'latin1');
const mark = 'P2DCOL1';
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'p2dcol-'));
const res = runHarness({
  source,
  cfg: { time_budget: budget, p2d_record: true },
  chunks: {},
  mark,
  workDir: wd,
  outPath: path.join(wd, 'out.bin'),
  timeoutMs: Math.max(60000, budget * 4000),
});
fs.writeFileSync(outPath, JSON.stringify({ records: res.p2d }, null, 1));
console.log('records:', res.p2d.length, 'parseFail:', res.p2dFail, 'done:', res.done, 'runerr:', res.runerr);
fs.rmSync(wd, { recursive: true, force: true });
