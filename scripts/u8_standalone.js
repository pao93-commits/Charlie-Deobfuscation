// u8_standalone.js -- run the exact envlog u8 block standalone against the data asset
const fs = require('fs');
const lines = fs.readFileSync('runtime/envlog.luau', 'latin1').split('\n');
let start = -1, end = -1;
for (let i = 0; i < lines.length; i++) {
  if (lines[i].includes('utf8: normalization + graphemes')) start = i;
  if (start >= 0 && lines[i].includes('ENV.utf8 = u8')) { end = i; break; }
}
console.log('block lines', start + 1, 'to', end + 1);
let block = lines.slice(start, end + 1).join('\n');
// strip leading tabs, make cfn a passthrough, std.* -> global
block = block.replace(/\tENV.utf8 = u8/, '')
  .replace(/cfn\("([a-z]+)", /g, '(function(n, f) return f end)("$1", ')
  .replace(/std\.(\w+)/g, '$1');
const test = `
local U = __UNICODE
${block}
print('nfd bytes:', table.concat({ string.byte(u8.nfdnormalize('\x5c195\x5c169'), 1, -1) }, ','))
print('nfc bytes:', table.concat({ string.byte(u8.nfcnormalize('\x5c195\x5c169'), 1, -1) }, ','))
local n = 0
for _ in u8.graphemes('ab\x5c204\x5c129cd') do n = n + 1 end
print('graphemes count:', n)
print('DECOMP[233]:', table.concat(DECOMP[233], ','))
`;
const unicode = fs.readFileSync('runtime/unicode_data.luau', 'latin1');
fs.writeFileSync('/tmp/u8standalone.luau', 'local __UNICODE = (function() ' + unicode + ' end)()\n' + test);
