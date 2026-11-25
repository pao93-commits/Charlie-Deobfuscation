#!/usr/bin/env python3
"""Run a Luraph v14.8 sample probe and capture its deobfuscated VM payload.

The v14.8 bootstrap self-deobfuscates: it builds a VM payload source string
and loadstring()s it. The runner's loadstring logger dumps every >1000-char
loadstring source after the marker \\x01@LOADSTRING_SRC@\\x01<n>@<len>@\\x01.
This script finds the LAST such dump (the VM payload, name 'Luraph   ') and
writes it to work/v148/deob_out/<name>_deob_chunk.lua.

Usage: python3 scripts/v148_capture_deob.py <sample.lua> [timeout_sec]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau")
OUT_DIR = os.path.join(REPO, "work", "v148", "deob_out")
RUNS = os.path.join(REPO, "work", "v148", "runs")
MARKER = "\x01@LOADSTRING_SRC@\x01"


def main():
    sample = os.path.abspath(sys.argv[1])
    timeout = int(sys.argv[2]) if len(sys.argv) > 2 else 555
    name = os.path.basename(sample).replace(".lua", "")
    os.makedirs(OUT_DIR, exist_ok=True)
    os.makedirs(RUNS, exist_ok=True)
    probe = os.path.join(RUNS, f"probe_{name}.luau")
    r = subprocess.run(
        [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"), sample, probe, "probe"],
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
    loads = re.findall(r"\[runner\] loadstring#(\d+) type=string len=(\d+) name=(.*?) ok=(\w+)", text)
    print(f"loadstrings: {[(n, l, nm[:20], ok) for n, l, nm, ok in loads]}")
    print("marker count:", text.count(MARKER))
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
        ln = int(text[a + 1 : b2])
        src = text[b2 + 2 : b2 + 2 + ln]  # skip the \1 separator after the last @
        chunks.append((n, ln, src))
        i = b2 + 1 + ln
    if not chunks:
        print("NO DEOB CHUNK CAPTURED (decode may not have completed in", timeout, "s)")
        return 2
    # prefer the LAST chunk that is NOT the sample source itself
    sample_len = os.path.getsize(sample)
    n, ln, src = chunks[-1]
    for cn, cl, cs in chunks:
        if cl != sample_len:
            n, ln, src = cn, cl, cs
    dest = os.path.join(OUT_DIR, f"{name}_deob_chunk.lua")
    with open(dest, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(src)
    print(f"captured loadstring#{n} len={ln} -> {dest} ({'OK' if ln == len(src) else 'LEN MISMATCH'})")
    # VM boot evidence
    boot = re.findall(r"\[runner\] vm-entry deferred for tracing \(entry=(\w+)\)", text)
    tot = re.findall(r"\[vm\] TOTAL #(\d+) t=([\d.]+) HOT: (.{0,80})", text)
    print("vm-entry:", boot)
    if tot:
        print(f"vm TOTAL snapshots: {len(tot)} last: #{tot[-1][0]} t={tot[-1][1]} HOT: {tot[-1][2]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
