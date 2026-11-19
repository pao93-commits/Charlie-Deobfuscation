'use strict';
// Survey every distinct unresolved-text shape across all ir.json files,
// to design the real-code emitter's conversion rules.
const fs = require('fs');
const path = require('path');
const dir = '/home/z/my-project/Charlie-Deobfuscation/results';
const shapes = new Map(); // shape -> {count, example, file}
for (const d of fs.readdirSync(dir)) {
  if (!d.startsWith('work_')) continue;
  const f = path.join(dir, d, 'ir.json');
  if (!fs.existsSync(f)) continue;
  const m = JSON.parse(fs.readFileSync(f, 'utf8'));
  for (const s of m.ir) {
    if (!s || typeof s !== 'object') continue;
    let key = null;
    if (s.op === 'Unresolved') key = norm(s.text);
    else if (s.op === 'Set' && /__t/.test(s.target)) key = 'SET-TBL ' + norm(s.target);
    else if (s.op === 'SetIndex') key = 'SETINDEX ' + norm(String(s.obj)) + '[' + norm(String(s.key)) + ']=' + norm(String(s.value));
    else if (s.op === 'GenericFor') key = 'GENERICFOR ' + norm((s.exprs || []).join(','));
    else if (s.op === 'Call') key = 'CALL ' + s.fn + '(' + (s.args || []).map(norm).join(',').slice(0, 80) + ')';
    if (!key) continue;
    const e = shapes.get(key) || { count: 0, example: null, file: d, op: s.op };
    e.count++;
    if (!e.example) e.example = s.op === 'Unresolved' ? s.text : JSON.stringify(s).slice(0, 200);
    shapes.set(key, e);
  }
}
function norm(t) {
  return String(t)
    .replace(/s\d+/g, 'sN')
    .replace(/\b\d+(?:\.\d+)?\b/g, '#')
    .replace(/"[^"]*"/g, 'S')
    .replace(/__t[xy]?\d+/g, '__tN')
    .replace(/\b[A-Za-z_]\w*\b(?![\w.])/g, (m, off, s) => {
      // keep structural keywords, collapse other identifiers
      if (/^(set|call|and|or|not|nil|true|false|local|for|in|do|end|function|return|then|else|while|repeat|until|buffer|string|math|table|bit32|pcall|type|tostring|tonumber|unpack|select|rawset|rawget|setmetatable|game|workspace|script|print|warn|error|assert|pairs|ipairs|next|os|coroutine|task|self|_G|utf8|Enum|Instance|CFrame|Vector3|Vector2|Color3|Random|DateTime|tick|wait|spawn|delay|require|typeof|typeof)$/.test(m)) return m;
      return 'X';
    })
    .replace(/X(\s+X)+/g, (m) => m.split(/\s+/).map(() => 'X').join(' '));
}
const arr = [...shapes.entries()].sort((a, b) => b[1].count - a[1].count);
let tot = 0;
for (const [, e] of arr) tot += e.count;
console.log('total mapped statements:', tot, '| distinct shapes:', arr.length);
for (const [k, e] of arr.slice(0, 60)) console.log(String(e.count).padStart(8), '[', e.op, ']', k.slice(0, 110), ' :: ', String(e.example).slice(0, 130));
