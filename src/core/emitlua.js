'use strict';
// emitlua.js -- REAL-code emitter for lifted devirt IR.
//
// Converts the per-VM-instruction IR stream into valid, runnable Luau source
// that resembles the original payload:
//   * every convertible statement becomes a real Lua statement (assignment,
//     table write, call, return) -- never pseudo-code scaffolding
//   * symbolic markers <symbolic sN(kind:info)> are unwrapped: the info text
//     is genuine Lua expression text recovered from the handler AST
//   * runs of repeated VM instructions (unrolled loop bodies) are re-rolled
//     into genuine numeric for-loops when the varying values are arithmetic
//   * VM register/state writes are mechanics: omitted (counted in header)
//   * truly unrenderable values become comments; nothing is invented
// The output always parses (the pipeline validates with luau-compile).

const MAX_LINES = 120000;

// ---------------------------------------------------------------------------
// value fragment helpers
// ---------------------------------------------------------------------------

function stripPrefix(v) {
  return (typeof v === 'string' && v.startsWith('\x01X:')) ? v.slice(3) : v;
}

// AST op tokens leak into symbolic info text (compound-assign fallbacks and a
// missing CompareNe entry in exprText's map). Translate them to Lua ops.
const OP_TOKENS = {
  FloorDiv: '//', Concat: '..',
  CompareEq: '==', CompareNotEq: '~=', CompareNe: '~=',
  CompareLt: '<', CompareLe: '<=', CompareGt: '>', CompareGe: '>=',
  Add: '+', Sub: '-', Mul: '*', Div: '/', Mod: '%', Pow: '^',
};
function fixOps(text) {
  return String(text).replace(
    /\b(FloorDiv|CompareNotEq|CompareEq|CompareNe|CompareLt|CompareLe|CompareGt|CompareGe|Concat|Add|Sub|Mul|Div|Mod|Pow)\b/g,
    (m) => OP_TOKENS[m]);
}

const LUA_KEYWORDS = new Set([
  'and', 'or', 'not', 'nil', 'true', 'false', 'local', 'function', 'end', 'if',
  'then', 'else', 'elseif', 'do', 'while', 'repeat', 'until', 'for', 'in',
  'return', 'break', 'continue',
]);
const BUILTIN_ROOTS = new Set([
  'bit32', 'buffer', 'math', 'string', 'table', 'os', 'coroutine', 'task',
  'utf8', 'game', 'workspace', 'script', 'Enum', 'Instance', 'CFrame',
  'Vector2', 'Vector3', 'Color3', 'Random', 'DateTime', 'Number', 'Ray',
  'Region3', 'TweenInfo', 'PhysicalProperties', 'Faces', 'Axes', 'Vector2int16',
  'print', 'warn', 'error', 'assert', 'pcall', 'xpcall', 'type', 'typeof',
  'tostring', 'tonumber', 'rawget', 'rawset', 'rawequal', 'rawlen',
  'setmetatable', 'getmetatable', 'select', 'unpack', 'next', 'pairs', 'ipairs',
  'wait', 'spawn', 'delay', 'tick', 'time', 'require', 'collectgarbage', '_G',
  '_VERSION', 'shared', 'self', 'getfenv', 'setfenv', 'newproxy',
]);

// balanced brackets/quotes check for candidate expression text
function balanced(s) {
  let sq = false, dq = false;
  const st = [];
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (sq) { if (c === "'") sq = false; continue; }
    if (dq) { if (c === '\\') { i++; continue; } if (c === '"') dq = false; continue; }
    if (c === "'") { sq = true; continue; }
    if (c === '"') { dq = true; continue; }
    if (c === '(' || c === '[' || c === '{') st.push(c);
    else if (c === ')' || c === ']' || c === '}') {
      const open = st.pop();
      if ((c === ')' && open !== '(') || (c === ']' && open !== '[') || (c === '}' && open !== '{')) return false;
    }
  }
  return !sq && !dq && st.length === 0;
}

// a right-hand-side expression we can legally emit
function validExpr(e) {
  if (typeof e !== 'string' || e.length === 0 || e.length > 400) return false;
  if (/\x01/.test(e)) return false;
  if (/(\[object Object\]|<value>|<function>|<expr>|<symbolic|\.\.\.|\?\?)/.test(e)) return false;
  if (e.includes('\n') || e.includes('\r') || e.includes('\t')) return false;
  const noCmp = e.replace(/<=|>=|==|~=/g, '');
  if (/[<>]/.test(noCmp)) return false;
  if (!balanced(e)) return false;
  if (!/[A-Za-z0-9_"'({\-]/.test(e[0])) return false;
  return true;
}

// a bracket key we can legally emit: number, quoted string, identifier, or
// parenthesized/bracketed expression
function validKey(k) {
  if (typeof k !== 'string' || k.length === 0 || k.length > 200) return false;
  if (/^\d+$/.test(k)) return true;
  if (/^"(?:[^"\\]|\\.)*"$/.test(k)) return true;
  return validExpr(k);
}

// assignment target: `name` or `name[key]` (one level, key numeric/string/ident)
function validTarget(t) {
  const m = /^([A-Za-z_][A-Za-z0-9_]*)(\[([^\[\]]*)\])?$/.exec(t);
  if (!m) return null;
  if (m[2] !== undefined && !validKey(m[3])) return null;
  return { base: m[1], key: m[2] !== undefined ? m[3] : null };
}

// plain dotted identifier (also valid as a call target)
function plainName(e) {
  return /^[A-Za-z_][A-Za-z0-9_.]*$/.test(e) && !/\.$/.test(e);
}

function wrapExpr(info) {
  return plainName(info) ? info : '(' + info + ')';
}

// wrap in parens once (skip when already a balanced parenthesized expr)
function parenExpr(x) {
  if (x.startsWith('(') && x.endsWith(')') && balanced(x.slice(1, -1))) return x;
  return '(' + x + ')';
}

// ---------------------------------------------------------------------------
// <symbolic sN(kind:info)> parsing
// ---------------------------------------------------------------------------

function parseSymFrag(p) {
  if (typeof p !== 'string') return null;
  const m = /^s\d+\(([A-Za-z]+):(.*)\)$/.exec(p);
  if (!m) return null;
  if (!balanced('(' + m[2] + ')')) return null;
  return { kind: m[1], info: m[2] };
}

// ---------------------------------------------------------------------------
// number extraction / shape signatures (sequence parameterization)
// ---------------------------------------------------------------------------

// Extract top-level numeric literals (skipping identifier chars, string
// literals, and table-name digits like __tx1). Returns [{at, len, val}].
function scanNumbers(text) {
  const out = [];
  let sq = false, dq = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (sq) { if (c === "'") sq = false; continue; }
    if (dq) { if (c === '\\') { i++; continue; } if (c === '"') dq = false; continue; }
    if (c === "'") { sq = true; continue; }
    if (c === '"') { dq = true; continue; }
    if (c === '-' || c === '.') continue;
    if (c >= '0' && c <= '9') {
      const prev = i > 0 ? text[i - 1] : '';
      if (/[A-Za-z0-9_]/.test(prev)) continue; // part of a name (e.g. __tx1)
      let j = i;
      while (j < text.length && text[j] >= '0' && text[j] <= '9') j++;
      const next = j < text.length ? text[j] : '';
      if (/[A-Za-z0-9_]/.test(next)) { i = j - 1; continue; } // name fragment
      out.push({ at: i, len: j - i, val: Number(text.slice(i, j)) });
      i = j - 1;
    }
  }
  return out;
}

// shape signature: numbers -> #, strings kept quoted, sN ids -> sN
function shapeOf(text) {
  const t = String(text).replace(/s\d+\(/g, 'sN(');
  let out = '';
  let sq = false, dq = false;
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    if (sq) { if (c === "'") { sq = false; out += c; } continue; }
    if (dq) { if (c === '\\') { out += c; i++; continue; } if (c === '"') { dq = false; out += c; } continue; }
    if (c === "'") { sq = true; out += c; continue; }
    if (c === '"') { dq = true; out += c; continue; }
    if (c >= '0' && c <= '9') {
      const prev = i > 0 ? t[i - 1] : '';
      if (/[A-Za-z0-9_]/.test(prev)) { out += c; continue; }
      let j = i;
      while (j < t.length && t[j] >= '0' && t[j] <= '9') j++;
      const next = j < t.length ? t[j] : '';
      if (/[A-Za-z0-9_]/.test(next)) { out += t.slice(i, j); i = j - 1; continue; }
      out += '#';
      i = j - 1;
      continue;
    }
    out += c;
  }
  return out;
}

function seqExpr(base, step, loopVar) {
  if (step === 0) return String(base);
  const t = step === 1 ? loopVar : step === -1 ? `(-${loopVar})` : `(${loopVar} * ${step})`;
  if (base === 0) return step === 1 ? `(${loopVar})` : `(${t})`;
  return `(${base} + ${t})`;
}

// ---------------------------------------------------------------------------
// statement conversion: raw IR -> {kind:'stmt'|'comment'|'drop', text, vm}
// ---------------------------------------------------------------------------

function convertStatement(s) {
  if (!s || typeof s !== 'object') return { kind: 'drop', text: '' };
  const vm = s.__st;
  switch (s.op) {
    case 'Set': return convSet(s, vm);
    case 'Call': return convCall(s, vm);
    case 'Return': return convReturn(s, vm);
    case 'SetIndex': return convSetIndex(s, vm);
    case 'GenericFor': return {
      kind: 'comment',
      text: `for-in loop over ${(s.exprs || []).join(', ')} -- iterator not concretized`,
      vm,
    };
    case 'Unresolved': return convUnresolved(s.text, vm);
    default: return { kind: 'comment', text: `unhandled IR op ${s.op}`, vm };
  }
}

function convSet(s, vm) {
  const target = validTarget(String(s.target || ''));
  const value = normFrag(stripPrefix(s.value));
  if (!target) return { kind: 'comment', text: `write ${clean(String(s.target))} = ${clean(value)}`, vm };
  if (!validExpr(value)) return { kind: 'comment', text: `${s.target} = ${clean(value)} -- symbolic value`, vm };
  const decl = s.declare ? 'local ' : '';
  const lhs = target.key !== null ? `${target.base}[${target.key}]` : target.base;
  return { kind: 'stmt', text: `${decl}${lhs} = ${value}`, vm, plain: target.key === null };
}

// fmtVal(null) renders the string "null" -- in Lua that is `nil`
function normFrag(t) {
  return t === 'null' ? 'nil' : t;
}

function convCall(s, vm) {
  const fn = String(s.fn || '');
  if (!plainName(fn)) return { kind: 'comment', text: `call ${clean(fn)}(...)`, vm };
  const args = [];
  for (const a of s.args || []) {
    const t = stripPrefix(a);
    args.push(validExpr(t) ? t : '_ua');
  }
  return { kind: 'stmt', text: `${fn}(${args.join(', ')})`, vm };
}

function convReturn(s, vm) {
  const vals = [];
  for (const v of s.values || []) {
    const t = normFrag(stripPrefix(v));
    if (validExpr(t)) vals.push(t);
  }
  if (!vals.length) return { kind: 'comment', text: `return ${clean((s.values || []).join(', '))} -- symbolic`, vm };
  return { kind: 'stmt', text: `return ${vals.join(', ')}`, vm, isReturn: true };
}

function convSetIndex(s, vm) {
  const o = pieceAsExpr(s.obj, 'obj');
  const k = pieceAsKey(s.key);
  const v = pieceAsExpr(s.value, 'val');
  if (o && k && v) return { kind: 'stmt', text: `${o}[${k}] = ${v}`, vm };
  return { kind: 'comment', text: `${clean(String(s.obj))}[${clean(String(s.key))}] = ${clean(String(s.value))} -- symbolic index write`, vm };
}

// a SetIndex piece (Sym toString like `s4689(upval:q)`) -> expr text or null
function pieceAsExpr(p, pos) {
  if (typeof p !== 'string') return null;
  if (p === 'nil') return 'nil';
  if (p === 'true' || p === 'false') return p;
  if (/^-?\d+(\.\d+)?$/.test(p)) return pos === 'obj' ? null : p; // numbers cannot be indexed
  if (/^"(?:[^"\\]|\\.)*"$/.test(p)) return pos === 'obj' ? null : p;
  const f = parseSymFrag(p);
  if (!f) return null;
  const info = fixOps(f.info);
  switch (f.kind) {
    case 'upval': case 'global': case 'index': case 'unary':
      return validExpr(info) ? wrapExpr(info) : null;
    case 'builtin':
      return plainName(info) ? info : null;
    case 'binop': case 'cmp':
      return validExpr('(' + info + ')') ? parenExpr(info) : null;
    case 'nilindex':
      return /^__tx?\d+\[/.test(info) && validExpr(info) ? info : null;
    case 'vmcall': return /^\d+$/.test(f.info) ? `luraph_closure_${f.info}` : null;
    case 'call': return validExpr(info) ? wrapExpr(info) : null;
    default: return null;
  }
}

function pieceAsKey(p) {
  if (typeof p !== 'string') return null;
  if (/^-?\d+$/.test(p)) return p;
  if (/^"(?:[^"\\]|\\.)*"$/.test(p)) return p;
  const f = parseSymFrag(p);
  if (!f) return null;
  const info = fixOps(f.info);
  if (f.kind === 'builtin' || f.kind === 'upval' || f.kind === 'global') return plainName(info) ? info : null;
  if (f.kind === 'index' || f.kind === 'binop' || f.kind === 'unary') return validKey(info) ? info : null;
  if (f.kind === 'nilindex') {
    const m = /^__tx?\d+\[(.+)\]$/.exec(info);
    if (m) return m[1];
    return /^-?\d+$/.test(info) || /^"(?:[^"\\]|\\.)*"$/.test(info) ? info : null;
  }
  return null;
}

function clean(t) {
  return fixOps(stripSymRefs(String(t)))
    .replace(/\x01X:/g, '')
    .replace(/\[object Object\]/g, '<?>')
    .replace(/<symbolic /g, '<')
    .replace(/\s+/g, ' ')
    .slice(0, 150);
}

// unwrap sN(kind:info) references inside arbitrary comment text: the info is
// genuine expression text, so show it instead of the wrapper
function stripSymRefs(t) {
  const re = /s\d+\(([A-Za-z]+):/g;
  let out = '';
  let last = 0;
  let m;
  while ((m = re.exec(t))) {
    const openAt = m.index + m[0].indexOf('('); // position of the '(' after sN
    let depth = 0;
    let j = openAt;
    for (; j < t.length; j++) {
      if (t[j] === '(') depth++;
      else if (t[j] === ')') {
        depth--;
        if (depth === 0) break;
      }
    }
    if (j >= t.length) break;
    out += t.slice(last, m.index) + t.slice(openAt + 1, j);
    last = j + 1;
    re.lastIndex = last;
  }
  out += t.slice(last);
  return out;
}

// rewrite JSON-style \uXXXX escapes inside double-quoted literals to the
// Luau \u{XXXX} form (Luau has no bare \u escape)
function fixLuaStrings(line) {
  let out = '';
  let dq = false;
  for (let i = 0; i < line.length; i++) {
    const c = line[i];
    if (dq) {
      if (c === '\\') {
        const rest = line.slice(i + 1);
        const m = /^u([0-9a-fA-F]{4})/.exec(rest);
        if (m) {
          out += '\\u{' + m[1] + '}';
          i += 5;
          continue;
        }
        out += c;
        if (i + 1 < line.length) { out += line[i + 1]; i++; }
        continue;
      }
      if (c === '"') dq = false;
      out += c;
      continue;
    }
    if (c === '"') dq = true;
    out += c;
  }
  return out;
}

// ---------------------------------------------------------------------------
// Unresolved text conversion
// ---------------------------------------------------------------------------

function convUnresolved(text, vm) {
  const t = String(text || '');

  // VM register/state writes: mechanics, omitted from payload code
  if (/\(vm register\/state\)\s*$/.test(t)) return { kind: 'drop', text: '', vm };

  // assignment: `set TARGET = VALUE`
  const m = /^set (.+?) = (.*)$/.exec(t);
  if (m) {
    const target = m[1].trim();
    const value = m[2].trim();
    const tv = validTarget(target);
    if (tv) {
      if (tv.key !== null) {
        // `set __tx1[<symbolic key>] = <symbolic>` / `set U[4] = <symbolic>`
        const v = stripPrefix(value);
        if (validExpr(v)) return { kind: 'stmt', text: `${tv.base}[${tv.key}] = ${v}`, vm };
        return { kind: 'comment', text: `${target} = ${clean(value)} -- symbolic value`, vm };
      }
      const sym = parseUnresolvedValue(value);
      if (sym) return symToStmt(sym, target, vm);
      const v = stripPrefix(value);
      if (validExpr(v)) return { kind: 'stmt', text: `${target} = ${v}`, vm };
    }
  }

  // statement-level call: `call FN(<symbolic args>)` / `call FN(...)`
  if (t.startsWith('call ')) {
    const rest = t.slice(5);
    const at = rest.lastIndexOf('(');
    if (at > 0 && rest.endsWith(')')) {
      const fn = rest.slice(0, at);
      const argPart = rest.slice(at + 1, rest.length - 1);
      if (plainName(fn) || validExpr(fn)) {
        const inner = stripPrefix(argPart);
        if (argPart === '' || argPart === '...' || argPart === '<symbolic args>' || !validExpr(inner)) {
          return { kind: 'stmt', text: `${wrapExpr(fn)}(_ua)`, vm };
        }
        return { kind: 'stmt', text: `${wrapExpr(fn)}(${inner})`, vm };
      }
      return { kind: 'comment', text: `call ${clean(fn)}(${clean(argPart)}) -- symbolic call`, vm };
    }
  }

  return { kind: 'comment', text: `${clean(t)} -- unresolved`, vm };
}

// parse the RHS of `set X = <symbolic ...>` into { kind, info } or null
function parseUnresolvedValue(value) {
  if (!value.startsWith('<symbolic')) return null;
  let inner = value.slice('<symbolic'.length);
  if (inner.startsWith(' ')) inner = inner.slice(1);
  if (!inner.endsWith('>')) return null;
  inner = inner.slice(0, -1);
  if (inner === '<value>' || inner === '<function>' || inner === '' || inner === '[object Object]') {
    return { kind: 'opaque', info: inner };
  }
  const f = parseSymFrag(inner);
  if (f) return f;
  // bare fmtVal text (no sN wrapper): table refs, closure refs, junk
  if (/^__tx?\d+$/.test(inner)) return { kind: 'tableref', info: inner };
  if (/^luraph_closure_\d+$/.test(inner)) return { kind: 'vmclosure', info: inner.slice('luraph_closure_'.length) };
  return { kind: 'opaque', info: inner };
}

function symToStmt(sym, target, vm) {
  const info = fixOps(sym.info || '');
  switch (sym.kind) {
    case 'binop': case 'cmp': case 'unary':
      if (validExpr('(' + info + ')')) return { kind: 'stmt', text: `${target} = ${parenExpr(info)}`, vm };
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- symbolic ${sym.kind}`, vm };
    case 'upval': case 'global':
      if (plainName(info)) return { kind: 'stmt', text: `${target} = ${info}`, vm };
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- symbolic`, vm };
    case 'builtin':
      if (plainName(info)) return { kind: 'stmt', text: `${target} = ${info}`, vm };
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- builtin ref`, vm };
    case 'index':
      if (validExpr(info)) return { kind: 'stmt', text: `${target} = ${wrapExpr(info)}`, vm };
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- symbolic index`, vm };
    case 'nilindex':
      if (/^__tx?\d+\[/.test(info) && validExpr(info)) return { kind: 'stmt', text: `${target} = ${info}`, vm };
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- nil-index`, vm };
    case 'call': {
      if (info === 'nil' || !validExpr(info)) {
        return { kind: 'comment', text: `${target} = call of ${clean(sym.info)} -- arguments symbolic`, vm };
      }
      return { kind: 'stmt', text: `${target} = ${wrapExpr(info)}(_ua)`, vm };
    }
    case 'vmcall':
      if (/^\d+$/.test(sym.info)) return { kind: 'stmt', text: `${target} = luraph_closure_${sym.info}`, vm };
      return { kind: 'comment', text: `${target} = VM closure ${clean(sym.info)}`, vm };
    case 'tableref':
      return { kind: 'stmt', text: `${target} = ${sym.info}`, vm };
    case 'vmclosure':
      return { kind: 'stmt', text: `${target} = luraph_closure_${sym.info}`, vm };
    default:
      return { kind: 'comment', text: `${target} = ${clean(sym.info)} -- symbolic (${sym.kind})`, vm };
  }
}

// ---------------------------------------------------------------------------
// dead-store elimination: drop assignments overwritten before any read
// ---------------------------------------------------------------------------

function identsOf(text) {
  const out = [];
  let sq = false, dq = false;
  let cur = '';
  const flush = () => { if (cur) out.push(cur); cur = ''; };
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (sq) { if (c === "'") sq = false; continue; }
    if (dq) { if (c === '\\') { i++; continue; } if (c === '"') dq = false; continue; }
    if (c === "'") { sq = true; flush(); continue; }
    if (c === '"') { dq = true; flush(); continue; }
    if (/[A-Za-z0-9_]/.test(c)) cur += c;
    else flush();
  }
  flush();
  return out;
}

// Backward liveness pass over one closure section's items. An assignment is
// dead when its target is not read before the next reassignment (and the RHS
// has no call side effects). `return` and table writes count as reads.
function dceBackward(items) {
  const live = new Set();
  const kept = [];
  let dropped = 0;
  for (let i = items.length - 1; i >= 0; i--) {
    const it = items[i];
    if (it.kind !== 'stmt') { kept.push(it); continue; }
    const t = it.text;
    if (it.isReturn) {
      for (const id of identsOf(t)) live.add(id);
      kept.push(it);
      continue;
    }
    const pm = /^(?:local )?([A-Za-z_][A-Za-z0-9_]*) = (.*)$/.exec(t);
    if (pm) {
      const name = pm[1];
      const rhs = pm[2];
      const hasCall = /\b[A-Za-z_]\w*\s*\(/.test(rhs) || rhs.includes('_ua');
      // Only literal re-initializations and bare copies are safe to drop when
      // dead: computed values may feed symbolic (comment-hidden) reads, so
      // they are always kept to preserve recovered payload semantics.
      const simple = /^-?\d+(\.\d+)?$/.test(rhs) || rhs === 'nil' || rhs === 'true' ||
        rhs === 'false' || /^\{\}$/.test(rhs) || /^"(?:[^"\\]|\\.)*"$/.test(rhs) ||
        /^[A-Za-z_][A-Za-z0-9_.]*$/.test(rhs);
      if (!live.has(name) && !hasCall && simple) { dropped++; continue; } // dead re-init
      live.delete(name);
      for (const id of identsOf(rhs)) live.add(id);
      kept.push(it);
      continue;
    }
    // bracket write or other statement: the base object is read
    const bm = /^([A-Za-z_][A-Za-z0-9_]*)\[/.exec(t);
    if (bm) live.add(bm[1]);
    for (const id of identsOf(t)) live.add(id);
    kept.push(it);
  }
  kept.reverse();
  return { items: kept, dropped };
}

// ---------------------------------------------------------------------------
// grouping + loop re-rolling
// ---------------------------------------------------------------------------

function groupByInstr(items) {
  const groups = [];
  let cur = null;
  for (const it of items) {
    if (it.kind === 'drop') continue;
    const st = it.vm === undefined || it.vm === null ? -1 : it.vm;
    if (!cur || cur.st !== st) { cur = { st, items: [] }; groups.push(cur); }
    cur.items.push(it);
  }
  const out = [];
  for (const g of groups) {
    if (!g.items.length) continue;
    g.sig = g.items.map(it => (it.kind === 'stmt' ? 'S:' : 'C:') + shapeOf(it.text)).join('\n');
    out.push(g);
  }
  return out;
}

// candidate periods at i: distances to the next occurrences of the same sig
function candidatePeriods(groups, i, maxP) {
  const out = [];
  const sig = groups[i].sig;
  for (let j = i + 1; j < groups.length && j <= i + maxP; j++) {
    if (groups[j].sig === sig) out.push(j - i);
  }
  return out;
}

// parameterize one slot (list of item texts across repeats) or return null
function paramSlot(texts, loopVar) {
  const shapes = texts.map(t => shapeOf(t));
  const sig = shapes[0];
  for (const s of shapes) if (s !== sig) return null;
  const nums = texts.map(t => scanNumbers(t));
  const k = nums[0].length;
  for (const n of nums) if (n.length !== k) return null;
  const params = [];
  for (let p = 0; p < k; p++) {
    const vals = nums.map(n => n[p].val);
    let allSame = true;
    for (const v of vals) if (v !== vals[0]) { allSame = false; break; }
    if (allSame) { params.push(null); continue; }
    const step = vals[1] - vals[0];
    let prog = true;
    for (let r = 2; r < vals.length; r++) if (vals[r] - vals[r - 1] !== step) { prog = false; break; }
    if (!prog) return null;
    params.push({ base: vals[0], step });
  }
  if (!params.some(Boolean)) return texts[0];
  const t0 = texts[0];
  const ns = nums[0];
  let out = '';
  let pos = 0;
  for (let p = 0; p < ns.length; p++) {
    out += t0.slice(pos, ns[p].at);
    out += params[p] ? seqExpr(params[p].base, params[p].step, loopVar) : String(ns[p].val);
    pos = ns[p].at + ns[p].len;
  }
  out += t0.slice(pos);
  return out;
}

// try to re-roll a repeated unit sequence starting at i; null if none.
// units: [{sig, items:[...]}] -- group-level (groups) or item-level (single
// items wrapped) re-rolling share this code path.
function tryReroll(units, i, loopVar, maxP) {
  for (const p of candidatePeriods(units, i, maxP)) {
    if (i + 2 * p > units.length) continue;
    // count repeats with matching shapes
    let r = 1;
    while (true) {
      const next = i + r * p;
      if (next + p > units.length) break;
      let ok = true;
      for (let k = 0; k < p; k++) {
        if (units[next + k].sig !== units[i + k].sig) { ok = false; break; }
      }
      if (!ok) break;
      r++;
    }
    if (r < 2) continue;
    // parameterize per slot: item j of unit i+k across all repeats
    const slots = [];
    let feasible = true;
    for (let k = 0; k < p && feasible; k++) {
      const pat = units[i + k].items;
      for (let itemIdx = 0; itemIdx < pat.length && feasible; itemIdx++) {
        const kind = pat[itemIdx].kind;
        const texts = [];
        for (let q = 0; q < r; q++) {
          const u = units[i + q * p + k];
          const it = u.items[itemIdx];
          if (!it || it.kind !== kind) { feasible = false; break; }
          texts.push(it.text);
        }
        if (!feasible) break;
        const res = paramSlot(texts, loopVar);
        if (res === null) { feasible = false; break; }
        slots.push({ kind, text: res });
      }
    }
    if (!feasible) continue;
    return { p, r, slots, total: p * r };
  }
  return null;
}

// ---------------------------------------------------------------------------
// main renderer
// ---------------------------------------------------------------------------

function renderLua(ir, meta = {}) {
  const closures = Array.isArray(meta.closures) && meta.closures.length ? meta.closures : [{ vmIndex: 0, count: ir.length }];
  const lines = [];

  lines.push('-- Deobfuscated by Luraph-Deob (devirtualized)');
  if (meta.sample) lines.push(`-- source: ${meta.sample}`);
  lines.push(`-- recovered: ${meta.real || 0} concrete statements over ${meta.states || '?'} VM instructions (${closures.length} closure(s))`);
  if (meta.dropped && meta.dropped.length) {
    lines.push(`-- dropped closures (state not concretized): ${meta.dropped.map(d => '#' + d.vmIndex).join(', ')}`);
  }
  lines.push('');

  // convert every statement once, then split into closure sections
  const conv = ir.map(convertStatement);
  let droppedMech = 0;
  const sections = [];
  let off = 0;
  for (const c of closures) {
    const slice = conv.slice(off, off + (c.count || 0));
    off += (c.count || 0);
    const items = [];
    for (const it of slice) {
      if (!it) continue;
      if (it.kind === 'drop') { droppedMech++; continue; }
      items.push(it);
    }
    sections.push({ vmIndex: c.vmIndex, count: c.count, items });
  }
  if (off < conv.length && sections.length) {
    for (; off < conv.length; off++) {
      const it = conv[off];
      if (it && it.kind !== 'drop') sections[sections.length - 1].items.push(it);
    }
  }

  // pick a loop variable name that no handler local uses
  const used = new Set();
  for (const it of conv) if (it && it.kind === 'stmt') for (const id of identsOf(it.text)) used.add(id);
  let loopVar = '_i';
  while (used.has(loopVar)) loopVar += 'i';

  let scratchDropped = 0;
  for (const sec of sections) {
    const red = dceBackward(sec.items);
    sec.items = red.items;
    scratchDropped += red.dropped;
    sec.groups = groupByInstr(sec.items);
  }

  lines.push('-- notes:');
  lines.push('--   single-letter names are the original handler locals, kept as recovered');
  lines.push(`--   ${droppedMech} VM register/state writes omitted (VM mechanics, not payload code)`);
  if (scratchDropped) lines.push(`--   ${scratchDropped} dead/scratch assignments omitted (overwritten before any read)`);
  lines.push('--   _ua = placeholder for call arguments the dump did not concretize');
  lines.push('--   comments marked "symbolic" are values the dump did not concretize');
  lines.push('');

  let truncated = false;
  for (const sec of sections) {
    if (lines.length > MAX_LINES) { truncated = true; break; }
    lines.push(`-- ======== VM closure #${sec.vmIndex} (${sec.count || 0} instruction(s)) ========`);
    if (!sec.groups.length) {
      lines.push('-- (no statements recovered from this closure)');
      lines.push('');
      continue;
    }
    lines.push('do');
    const body = [];
    const declared = new Set();
    emitGroups(sec.groups, 0, body, loopVar, declared);
    // returns that are not the last statement of the do-block need wrapping
    for (let i = 0; i < body.length; i++) {
      if (body[i].startsWith('return ') && i < body.length - 1) body[i] = 'do ' + body[i] + ' end';
    }
    lines.push(...body);
    lines.push('end');
    lines.push('');
  }

  if (truncated) lines.push('-- [output truncated at ' + MAX_LINES + ' lines]');
  // Luau string literals: JSON-style \uXXXX escapes are malformed Luau; rewrite
  // them to the \u{XXXX} form inside double-quoted literals.
  for (let i = 0; i < lines.length; i++) lines[i] = fixLuaStrings(lines[i]);
  // Lua ambiguity guard: a line starting with `(` after a statement-ending line
  // (value, `)`, identifier...) is parsed as a call/index of the previous
  // value. A trailing `;` on the previous statement is always legal and
  // removes the ambiguity. Block openers (do/then/else/repeat) are skipped --
  // after them a `(` line is unambiguous and `;` would be invalid Luau there.
  for (let i = 1; i < lines.length; i++) {
    if (lines[i].startsWith('(')) {
      let j = i - 1;
      while (j >= 0 && (lines[j].trim() === '' || lines[j].trim().startsWith('--'))) j--;
      if (j >= 0 && !/\b(do|then|else|repeat)\s*$/.test(lines[j])) {
        lines[j] = lines[j].replace(/\s*$/, '') + ';';
      }
    }
  }
  let out = lines.join('\n') + '\n';
  out = addPrelude(out);
  return out;
}

// emit one statement line with per-section `local` handling
function emitStmt(text, declared, out) {
  let t = text;
  const lm = /^local ([A-Za-z_][A-Za-z0-9_]*)(\[)?/.exec(t);
  if (lm) {
    if (lm[2] || declared.has(lm[1])) t = t.slice(6); // 'local '
    else declared.add(lm[1]);
    out.push(t);
    return;
  }
  const pm = /^([A-Za-z_][A-Za-z0-9_]*) = /.exec(t);
  if (pm && !declared.has(pm[1]) && !BUILTIN_ROOTS.has(pm[1])) {
    declared.add(pm[1]);
    out.push('local ' + t);
    return;
  }
  out.push(t);
}

// emit one re-rolled loop (shared by group-level and item-level passes)
function emitReroll(rr, out, loopVar, declared) {
  const bodyLines = [];
  const need = [];
  for (const slot of rr.slots) {
    if (slot.kind !== 'stmt') { bodyLines.push('-- ' + slot.text); continue; }
    let t = slot.text;
    const lm = /^local ([A-Za-z_][A-Za-z0-9_]*) = /.exec(t);
    if (lm) t = t.slice(6);
    const pm = /^([A-Za-z_][A-Za-z0-9_]*) = /.exec(t);
    if (pm && !declared.has(pm[1]) && !BUILTIN_ROOTS.has(pm[1])) need.push(pm[1]);
    bodyLines.push(t.startsWith('return ') ? 'do ' + t + ' end' : t);
  }
  for (const n of need) {
    out.push(`local ${n} = nil`);
    declared.add(n);
  }
  out.push(`-- loop: ${rr.r} repeated pass(es), re-rolled`);
  out.push(`for ${loopVar} = 0, ${rr.r - 1} do`);
  out.push(...bodyLines);
  out.push('end');
}

// emit one group's items, re-rolling repeated runs WITHIN the group (single
// giant states emit hundreds of statements under one __st stamp)
function collapseGroup(g, loopVar, declared, out) {
  const its = g.items;
  if (its.length < 4) {
    for (const it of its) {
      if (it.kind === 'stmt') emitStmt(it.text, declared, out);
      else out.push('-- ' + it.text);
    }
    return;
  }
  const units = its.map(it => ({ sig: (it.kind === 'stmt' ? 'S:' : 'C:') + shapeOf(it.text), items: [it] }));
  let i = 0;
  while (i < units.length) {
    if (out.length > MAX_LINES) { out.push('-- [truncated]'); return; }
    let advanced = false;
    if (units.length - i >= 4) {
      const rr = tryReroll(units, i, loopVar, 64);
      if (rr && rr.total >= 4) {
        emitReroll(rr, out, loopVar, declared);
        i += rr.total;
        advanced = true;
      }
    }
    if (!advanced) {
      const it = units[i].items[0];
      if (it.kind === 'stmt') emitStmt(it.text, declared, out);
      else out.push('-- ' + it.text);
      i++;
    }
  }
}

// emit groups with loop re-rolling from index i
function emitGroups(groups, i, out, loopVar, declared) {
  while (i < groups.length) {
    if (out.length > MAX_LINES) { out.push('-- [truncated]'); return; }
    const rr = tryReroll(groups, i, loopVar, 64);
    if (rr && rr.total >= 4) {
      emitReroll(rr, out, loopVar, declared);
      i += rr.total;
      continue;
    }
    collapseGroup(groups[i], loopVar, declared, out);
    i++;
  }
}

// ---------------------------------------------------------------------------
// prelude: pre-declare referenced-but-undefined names so the file compiles
// ---------------------------------------------------------------------------

const SETTER_RE = /^(?:local )?([A-Za-z_][A-Za-z0-9_]*) *(?:\[([^\]\n]*)\] *)?=/;

function collectNames(outText) {
  const assigned = new Map(); // name -> 'value' | 'table'
  const declaredLocally = new Set();
  const referenced = new Set();
  const tableRefs = new Set();
  const closureRefs = new Set();
  let usesUa = false;

  const lines = outText.split('\n');
  for (const ln of lines) {
    if (ln.startsWith('--') || !ln.trim()) continue;
    const dm = /^local ([A-Za-z_][A-Za-z0-9_]*)/.exec(ln);
    if (dm) declaredLocally.add(dm[1]);
    const sm = SETTER_RE.exec(ln);
    if (sm) {
      const base = sm[1];
      const isTable = sm[2] !== undefined || /= \{\}\s*$/.test(ln);
      const prev = assigned.get(base);
      assigned.set(base, isTable || prev === 'table' ? 'table' : 'value');
    }
    // identifiers referenced (skip string literals; skip `.member` accessors)
    let sq = false, dq = false, cur = '', memberNext = false;
    const toks = [];
    const flush = () => {
      if (cur) {
        if (!memberNext && !/^\d/.test(cur)) toks.push(cur);
        cur = '';
      }
      memberNext = false;
    };
    for (let i = 0; i < ln.length; i++) {
      const c = ln[i];
      if (sq) { if (c === "'") sq = false; continue; }
      if (dq) { if (c === '\\') { i++; continue; } if (c === '"') dq = false; continue; }
      if (c === "'") { sq = true; flush(); continue; }
      if (c === '"') { dq = true; flush(); continue; }
      if (/[A-Za-z0-9_]/.test(c)) { cur += c; continue; }
      if (c === '.') { flush(); memberNext = true; continue; }
      flush();
    }
    flush();
    for (const tk of toks) {
      if (LUA_KEYWORDS.has(tk)) continue;
      if (/^__tx?\d+$/.test(tk)) { tableRefs.add(tk); referenced.add(tk); continue; }
      if (/^luraph_closure_\d+$/.test(tk)) { closureRefs.add(tk); referenced.add(tk); continue; }
      if (tk === '_ua' || tk.startsWith('_i')) continue;
      if (BUILTIN_ROOTS.has(tk)) continue;
      referenced.add(tk);
      if (ln.includes(tk + '[') && !assigned.has(tk)) tableRefs.add(tk);
    }
  }
  return { assigned, declaredLocally, referenced, tableRefs, closureRefs, usesUa };
}

function addPrelude(outText) {
  const { assigned, declaredLocally, referenced, tableRefs, closureRefs, usesUa } = collectNames(outText);
  // names the code writes/reads through brackets or references but never
  // declares with `local` -- declaring them is what makes the file runnable
  const tables = [...new Set([...tableRefs, ...[...assigned].filter(([, k]) => k === 'table').map(([n]) => n)])]
    .filter(t => !declaredLocally.has(t))
    .sort();
  const closures = [...closureRefs].sort();
  const values = [...referenced]
    .filter(n => !assigned.has(n) && !tableRefs.has(n) && !closureRefs.has(n) && !declaredLocally.has(n))
    .sort();
  if (!tables.length && !closures.length && !values.length && !usesUa) return outText;

  const pre = ['-- ====== prelude: names referenced by the recovered code ======'];
  for (const t of tables) pre.push(`local ${t} = {} -- table referenced by recovered code (contents from the VM dump)`);
  for (const c of closures) pre.push(`local ${c} = nil -- VM closure reference (body not recovered)`);
  for (const v of values) pre.push(`local ${v} = nil -- referenced by recovered expressions; value not concretized`);
  if (usesUa) pre.push('local _ua = nil -- placeholder for symbolic call arguments');
  pre.push('');

  const lines = outText.split('\n');
  let at = -1;
  for (let i = 0; i < lines.length; i++) {
    if (lines[i].startsWith('-- ======== VM closure')) { at = i; break; }
  }
  if (at < 0) {
    at = 0;
    while (at < lines.length && (lines[at].startsWith('--') || lines[at].trim() === '')) at++;
  }
  lines.splice(at, 0, ...pre);
  return lines.join('\n');
}

module.exports = { renderLua, convertStatement, validExpr, validTarget, shapeOf, scanNumbers, identsOf };
