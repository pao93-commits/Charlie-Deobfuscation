#!/usr/bin/env node
'use strict';
// Diagnostic driver: run the pipeline on one sample with a fixed workDir and
// dump the internal state (run stages, proto capture records, lift IR) so the
// structural gaps can be inspected concretely.
const fs = require('fs');
const path = require('path');
const { deobfuscateFile } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/pipeline.js');
const { loadDump, LTable, Buf } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/dump.js');

const input = process.argv[2];
const workDir = process.argv[3] || '/tmp/diag_' + path.basename(input).replace(/\W+/g, '_');
const tb = parseInt(process.argv[4] || '60', 10);
const mr = parseInt(process.argv[5] || '6', 10);
fs.rmSync(workDir, { recursive: true, force: true });
fs.mkdirSync(workDir, { recursive: true });

const { report, mode, protosJson } = deobfuscateFile(input, {
  devirt: true, debug: false, timeBudget: tb, maxRuns: mr, workDir,
});

console.log('== mode:', mode);
fs.writeFileSync(path.join(workDir, 'report.json'), JSON.stringify(report, (k, v) => (typeof v === 'string' && v.length > 2000 ? v.slice(0, 2000) + '...' : v)));
for (const [k, v] of Object.entries(report.stages)) {
  if (/^run\d+$/.test(k)) continue;
  console.log('==', k, '==');
  console.log(JSON.stringify(v, (kk, vv) => (typeof vv === 'string' && vv.length > 200 ? vv.slice(0, 200) + '...' : vv), 1).slice(0, 1500));
}
console.log('== warnings ==');
for (const w of report.warnings) console.log('  [!]', w.slice(0, 220));
console.log('== errors ==');
for (const e of report.errors) console.log('  [E]', e.slice(0, 220));

// Inspect the dump: proto records and their q-capture fields.
if (protosJson) {
  fs.writeFileSync(path.join(workDir, 'protos.json'), protosJson);
  const dump = loadDump(protosJson);
  console.log('\n== dump ==');
  console.log('protos:', Object.keys(dump.protos).length, 'tables:', Object.keys(dump.tables).length);
  for (const [seq, meta] of Object.entries(dump.protoMeta)) {
    const caps = meta.captures;
    console.log(`-- proto ${seq} maker=${JSON.stringify(meta.maker)} seq=${meta.seq}`);
    if (caps instanceof LTable) {
      const fields = [...caps.kv.entries()];
      console.log('   fields:', fields.length);
      for (const [k, v] of fields.slice(0, 40)) {
        let d;
        if (v instanceof LTable) d = `LTable#${v.id} arr=${v.arr.size} kv=${v.kv.size}${v.mtf ? ' LAZY' : ''}`;
        else if (v instanceof Buf) d = `Buf#${v.id} len=${v.length}`;
        else if (v && v.__closure !== undefined) d = `closure#${v.__closure}`;
        else if (v && v.__luafn) d = 'luafn(ast)';
        else d = JSON.stringify(v);
        console.log(`   ${k} = ${d}`);
      }
    } else {
      console.log('   captures not a table:', typeof caps);
    }
  }
  // save for later analysis
} else {
  console.log('\n== no protosJson (no dump captured) ==');
}
console.log('\nworkDir:', workDir);
