// fnv_analysis.js -- compute FNV-1a (as in ac.lua-1) for sandbox env names and
// compare against the payload's blacklisted hashes + required library hashes.
const FNV_OFFSET = 2166136261, FNV_PRIME = 16777619, FNV_FINAL = 1130359231;
function fnv1a(text) {
  let hash = FNV_OFFSET >>> 0;
  const bytes = Buffer.from(text, 'latin1');
  for (const b of bytes) {
    hash = (hash ^ b) >>> 0;
    hash = Math.imul(hash, FNV_PRIME) >>> 0;
  }
  return (hash ^ FNV_FINAL) >>> 0;
}
const BLACKLIST = [4054277589, 2226045243, 1242357987, 3225300577, 1582669312, 3613460652, 1813569791, 3372828208, 2702538947, 4082325875, 1747615007, 2776356969, 1138619741, 1118112946, 2939653183, 3047858663, 27922227, 2077978559, 322070949, 1102990847, 148437406, 2715901866, 239720448, 582326279, 4202609169, 1462615801, 3198860002, 4029027107, 2162883303, 4287790819, 457612053, 3014317913];
const B = new Set(BLACKLIST);
// candidate executor/standard global names to test against the blacklist
const CANDIDATES = ['identifyexecutor', 'getexecutorname', 'getgenv', 'writefile', 'readfile', 'isfile', 'isfolder', 'listfiles', 'http_request', 'request', 'syn', 'crypt', 'gethui', 'setfpscap', 'getfpscap', 'setthreadidentity', 'getthreadidentity', 'rconsoleprint', 'rconsoleclear', 'setclipboard', 'queue_on_teleport', 'getrenv', 'gethenv', 'loadstring', 'getfenv', 'setfenv', 'hookfunction', 'hookmetamethod', 'getcallingscript', 'getloadedmodules', 'iscclosure', 'islclosure', 'newproxy', 'shared', 'checkcaller', 'isLClosure', 'getconnections', 'getcurrentfunc', 'firesignal', 'debug', 'print', 'warn', 'game', 'workspace', 'script', 'Instance', 'Enum', 'task', 'coroutine', 'bit32', 'buffer', 'string', 'table', 'math', 'os', 'utf8', 'vector', 'select', 'unpack', 'typeof', 'type', 'pcall', 'xpcall', 'assert', 'error', 'next', 'pairs', 'ipairs', 'rawget', 'rawset', 'rawequal', 'rawlen', 'tonumber', 'tostring', 'setmetatable', 'getmetatable', 'Random', 'Vector3', 'Vector2', 'CFrame', 'UDim', 'UDim2', 'Color3', 'Rect', 'Ray', 'NumberRange', 'NumberSequence', 'ColorSequence', 'BrickColor', 'Path2DControlPoint', 'NumberSequenceKeypoint', 'ColorSequenceKeypoint', 'Vector3int16', 'Vector2int16', 'tick', 'time', 'wait', 'spawn', 'delay', 'elapsedTime', '_G', '_VERSION', 'getfasenv', 'getloadedmods', 'message', 'firetouchinterest', 'fireclickdetector', 'getreg', 'getclosures', 'getgc', 'getconstants', 'getupvalues', 'setupvalues', 'getupvalue', 'repr', 'clearglobals', 'decompile', 'disassemble', 'getsenv', 'is_synapse_function', 'checkclosure', 'onewire', 'websocket', 'ws', 'connect', 'prompt', 'lr_console', 'execconsole'];
console.log('--- BLACKLIST matches among candidate names ---');
for (const name of CANDIDATES) {
  const h = fnv1a(name);
  if (B.has(h)) console.log(`  ${name} -> ${h}  [BLACKLISTED]`);
}
console.log('--- decode blacklist back to names (brute force common names) ---');
// verify a couple of known hashes round-trip
console.log('fnv1a("identifyexecutor") =', fnv1a('identifyexecutor'));
console.log('fnv1a("getgenv") =', fnv1a('getgenv'));
console.log('fnv1a("print") =', fnv1a('print'));

// library member coverage checks from ac.lua-1
const REQUIRED = {
  utf8: [3245763734, 1580185250, 2871118673],
  math: [1699574985, 4075563477, 1710487655],
  debug: [2095218007, 601092564, 3614180856, 3607018220, 1212069259],
  task: [1031309186, 2352420759],
};
const LIBS = {
  utf8: ['char', 'codepoint', 'len', 'offset', 'codes', 'charpattern', 'nfcnormalize', 'nfdnormalize', 'graphemes', 'graphemes_next'],
  math: ['abs', 'acos', 'asin', 'atan', 'atan2', 'ceil', 'clamp', 'cos', 'cosh', 'deg', 'exp', 'floor', 'fmod', 'frexp', 'huge', 'ldexp', 'log', 'log10', 'max', 'min', 'modf', 'pi', 'pow', 'rad', 'random', 'randomseed', 'round', 'sign', 'sin', 'sinh', 'sqrt', 'tan', 'tanh', 'noise'],
  debug: ['info', 'traceback', 'getlocal', 'setlocal', 'getupvalue', 'setupvalue', 'getregistry', 'sethook'],
  task: ['spawn', 'defer', 'delay', 'wait', 'cancel', 'synchronize', 'desynchronize'],
};
for (const [lib, req] of Object.entries(REQUIRED)) {
  const names = LIBS[lib] || [];
  const byHash = new Map(names.map(n => [fnv1a(n), n]));
  console.log(`--- ${lib} required hashes ---`);
  for (const h of req) console.log(`  ${h} -> ${byHash.get(h) || 'MISSING'}`);
}
