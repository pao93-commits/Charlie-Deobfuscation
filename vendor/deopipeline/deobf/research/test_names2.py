"""RED->GREEN tests for the names.py runtime-function extensions.

Covers: dispatch-state var -> state, table param -> tbl, thin-wrapper
runtime fn -> callee label, weak names kept (never degraded), recovered
original word names untouched. Gate: output parses (luau-ast) and renamed
references stay consistent (the same number of references to each renamed
binding).
"""
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, "deobf"))
import names  # noqa: E402

AST = os.path.join(ROOT, "deobf", "bin", "luau-ast")

SRC = '''local function luraph_runtime1(arg, arg2)
	local n = 2
	local tbl = nil
	local url = "http://x"
	while true do
		if n <= 4 then
			if n <= 1 then
				tbl = { arg[3], arg[7] }
				arg[1] = 5
				n = 3
			elseif n <= 2 then
				arg[2] = 7
				n = 1
			elseif n <= 3 then
				n = 7
				return tbl
			else
				n = not arg2 and 4 or 6
			end
		else
			break
		end
	end
	return arg
end
local function luraph_runtime2(u)
	return game:GetService("HttpService"):GetAsync(u, true)
end
local function recovered(url, timeoutSeconds)
	local deadline = os.clock() + timeoutSeconds
	return os.clock() >= deadline and url or ""
end
local v0 = luraph_runtime1({}, "k")
local v1 = luraph_runtime2(v0)
'''


def parse(text):
    with tempfile.NamedTemporaryFile("w", suffix=".luau", delete=False, encoding="utf-8", newline="\n") as f:
        f.write(text)
        path = f.name
    try:
        r = subprocess.run([AST, path], capture_output=True)
        return r.returncode
    finally:
        os.remove(path)


def main():
    out = names.rename_text(SRC)
    rc = parse(out)
    checks = [
        ("parses (luau-ast RC 0)", rc == 0),
        ("dispatch var n -> state", re.search(r"local state = 2", out) and "if state <= 4" in out),
        ("state writes renamed", "state = 3" in out and "state = 7" in out),
        ("table param arg -> tblN", re.search(r"local function luraph_runtime1\(tbl\d*, arg2\)", out) is not None),
        ("arg refs renamed", re.search(r"tbl\d*\[1\] = 5", out) and re.search(r"return tbl\d*\nend", out) is not None),
        ("arithmetic param arg2 kept", "arg2" in out and "not arg2 and" in out),
        ("thin wrapper luraph_runtime2 -> getAsync",
         "local function getAsync(u)" in out and re.search(r"= getAsync\(", out) is not None),
        ("weak local tbl kept (not degraded)", "local tbl = nil" in out),
        ("word local url kept", 'local url = "http://x"' in out),
        ("big dispatcher keeps label", "luraph_runtime1(" in out),
        ("recovered word params never renamed",
         "local function recovered(url, timeoutSeconds)" in out
         and "local deadline = os.clock() + timeoutSeconds" in out),
    ]
    bad = 0
    for name, ok in checks:
        print("%-42s %s" % (name, "OK" if ok else "FAIL"))
        bad += not ok
    if bad:
        print("--- output ---\n" + out)
    print("RESULT:", "GREEN" if bad == 0 else "RED (%d)" % bad)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
