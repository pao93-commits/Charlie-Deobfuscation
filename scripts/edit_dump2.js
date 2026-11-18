#!/usr/bin/env node
'use strict';
// Dump all instrumentation edits for a sample by hooking ast.applyEdits before load.
// usage: node edit_dump2.js <sample.lua>
const fs = require('fs');
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

// pre-patch ast.js so instrument.js's destructuring captures the hooked fn
const Module = require('module');
const astPath = require.resolve(LP + '/src/core/ast.js');
const astMod = require.cache[astPath] || null;
const origApply = require(LP + '/src/core/ast.js').applyEdits;
let edits = [];
require(LP + '/src/core/ast.js').applyEdits = function (s, e) {
  edits = e.map(x => ({ ...x }));
  return origApply(s, e);
};
// instrument.js holds its own reference; force it to see the patched one by
// clearing the require cache and patching before instrument loads
delete require.cache[require.resolve(LP + '/src/core/instrument.js')];
const { instrument } = require(LP + '/src/core/instrument.js');
const { detect, resolveProfile, VERSION_IDS } = require(LP + '/src/core/detect.js');
const profiles = require(LP + '/src/core/profile.js');
for (const v of Object.values(VERSION_IDS)) { try { profiles.register(require(LP + '/src/versions/' + v + '.js')); } catch (e) {} }

const input = process.argv[2];
const src = fs.readFileSync(input, 'latin1');
const det = detect(src);
let pid = null;
try { pid = resolveProfile(det); } catch (e) {}
const profile = pid ? profiles.get(pid) : { dispatch: { whileTrue: true, repeatFalse: true } };
const inst = instrument(src, profile, { tag: 'diag' });
console.log('ok:', inst.ok, 'patched:', inst.patched.length, 'edits:', edits.length);
if (!inst.ok) { console.log('error:', inst.error); process.exit(1); }
// applyEdits may be called multiple times (chunks); keep the LAST call's edits
for (const e of edits) {
  const before = src.slice(Math.max(0, e.pos - 45), e.pos);
  const after = src.slice(e.pos, e.pos + 45);
  console.log(`@${e.pos} len=${e.len} ...${JSON.stringify(before)} ++ ${JSON.stringify(e.text.slice(0, 110))} ++ ${JSON.stringify(after)}`);
}
