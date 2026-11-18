'use strict';
// util.js -- shared helpers: latin-1 byte-exact IO, chunk hashing, hex, value codec.
const fs = require('fs');
const path = require('path');

const LAT1 = 'latin1';

function readSource(p) { return fs.readFileSync(p, LAT1); }
function writeText(p, s) { fs.mkdirSync(path.dirname(p), { recursive: true }); fs.writeFileSync(p, s, LAT1); }
function readText(p) { return fs.readFileSync(p, LAT1); }

// Chunk key: h = (h*31 + byte) % 2^31 over latin-1 bytes; key = len:stride-sampled hash.
// Identical algorithm to the one used inside envlog.luau (protocol contract).
function chunkKey(src) {
  const len = src.length;
  let h = 5381;
  const stride = Math.max(1, Math.floor(len / 4096));
  for (let i = 0; i < len; i += stride) h = (h * 31 + src.charCodeAt(i)) >>> 0;
  h = (h * 31 + len) >>> 0;
  h = h % 2147483647;
  return `${len}:${h.toString(36)}`;
}

function toHex(s) {
  const buf = Buffer.from(s, LAT1);
  return buf.toString('hex');
}
function fromHex(hex) {
  return Buffer.from(hex, 'hex').toString(LAT1);
}

// Stable JSON stringify (sorted keys) for hashing/diffing.
function stableStringify(v) {
  if (v === null || typeof v !== 'object') return JSON.stringify(v);
  if (Array.isArray(v)) return '[' + v.map(stableStringify).join(',') + ']';
  const keys = Object.keys(v).sort();
  return '{' + keys.map(k => JSON.stringify(k) + ':' + stableStringify(v[k])).join(',') + '}';
}

// Deterministic default RNG (mulberry32) for best-of-N seeds.
function rng(seed) {
  let a = seed >>> 0;
  return function () {
    a |= 0; a = (a + 0x6D2B79F5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function listLuaFiles(dir) {
  const out = [];
  let st;
  try { st = fs.statSync(dir); } catch { return out; }
  if (st.isFile()) return /\.(lua|luau|txt)$/i.test(dir) ? [dir] : [];
  const walk = (d) => {
    let ents;
    try { ents = fs.readdirSync(d, { withFileTypes: true }); } catch { return; }
    for (const e of ents) {
      const p = path.join(d, e.name);
      if (e.isDirectory()) walk(p);
      else if (/\.(lua|luau|txt)$/i.test(e.name)) out.push(p);
    }
  };
  walk(dir);
  return out.sort();
}

// to-i32 with Lua bit semantics
const i32 = (x) => (x | 0);
const u32 = (x) => (x >>> 0);

module.exports = {
  LAT1, readSource, writeText, readText, chunkKey, toHex, fromHex,
  stableStringify, rng, listLuaFiles, i32, u32,
};
