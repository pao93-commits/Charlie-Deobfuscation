#!/usr/bin/env node
'use strict';
// Bisect the instrument edit list to find the edit(s) that break compilation.
// usage: node bisect_instrument.js <sample.lua>
const fs = require('fs');
const { execFileSync } = require('child_process');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { applyEdits } = require(LP + '/src/core/ast.js');
const origApply = applyEdits;
let edits = [];
require(LP + '/src/core/ast.js').applyEdits = function (s, e) {
  edits = e.map(x => ({ ...x }));
  return origApply(s, e);
};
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
console.log('edits:', edits.length);
const BIN = LP + '/bin/luau-compile';

function compiles(text) {
  fs.writeFileSync('/tmp/bisect_src.luau', text);
  try {
    execFileSync(BIN, ['/tmp/bisect_src.luau'], { stdio: ['ignore', 'ignore', 'pipe'] });
    return true;
  } catch (e) { return false; }
}

// sanity: full set broken, empty set fine
const full = origApply(src, edits);
console.log('full compiles:', compiles(full), ' base compiles:', compiles(src));
if (compiles(full)) { console.log('full patch compiles?! no breakage to bisect'); process.exit(0); }

// bisect over prefix length (edits applied in list order via origApply -- it sorts internally)
let lo = 0, hi = edits.length; // [0,lo) OK, [0,hi) broken at hi
while (lo + 1 < hi) {
  const mid = (lo + hi) >> 1;
  const t = origApply(src, edits.slice(0, mid));
  if (compiles(t)) lo = mid; else hi = mid;
}
console.log('first breaking prefix length:', hi, '(edit index', hi - 1, 'is decisive with earlier ones)');
const e = edits[hi - 1];
console.log('decisive edit: pos=' + e.pos + ' len=' + e.len);
console.log('  before: ' + JSON.stringify(src.slice(Math.max(0, e.pos - 60), e.pos)));
console.log('  text  : ' + JSON.stringify(e.text.slice(0, 200)));
console.log('  after : ' + JSON.stringify(src.slice(e.pos, e.pos + 60)));
// save prefix result for inspection
fs.writeFileSync('/tmp/bisect_broken.luau', origApply(src, edits.slice(0, hi)));
fs.writeFileSync('/tmp/bisect_ok.luau', origApply(src, edits.slice(0, lo)));
console.log('saved /tmp/bisect_broken.luau /tmp/bisect_ok.luau');
