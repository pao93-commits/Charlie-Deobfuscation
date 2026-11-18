'use strict';
// dump.js -- runtime proto dump (\0PROTOS JSON) -> value model for the lifter.
// LTable models tables (arrays, kv, lazy metatables), Buf models buffers, and
// overrides hold force-decoded constants from the oracle.
const { fromHex } = require('./util.js');

class LTable {
  constructor(id) {
    this.id = id;
    this.arr = new Map();    // number key -> value
    this.kv = new Map();     // string/other key -> value
    this.mt = null;          // metatable LTable or null
    this.mtf = false;        // metatable has __index function (lazy decoder)
    this.lazy = false;
  }
  get(k) {
    if (typeof k === 'number' && k % 1 === 0 && k >= 1) return this.arr.has(k) ? this.arr.get(k) : undefined;
    return this.kv.has(String(k)) ? this.kv.get(String(k)) : undefined;
  }
  set(k, v) {
    if (typeof k === 'number' && k % 1 === 0 && k >= 1) this.arr.set(k, v);
    else this.kv.set(String(k), v);
    // write log: the stepper needs per-step cell writes to key successor
    // states (the virtual pc lives in table cells handlers update through
    // writes; table identity alone cannot distinguish successive states).
    // Append-only with a hard cap so lifter cursors stay valid.
    if (!this.writes) this.writes = [];
    if (this.writes.length < 4096) this.writes.push([k, v]);
  }
  keys() { return [...this.arr.keys(), ...this.kv.keys()]; }
}

class Buf {
  constructor(id, bytes) { this.id = id; this.bytes = bytes; }
  get length() { return this.bytes.length; }
  readU8(off) { return this.bytes[off] || 0; }
  slice(a, b) { return this.bytes.slice(a, b); }
}

// Decode one JSON value node into the model graph.
function decodeValue(node, ctx, depth = 0) {
  if (node === null || node === undefined) return null;
  if (typeof node === 'boolean') return node;
  if (typeof node === 'number') return node;
  if (typeof node === 'string') return node;
  if (typeof node !== 'object') return null;
  if (depth > 64) return null;
  if ('t' in node) {
    const id = node.t;
    if (ctx.tables[id]) return ctx.tables[id]; // already decoded (cycle)
    const t = new LTable(id);
    ctx.tables[id] = t;
    // envlog serializes table payloads INLINE next to "t" ({"t":id,"arr":[...],
    // "kv":{...}}); a nested "v" wrapper is accepted for robustness.
    // Sparse wire form ("arrsparse":true,"arrk":[keys],"arrv":[vals]) is used
    // for tables with huge/sparse integer keys (handler/state tables carry
    // e.g. [2^31]); the parallel arrays zip back into the number-key map.
    const v = (node.v && typeof node.v === 'object') ? node.v : node;
    if (v.arrsparse && Array.isArray(v.arrk)) {
      for (let j = 0; j < v.arrk.length; j++) {
        const val = (Array.isArray(v.arrv) && j < v.arrv.length) ? v.arrv[j] : null;
        if (val !== null && val !== undefined) t.arr.set(v.arrk[j], decodeValue(val, ctx, depth + 1));
      }
    } else if (Array.isArray(v.arr)) for (const [k, val] of v.arr.entries()) if (val !== null) t.arr.set(k + 1, decodeValue(val, ctx, depth + 1));
    if (v.kv && typeof v.kv === 'object') for (const [k, val] of Object.entries(v.kv)) t.kv.set(k, decodeValue(val, ctx, depth + 1));
    if (v.mt) t.mt = true; // metatable exists (details via mtkeys/mtf flags)
    if (v.mtf) t.mtf = true;
    if (v.arrtrunc) t.truncated = true; // snapshot hit the entry cap: absent slots are UNKNOWN, not nil
    return t;
  }
  if ('s' in node) return fromHex(node.s);
  if ('b' in node) return new Buf(-1, Buffer.from(node.b, 'hex'));
  if ('lf' in node) return { __closure: node.lf, pf: node.pf || null };
  if ('u' in node) return { __external: node.u, src: node.src || '' };
  if ('x' in node) return node.x === 'nan' ? NaN : node.x === 'inf' ? Infinity : -Infinity;
  if ('deep' in node) return { __deep: true };
  return null;
}

// Build the full dump model.
function loadDump(protosJson, overrides) {
  const ctx = { tables: {} };
  if (!(overrides instanceof Map)) {
    // force-decoded constant overrides (tableId:key -> value); callers that
    // did not run the oracle pass nothing -- the lifter reads it as a Map
    overrides = new Map();
  }
  let d;
  try { d = JSON.parse(protosJson); } catch (e) { return { ok: false, error: String(e) }; }
  // 1. standalone table contents: every table reachable from any proto record
  //    appears here as {"t":id,...,"v":<inlined contents>}. Decode ascending by
  //    id; refs to later ids are re-serialized inside earlier "v" payloads, so
  //    this order still reaches everything (decodeValue de-dupes by id).
  //    Note: kvJoin embeds each value RAW, so these are already objects; a
  //    string form is accepted for robustness.
  const tabsNode = d.tables || {};
  for (const id of Object.keys(tabsNode).map(Number).sort((a, b) => a - b)) {
    let node;
    try { node = (typeof tabsNode[id] === 'string') ? JSON.parse(tabsNode[id]) : tabsNode[id]; } catch { continue; }
    if (node && node.v !== undefined) decodeValue(node.v, ctx);
  }
  // 2. proto records: {"rec":<capture record>,"t":<the captured table>}
  const protos = {};
  const protoMeta = {};
  for (const [seq, rec] of Object.entries(d.protos || {})) {
    let recNode;
    try { recNode = (typeof rec === 'string') ? JSON.parse(rec) : rec; } catch { continue; }
    const tVal = decodeValue(recNode.t, ctx);
    const recVal = decodeValue(recNode.rec, ctx);
    if (tVal instanceof LTable) {
      protos[seq] = tVal;
      protoMeta[seq] = (recVal instanceof LTable) ? {
        seq: recVal.get('__seq'), maker: recVal.get('__maker'),
        captures: recVal, table: tVal,
      } : { table: tVal };
    } else if (recVal instanceof LTable) {
      // legacy format: rec only
      protos[seq] = recVal;
      protoMeta[seq] = { captures: recVal };
    }
  }
  // decode standalone tables referenced anywhere (already partially done via refs)
  const pidMap = {};
  for (const [pid, v] of Object.entries(d.pids || {})) pidMap[pid] = true;
  const model = {
    ok: true,
    protos,                     // seq -> LTable (the captured proto/handler table)
    protoMeta,                  // seq -> {seq, maker, captures, table}
    tables: ctx.tables,
    pidOfTable: d.pid_of_table || {},
    root: d.root || 0,
    overrides,
    getTable(id) { return ctx.tables[id]; },
  };
  return model;
}

module.exports = { loadDump, LTable, Buf, decodeValue };
