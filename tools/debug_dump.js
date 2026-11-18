'use strict';
// debug_dump.js -- capture son's protos dump and test loadDump + AST parse.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const { loadDump } = require('/home/z/my-project/download/luraph-deob/src/core/dump.js');
const { parse } = require('/home/z/my-project/download/luraph-deob/src/core/ast.js');
const profiles = require('/home/z/my-project/download/luraph-deob/src/core/profile.js');
const profile = require('/home/z/my-project/download/luraph-deob/src/versions/v15_0.js');

const src = fs.readFileSync('/home/z/my-project/download/luraph-deob/samples/v15_0/sample_v150_son.lua', 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphdump-'));
const inst = instrument(src, profile, { tag: 'main' });
console.log('instrument ok:', inst.ok, 'dispatchers', inst.dispatchers.length);

const res = runHarness({ source: inst.patched, cfg: { time_budget: 12, spin: 24, spin_stall: 100000 }, chunks: {}, mark: 'DP', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: 60000 });
console.log('killed:', res.killed, 'protos size:', res.protos ? res.protos.length : 0, 'protosFirst:', res.protosFirst ? res.protosFirst.length : 0);
if (res.protos) fs.writeFileSync(path.join(wd, 'protos.json'), res.protos, 'latin1');

if (res.protos) {
  const t0 = Date.now();
  const dump = loadDump(res.protos);
  console.log('loadDump ok:', dump.ok, dump.error || '', 'in', Date.now() - t0, 'ms');
  if (dump.ok) {
    const seqs = Object.keys(dump.protos);
    console.log('protos:', seqs.length);
    for (const s of seqs.slice(0, 6)) {
      const t = dump.protos[s];
      const meta = dump.protoMeta[s] || {};
      console.log('  seq', s, 'table arr:', t.arr.size, 'kv:', t.kv.size, 'meta maker:', meta.maker);
      const caps = meta.captures;
      if (caps instanceof Object && caps.kv && caps.kv.size) {
        console.log('    capture fields:', [...caps.kv.keys()].slice(0, 40).join(','));
      }
    }
    // tables section size
    console.log('tables decoded:', Object.keys(dump.tables).length);
  }
}
const ast = parse(inst.patched, wd);
console.log('ast ok:', !!ast.json, ast.errors && ast.errors[0]);
