#!/usr/bin/env node
'use strict';
// Print the top-level statement skeleton of a VM closure (locals, while-loops,
// assignments) using source locations resolved against the sample text.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

const { parse } = require(LP + '/src/core/ast.js');
const { Program } = require(LP + '/src/core/lifter.js');
const fs = require('fs');

const sample = process.argv[2];
const targetClosure = parseInt(process.argv[3] || '10', 10);
const maxDepth = parseInt(process.argv[4] || '2', 10);
const src = fs.readFileSync(sample, 'utf8');
const lines = src.split('\n');
function srcAt(loc) {
  // location "line,colStart - line,colEnd"
  const m = /^(\d+),(\d+) - (\d+),(\d+)$/.exec(loc || '');
  if (!m) return '?';
  const line = lines[parseInt(m[1], 10) - 1] || '';
  return line.slice(parseInt(m[2], 10) - 1, parseInt(m[4], 10));
}
const workDir = fs.mkdtempSync('/tmp/diagskel_');
const ast = parse(src, workDir);
const program = new Program({ dump: { ok: true, protos: {}, protoMeta: {}, tables: {}, overrides: new Map(), getTable: () => null, root: 0 }, ast: ast.json, profile: null, limits: { maxStates: 10, maxVisits: 1 } });
const closures = program.findVmClosures();
const vm = closures[targetClosure];
console.log('closure', targetClosure, 'params:', JSON.stringify(vm.params || []));
function skel(block, depth, prefix) {
  if (depth > maxDepth || !block || !Array.isArray(block.body)) return;
  for (const st of block.body) {
    const pad = '  '.repeat(depth);
    const text = srcAt(st.location).slice(0, 150);
    if (st.type === 'AstStatLocal') {
      console.log(`${pad}LOCAL ${(st.vars || st.variables || []).map(v => v.name).join(',')} = ${text.slice(0, 120)}`);
    } else if (st.type === 'AstStatWhile') {
      console.log(`${pad}WHILE ${text.slice(0, 100)}`);
      skel(st.body, depth + 1, prefix);
    } else if (st.type === 'AstStatRepeat') {
      console.log(`${pad}REPEAT ${text.slice(0, 100)}`);
      skel(st.body, depth + 1, prefix);
    } else if (st.type === 'AstStatIf') {
      console.log(`${pad}IF ${text.slice(0, 90)}`);
      skel(st.body, depth + 1, prefix);
      if (st.elseBody) skel(Array.isArray(st.elseBody) ? st.elseBody : { body: [st.elseBody] }, depth + 1, prefix);
    } else if (st.type === 'AstStatNumericFor') {
      console.log(`${pad}FOR ${text.slice(0, 100)}`);
      skel(st.body, depth + 1, prefix);
    } else {
      console.log(`${pad}${st.type} ${text.slice(0, 110)}`);
    }
  }
}
skel(vm.node && vm.node.body, 0, '');
