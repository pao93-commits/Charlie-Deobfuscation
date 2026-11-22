'use strict';
// probe_seq.js -- capture the full fp_probe call sequence for one sample in
// RAW mode (no patches) and print it in order. Usage:
//   node probe_seq.js <sample.lua> <out.txt>
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const samplePath = process.argv[2];
const outPath = process.argv[3];
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphseq-'));
const cfg = { time_budget: 12, spin: 24, spin_stall: 20000, fp_probe: true, readu8_tb: true };
const res = runHarness({ source: src, cfg, chunks: {}, mark: 'SEQ', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 90000 });
console.error(`[${path.basename(samplePath)}] stmts=%d runerr=%s chunks=%d`, res.stmts, res.runerr, res.chunks.length);
// re-run saved harness for raw protocol lines (FPC/API/BT/NILR8/STR)
const { spawnSync } = require('child_process');
const bin = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau';
const sp = spawnSync(bin, [path.join(wd, 'harness_SEQ.luau')], { cwd: wd, timeout: 90000, maxBuffer: 1 << 30 });
const lines = (sp.stdout || '').toString('latin1').split('\n');
const keep = lines.filter(l => /-(FPC|FPR|API|BUF|BT|NILR8|STR|CHUNK|TRIGGER|STALL|PROTOS|FORCE|RETURN|RUNERR|UNSCRAMBLED|FAIL) /.test(l) && !l.includes('-BUF 1'));
fs.writeFileSync(outPath, keep.join('\n') + '\n');
console.error('wrote', outPath, keep.length, 'lines; harness at', wd);
