'use strict';
// force_probe.js -- run son once with a handful of r: force requests and print
// the raw FORCE result (values + per-request errors) to see why decoding fails.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const { loadDump, LTable } = require('/home/z/my-project/download/luraph-deob/src/core/dump.js');

const src = fs.readFileSync('/home/z/my-project/download/luraph-deob/samples/v15_0/sample_v150_son.lua', 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphforce-'));
const protosJson = fs.readFileSync(process.argv[2] || '/tmp/r1_protos.json', 'latin1');

// build requests from the dump exactly like pipeline.buildForceRequests
const dump = loadDump(protosJson);
const reqs = [];
const seen = new Set();
const visit = (t, p, seq, field, depth) => {
  if (!t || !(t instanceof LTable) || depth > 3) return;
  if (t.mtf && !seen.has(t.id)) {
    seen.add(t.id);
    for (let k = 1; k <= 6; k++) reqs.push(`r:${seq},${field}${p},${k}`);
  }
  if (p.length < 8) {
    for (const [k, v] of t.arr.entries()) if (v instanceof LTable) visit(v, `${p},${k}`, seq, field, depth + 1);
    for (const [k, v] of t.kv.entries()) if (v instanceof LTable) visit(v, `${p},s:${k}`, seq, field, depth + 1);
  }
};
for (const [seq, meta] of Object.entries(dump.protoMeta || {})) {
  const caps = meta && meta.captures;
  if (!(caps instanceof LTable)) continue;
  for (const [k, v] of caps.kv.entries()) if (/^q\d+_/.test(k) && v instanceof LTable) visit(v, '', seq, k, 0);
}
console.log('requests:', reqs.length, 'first:', reqs.slice(0, 8).join(' ; '));

const inst = instrument(src, { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main' });
const cfg = { time_budget: 6, spin: 24, spin_stall: 200000, force_req: reqs.slice(0, 24).join(';') };
const res = runHarness({ source: inst.patched, cfg, chunks: {}, mark: 'FR', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
console.log('exit=%s killed=%s force=%j', res.exitCode, res.killed, res.force ? res.force.slice(0, 120) : null);
fs.writeFileSync('/tmp/force_result.json', res.force || '');
if (res.force) {
  const f = JSON.parse(res.force);
  console.log('calls:', f.calls, 'decoded:', f.decoded);
  for (const [k, v] of Object.entries(f.results)) {
    console.log(` #${k}: ${JSON.stringify(v).slice(0, 140)}`);
  }
}
