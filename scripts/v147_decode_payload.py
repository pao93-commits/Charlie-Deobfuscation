#!/usr/bin/env python3
"""Decode a v14.7 self-decoding sample's payload OFFLINE (name-agnostic).

Runs the sample's own bootstrap under bin/luau with loadstring text-replaced
by a capturer that keeps real argument-validation semantics (errors on
non-string/function args so anti-tamper probes see identical pcall results)
and dumps big decoded sources via a stdout marker. The bootstrap completes
quickly, so stdout flushes fully on normal exit.

Usage: python3 scripts/v147_decode_payload.py <sample.lua> <out.lua>
"""
import re
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
LUAU = REPO + "/bin/luau"

PRELUDE = r"""
local REALG = _G
local OUT_PATH = LOADSTR_PATH
local CAPT = {}
LOADSTR = function(src, name)
  local ts = type(src)
  if ts ~= "string" and ts ~= "function" then
    error("bad argument #1 to 'load' (function or string expected, got " .. ts .. ")")
  end
  if ts == "string" and #src > 1000 then
    table.insert(CAPT, src)
    print("\1@DECODED_PAYLOAD@\1" .. #CAPT .. "@" .. #src .. "@\1" .. src)
    return function()
      return nil
    end
  end
  if ts == "function" then
    return REALG.loadstring(src, name)
  end
  return function()
    return nil
  end
end
"""


def build_script(sample_path):
    src = open(sample_path, "r", encoding="latin1").read()
    patched = src.replace("loadstring", "LOADSTR")
    import sys as _sys, os as _os
    _sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
    from longbracket import bracket_level as _bl
    lvl = "=" * _bl(patched.encode("utf8", "surrogateescape"))
    script = (
        PRELUDE
        + "local CHUNK = ["
        + lvl
        + "[\n"
        + patched
        + "\n]"
        + lvl
        + "]\n"
        + "local f, e = loadstring(CHUNK, '=sample')\n"
        + "if not f then error('sample-load-failed: ' .. tostring(e)) end\n"
        + "local ok, err = pcall(f)\n"
        + 'print("bootstrap ok=" .. tostring(ok) .. " err=" .. tostring(err))\n'
    )
    return script


def main():
    sample = sys.argv[1]
    out = sys.argv[2]
    script = build_script(sample)
    tmp = "/tmp/v147_decode_gen.luau"
    with open(tmp, "w", encoding="latin1") as f:
        f.write(script)
    r = subprocess.run([LUAU, tmp], capture_output=True, timeout=120)
    outb = r.stdout
    MARK = b"\x01@DECODED_PAYLOAD@\x01"
    i = outb.find(MARK)
    if i < 0:
        print(outb.decode("utf8", "replace")[:800])
        print("STDERR:", r.stderr.decode("utf8", "replace")[:400])
        return 1
    p = i + len(MARK)
    a = outb.index(b"@", p)
    n = int(outb[p:a])
    b2 = outb.index(b"@", a + 1)
    ln = int(outb[a + 1 : b2])
    payload = outb[b2 + 2 : b2 + 2 + ln]
    with open(out, "wb") as f:
        f.write(payload)
    print(f"captured {n} payload(s); wrote {len(payload)} bytes to {out}")
    tail = outb[b2 + 2 + ln :]
    print("tail:", tail.decode("utf8", "replace")[:200])
    return 0


if __name__ == "__main__":
    sys.exit(main())
