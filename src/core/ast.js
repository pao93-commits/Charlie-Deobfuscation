'use strict';
// ast.js -- wrapper around bin/luau-ast: parse Luau source to a JSON AST, locate nodes,
// and splice exact-offset text edits into the source. All edits are (line,col)-based from
// the AST's `location` fields, converted to byte offsets in the latin-1 source.
const { spawnSync } = require('child_process');
const path = require('path');
const fs = require('fs');

const BIN = path.join(__dirname, '..', '..', 'bin');

function luauAstPath() {
  const p = path.join(BIN, process.platform === 'win32' ? 'luau-ast.exe' : 'luau-ast');
  if (!fs.existsSync(p)) throw new Error(`luau-ast not found at ${p}`);
  return p;
}

// Parse Luau source -> {json, errors}. opts.normalize === false skips the
// normalization walk (instrument re-normalizes during its own combined walk).
function parse(source, tmpDir, opts = {}) {
  const p = luauAstPath();
  const file = path.join(tmpDir || '.', `.ast_src_${Date.now()}_${Math.floor(Math.random() * 1e6)}.luau`);
  fs.writeFileSync(file, source, 'latin1');
  try {
    const res = spawnSync(p, [file], { maxBuffer: 512 * 1024 * 1024, timeout: 120000 });
    if (res.status !== 0 && !res.stdout || !res.stdout || !res.stdout.length) {
      const err = (res.stderr || '').toString('latin1').slice(0, 2000);
      return { json: null, errors: [err || `luau-ast exit ${res.status}`] };
    }
    const json = JSON.parse(res.stdout.toString('latin1'));
    if (opts.normalize !== false) normalizeAst(json.root);
    return { json, errors: [] };
  } catch (e) {
    return { json: null, errors: [String(e)] };
  } finally {
    try { fs.unlinkSync(file); } catch {}
  }
}

// Build a line-start offset table for a source string (latin-1: 1 char = 1 byte).
function lineOffsets(src) {
  const offs = [0];
  for (let i = 0; i < src.length; i++) if (src.charCodeAt(i) === 10) offs.push(i + 1);
  return offs;
}
// "l,c" AST location -> byte offset. luau-ast locations are 0-based; col counts bytes.
function offsetAt(src, lineOffsets_, line, col) {
  if (line >= lineOffsets_.length) return src.length;
  return Math.min(src.length, lineOffsets_[line] + col);
}

// Apply a list of text edits {pos, len, text} in one pass (they must not overlap).
function applyEdits(src, edits) {
  const sorted = [...edits].sort((a, b) => a.pos - b.pos || b.len - a.len);
  let out = '';
  let last = 0;
  for (const e of sorted) {
    if (e.pos < last) throw new Error('overlapping edits');
    out += src.slice(last, e.pos) + e.text;
    last = e.pos + e.len;
  }
  out += src.slice(last);
  return out;
}

// Walk the AST with a predicate; returns all matches (DFS, deterministic order).
function walk(node, pred, out = [], parent = null, key = null) {
  if (!node || typeof node !== 'object') return out;
  if (pred(node, parent, key)) out.push({ node, parent, key });
  for (const k of childKeysOf(node)) {
    const v = node[k];
    if (v && typeof v === 'object') {
      if (Array.isArray(v)) for (let i = 0; i < v.length; i++) walk(v[i], pred, out, node, k);
      else walk(v, pred, out, node, k);
    }
  }
  return out;
}

// luau-ast emits locations as strings "l,c - l,c" (0-based, col = bytes).
const LOC_RE = /^(\d+),(\d+)\s*-\s*(\d+),(\d+)$/;

// Child-key whitelist per node type: the hot walks (normalize, scan, closure
// analysis, findVmClosures) traverse multi-million-node v15.x ASTs; a generic
// Object.keys loop per node costs minutes (verified via --cpu-prof). Unknown
// node types fall back to Object.keys, so an incomplete whitelist degrades
// speed, never correctness. Alias keys (normalized + raw luau-ast names) are
// both listed; primitive-valued keys are skipped by the typeof guard.
const AST_CHILD_KEYS = {
  AstStatBlock: ['body'],
  AstStatReturn: ['values', 'list'],
  AstStatLocal: ['vars', 'variables', 'values'],
  AstStatAssign: ['vars', 'variables', 'values'],
  AstStatCompoundAssign: ['variable', 'var', 'value'],
  AstStatExpr: ['expr'],
  AstStatIf: ['condition', 'body', 'thenbody', 'elseBody', 'elsebody'],
  AstStatWhile: ['condition', 'body'],
  AstStatRepeat: ['body', 'condition'],
  AstStatFor: ['var', 'variables', 'from', 'start', 'to', 'end', 'step', 'body'],
  AstStatForIn: ['vars', 'variables', 'values', 'exprs', 'body'],
  AstStatFunction: ['name', 'func'],
  AstStatLocalFunction: ['name', 'func'],
  AstStatBreak: [],
  AstStatContinue: [],
  AstExprLocal: ['local'],
  AstExprGlobal: [],
  AstExprIndexName: ['expr', 'index'],
  AstExprIndexExpr: ['expr', 'index'],
  AstExprCall: ['func', 'args', 'self'],
  AstExprFunction: ['args', 'body', 'attributes', 'generics', 'genericPacks'],
  AstExprConstantNumber: [],
  AstExprConstantString: [],
  AstExprConstantBool: [],
  AstExprConstantNil: [],
  AstExprBinary: ['left', 'right'],
  AstExprUnary: ['expr'],
  AstExprGroup: ['expr'],
  AstExprVarargs: [],
  AstExprTable: ['items'],
  AstExprTableItem: ['key', 'value'],
  AstExprIfElse: ['condition', 'trueExpr', 'falseExpr'],
  AstExprTypeAssertion: ['expr', 'typeAnnotation'],
  AstExprError: [],
  AstLocal: [],
  AstTypeReference: ['name', 'parameters'],
  AstTypeFunction: ['arguments', 'returns'],
  AstTypeTable: ['fields'],
  AstTypeUnion: ['types'],
  AstTypeIntersection: ['types'],
  AstTypeSingletonBool: [],
  AstTypeSingletonString: [],
  AstTypeVararg: [],
};

function childKeysOf(n) {
  // Aliased pairs (normalizeAst keeps the raw luau-ast field AND adds the
  // canonical alias, both pointing at the SAME subtree) must be visited ONCE:
  // walking both exponentially doubles shared subtrees (measured: a 136k-node
  // v15.2 dispatch tree exploded to 130M visits). Prefer the canonical field
  // when normalization ran; fall back to the raw field when it did not.
  switch (n.type) {
    case 'AstStatIf': {
      const ks = ['condition'];
      if (n.body !== undefined) ks.push('body');
      else if (n.thenbody !== undefined) ks.push('thenbody');
      if (n.elseBody !== undefined) ks.push('elseBody');
      else if (n.elsebody !== undefined) ks.push('elsebody');
      return ks;
    }
    case 'AstStatReturn':
      return n.values !== undefined ? ['values'] : ['list'];
    case 'AstStatCompoundAssign':
      return n.variable !== undefined ? ['variable', 'value'] : ['var', 'value'];
    case 'AstStatFor': {
      const ks = n.start !== undefined ? ['start'] : ['from'];
      ks.push(n.end !== undefined ? 'end' : 'to', 'step', 'body');
      if (n.var !== undefined) ks.push('var');
      else if (n.variables !== undefined) ks.push('variables');
      return ks;
    }
    case 'AstStatForIn':
      return n.exprs !== undefined ? ['exprs', 'body'] : ['values', 'body'];
    default: {
      const list = AST_CHILD_KEYS[n.type];
      return list || Object.keys(n);
    }
  }
}

// Normalize luau-ast node shapes to the field names the analysis code expects.
// luau-ast deviates in several places (verified against bin/luau-ast output):
//   - AstExprLocal: the name lives in `.local.name`, no `.name` on the node
//   - AstStatIf: branches are `.thenbody` / `.elsebody` (not body/elseBody)
//   - AstStatReturn: the value list is `.list` (not `.values`)
//   - AstStatCompoundAssign: the target is `.var` (not `.variable`)
//   - AstStatFor: bounds are `.from` / `.to` (not `.start` / `.end`)
// Normalization is additive (aliases), so the original luau-ast fields survive.
function normalizeAst(root) {
  const rec = (n) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { for (const v of n) rec(v); return; }
    const t = n.type;
    if (t === 'AstExprLocal' && n.name === undefined && n.local && n.local.name !== undefined) n.name = n.local.name;
    else if (t === 'AstStatIf') {
      if (n.body === undefined && n.thenbody) n.body = n.thenbody;
      if (n.elseBody === undefined && n.elsebody !== undefined) n.elseBody = n.elsebody;
    } else if (t === 'AstStatReturn' && n.values === undefined && n.list) n.values = n.list;
    else if (t === 'AstStatCompoundAssign' && n.variable === undefined && n.var) n.variable = n.var;
    else if (t === 'AstStatForIn' && n.exprs === undefined && n.values) n.exprs = n.values;
    else if (t === 'AstStatFor') {
      if (n.start === undefined && n.from) n.start = n.from;
      if (n.end === undefined && n.to) n.end = n.to;
    }
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v);
    }
  };
  rec(root);
}
function parseLoc(str) {
  const m = LOC_RE.exec(String(str || ''));
  if (!m) return null;
  return { begin: { line: +m[1], column: +m[2] }, end: { line: +m[3], column: +m[4] } };
}
function locStr(n) {
  return String((n && n.location) || '?');
}

module.exports = { parse, normalizeAst, childKeysOf, lineOffsets, offsetAt, applyEdits, walk, parseLoc, locStr, luauAstPath, BIN };
