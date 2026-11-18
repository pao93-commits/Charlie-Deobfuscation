#!/usr/bin/env node
'use strict';
// Dump raw capture record q-fields (per group) for a sample's protoMeta.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable } = require(LP + '/src/core/dump.js');
const fs = require('fs');
const d = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
const dump = loadDump(fs.readFileSync(process.argv[2], 'utf8'));
for (const [seq, meta] of Object.entries(dump.protoMeta || {})) {
  const c = meta.captures;
  if (!c) continue;
  const qKeys = [...c.kv.keys()].filter(k => /^q\d+_/.test(k));
  if (qKeys.length === 0) continue;
  const groups = new Map();
  for (const k of qKeys) {
    const m = /^q(\d+)_(.+)$/.exec(k);
    if (!groups.has(m[1])) groups.set(m[1], new Map());
    groups.get(m[1]).set(m[2], c.kv.get(k));
  }
  console.log(`seq=${seq} groups=${groups.size}`);
  for (const [gid, map] of groups) {
    const parts = [];
    for (const [n, v] of map) {
      let desc;
      if (v instanceof LTable) desc = `T#${v.id}(arr=${v.arr.size},kv=${v.kv.size})`;
      else if (v && v.__closure !== undefined) desc = `stub(lf=${v.__closure})`;
      else if (v === null || v === undefined) desc = String(v);
      else if (typeof v === 'string') desc = JSON.stringify(v.length > 24 ? v.slice(0, 24) + '…' : v);
      else desc = String(v);
      parts.push(`${n}=${desc}`);
    }
    console.log(`  g${gid}: ${parts.join(', ')}`);
  }
}
