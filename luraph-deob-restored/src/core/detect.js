'use strict';
// detect.js -- Luraph version detection (v14.7 - v15.2) from header + headerless VM shapes.
// Fingerprints calibrated on the reference sample corpus (see samples/ and the study notes
// in DESIGN.md). Every detection returns {obfuscator, version, confidence, reasons[]}.

const VERSIONS = ['v14.7', 'v14.8', 'v14.9', 'v15.0', 'v15.1', 'v15.2'];
const VERSION_IDS = {
  'v14.7': 'v14_7', 'v14.8': 'v14_8', 'v14.9': 'v14_9',
  'v15.0': 'v15_0', 'v15.1': 'v15_1', 'v15.2': 'v15_2',
};

const HEADER_RE = /This file was[ \t]*protected[ \t]*using[ \t]*Luraph[ \t]*Obfuscator[ \t]*v(\d+)(?:\.(\d+))?/i;
// v15-family VM object: return setmetatable({[n]=bit32.x, ...}, {...})
const V15_SHAPE = /return\s*setmetatable\s*\(\s*\{/;
const V15_LIBSLOT = /\[\d+\]\s*=\s*(bit32|buffer|string|table|math)\.\w+/;
// v14-family: return({...}) VM table with bit32 usage, or local init = (function(...
const V14_RET_TABLE = /return\s*\(\s*\{/;
const V14_INIT_WRAPPER = /local\s+(\w+)\s*=\s*\(function\s*\(\.\.\.\)/;
const LPH_TOKEN = /\bLPH_(CRASH|ENCSTR|ENCFUNC|ENCNUM|JIT|NO_VIRTUALIZE|JIT_ULTRA)\b/;

// Markers that identify other products (not Luraph) -- rejected early with clear errors.
const OTHER_PRODUCTS = [
  ['luarmor', /getgenv\(\)\.luraph|lua_security|LURAPH_BYTECODE_T|loadstring\(_G\.LPH/],
];

function detect(source, opts = {}) {
  const reasons = [];
  const head = source.slice(0, 200000);
  const headSmall = source.slice(0, 500);

  // 1. Explicit header wins.
  const m = HEADER_RE.exec(headSmall) || HEADER_RE.exec(head.slice(0, 5000));
  if (m) {
    const major = m[1], minor = m[2] || '0';
    let ver = `v${major}.${minor}`;
    let conf;
    if (VERSIONS.includes(ver)) conf = 1.0;
    else if (major === '15') { ver = 'v15.0'; conf = 0.75; reasons.push(`header says 15.${minor} (unprofiled minor) -> treated as v15.0 family`); }
    else if (major === '14') { ver = 'v14.9'; conf = 0.55; reasons.push(`header says 14.${minor} (unprofiled minor) -> treated as v14.9 family`); }
    else { ver = null; conf = 0.2; }
    if (ver) reasons.push(`header: "Luraph Obfuscator v${major}.${minor}"`);
    return { obfuscator: 'luraph', version: ver, id: ver ? VERSION_IDS[ver] : null, confidence: conf, reasons };
  }

  // 2. Headerless shape fingerprints.
  const hasLPH = LPH_TOKEN.test(head);
  const v15lib = V15_LIBSLOT.test(head);
  const v15setmeta = V15_SHAPE.test(head.slice(0, 65536));
  const v14ret = V14_RET_TABLE.test(head.slice(0, 4096));
  const v14init = V14_INIT_WRAPPER.test(head.slice(0, 4096));
  const hasBit32 = /\bbit32\.|(?<![.\w])bit\b\s*[.=]/.test(head.slice(0, 20000)) || /\bbit\b\.\w+/.test(head.slice(0, 20000));

  if (v15setmeta && (v15lib || hasLPH)) {
    reasons.push('VM object shape `return setmetatable({[n]=<lib>.x,...})`');
    if (hasLPH) reasons.push('LPH_* macro tokens present');
    return { obfuscator: 'luraph', version: null, id: null, confidence: 0.8, reasons, family: 'v15' };
  }
  if (v14ret && (hasBit32 || hasLPH)) {
    reasons.push('v14 shape `return({` + bit32/LPH usage');
    return { obfuscator: 'luraph', version: null, id: null, confidence: 0.8, reasons, family: 'v14' };
  }
  if (v14init && (hasBit32 || hasLPH)) {
    reasons.push('v14.8/14.9 shape `local init = (function(...)` + bit32');
    return { obfuscator: 'luraph', version: null, id: null, confidence: 0.7, reasons, family: 'v14' };
  }
  if (hasLPH) {
    reasons.push('LPH_* tokens only');
    return { obfuscator: 'luraph', version: null, id: null, confidence: 0.5, reasons, family: null };
  }
  return { obfuscator: null, version: null, id: null, confidence: 0, reasons: ['no known fingerprint'] };
}

function detectOther(source) {
  for (const [name, re] of OTHER_PRODUCTS) if (re.test(source)) return name;
  return null;
}

// Resolve detection into a concrete profile id, honoring --version-force and family fallback.
function resolveProfile(detection, versionForce) {
  if (versionForce) {
    const id = VERSION_IDS[normalizeVersion(versionForce)];
    if (!id) throw new Error(`--version-force: unknown version "${versionForce}" (use ${VERSIONS.join(', ')})`);
    return id;
  }
  if (detection.version) return VERSION_IDS[detection.version];
  if (detection.family === 'v15') return 'v15_1'; // best-supported v15 profile as starting point
  if (detection.family === 'v14') return 'v14_8';
  return null;
}

function normalizeVersion(s) {
  s = String(s).trim().toLowerCase().replace(/[^0-9.]/g, '');
  const parts = s.split('.');
  if (parts.length === 1) parts.push('0');
  return `v${parts[0]}.${parts[1].slice(0, 1) || '0'}`;
}

module.exports = { detect, detectOther, resolveProfile, VERSIONS, VERSION_IDS, HEADER_RE };
