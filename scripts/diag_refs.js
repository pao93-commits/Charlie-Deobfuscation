#!/usr/bin/env node
'use strict';
// Broad scan: every AST node referencing name U inside a closure; print statement contexts.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { loadDump } = require(LP + '/src/core/dump.js');
const { parse } = require(LP + '/src/core/ast.js');
const { Program } = require(LP + '/src/core/lifter.js');
const fs = require('fs');

const sample = process.argv[2];
const protosJsonPath = process.argv[3];
const targetClosure = parseInt(process.argv[4] || '18', 10);
const NAME = process.argv[5] || 'U';
const src = fs.readFileSync(sample, 'utf8');
const workDir = fs.mkdtempSync('/tmp/diagast_');
const ast = parse(src, workDir);
const dump = loadDump(fs.readFileSync(protosJsonPath, 'utf8'));
const program = new Program({ dump, ast: ast.json, profile: null, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
const vm = closures[targetClosure];

const ctx = [];
(function walk(n, parent, pkey) {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { n.forEach((x, i) => walk(x, parent, pkey)); return; }
  if (n.type === 'AstExprLocal' && n.name === NAME) ctx.push({ node: n, parent: parent && parent.type, pkey });
  else if (n.type === 'AstExprGlobal' && n.global === NAME) ctx.push({ node: n, parent: parent && parent.type, pkey });
  if (n.type === 'AstStatLocal' && Array.isArray(n.variables)) {
    n.variables.forEach((v) => { if (v && v.name === NAME) ctx.push({ node: v, parent: 'AstStatLocal', pkey: 'decl' }); });
  }
  for (const k of Object.keys(n)) { if (k !== 'location') walk(n[k], n, k); }
})(vm.node, null, null);
console.log(`refs to ${NAME} in closure ${targetClosure}: ${ctx.length}`);
const byParent = {};
for (const c of ctx) { const k = c.parent + ':' + c.pkey; byParent[k] = (byParent[k] || 0) + 1; }
console.log('by parent:', JSON.stringify(byParent));
// print first few index-based references with their index expr
let shown = 0;
(function walk2(n) {
  if (shown >= 6 || !n || typeof n !== 'object') return;
  if (Array.isArray(n)) { for (const x of n) walk2(x); return; }
  if ((n.type === 'AstExprIndexName' || n.type === 'AstExprIndexExpr') && n.expr && n.expr.type === 'AstExprLocal' && n.expr.name === NAME) {
    console.log('--- ref:', JSON.stringify(n).slice(0, 400));
    shown++;
  }
  for (const k of Object.keys(n)) { if (k !== 'location') walk2(n[k]); }
})(vm.node);
