#!/usr/bin/env node
'use strict';
// Extract source snippets for VM closures: body head, enclosing chain, handler table constructor.
// usage: node src_extract.js <sample.lua> <closureIdx...>
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { Program } = require(LP + '/src/core/lifter.js');
const { parse, parseLoc, lineOffsets, offsetAt } = require(LP + '/src/core/ast.js');
const { readSource } = require(LP + '/src/core/util.js');

const sample = process.argv[2];
const src = readSource(sample);
const offs = lineOffsets(src);
const ast = parse(src, '/tmp');
const program = new Program({ dump: { ok: true }, ast: ast.json, profile: {} });

// rebuild enclosing chain
const enc = new Map(); const stack = [];
const rec = (n) => {
  if (!n || typeof n !== 'object') return;
  if (Array.isArray(n)) { n.forEach(rec); return; }
  if (n.type === 'AstExprFunction') stack.push(n);
  enc.set(n, [...stack]);
  for (const k of Object.keys(n)) { const v = n[k]; if (v && typeof v === 'object') { if (Array.isArray(v)) v.forEach(rec); else rec(v); } }
  if (n.type === 'AstExprFunction') stack.pop();
};
rec(ast.json.root);

const closures = program.findVmClosures();
for (const arg of process.argv.slice(3)) {
  const ci = parseInt(arg, 10);
  const vm = closures[ci];
  const chain = enc.get(vm.node) || [];
  console.log(`\n=== closure[${ci}] params=[${(vm.node.args||[]).map(a=>a.name).join(',')}] chainDepth=${chain.length} loops=${vm.dispatchLoops.length}`);
  const loc = parseLoc(vm.node.body.location);
  const at = offsetAt(src, offs, loc.begin.line, loc.begin.column);
  console.log(`body start line ${loc.begin.line}, col ${loc.begin.column}, offset ${at}`);
  const lines = src.split('\n');
  console.log('--- body head:');
  for (let i = loc.begin.line - 1; i < Math.min(loc.begin.line + 12, lines.length); i++) console.log(`${i + 1}| ${lines[i].length > 180 ? lines[i].slice(0, 180) + '...' : lines[i]}`);
  console.log('--- first dispatch loop head:');
  const l0 = vm.dispatchLoops[0];
  const ll = parseLoc(l0.location);
  for (let i = ll.begin.line - 1; i < Math.min(ll.begin.line + 6, lines.length); i++) console.log(`${i + 1}| ${lines[i].length > 180 ? lines[i].slice(0, 180) + '...' : lines[i]}`);
  // chain summary
  chain.forEach((fn, i) => {
    const fl = parseLoc(fn.body.location);
    console.log(`chain[${i}]: params=[${(fn.args||[]).map(a=>a.name).join(',')}] at line ${fl.begin.line}`);
  });
}
