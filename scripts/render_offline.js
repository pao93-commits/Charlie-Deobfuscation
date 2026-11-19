#!/usr/bin/env node
'use strict';
// Offline re-render driver: rebuilds the deobfuscated output from a saved
// workDir/ir.json (written by the pipeline's devirt stage) WITHOUT re-lifting.
// usage: node render_offline.js <workDir> [--save out.luau] [--check]
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { renderLua } = require(LP + '/src/core/emitlua.js');

const workDir = process.argv[2];
const args = process.argv.slice(3);
let outPath = null;
let check = false;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--save') outPath = args[++i];
  if (args[i] === '--check') check = true;
}

const saved = JSON.parse(fs.readFileSync(path.join(workDir, 'ir.json'), 'utf8'));
const ir = saved.ir;
let real = 0;
for (const s of ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
const sample = path.basename(workDir).replace(/^work_/, '').replace(/_lua$/, '');
const meta = {
  sample,
  closures: saved.closures || [],
  dropped: saved.dropped || [],
  states: saved.states,
  unresolved: saved.unresolved,
  real,
};
const text = renderLua(ir, meta);
if (outPath) fs.writeFileSync(outPath, text);
const lines = text.split('\n').length;
const bad = {
  symbolic: (text.match(/<symbolic/g) || []).length,
  objObj: (text.match(/\[object Object\]/g) || []).length,
  scaffolding: (text.match(/\[pattern|\[instr|\[unresolved\]/g) || []).length,
};
let compile = 'skipped';
if (check && outPath) {
  const cc = spawnSync(path.join(LP, 'bin', 'luau-compile'), ['--binary', outPath], { timeout: 120000, maxBuffer: 256 * 1024 * 1024 });
  compile = cc.status === 0 && !cc.error ? 'OK' : 'FAIL ' + (cc.stderr || cc.error ? String(cc.error && cc.error.message || '') : '');
  if (cc.status !== 0) compile += ' :: ' + String(cc.stderr || '').toString('latin1').slice(0, 300);
}
console.log(`ir=${ir.length} outLines=${lines} bytes=${text.length} leftover<symbolic>=${bad.symbolic} [objectObject]=${bad.objObj} scaffolding=${bad.scaffolding} compile=${compile}`);
if (!outPath) console.log(text.split('\n').slice(0, 70).join('\n'));
