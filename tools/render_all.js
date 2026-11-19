#!/usr/bin/env node
'use strict';
// Re-render every work dir that has ir.json into results/out_<sample>.luau
// using the real-code emitter, then compile-check each with luau-compile.
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { renderLua } = require(LP + '/src/core/emitlua.js');

const only = process.argv[2] || null;
const dirs = fs.readdirSync(RES).filter(d => d.startsWith('work_'));
const rows = [];
for (const d of dirs) {
  const irFile = path.join(RES, d, 'ir.json');
  if (!fs.existsSync(irFile)) { rows.push({ sample: d, skip: 'no ir.json' }); continue; }
  const sample = d.replace(/^work_/, '').replace(/_lua$/, '');
  if (only && !sample.includes(only)) continue;
  const saved = JSON.parse(fs.readFileSync(irFile, 'utf8'));
  const ir = saved.ir;
  let real = 0;
  for (const s of ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
  const meta = {
    sample,
    closures: saved.closures || [],
    dropped: saved.dropped || [],
    states: saved.states,
    unresolved: saved.unresolved,
    real,
  };
  let text = '';
  let err = null;
  try { text = renderLua(ir, meta); } catch (e) { err = e.message; }
  const outPath = path.join(RES, `out_${sample}.luau`);
  if (!err) fs.writeFileSync(outPath, text);
  const lines = text ? text.split('\n').length : 0;
  const symbolic = text ? (text.match(/<symbolic/g) || []).length : 0;
  let compile = 'n/a';
  if (!err) {
    const cc = spawnSync(path.join(LP, 'bin', 'luau-compile'), ['--binary', outPath], { timeout: 300000, maxBuffer: 256 * 1024 * 1024 });
    compile = cc.status === 0 && !cc.error ? 'OK' : 'FAIL';
    if (compile === 'FAIL') compile += ' :: ' + String(cc.stderr || '').toString('latin1').slice(0, 220);
  }
  rows.push({ sample, lines, real, ir: ir.length, symbolic, compile, err, bytes: text.length, outPath });
}
for (const r of rows) {
  if (r.skip) { console.log(`${r.sample}: skipped (${r.skip})`); continue; }
  if (r.err) { console.log(`${r.sample}: RENDER ERROR ${r.err}`); continue; }
  console.log(`${r.sample}: lines=${r.lines} ir=${r.ir} real=${r.real} leftoverSym=${r.symbolic} compile=${r.compile}`);
}
