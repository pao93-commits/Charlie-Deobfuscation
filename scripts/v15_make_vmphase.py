#!/usr/bin/env python3
"""v15_make_vmphase.py -- phase-2 harness: run a CAPTURED v15.0 VM payload in
the executor-sim engine with the machine's bytecode buffer as chunk vararg.

Inputs (produced by phase-1 minrun extraction):
  <payload_src.lua>  the deobfuscated VM payload source (loadstring'd chunk)
  <payload_buf.hex>  hex of the bytecode buffer the machine passed to it

Usage: v15_make_vmphase.py <payload_src.lua> <payload_buf.hex> <outdir>
Output: <outdir>/harness_vmphase.luau
"""
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PRELUDE = os.path.join(REPO, "work", "v150", "js_prelude.luau")


def main():
    src_path, buf_path, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
    os.makedirs(outdir, exist_ok=True)
    with open(src_path, encoding="latin1") as f:
        src = f.read()
    with open(buf_path) as f:
        buf_hex = f.read().strip()
    with open(PRELUDE, encoding="latin1") as f:
        prelude = f.read()
    prelude = prelude.replace(
        "local MAX_STMTS = CFG.max_stmts or 250000",
        "local MAX_STMTS = 40000000")
    # long-bracket level not present in the payload source (also count
    # zero-'=' runs: any `]]` or `[[` in the source rules out level 0)
    import re as _re
    runs = [len(m.group(0)) - 1 for m in _re.finditer(r"\[=*\[|\]=*\]", src)]
    level = (max(runs) + 1) if runs else 0
    oeq, ceq = "[" + "=" * level + "[", "]" + "=" * level + "]"
    tail = ('__CFG.chunk_vararg_hex = "' + buf_hex + '"\n'
            'local R = __RUN("CAP1", ' + oeq + src + ceq + ','
            ' __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)\n'
            'local OUT, TRACE = R.run()\n'
            'local printOut = print\n'
            'printOut(OUT)\n'
            'printOut("\\0CAP1-TRACE\\n")\n'
            'for _, line in TRACE do printOut(line) end\n'
            'printOut("\\0CAP1-END-TRACE\\n")\n'
            'print("HARNESS-DONE")\n')
    harness = prelude + tail
    path = os.path.join(outdir, "harness_vmphase.luau")
    with open(path, "w", encoding="latin1") as f:
        f.write(harness)
    print(f"vmphase harness -> {path} ({len(harness)} bytes, payload "
          f"{len(src)} bytes, bytecode {len(buf_hex)//2} bytes)")


if __name__ == "__main__":
    main()
