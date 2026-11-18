#!/usr/bin/env node
'use strict';
// Dump the AST statements of one VM closure that write U[...] and the value sources.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump } = require(LP + '/src/core/dump.js');
const { parse } = require(LP + '/src/core/ast.js');
const { buildCaptures } = require(LP + '/src/core/bindings.js');
const { Program } = require(LP + '/src/core/lifter.js');
const fs = require('fs');

const sample = process.argv[2];
const protosJsonPath = process.argv[3];
const targetClosure = parseInt(process.argv[4] || '18', 10);
const src = fs.readFileSync(sample, 'utf8');
const workDir = fs.mkdtempSync('/tmp/diagast_');
const ast = parse(src, workDir);
const dump = loadDump(fs.readFileSync(protosJsonPath, 'utf8'));
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
const vm = closures[targetClosure];
console.log('closure', targetClosure, 'params:', JSON.stringify(vm.params || []), 'dispatchLoops:', (vm.dispatchLoops || []).length);

// find all assignments to U[...] inside this closure node
const hits = [];
(function walk(n) {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { for (const x of n) walk(x); return; }
  if ((n.type === 'AstStatAssign') && Array.isArray(n.variables) && Array.isArray(n.values)) {
    n.variables.forEach((tgt, i) => {
      if ((tgt.type === 'AstExprIndexName' || tgt.type === 'AstExprIndexExpr')) {
        const base = tgt.expr && tgt.expr.type === 'AstExprLocal' ? tgt.expr.name : (tgt.expr && tgt.expr.type === 'AstExprGlobal' ? tgt.expr.global : '<' + (tgt.expr && tgt.expr.type) + '>');
        const key = tgt.index && tgt.index.type === 'AstExprConstantNumber' ? tgt.index.value : (tgt.index && tgt.index.type);
        if (base === 'U') hits.push({ stat: n, tgt, key, val: n.values[i] });
      }
    });
  }
  if (n.type === 'AstStatLocal' && Array.isArray(n.variables)) {
    n.variables.forEach((v, i) => { /* local decls of U */ if (v.name === 'U') hits.push({ stat: n, declU: true, val: (n.values || [])[i] }); });
  }
  for (const k of Object.keys(n)) { if (k !== 'location') walk(n[k]); }
})(vm.node);
console.log('U-write hits in closure', targetClosure, ':', hits.length);
for (const h of hits.slice(0, 12)) {
  console.log('---');
  console.log(JSON.stringify(h.stat).slice(0, 1200));
}
