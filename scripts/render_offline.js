#!/usr/bin/env node
'use strict';
// Offline re-render driver: rebuilds the readable output from a saved
// workDir/ir.json (written by the pipeline's devirt stage) WITHOUT re-lifting.
// usage: node render_offline.js <workDir> [--save out.luau]
const fs = require('fs');
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { renderReadable } = require(LP + '/src/core/readable.js');

const workDir = process.argv[2];
const args = process.argv.slice(3);
let outPath = null;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--save') outPath = args[++i];
}

const saved = JSON.parse(fs.readFileSync(path.join(workDir, 'ir.json'), 'utf8'));
const ir = saved.ir;
let real = 0;
for (const s of ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
const meta = {
  closures: saved.closures || [],
  dropped: saved.dropped || [],
  states: saved.states,
  unresolved: saved.unresolved,
  real,
};
const text = '-- Devirtualized by Luraph-Deob (readable pass)\n' + renderReadable(ir, meta);
if (outPath) fs.writeFileSync(outPath, text);
const lines = text.split('\n').length;
const unresolvedLines = (text.match(/^-- \? /gm) || []).length;
const objObj = (text.match(/\[object Object\]/g) || []).length;
const symbolic = (text.match(/<symbolic/g) || []).length;
console.log(`ir=${ir.length} outLines=${lines} bytes=${text.length} unresolvedLines=${unresolvedLines} [objectObject]=${objObj} leftover<symbolic>=${symbolic}`);
if (!outPath) console.log(text.split('\n').slice(0, 60).join('\n'));
