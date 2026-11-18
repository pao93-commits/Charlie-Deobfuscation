#!/usr/bin/env node
'use strict';
// Inspect capture bindings for one VM closure.
// usage: node caps_inspect.js <sample.lua> <workDir> <closureIdx>
const fs = require('fs');
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump, LTable, Buf } = require(LP + '/src/core/dump.js');
const { Program } = require(LP + '/src/core/lifter.js');
const { buildCaptures, stateLocalNames, freeNames } = require(LP + '/src/core/bindings.js');
const { parse } = require(LP + '/src/core/ast.js');
const { readSource } = require(LP + '/src/core/util.js');

const sample = process.argv[2], workDir = process.argv[3];
const ci = parseInt(process.argv[4] || '7', 10);

const protosJson = fs.readFileSync(path.join(workDir, 'protos.json'), 'utf8');
const dump = loadDump(protosJson);
const src = readSource(sample);
const ast = parse(src, workDir);
const program = new Program({ dump, ast: ast.json, profile: {}, limits: { maxStates: 10, maxVisits: 1 } });
const closures = program.findVmClosures();
const vm = closures[ci];
const params = (vm.node.args || []).map(a => a.name);
console.log('closure', ci, 'params:', params.join(','));
console.log('state locals (top-level):', stateLocalNames(vm.node).join(','));
console.log('free names:', freeNames(vm.node, params).join(','));
const caps = buildCaptures(dump, ast.json, vm);
console.log('\nbindings:');
const show = (v, ind) => {
  if (v instanceof LTable) {
    console.log(`${ind}LTable#${v.id} arr=${v.arr.size} kv=${v.kv.size}${v.mtf ? ' LAZY' : ''}`);
    let n = 0;
    for (const [k, val] of [...v.arr.entries(), ...v.kv.entries()]) {
      if (n++ >= 14) { console.log(`${ind}  ... (${v.arr.size + v.kv.size} total)`); break; }
      let d = JSON.stringify(val);
      if (val instanceof LTable) d = `LTable#${val.id} arr=${val.arr.size} kv=${val.kv.size}${val.mtf ? ' LAZY' : ''}`;
      else if (val instanceof Buf) d = `Buf len=${val.length}`;
      else if (val && val.__closure !== undefined) d = `closure#${val.__closure}`;
      else if (val && val.__luafn) d = `luafn(${val.__luafn.location})`;
      else if (val && val.__builtin) d = `builtin:${val.__builtin}`;
      else if (typeof val === 'string') d = `str(${val.length}): ${JSON.stringify(val.slice(0, 40))}`;
      console.log(`${ind}  [${k}] = ${d}`);
    }
  } else if (v instanceof Buf) console.log(`${ind}Buf len=${v.length}`);
  else if (v && v.__luafn) console.log(`${ind}luafn(${v.__luafn.location}) params=${(v.__luafn.args||[]).map(a=>a.name).join(',')}`);
  else if (v && v.__closure !== undefined) console.log(`${ind}stub closure#${v.__closure}`);
  else console.log(`${ind}${JSON.stringify(v)}`);
};
for (const [k, v] of Object.entries(caps)) {
  console.log(`-- ${k} =`);
  show(v, '   ');
}
