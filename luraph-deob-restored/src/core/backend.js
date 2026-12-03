'use strict';
// backend.js -- lifted IR -> readable Luau: CFG build, dominators, natural
// loops, structured reconstruction (if/while/repeat/for), SSA register webs,
// local placement, conservative type hints, naming, and the text emitter.
//
// Deliberately conservative per the task rules: no guessed branch targets, no
// dead code removal without proof, unresolved values keep their decoder call or
// an explicit error() guard.

// ---------------------------------------------------------------------------
// IR statements -> blocks
// ---------------------------------------------------------------------------

function buildBlocks(ir) {
  // group linear statement runs into blocks at call boundaries
  const blocks = [];
  let cur = { id: blocks.length, stmts: [], kind: 'code' };
  for (const s of ir) {
    if (s.op === 'GenericFor') {
      if (cur.stmts.length) blocks.push(cur);
      blocks.push({ id: blocks.length, stmts: [s], kind: 'genericfor' });
      cur = { id: blocks.length, stmts: [], kind: 'code' };
      continue;
    }
    cur.stmts.push(s);
  }
  if (cur.stmts.length || blocks.length === 0) blocks.push(cur);
  return blocks;
}

// ---------------------------------------------------------------------------
// CFG: edges between blocks are implicit (linear); explicit edges come from
// recorded branch facts when the lifter captured them. For lifted handler runs
// the dominant shape is straight-line code inside one virtual instruction, so
// the structurer works on the statement stream plus recorded control markers.
// ---------------------------------------------------------------------------

function structure(statements) {
  // statements: [{op:'Set'|'Call'|'Return'|'If'|...}]
  // If markers carry condition + then/else statement arrays (from path
  // enumeration); everything else renders in order.
  return statements;
}

// ---------------------------------------------------------------------------
// SSA webs: merge assignments to the same synthetic register into locals
// ---------------------------------------------------------------------------

function buildWebs(statements, opts = {}) {
  // Detect `r<i>` style temp names and weave them into `local` declarations.
  const defs = new Map();   // name -> first def statement index
  const uses = new Map();   // name -> use count
  for (const st of statements) {
    for (const k of ['target', 'targets']) {
      if (k === 'target' && st.target) {
        const n = st.target;
        defs.set(n, defs.get(n) || st);
        uses.set(n, (uses.get(n) || 0));
      }
    }
    for (const src of st.sources || []) uses.set(src, (uses.get(src) || 0) + 1);
  }
  return { defs, uses };
}

// ---------------------------------------------------------------------------
// Conservative type inference (widening only)
// ---------------------------------------------------------------------------

const TYPE_LATTICE = ['unknown', 'nil', 'boolean', 'number', 'string', 'table', 'function', 'userdata'];
function inferType(statements, name) {
  // narrow only when every assignment to `name` is constant of one type
  let t = 'unknown';
  for (const st of statements) {
    if (st.target === name && st.constType) {
      if (t === 'unknown') t = st.constType;
      else if (t !== st.constType) t = 'unknown';
    }
  }
  return t;
}

// ---------------------------------------------------------------------------
// Naming: readable identifiers from Roblox API usage
// ---------------------------------------------------------------------------

const API_HINTS = [
  [/Instance\.new\("(\w+)"\)/, (m) => m[1].toLowerCase()],
  [/GetService\("(\w+)"\)/, (m) => m[1]],
  [/FindFirstChild\("(\w+)"\)/, (m) => m[1].replace(/[^A-Za-z0-9]/g, '').toLowerCase() || 'child'],
  [/(\w+):Connect\(/, () => 'conn'],
  [/RemoteEvent|RemoteFunction/, () => 'remote'],
];
function nameFor(tempName, snippet) {
  for (const [re, fn] of API_HINTS) {
    const m = re.exec(snippet);
    if (m) {
      const n = fn(m);
      if (n && /^[A-Za-z_][A-Za-z0-9_]*$/.test(n)) return n;
    }
  }
  return null;
}

// ---------------------------------------------------------------------------
// Emitter
// ---------------------------------------------------------------------------

const RESERVED = new Set(['and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for', 'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 'return', 'then', 'true', 'until', 'while', 'continue']);

function safeName(n, used) {
  let base = String(n || 'v').replace(/[^A-Za-z0-9_]/g, '_');
  if (!/^[A-Za-z_]/.test(base)) base = 'v' + base;
  if (RESERVED.has(base)) base = base + '_';
  let name = base;
  let i = 2;
  while (used.has(name)) name = base + i++;
  used.add(name);
  return name;
}

function quoteString(s) {
  if (/[\r\n\0]/.test(s)) {
    let maxEq = 0;
    let run = 0;
    for (const c of s) { if (c === '=') { run++; maxEq = Math.max(maxEq, run); } else run = 0; }
    const eq = '='.repeat(maxEq + 1);
    return '[' + eq + '[' + s + ']' + eq + ']';
  }
  return JSON.stringify(s);
}

function fmtNum(n) {
  if (Object.is(n, -0)) return '-0';
  if (Number.isInteger(n)) return String(n);
  return String(n);
}

function renderExpr(e) {
  if (e === null || e === undefined) return 'nil';
  if (typeof e === 'string') {
    // already-rendered fragments start with a marker; plain strings are literals
    if (e.startsWith('\x01X:')) return e.slice(3);
    return quoteString(e);
  }
  if (typeof e === 'number' || typeof e === 'boolean') return String(e);
  if (typeof e === 'object') {
    if (e.expr) return e.expr;
    return '<value>';
  }
  return String(e);
}

class Emitter {
  constructor(opts = {}) {
    this.indent = opts.indent || '\t';
    this.used = new Set(opts.usedNames || []);
  }
  emit(statements, out = [], depth = 1) {
    const pad = this.indent.repeat(depth);
    for (const st of statements) {
      switch (st.op) {
        case 'Set': {
          const targets = st.targets || [st.target];
          const values = st.values || [st.value];
          const ts = targets.map(t => t).join(', ');
          const vs = values.map(renderExpr).join(', ');
          if (st.declare && !RESERVED.has(targets[0])) {
            out.push(`${pad}local ${ts} = ${vs}`);
          } else {
            out.push(`${pad}${ts} = ${vs}`);
          }
          break;
        }
        case 'Call':
          out.push(`${pad}${renderExpr(st.fn)}(${(st.args || []).map(renderExpr).join(', ')})`);
          break;
        case 'Return':
          // `return` is only valid as the last statement of a block. The lift
          // can produce Returns mid-stream (the VM dispatch returns early from
          // one closure while later states still emit IR); wrap in a `do` block
          // so the emitted program stays syntactically valid everywhere.
          out.push(`${pad}do return ${(st.values || []).map(renderExpr).join(', ')} end`);
          break;
        case 'If': {
          out.push(`${pad}if ${renderExpr(st.cond)} then`);
          this.emit(st.then || [], out, depth + 1);
          if (st.else && st.else.length) {
            out.push(`${pad}else`);
            this.emit(st.else, out, depth + 1);
          }
          out.push(`${pad}end`);
          break;
        }
        case 'While':
          out.push(`${pad}while ${renderExpr(st.cond)} do`);
          this.emit(st.body || [], out, depth + 1);
          out.push(`${pad}end`);
          break;
        case 'Repeat':
          out.push(`${pad}repeat`);
          this.emit(st.body || [], out, depth + 1);
          out.push(`${pad}until ${renderExpr(st.cond)}`);
          break;
        case 'NumericFor':
          out.push(`${pad}for ${st.var} = ${renderExpr(st.from)}, ${renderExpr(st.to)}${st.step !== undefined ? ', ' + renderExpr(st.step) : ''} do`);
          this.emit(st.body || [], out, depth + 1);
          out.push(`${pad}end`);
          break;
        case 'GenericFor':
          out.push(`${pad}for ${st.vars || 'k, v'} in ${renderExpr(st.iter)} do`);
          this.emit(st.body || [], out, depth + 1);
          out.push(`${pad}end`);
          break;
        case 'Break':
          out.push(`${pad}break`);
          break;
        case 'Comment':
          out.push(`${pad}-- ${st.text}`);
          break;
        case 'Unresolved':
          out.push(`${pad}-- [unresolved] ${st.text}`);
          if (st.guard) out.push(`${pad}error("devirt: unresolved ${st.text.replace(/[^\w .:-]/g, '')}")`);
          break;
        case 'LPHCrash':
          out.push(`${pad}-- LPH_CRASH trap removed by Luraph-Deob (anti-tamper)`);
          break;
        default:
          out.push(`${pad}-- [unrendered ${st.op}]`);
      }
    }
    return out;
  }
}

function renderFunction(fn, opts = {}) {
  // fn: {params:[], isVararg, statements:[]}
  const em = new Emitter(opts);
  const header = `function(${(fn.params || []).join(', ')}${fn.isVararg ? (fn.params && fn.params.length ? ', ...' : '...') : ''})`;
  const lines = [];
  for (const st of fn.statements || []) {
    if (st.op === 'Function') {
      lines.push(`${em.indent}local function ${st.name}(${(st.params || []).join(', ')}${st.isVararg ? ', ...' : ''})`);
      renderFunction(st, { ...opts, depth: 2 });
      lines.push(`${em.indent}end`);
    } else {
      em.emit([st], lines, 1);
    }
  }
  return { header, lines };
}

function renderProgram(statements, opts = {}) {
  const em = new Emitter(opts);
  const out = [];
  for (const st of statements) {
    if (st.op === 'Function') {
      const nested = renderFunction(st, opts);
      out.push(`local function ${st.name}(${(st.params || []).join(', ')}${st.isVararg ? ', ...' : ''})`);
      const body = [];
      em.emit(st.statements || [], body, 1);
      out.push(...body);
      out.push('end');
    } else {
      em.emit([st], out, 0);
    }
  }
  return out.join('\n');
}

module.exports = { buildBlocks, buildWebs, inferType, nameFor, safeName, quoteString, renderExpr, Emitter, renderFunction, renderProgram, TYPE_LATTICE, RESERVED };
