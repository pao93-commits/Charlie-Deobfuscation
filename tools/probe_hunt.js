'use strict';
// probe_hunt.js -- attribute the pure-Lua anti-tamper probe on a real sample.
// Runs the sample with deep hooks + probe_trace, then prints the ordered tail
// of probed stdlib calls (PT lines) right before the stall: the LAST PT calls
// are the failing check (whatever the payload touched, then went dark).
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');

const samplePath = process.argv[2] || '/home/z/my-project/download/luraph-deob/samples/v15_0/sample_v150_son.lua';
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphpobe-'));
const chunks = {};

const inst = instrument(src, { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main', deepHooks: true });
console.log('instrumented: dispatchers=%d spin=%d entries=%d deepSites=%d', inst.dispatchers.length,
  inst.dispatchers.filter(d => d.spin).length, inst.entries.length, Object.keys(inst.sites).length);

const cfg = {
  time_budget: 14, spin: 24, spin_stall: 20000, probe_trace: true,
  executor: process.argv[3] || 'Wave',
};
const t0 = Date.now();
const res = runHarness({ source: inst.patched, cfg, chunks, mark: 'PH', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
console.log('run: exit=%s killed=%s stmts=%d runerr=%s %dms', res.exitCode, res.killed, res.stmts, res.runerr, Date.now() - t0);
console.log('stall:', JSON.stringify(res.stall));
console.log('chunks:', res.chunks.length, 'fails:', res.fails.length);
if (res.fails.length) console.log('fails:', res.fails.slice(0, 5));

// PT lines come through the trace stream? No: PT lines are rawPrint protocol
// lines (\0PH-PT ...) which parseProtocol stores... check trace/payloadOut.
const raw = fs.existsSync(path.join(wd, 'harness_PH.luau')) ? null : null;
console.log('workdir:', wd);
console.log('payloadOut head:', res.payloadOut.slice(0, 6).join(' || ').slice(0, 400));
console.log('trace lines:', (res.trace || '').split('\n').filter(Boolean).length);
console.log('trace tail:', (res.trace || '').split('\n').filter(Boolean).slice(-10).join(' || ').slice(0, 600));
if (res.stalltb) console.log('stalltb:', res.stalltb.slice(0, 1200));
