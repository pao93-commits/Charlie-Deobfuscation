'use strict';
// profile.js -- version-profile registry. Each src/versions/<id>.js exports a
// profile consumed by the shared core. Version-specific differences live here,
// never merged into monolithic core logic.

const path = require('path');
const fs = require('fs');

const HANDLERS_DIR = path.join(__dirname, '..', '..', 'handlers');

const PROFILES = {};

function register(profile) {
  PROFILES[profile.id] = profile;
}

function get(id) {
  const p = PROFILES[id];
  if (!p) throw new Error(`unknown profile: ${id}`);
  return p;
}

function has(id) { return Boolean(PROFILES[id]); }
function allIds() { return Object.keys(PROFILES); }

// Handler fingerprint DB access (handlers/<ver>/handlers.json)
function loadHandlerDb(id) {
  const p = path.join(HANDLERS_DIR, id, 'handlers.json');
  try { return JSON.parse(fs.readFileSync(p, 'utf8')); } catch { return { handlers: {}, learned: [] }; }
}
function saveHandlerDb(id, db) {
  const p = path.join(HANDLERS_DIR, id, 'handlers.json');
  fs.mkdirSync(path.dirname(p), { recursive: true });
  fs.writeFileSync(p, JSON.stringify(db, null, 2));
}

module.exports = { register, get, has, allIds, loadHandlerDb, saveHandlerDb, HANDLERS_DIR };
