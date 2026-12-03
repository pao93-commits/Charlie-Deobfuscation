#!/usr/bin/env node
'use strict';
// rat_final.js -- run the user-supplied anti-tamper reconstruction with two
// variants:
//   1. verbatim   (as attached; hashCheck is internally inconsistent there:
//                  the recon's fnv1a drifts in float64 while its constants are
//                  exact FNV-1a -- even constants are unreachable by drifting
//                  chains, so hashCheck can never clear them in ANY Luau)
//   2. corrected  (same checks; fnv1a's multiply made bit-exact with 16-bit
//                  limbs -- this is the author's evident intent)
// rAT(dummyCipher, 64) must RETURN in both.
const path = require('path');
const fs = require('fs');
const ENGINE = process.env.LPH_ENGINE || '/home/z/my-project/luraph-deob-restored';
const { buildHarness } = require(path.join(ENGINE, 'src/core/runner.js'));
const { spawnSync } = require('child_process');

const RECON = process.env.LPH_RECON || path.join(ENGINE, 'samples/anti_tamper/ac.lua-1.txt');
const recon0 = fs.readFileSync(RECON, 'latin1').trim().replace(/\r/g, '');

const EXACT_FNV = `local function fnv1a(text)
        local hash = FNV_OFFSET
        local bytes = { stringByte(text, 1, -1) }
        for index = 1, #bytes do
                hash = bxor(hash, bytes[index])
                -- exact (hash * FNV_PRIME) % 2^32 via 16-bit limbs (float64-safe)
                local l0 = hash % 65536
                local l1 = math.floor(hash / 65536)
                local p0 = l0 * FNV_PRIME
                local p1 = l1 * FNV_PRIME
                hash = (p0 + (p1 % 4294967296) * 65536) % 4294967296
        end
        return bxor(hash, FNV_FINAL)
end`;

const corrected = recon0
        .replace(/local function fnv1a\(text\)[\s\S]*?\nend/, EXACT_FNV)
        .replace('local function crash()\n\tpushBytes(POISON, 4)\n\twhile true do\n\tend\nend',
                 'local function crash()\n\terror("DIAGCRASH keylen=" .. keyLength .. "\\n" .. debug.traceback("crash", 2), 0)\nend')
        .replace('\tfor _, entry in ipairs(GLOBAL_FUNCTION_CHECKS) do\n\t\texpectError(entry[1])\n\tend',
                 '\tfor _, entry in ipairs(GLOBAL_FUNCTION_CHECKS) do\n\t\tlocal ok2, msg2 = xpcall(entry[1], errorHandler)\n\t\tif ok2 then error("DIAGEXP-noerror " .. entry[2], 0) end\n\t\tif not same(msg2, "error in error handling") then error("DIAGEXP-badmsg " .. entry[2] .. " got " .. tostring(msg2), 0) end\n\tend')
        .replace('local function checkInstanceTree(instance, expectedClassName, expectedParent)\n\tif typeof(instance) ~= "Instance" then\n\t\tcrash()\n\tend',
                 'local function checkInstanceTree(instance, expectedClassName, expectedParent)\n\tif typeof(instance) ~= "Instance" then\n\t\terror("DIAG inst-typeof " .. expectedClassName .. " got " .. tostring(typeof(instance)), 0)\n\tend')
        .replace('\tif instance.ClassName ~= expectedClassName then\n\t\tcrash()\n\tend',
                 '\tif instance.ClassName ~= expectedClassName then\n\t\terror("DIAG inst-class " .. expectedClassName .. " got " .. tostring(instance.ClassName), 0)\n\tend')
        .replace('\tif expectedParent ~= nil and not same(instance.Parent, expectedParent) then\n\t\tcrash()\n\tend',
                 '\tif expectedParent ~= nil and not same(instance.Parent, expectedParent) then\n\t\terror("DIAG inst-parent " .. expectedClassName .. " got " .. tostring(instance.Parent), 0)\n\tend')
        .replace('local function expectError(fn, ...)\n\tlocal ok, message = xpcall(fn, errorHandler, ...)\n\tif ok then\n\t\tcrash()\n\tend',
                 'local function expectError(fn, ...)\n\tlocal ok, message = xpcall(fn, errorHandler, ...)\n\tif ok then\n\t\terror("DIAGEXP-noerror " .. tostring(debug.info(2, "n")) .. "@l" .. tostring(debug.info(2, "l")), 0)\n\tend')
        .replace('\tif not iscclosure(fn) then\n\t\tcrash()\n\tend',
                 '\tif not iscclosure(fn) then\n\t\terror("DIAG fn-iscclosure " .. expectedName, 0)\n\tend')
        .replace('\tif islclosure(fn) then\n\t\tcrash()\n\tend',
                 '\tif islclosure(fn) then\n\t\terror("DIAG fn-islclosure " .. expectedName, 0)\n\tend')
        .replace('\tif changed then\n\t\tcrash()\n\tend',
                 '\tif changed then\n\t\terror("DIAG fn-setfenv-ok " .. expectedName, 0)\n\tend')
        .replace("\tif not same(message, \"'setfenv' cannot change environment of given object\") then\n\t\tcrash()\n\tend",
                 "\tif not same(message, \"'setfenv' cannot change environment of given object\") then\n\t\terror(\"DIAG fn-setfenv-msg \" .. expectedName .. \" got \" .. tostring(message), 0)\n\tend")
        .replace('\tif not same(source, "[C]") then\n\t\tcrash()\n\tend',
                 '\tif not same(source, "[C]") then\n\t\terror("DIAG fn-source " .. expectedName .. " got " .. tostring(source), 0)\n\tend')
        .replace('\tif not same(currentLine, -1) then\n\t\tcrash()\n\tend',
                 '\tif not same(currentLine, -1) then\n\t\terror("DIAG fn-line " .. expectedName .. " got " .. tostring(currentLine), 0)\n\tend')
        .replace('\tif not same(isVararg, true) then\n\t\tcrash()\n\tend',
                 '\tif not same(isVararg, true) then\n\t\terror("DIAG fn-vararg " .. expectedName .. " got " .. tostring(isVararg), 0)\n\tend')
        .replace('\tif not same(name, expectedName) then\n\t\tcrash()\n\tend\nend\n\nlocal function errorHandler()',
                 '\tif not same(name, expectedName) then\n\t\terror("DIAG fn-name " .. expectedName .. " got " .. tostring(name), 0)\n\tend\nend\n\nlocal function errorHandler()');

const DRIVER = `

-- ===== rat test driver (appended; recon above is verbatim) =====
local __cipher = buffer.create(64)
local __ok, __res = pcall(rAT, __cipher, 64)
if __ok then
        print("RAT-PASS type=" .. typeof(__res) .. " len=" .. tostring(buffer.len(__res)))
        local hx = {}
        for i = 0, 15 do hx[#hx + 1] = string.format("%02x", buffer.readu8(__res, i)) end
        print("RAT-FIRST16 " .. table.concat(hx))
else
        print("RAT-ERR " .. tostring(__res))
end
`;

function run(name, body) {
        const workDir = fs.mkdtempSync('/tmp/ratfin-' + name + '-');
        const cfg = {
                time_budget: 30, spin: 1000000, spin_stall: 2000000000,
                max_stmts: 1000000000, devirt: false, compliance: true, executor: 'Wave',
        };
        const harness = buildHarness({ source: 'local rAT = (function()\n' + body + '\nend)()' + DRIVER, cfg, chunks: {}, mark: 'RF', mode: 'run' });
        const hpath = path.join(workDir, 'h.luau');
        fs.writeFileSync(hpath, harness);
        const res = spawnSync('/home/z/my-project/luraph-deob-restored/bin/luau', [hpath], {
                cwd: workDir, timeout: 60000, maxBuffer: 1024 * 1024 * 1024,
        });
        const out = (res.stdout ? res.stdout.toString('latin1') : '');
        console.log(`== ${name}: exit=${res.status} killed=${Boolean(res.signal)}`);
        for (const l of out.split('\n')) {
                if (l.includes('RAT-PASS') || l.includes('RAT-ERR') || l.includes('FAIL') ||
                    l.includes('COMPLIANCE') || l.includes('RETURN')) console.log('   ' + l.slice(0, 260));
        }
}

run('verbatim', recon0);
run('corrected', corrected);
