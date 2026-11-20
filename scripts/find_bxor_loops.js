'use strict';
// find_bxor_loops.js -- statically list loops whose body contains bit32.bxor
// usage: node scripts/find_bxor_loops.js <sampleKey>
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { parse, walk, childKeysOf, lineOffsets, offsetAt, parseLoc } = require(ROOT + '/src/core/ast.js');

const SAMPLES = {
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

const key = process.argv[2];
const file = path.join(ROOT, SAMPLES[key]);
const src = fs.readFileSync(file, 'latin1');
const { json, errors } = parse(src);
if (!json) { console.error('parse failed', errors); process.exit(1); }
const offs = lineOffsets(src);

function snippet(line, col, span = 260) {
  const at = offsetAt(src, offs, line, col);
  return src.slice(at, at + span).replace(/\s+/g, ' ');
}

const loopTypes = new Set(['AstStatWhile', 'AstStatRepeat', 'AstStatFor', 'AstStatForIn']);
const loops = [];
for (const { node } of walk(json.root, n => loopTypes.has(n.type))) loops.push(node);

console.log('total loops:', loops.length);
let withBxor = 0;
const results = [];
for (const node of loops) {
  let hasBxor = false, bxorCount = 0;
  for (const { node: n } of walk(node, n => n.type === 'AstExprIndexName' && n.index && n.index.name === 'bxor')) {
    const p = n.expr;
    if (p && (p.type === 'AstExprLocal' && p.name === 'bit32' || (p.type === 'AstExprIndexName' && p.index && p.index.name === 'bit32'))) { hasBxor = true; bxorCount++; }
  }
  if (!hasBxor) continue;
  withBxor++;
  const loc = parseLoc(node.location);
  const bodyStms = (node.body && node.body.body) ? node.body.body.length : 0;
  // estimate size: statement count of the whole loop subtree
  let stmts = 0;
  for (const { node: n } of walk(node, n => n.type && n.type.startsWith('AstStat'))) stmts++;
  results.push({ kind: node.type, line: loc.begin.line, col: loc.begin.column, stmts, bxorCount });
}
console.log('loops containing bit32.bxor:', withBxor);
results.sort((a, b) => b.stmts - a.stmts);
for (const r of results.slice(0, 25)) {
  console.log(`  ${r.kind.replace('AstStat', '')} @line ${r.line}:${r.col} stmts=${r.stmts} bxorRefs=${r.bxorCount}`);
  console.log(`    ${snippet(r.line, r.col, 200)}`);
}
