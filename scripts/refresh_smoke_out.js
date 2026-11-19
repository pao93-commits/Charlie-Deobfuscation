#!/usr/bin/env node
'use strict';
// One-off: regenerate the two smoke-sample outputs (ne_events, at_trap) in the
// real-code trace format (same rules as pipeline.js renderTrace/traceStmtToLua).
const fs = require('fs');
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';

function traceStmtToLua(d) {
  const t = String(d || '').trim();
  if (!t || t.startsWith('--')) return null;
  const lit = (x) => {
    if (/^".*"$/.test(x)) return x;
    if (/^-?\d+(\.\d+)?$/.test(x)) return x;
    if (/^(true|false|nil)$/.test(x)) return x;
    if (/^[A-Za-z_][A-Za-z0-9_.]*$/.test(x)) return x;
    return null;
  };
  let m = /^Instance\.new\((.+)\)$/.exec(t);
  if (m) { const a = lit(m[1].trim()); return a ? `__o = Instance.new(${a})` : null; }
  m = /^\.([A-Za-z_]\w*) = (.*)$/.exec(t);
  if (m) { const v = lit(m[2].trim()); return v ? `__o.${m[1]} = ${v}` : null; }
  m = /^\.([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' ? `__o.${m[1]}()` : (lit(a) ? `__o.${m[1]}(${a})` : null); }
  m = /^:([A-Za-z_][\w.]*):([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[3].trim() === '<fn>' ? '__cb' : (lit(m[3].trim()) || null); return a ? `__o.${m[1]}:${m[2]}(${a})` : null; }
  m = /^:([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' ? `__o:${m[1]}()` : (lit(a) ? `__o:${m[1]}(${a})` : null); }
  m = /^(print|warn|error)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' || lit(a) ? `${m[1]}(${a})` : null; }
  return null;
}

for (const name of ['sample_ne_events', 'sample_at_trap']) {
  const src = fs.readFileSync(`${RES}/out_${name}.luau`, 'utf8');
  const lines = [];
  for (const ln of src.split('\n')) {
    const m = /^-- \[pid [^\]]*\] (.*)$/.exec(ln.trim());
    if (!m) continue;
    const stmt = traceStmtToLua(m[1]);
    if (stmt) lines.push(stmt);
  }
  const pre = ['local __o = nil', 'local __cb = nil', ''];
  const out = pre.concat(lines.length ? lines : ['do end']).join('\n') + '\n';
  fs.writeFileSync(`${RES}/out_${name}.luau`, out);
  console.log(name, 'lines=' + out.split('\n').length);
}
