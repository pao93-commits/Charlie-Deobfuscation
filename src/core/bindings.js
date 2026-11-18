'use strict';
// bindings.js -- builds concrete capture bindings for lifting one VM closure.
//
// The runtime dump gives us, per VM closure:
//   * the handler/state table the closure was entered with (first param), and
//   * q<i>_<name> snapshots of the closure's top-level state locals (pc, mode,
//     register arrays, instruction-table refs) taken right before each dispatch
//     loop iteration batch (up to 8 entries per proto).
//
// This module turns that into a name -> value binding for the symbolic
// executor:
//   * the first parameter (self) is bound to a SYNTHETIC handler table built
//     from the AST table constructor that defines the closure, so `self:Ky()`
//     and `self[43]` resolve to real handler AST nodes / known builtins;
//   * every state local with a q1_<name> snapshot is bound to its captured
//     value (LTable graph from the dump);
//   * nothing is ever guessed: slots the dump did not capture stay symbolic.

const { LTable } = require('./dump.js');
const { walk, childKeysOf } = require('./ast.js');

// Library paths the handler tables reference ([43]=table.pack, [121]=string.match,
// [5]=coroutine.yield, [74]=bit32.countlz, ...). Represented as markers the
// symbolic executor resolves via its builtin table.
function builtinRef(dotted) {
  return { __builtin: dotted };
}

// Known stdlib roots used inside handler tables. `vector` is Luau's native
// vector library (v15.2 handler tables embed vector.create/...).
const BUILTIN_ROOTS = new Set(['table', 'string', 'math', 'bit32', 'buffer', 'coroutine', 'os', 'utf8', 'vector']);

// Constant arithmetic for handler-table constructor keys/values ([3]=2^31, [-1]).
function evalConstArith(node) {
  if (!node) return null;
  switch (node.type) {
    case 'AstExprConstantNumber': return node.value;
    case 'AstExprUnary': {
      const v = evalConstArith(node.expr);
      if (typeof v !== 'number') return null;
      if (node.op === 'Minus') return -v;
      if (node.op === 'Not') return v === 0 ? 1 : 0;
      return null;
    }
    case 'AstExprBinary': {
      const a = evalConstArith(node.left);
      const b = evalConstArith(node.right);
      if (typeof a !== 'number' || typeof b !== 'number') return null;
      switch (node.op) {
        case 'Add': return a + b;
        case 'Sub': return a - b;
        case 'Mul': return a * b;
        case 'Div': return b !== 0 ? a / b : null;
        case 'FloorDiv': return b !== 0 ? Math.floor(a / b) : null;
        case 'Mod': return b !== 0 ? a % b : null;
        case 'Pow': return Math.pow(a, b);
        default: return null;
      }
    }
    default: return null;
  }
}

function evalStatic(node) {
  if (!node) return null;
  switch (node.type) {
    case 'AstExprConstantNumber': return node.value;
    case 'AstExprConstantString': return typeof node.value === 'string' ? node.value : String(node.value);
    case 'AstExprConstantBool': return Boolean(node.value);
    case 'AstExprConstantNil': return null;
    case 'AstExprFunction': return { __luafn: node };
    case 'AstExprIndexName': {
      // dotted library reference: table.pack / bit32.lshift / string.char ...
      const base = node.expr;
      if (base && base.type === 'AstExprGlobal' && BUILTIN_ROOTS.has(base.global)) {
        return builtinRef(base.global + '.' + node.index);
      }
      return null;
    }
    case 'AstExprGlobal': {
      // bare global (game, script, Instance...): a marker the interpreter
      // resolves through its captured globals when the slot is read
      return { __globalRef: node.global };
    }
    case 'AstExprTable': {
      // nested table constructor inside a handler table (lookup maps etc.)
      const t = new LTable(-1);
      let arrPos = 0;
      for (const item of node.items || []) {
        if (!item) continue;
        if (item.key) {
          const k = evalStatic(item.key);
          if (typeof k === 'string' || typeof k === 'number') {
            const v = evalStatic(item.value);
            if (v !== null && v !== undefined) t.set(k, v);
          }
        } else {
          arrPos += 1;
          const v = evalStatic(item.value);
          if (v !== null && v !== undefined) t.set(arrPos, v);
        }
      }
      return t;
    }
    case 'AstExprUnary':
    case 'AstExprBinary': {
      const v = evalConstArith(node);
      return typeof v === 'number' ? v : null;
    }
    default: return null;
  }
}

// Find the table constructor that contains `fnNode` as a direct item value and
// build a synthetic LTable from its statically-evaluable items.
function findHandlerTable(astRoot, fnNode) {
  // record, for every AstExprTable item value, the table node it belongs to
  const owner = new Map();   // fnNode -> {tableNode, item}
  const rec = (n) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(rec); return; }
    if (n.type === 'AstExprTable') {
      for (const item of n.items || []) {
        if (item && item.value) {
          if (!owner.has(item.value)) owner.set(item.value, { tableNode: n, item });
          rec(item.value);
        }
        if (item && item.key) rec(item.key);
      }
      return;
    }
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v);
    }
  };
  rec(astRoot);
  return owner.get(fnNode) || null;
}

function buildHandlerTable(tableNode) {
  const t = new LTable(-1);
  let arrPos = 0;
  for (const item of tableNode.items || []) {
    if (!item) continue;
    if (item.key) {
      const k = evalStatic(item.key);
      if (typeof k === 'string' || typeof k === 'number') {
        const v = evalStatic(item.value);
        if (v !== null && v !== undefined) t.set(k, v);
        // non-evaluable entries (locals/upvalues captured by the constructor):
        // an opaque marker the interpreter treats as symbolic -- never rendered
        else t.set(k, { __unknownRef: String(k) });
      }
    } else {
      arrPos += 1;
      const v = evalStatic(item.value);
      if (v !== null && v !== undefined) t.set(arrPos, v);
    }
  }
  return t;
}

// Top-level local names declared in a function body before the given node
// (the dispatch loop): the VM's state variables. Matches instrument.js's
// stateLocalsBefore so captured record suffixes line up with closure locals.
function stateLocalNames(fnNode) {
  const names = [];
  for (const st of (fnNode && fnNode.body && fnNode.body.body) || []) {
    if (st.type === 'AstStatLocal') {
      for (const v of st.vars || st.variables || []) if (v && v.name) names.push(v.name);
    }
  }
  return names;
}

// Free variables of a closure: names referenced as AstExprLocal inside the
// body but never declared as params or TOP-LEVEL locals. Nested-block locals
// do NOT bind: a `local a` deep inside the dispatch body must not hide the
// closure's real upvalue `a` (the VM prologue reads parent locals by name).
// Over-approximating free names is safe here -- unused capture bindings are
// simply ignored by the executor.
function freeNames(fnNode, params = []) {
  const bound = new Set(params);
  for (const st of (fnNode.body && fnNode.body.body) || []) {
    if (st.type === 'AstStatLocal') {
      for (const v of st.vars || st.variables || []) if (v && v.name) bound.add(v.name);
    }
    if (st.type === 'AstStatLocalFunction' && st.name && st.name.name) bound.add(st.name.name);
  }
  const referenced = new Set();
  const rec = (n, isScopeRoot) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { for (const v of n) rec(v, false); return; }
    if (n.type === 'AstExprFunction' && !isScopeRoot) {
      // nested function: its free names belong to the enclosing scopes,
      // which includes ours -- skip its bound names, keep its references
      return;
    }
    if (n.type === 'AstExprLocal' && n.name) referenced.add(n.name);
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v, false);
    }
  };
  rec(fnNode, true);
  return [...referenced].filter(n => !bound.has(n));
}

// Index-usage evidence for one closure: names used as index bases and the
// constant keys read/written through them. Used to verify candidate captured
// tables against how the closure actually uses the name.
// freeNames + indexUsage on the same (sometimes giant) fn node cost one full
// AST walk EACH; closureAnalysis computes both in ONE traversal and caches by
// node identity, so 20 VM closures sharing one giant wrapper body pay once.
const _analysisCache = new WeakMap();
// One traversal computing the raw referenced-name set + index-usage evidence.
// Cache holds the RAW referenced set: callers filter by their own bound set
// (buildCaptures passes the closure's params; materializeUpvalues uses none).
function closureAnalysis(fnNode) {
  const hit = _analysisCache.get(fnNode);
  if (hit) return hit;
  const referenced = new Set();
  const numKeys = new Map();  // name -> Set(number)
  const strKeys = new Map();  // name -> Set(string)
  // countRefs=false inside nested function subtrees: freeNames excludes them
  // (their bound names belong to inner scopes), but index-usage evidence still
  // collects keys from handler bodies (v14.x decoder reads live there).
  const rec = (n, isScopeRoot, countRefs) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { for (const v of n) rec(v, false, countRefs); return; }
    if (n.type === 'AstExprFunction' && !isScopeRoot) {
      for (const k of childKeysOf(n)) {
        const v = n[k];
        if (v && typeof v === 'object') rec(v, false, false);
      }
      return;
    }
    if (n.type === 'AstExprLocal' && n.name && countRefs) {
      referenced.add(n.name);
    }
    if ((n.type === 'AstExprIndexName' || n.type === 'AstExprIndexExpr') && n.expr
        && n.expr.type === 'AstExprLocal' && n.expr.name) {
      if (n.type === 'AstExprIndexName') {
        if (!strKeys.has(n.expr.name)) strKeys.set(n.expr.name, new Set());
        strKeys.get(n.expr.name).add(n.index);
      } else if (n.index && n.index.type === 'AstExprConstantNumber') {
        if (!numKeys.has(n.expr.name)) numKeys.set(n.expr.name, new Set());
        numKeys.get(n.expr.name).add(n.index.value);
      } else if (n.index && n.index.type === 'AstExprConstantString'
                 && typeof n.index.value === 'string') {
        if (!strKeys.has(n.expr.name)) strKeys.set(n.expr.name, new Set());
        strKeys.get(n.expr.name).add(n.index.value);
      }
    }
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v, false, countRefs);
    }
  };
  // top-level bound names are NOT folded in here -- the cached set is raw;
  // each caller filters by its own params + top-level locals
  rec(fnNode, true, true);
  const out = { referenced, numKeys, strKeys };
  _analysisCache.set(fnNode, out);
  return out;
}

function indexUsage(fnNode) {
  return closureAnalysis(fnNode);
}

// freeNames with the cached referenced set: the (possibly giant) fn node is
// walked once per process, then filtered by the caller's bound set.
function freeNamesCached(fnNode, params = []) {
  const a = closureAnalysis(fnNode);
  const bound = new Set(params);
  for (const st of (fnNode.body && fnNode.body.body) || []) {
    if (st.type === 'AstStatLocal') {
      for (const v of st.vars || st.variables || []) if (v && v.name) bound.add(v.name);
    }
    if (st.type === 'AstStatLocalFunction' && st.name && st.name.name) bound.add(st.name.name);
  }
  return [...a.referenced].filter(n => !bound.has(n));
}

// Heal {"lf":0} stub slots inside captured tables using the chunk's own AST
// table constructors. Luraph stores library functions in numbered slots built
// by constructors ([90]=buffer.readu8, [114]=bit32.band, ...); the runtime dump
// serializes functions that never fired under entry hooks as {"lf":0}
// sentinels. When a constructor in the payload has a statically-evaluable
// value at the same key, the payload's own value replaces the opaque stub --
// the source is the evidence, nothing is guessed. Ambiguous keys (two
// constructors with different values at one key) stay untouched.
function healStubSlots(dump, astRoot) {
  const ctorTables = [];
  (function rec(n) {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { for (const v of n) rec(v); return; }
    if (n.type === 'AstExprTable' && Array.isArray(n.items) && n.items.length >= 8) {
      const vals = new Map();
      for (const item of n.items) {
        if (!item || item.type !== 'AstExprTableItem') continue;
        let k = null;
        if (item.key) {
          const ke = evalConstArith(item.key);
          if (typeof ke === 'number' && Number.isFinite(ke)) k = ke;
          else if (item.key.type === 'AstExprConstantNumber') k = item.key.value;
          else if (item.key.type === 'AstExprConstantString' && typeof item.key.value === 'string') k = item.key.value;
        }
        const sv = evalStatic(item.value);
        if (k !== null && sv !== null && sv !== undefined) vals.set(k, sv);
      }
      if (vals.size >= 8) ctorTables.push(vals);
    }
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v);
    }
  })(astRoot);
  if (ctorTables.length === 0) return 0;
  const sigOf = (v) => {
    if (v === null || v === undefined) return null;
    if (typeof v === 'object' && v.__builtin) return 'b:' + v.__builtin;
    if (typeof v === 'object' && v.__luafn) return 'f:' + (v.__luafn.location || '');
    if (typeof v === 'object' && v.__globalRef) return 'g:' + v.__globalRef;
    if (typeof v === 'number' || typeof v === 'string' || typeof v === 'boolean') return JSON.stringify(v);
    return null;   // tables/other: not healable statically
  };
  // key -> Map(signature -> firstValue) across all constructors
  const byKey = new Map();
  for (const ctor of ctorTables) {
    for (const [k, v] of ctor) {
      const sig = sigOf(v);
      if (!sig) continue;
      if (!byKey.has(k)) byKey.set(k, new Map());
      const m = byKey.get(k);
      if (!m.has(sig)) m.set(sig, v);
    }
  }
  const isStubV = (v) => v && typeof v === 'object' && v.__closure === 0 && !v.__luafn;
  let healed = 0;
  for (const t of Object.values(dump.tables || {})) {
    if (!(t instanceof LTable)) continue;
    const tKeys = [...t.arr.keys(), ...t.kv.keys()];
    const keySet = new Set(tKeys);
    // a constructor matches this table when they share >= 3 keys
    let matched = false;
    for (const ctor of ctorTables) {
      let shared = 0;
      for (const k of keySet) if (ctor.has(k)) { shared++; if (shared >= 3) { matched = true; break; } }
      if (matched) break;
    }
    if (!matched) continue;
    for (const k of tKeys) {
      const cur = t.arr.has(k) ? t.arr.get(k) : t.kv.get(String(k));
      if (!isStubV(cur)) continue;
      const cands = byKey.get(k);
      if (!cands || cands.size !== 1) continue;   // unknown or ambiguous key
      const [sv] = cands.values();
      if (t.arr.has(k)) t.arr.set(k, sv); else t.kv.set(String(k), sv);
      healed++;
    }
  }
  return healed;
}

// Build the capture map for one VM closure.
//   dump: loadDump model (protos/protoMeta/tables)
//   astRoot: the AST root the vmClosure was found in (same object graph)
//   vmClosure: { node, params, dispatchLoops } from Program.findVmClosures
function buildCaptures(dump, astRoot, vmClosure) {
  const caps = {};
  const params = vmClosure.params || [];
  const selfName = params[0];

  // 1. self -> synthetic handler table (AST-derived; never from the dump, so
  //    closures resolve to executable AST instead of {"lf":0} stubs).
  //    Parameterless VM closures exist (v15.0's main dispatch runs off
  //    upvalues) -- they get no self binding but DO get upvalue bindings.
  if (selfName !== undefined) {
    const found = findHandlerTable(astRoot, vmClosure.node);
    if (found) caps[selfName] = buildHandlerTable(found.tableNode);
    else caps[selfName] = new LTable(-1);
  }

  // 2. state locals / upvalues -> q<i>_<name> snapshots. The name set for
  //    matching is the closure's state locals PLUS its free variables
  //    (upvalues): v15.0's dispatch closure reads the instruction table, the
  //    opcode map and the pc as upvalues, and those names appear in the
  //    capture record of the outer VM closure.
  const localNamesArr = [...stateLocalNames(vmClosure.node), ...freeNamesCached(vmClosure.node, params)];
  const localNames = new Set(localNamesArr);
  let best = null;
  for (const [seq, meta] of Object.entries(dump.protoMeta || {})) {
    const capsT = meta && meta.captures;
    if (!(capsT instanceof LTable)) continue;
    let overlap = 0, qCount = 0;
    for (const k of capsT.kv.keys()) {
      const m = /^q\d+_(.+)$/.exec(k);
      if (m) { qCount++; if (localNames.has(m[1])) overlap++; }
    }
    if (overlap === 0) continue;
    // most overlap wins; ties broken by more captures
    if (!best || overlap > best.overlap || (overlap === best.overlap && qCount > best.qCount)) {
      best = { overlap, qCount, seq, capsT };
    }
  }
  if (best) {
    // group the record's q-fields by entry index (per hook site x firing)
    const entries = new Map();   // id -> Map(name -> value)
    for (const [k, v] of best.capsT.kv.entries()) {
      const m = /^q(\d+)_(.+)$/.exec(k);
      if (!m) continue;
      if (!entries.has(m[1])) entries.set(m[1], new Map());
      entries.get(m[1]).set(m[2], v);
    }
    // rank groups by coverage of THIS closure's names, then merge per name:
    // a name takes its first NON-STUB captured value from the best-covering
    // group that has one. Per-name merging is required because the VM state
    // is spread across hook sites (outer closure's locals live in the outer
    // site's groups, the dispatch closure's own state in its own), and each
    // individual value is still a real captured snapshot -- nothing guessed.
    const ordered = [...entries.values()].map(map => {
      let cov = 0;
      for (const n of localNamesArr) if (map.has(n)) cov++;
      return { cov, size: map.size, map };
    }).sort((a, b) => b.cov - a.cov || b.size - a.size);
    const isStub = (v) => v && typeof v === 'object' && v.__closure !== undefined && !v.__luafn;
    // Index-usage evidence: a candidate snapshot is preferred over the
    // baseline when the candidate is a captured table that VERIFIABLY
    // contains keys the closure reads through this name. This disambiguates
    // shared minified names across hook sites (e.g. U holding the sparse
    // constants table at one site vs a loop counter at another) without
    // ever guessing: only captured, key-overlap-proven tables win.
    const usage = indexUsage(vmClosure.node);
    for (const n of localNamesArr) {
      if (n in caps) continue;
      // baseline: first non-stub captured value from the best-covering group
      let baseline;
      for (const g of ordered) {
        if (g.map.has(n)) {
          const v = g.map.get(n);
          if (v !== null && v !== undefined && !isStub(v)) { baseline = v; break; }
        }
      }
      // fall back to the best group's value even if it is a closure stub
      // (functions captured as values are real state for handler locals)
      if (baseline === undefined) {
        for (const g of ordered) {
          if (g.map.has(n)) { baseline = g.map.get(n); break; }
        }
      }
      // evidence upgrade: scan every group's value for this name; a captured
      // LTable containing read keys beats the baseline snapshot
      const nKeys = usage.numKeys.get(n);
      const sKeys = usage.strKeys.get(n);
      if ((nKeys || sKeys) && isStub(baseline)) {
        // a name the closure INDEXES cannot be a function stub: any captured
        // LTable snapshot for this name is a better match than {lf:0}
        for (const g of ordered) {
          const v = g.map.get(n);
          if (v instanceof LTable) { baseline = v; break; }
        }
      }
      if (nKeys || sKeys) {
        let bestOverlap = 0, bestVal;
        for (const g of ordered) {
          const v = g.map.get(n);
          if (!(v instanceof LTable) || isStub(v)) continue;
          let overlap = 0;
          if (nKeys) for (const k of nKeys) if (v.arr.has(k) || v.kv.has(String(k))) overlap++;
          if (sKeys) for (const k of sKeys) if (v.kv.has(k)) overlap++;
          if (overlap > bestOverlap) { bestOverlap = overlap; bestVal = v; }
        }
        // the baseline table must not already cover the same reads
        if (bestVal && baseline instanceof LTable) {
          let ov = 0;
          if (nKeys) for (const k of nKeys) if (baseline.arr.has(k) || baseline.kv.has(String(k))) ov++;
          if (sKeys) for (const k of sKeys) if (baseline.kv.has(k)) ov++;
          if (ov > 0) bestVal = undefined;  // baseline already verified: keep it
        }
        if (bestVal) baseline = bestVal;
      }
      if (baseline !== undefined) caps[n] = baseline;
    }
  }
  return caps;
}

module.exports = { buildCaptures, buildHandlerTable, findHandlerTable, builtinRef, evalStatic, stateLocalNames, freeNames, freeNamesCached, closureAnalysis, evalConstArith, healStubSlots };
