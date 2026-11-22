'use strict';
// trace_render.js -- shared behavior-trace -> real Lua statements renderer
// (extracted from pipeline.js so offline tools reuse the exact same output).

function renderTrace(run) {
  const lines = [];
  if (run) {
    for (const t of (run.trace || '').split('\n')) {
      const m = /^--@\d+ ([^|]*)\|(.*)$/.exec(t);
      const stmt = traceStmtToLua(m ? m[2] : t);
      if (stmt) lines.push(stmt);
    }
    for (const s of run.strings || []) {
      lines.push(`print(${JSON.stringify(String(s))})`);
    }
  }
  if (!lines.length) lines.push('do end');
  return lines.join('\n') + '\n';
}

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

module.exports = { renderTrace, traceStmtToLua };
