#!/usr/bin/env python3
"""Run a Luraph v14.9 sample probe and capture its deobfuscated VM payload.

Same protocol as v148_capture_deob.py: the bootstrap self-deobfuscates and
loadstring()s chunks; the runner's loadstring logger dumps every >1000-char
source after \\x01@LOADSTRING_SRC@\\x01<n>@<len>@\\x01. We take the LAST chunk
whose length differs from the sample file size (the VM payload, name
'Luraph   '), and write it to work/v149/deob_out/<name>_deob_chunk.lua.

Usage: python3 scripts/v149_capture_deob.py <sample.lua> [timeout_sec]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau")
OUT_DIR = os.path.join(REPO, "work", "v149", "deob_out")
RUNS = os.path.join(REPO, "work", "v149", "runs")
MARKER = "\x01@LOADSTRING_SRC@\x01"


def main():
    sample = os.path.abspath(sys.argv[1])
    timeout = int(sys.argv[2]) if len(sys.argv) > 2 else 900
    name = os.path.basename(sample).replace(".lua", "")
    os.makedirs(OUT_DIR, exist_ok=True)
    os.makedirs(RUNS, exist_ok=True)
    probe = os.path.join(RUNS, f"probe_{name}.luau")
    if not os.path.exists(probe):
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"),
             sample, probe, "probe"],
            capture_output=True, text=True,
        )
        if r.returncode != 0:
            print("MAKE FAIL:", r.stderr[:300])
            return 1
    try:
        p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=timeout)
        out = p.stdout
        rc = p.returncode
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""
        rc = -1
    text = out.decode("utf8", "surrogateescape")
    loads = re.findall(r"\[runner\] loadstring#(\d+) type=(\w+) len=(-?\d+) name=(.*?) ok=(\w+)", text)
    print(f"rc={rc} loadstrings: {loads}")
    sample_size = os.path.getsize(sample)
    chunks = []
    i = 0
    while True:
        j = text.find(MARKER, i)
        if j < 0:
            break
        p2 = j + len(MARKER)
        a = text.index("@", p2)
        n = int(text[p2:a])
        b2 = text.index("@", a + 1)
        ln = int(text[a + 1: b2])
        src = text[b2 + 2: b2 + 2 + ln]  # skip the \1 separator after the last @
        chunks.append((n, ln, src))
        i = b2 + 2 + ln
    good = [(n, ln, src) for (n, ln, src) in chunks if ln != sample_size and ln > 1000]
    if not good:
        print("NO DEOB CHUNK CAPTURED (candidates:", [(n, ln) for n, ln, _ in chunks], ")")
        return 1
    n, ln, src = good[-1]
    outp = os.path.join(OUT_DIR, f"{name}_deob_chunk.lua")
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(src)
    print(f"WROTE {outp} ({len(src)} bytes, loadstring#{n})")
    # quick structural peek
    head = " ".join(src[:300].split())
    tail = " ".join(src[-300:].split())
    print("HEAD:", head[:240])
    print("TAIL:", tail[-240:])
    return 0


if __name__ == "__main__":
    sys.exit(main())
