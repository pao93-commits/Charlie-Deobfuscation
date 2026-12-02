#!/usr/bin/env python3
"""rat_deobf.py -- run the anti-tamper reconstruction against the deobf-engine
harness (harness.py + envlog.luau) and report pass/fail. The corrected variant
fixes the recon's drifting fnv1a (exact 16-bit-limb multiply)."""
import re
import subprocess
import sys

sys.path.insert(0, "/home/z/my-project/Charlie-Deobfuscation/deobf-engine")
import harness

RECON = "/home/z/my-project/Charlie-Deobfuscation/work/compliance/anti_tamper_reconstruction.txt"
recon = open(RECON, errors="ignore").read().strip()

EXACT_FNV = """local function fnv1a(text)
\tlocal hash = FNV_OFFSET
\tlocal bytes = { stringByte(text, 1, -1) }
\tfor index = 1, #bytes do
\t\thash = bxor(hash, bytes[index])
\t\tlocal l0 = hash % 65536
\t\tlocal l1 = math.floor(hash / 65536)
\t\tlocal p0 = l0 * FNV_PRIME
\t\tlocal p1 = l1 * FNV_PRIME
\t\thash = (p0 + (p1 % 4294967296) * 65536) % 4294967296
\tend
\treturn bxor(hash, FNV_FINAL)
end"""

body = recon.replace(re.search(r"local function fnv1a\(text\)[\s\S]*?\nend", recon).group(0), EXACT_FNV)
body = body.replace('local function crash()\n\tpushBytes(POISON, 4)\n\twhile true do\n\tend\nend',
                    'local function crash()\n\terror("DIAGCRASH keylen=" .. keyLength .. " at " .. tostring(debug.info(2, "n")) .. ":" .. tostring(debug.info(2, "l")), 0)\nend')
body = body.replace('\tfor _, entry in ipairs(GLOBAL_FUNCTION_CHECKS) do\n\t\texpectError(entry[1])\n\tend',
                    '\tfor _, entry in ipairs(GLOBAL_FUNCTION_CHECKS) do\n\t\tlocal ok2, msg2 = xpcall(entry[1], errorHandler)\n\t\tif ok2 then error("DIAGEXP-noerror " .. entry[2], 0) end\n\t\tif not same(msg2, "error in error handling") then error("DIAGEXP-badmsg " .. entry[2] .. " got " .. tostring(msg2), 0) end\n\tend')

DRIVER = """

print("PROBE FromAxis type:", type(Vector3.FromAxis), "new:", type(Vector3.new), "zero:", type(Vector3.zero))
print("PROBE rawget FromAxis:", rawget(Vector3, "FromAxis"))
print("PROBE getmetatable:", getmetatable(Vector3))
print("PROBE type:", type(Vector3))
print("PROBE Instance.new:", type(Instance.new), "type(Instance):", type(Instance))
local __cipher = buffer.create(64)
local __ok, __res = pcall(rAT, __cipher, 64)
print("RAT-PASS " .. tostring(__ok) .. " " .. tostring(__res))
"""

src = "local rAT = (function()\n" + body + "\nend)()" + DRIVER
h = harness.build_harness(src, {})
open("/tmp/rat_deobf_harness.luau", "w", encoding="utf-8").write(h)
r = subprocess.run(["./bin/luau", "/tmp/rat_deobf_harness.luau"], cwd=".",
                   capture_output=True, timeout=90)
out = r.stdout.decode("latin-1", "ignore")
tail = out[-1500:]
ok = "RAT-PASS true" in out
print("exit", r.returncode, "PASS" if ok else "FAIL")
print(tail[-900:])
