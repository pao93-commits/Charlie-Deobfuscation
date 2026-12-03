#!/usr/bin/env node
'use strict';
// diag_quiet.js -- run a payload through the harness UNPATCHED (quiet boot):
// does the loadstring intercept capture the VM chunk? does the boot reach its
// natural stop fast? what does the payload print/return?
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');
const { buildHarness, luauPath } = require('/home/z/my-project/luraph-deob-restored/src/core/runner.js');

const src = fs.readFileSync(process.argv[2], 'latin1');
const cfg = { time_budget: 25, executor: 'Wave', compliance: true, devirt: true };
const workDir = fs.mkdtempSync('/tmp/lphquiet-');
const harness = buildHarness({ source: src, cfg, chunks: {}, mark: 'QUIET', mode: 'run' });
const hpath = path.join(workDir, 'harness_QUIET.luau');
fs.writeFileSync(hpath, harness, 'latin1');
const outPath = path.join(workDir, 'quiet.bin');
const res = spawnSync(luauPath(), [hpath], { cwd: workDir, env: { ...process.env, LPH_DEOB_OUT: outPath }, timeout: 60000, maxBuffer: 1024 * 1024 * 1024 });
const out = res.stdout ? res.stdout.toString('latin1') : '';
fs.writeFileSync(process.argv[3] || '/tmp/devirt/quiet_raw.txt', out.replace(/\0/g, '\n'), 'latin1');
const lines = out.split('\0').map(l => l.trim()).filter(Boolean);
console.error('exit', res.status, 'killed', Boolean(res.signal), 'lines', lines.length);
const kinds = {};
for (const l of lines) { const m = l.match(/^[A-Z0-9]+-([A-Z]+)/); if (m) kinds[m[1]] = (kinds[m[1]] || 0) + 1; }
console.error('kinds:', JSON.stringify(kinds));
for (const l of lines) {
  if (/-CHUNK|-DONE|-RETURN|-TRAP|-STALL|-ERROR|-FAIL|-STOP/.test(l)) console.log('KEY:', l.slice(0, 260));
}
console.error('workDir', workDir);
