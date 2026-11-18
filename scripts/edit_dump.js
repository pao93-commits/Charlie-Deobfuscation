#!/usr/bin/env node
'use strict';
// Dump all instrumentation edits for a sample and validate insertion points.
// usage: node edit_dump.js <sample.lua> [versionProfile]
const fs = require('fs');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { instrument } = require(LP + '/src/core/instrument.js');
const { detect, resolveProfile, VERSION_IDS } = require(LP + '/src/core/detect.js');
const profiles = require(LP + '/src/core/profile.js');
for (const v of Object.values(VERSION_IDS)) { try { profiles.register(require(LP + '/src/versions/' + v + '.js')); } catch (e) { console.log('reg fail', v, e.message); } }

const input = process.argv[2];
const src = fs.readFileSync(input, 'latin1');
const det = detect(src);
let pid = null;
try { pid = resolveProfile(det); } catch (e) {}
const profile = pid ? profiles.get(pid) : { dispatch: { whileTrue: true, repeatFalse: true } };
console.log('profile:', pid, 'detection:', JSON.stringify(det).slice(0, 120));
const inst = instrument(src, profile, { tag: 'diag' });
console.log('ok:', inst.ok, 'patched bytes:', inst.patched.length);
if (!inst.ok) { console.log('error:', inst.error); process.exit(1); }

// re-derive edits by hooking applyEdits — easier: instrument.js stores sites; instead
// re-run instrumentation with a monkey-patched applyEdits
const astmod = require(LP + '/src/core/ast.js');
const origApply = astmod.applyEdits;
let edits = [];
astmod.applyEdits = function (s, e) { edits = e; return origApply(s, e); };
// instrument requires ast.js via destructuring at load time — patch won't propagate.
// fallback: recompute by diffing. Use a char-level diff to find inserted regions.

// Simple diff: find all inserted regions by matching common prefix/suffix per position.
// Instead do: walk patched, track original cursor; report mismatches (insertions).
let oi = 0, pi = 0, regions = [];
const orig = src;
// Use a fast heuristic: instrument only INSERTS (len 0). Compare with a merge-based diff.
// Greedy align: at each mismatch, find next occurrence of orig[oi] in patched within 4000 chars.
oi = 0; pi = 0;
while (oi < orig.length && pi < inst.length) {
  if (orig[oi] === inst[pi]) { oi++; pi++; continue; }
  // insertion: find how many chars were inserted before next match
  let ahead = inst.indexOf(orig.slice(oi, oi + 24), pi);
  if (ahead < 0 || ahead - pi > 8000) { ahead = pi + 1; } // fallback: single char insert
  regions.push({ pos: oi, patchedPos: pi, text: inst.slice(pi, ahead) });
  pi = ahead;
}
console.log('insertion regions:', regions.length);
for (const r of regions) {
  const before = orig.slice(Math.max(0, r.pos - 40), r.pos);
  const after = orig.slice(r.pos, r.pos + 40);
  const text = r.text.replace(/\n/g, '\\n');
  console.log(`@orig${r.pos} len=${r.text.length} ...${JSON.stringify(before)} + ${JSON.stringify(text.slice(0, 160))} + ${JSON.stringify(after)}`);
}
