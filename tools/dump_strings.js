'use strict';
// dump_strings.js -- print string constants + lazy-table slots from a dump.
const { loadDump, LTable, Buf } = require('/home/z/my-project/download/luraph-deob/src/core/dump.js');
const fs = require('fs');
const file = process.argv[2] || '/tmp/r1_protos.json';
const dump = loadDump(fs.readFileSync(file, 'latin1'));
const seqs = Object.keys(dump.protos).map(Number).sort((a, b) => a - b);
for (const seq of seqs) {
  const t = dump.protos[seq];
  const strs = [];
  for (const [k, v] of t.kv.entries()) if (typeof v === 'string') strs.push(`${k}(${v.length})`);
  const nums = [];
  for (const [k, v] of t.arr.entries()) if (typeof v === 'number') nums.push(`${k}:${v}`);
  console.log(`seq=${seq} T${t.id} strings(${strs.length}):`, strs.slice(0, 20).join(' '), ' nums:', nums.slice(0, 12).join(' '));
}
// strings inside any table
let found = 0;
for (const [id, t] of Object.entries(dump.tables)) {
  for (const [k, v] of t.kv.entries()) {
    if (typeof v === 'string' && found < 40) { console.log(`T${id}.${k} = ${JSON.stringify(v.slice(0, 80))}`); found++; }
  }
}
console.log('--- total string kv in all tables printed:', found);
