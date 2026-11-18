'use strict';
// dump_scan.js -- analyze a PROTOS dump: proto records, captured VM state
// locals (q-prefixed), instruction tables, lazy-constant tables (mtf).
const { loadDump, LTable, Buf } = require('/home/z/my-project/download/luraph-deob/src/core/dump.js');
const fs = require('fs');
const file = process.argv[2] || '/tmp/r1_protos.json';
const dump = loadDump(fs.readFileSync(file, 'latin1'));
if (!dump.ok) { console.log('load failed:', dump.error); process.exit(1); }
console.log('tables:', Object.keys(dump.tables).length, 'protos:', Object.keys(dump.protos).length, 'root:', dump.root);
const seqs = Object.keys(dump.protos).map(Number).sort((a, b) => a - b);
for (const seq of seqs) {
  const t = dump.protos[seq];
  const meta = dump.protoMeta[seq] || {};
  const caps = meta.captures;
  const capKeys = caps instanceof LTable ? [...caps.kv.keys()] : [];
  const qKeys = capKeys.filter(k => /^q\d+_/.test(k));
  // summarize q-captured state: numbers and table refs by name suffix
  const qs = [];
  for (const k of qKeys) {
    const v = caps.get(k);
    const suffix = k.replace(/^q\d+_/, '');
    if (typeof v === 'number' || typeof v === 'boolean') qs.push(`${suffix}=${v}`);
    else if (typeof v === 'string') qs.push(`${suffix}="${v.length > 24 ? v.slice(0, 24) + '..(' + v.length + ')' : v}"`);
    else if (v instanceof LTable) qs.push(`${suffix}=T${v.id}(a${v.arr.size}/k${v.kv.size}${v.mtf ? ',mtf' : ''})`);
    else if (v instanceof Buf) qs.push(`${suffix}=B${v.id}(${v.length})`);
    else if (v && v.__closure !== undefined) qs.push(`${suffix}=lf${v.__closure}`);
    else qs.push(`${suffix}=${typeof v}`);
  }
  // proto table shape: array part sizes
  let arrN = 0, fnN = 0;
  for (const [k, v] of t.arr.entries()) { arrN++; if (typeof v === 'function' || (v && v.__closure !== undefined)) fnN++; }
  const kvKeys = [...t.kv.keys()].slice(0, 8);
  console.log(`seq=${seq} maker=${JSON.stringify(meta.maker || '?')} T${t.id} arr=${t.arr.size} (fnlike=${fnN}) kv=${t.kv.size} qcaps=${qKeys.length}`);
  if (qs.length) console.log('   q:', qs.slice(0, 24).join(' '));
}
// global scan: how many mtf (lazy) tables and their potential
let mtfCount = 0, mtfSlots = 0;
for (const [id, t] of Object.entries(dump.tables)) {
  if (t.mtf) { mtfCount++; mtfSlots += t.arr.size + t.kv.size; }
}
console.log('mtf lazy tables:', mtfCount, 'populated slots:', mtfSlots);
