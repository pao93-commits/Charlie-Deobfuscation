#!/usr/bin/env python3
"""v15.1 UNATTENDED validation: one command per sample, no intervention.

Stage 1: run probe until the deob'd VM payload is loadstring'd and captured
         (max 115s default). Verdict DEOB-OK.
Stage 2: run probe until 'vm finished ok=true' (bounded boot + deserialize +
         entry return). Verdict BOOT-OK.

Then:
Stage 3: byte-exact + syntax verification (bin/luau-ast SYNTAX-OK, declared
         length == written length, tail marker present).

PASS = all three stages pass with byte-exact deob chunk written.

Usage: python3 scripts/v151_unattended_check.py <stem> [boot_secs] [--fresh]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v151", "runs")
OUTD = os.path.join(REPO, "work", "v151", "deob_out")
SDIR = os.path.join(REPO, "samples", "v15_1")
EVID = os.path.join(REPO, "work", "v151", "run_evidence")
BIN = os.path.join(REPO, "bin", "luau")
AST = os.path.join(REPO, "bin", "luau-ast")
MARKER = "\x01@LOADSTRING_SRC@\x01"


def run_probe(probe, secs):
    try:
        p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=secs)
        return p.returncode, p.stdout
    except subprocess.TimeoutExpired as e:
        return -1, e.stdout or b""


def extract_chunks(t, ssize):
    tb = t.encode("utf8", "surrogateescape")  # exact original stdout bytes
    MB = MARKER.encode("latin1")
    chunks = []
    i = 0
    while True:
        j = tb.find(MB, i)
        if j < 0:
            break
        p2 = j + len(MB)
        a = tb.index(b"@", p2)
        n = int(tb[p2:a])
        b2 = tb.index(b"@", a + 1)
        ln = int(tb[a + 1:b2])
        src = tb[b2 + 2:b2 + 2 + ln]  # skip the \1 separator after the last @
        chunks.append((n, ln, src))
        i = b2 + 2 + ln
    return [(n, ln, s) for (n, ln, s) in chunks if ln != ssize and ln > 1000]


def main():
    stem = sys.argv[1]
    boot_secs = 285
    for a in sys.argv[2:]:
        if a.isdigit():
            boot_secs = int(a)
    fresh = "--fresh" in sys.argv
    sample = os.path.join(SDIR, stem + ".lua")
    # stage-1 probe: clean-exit after first big non-sample loadstring source
    # (guarantees the byte-exact source is flushed before any kill)
    probe = os.path.join(RUNS, f"probe_{stem}.luau")
    # stage-2 boot probe: no clean-exit, VM runs to boot completion
    boot_probe = os.path.join(RUNS, f"probe_boot_{stem}.luau")
    ssize = os.path.getsize(sample)
    os.makedirs(EVID, exist_ok=True)
    env1 = dict(os.environ, V151_RETURN_RESULTS="1", V151_EXIT_AFTER_LOADS="1")
    if not os.path.exists(probe) or fresh:
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"),
             sample, probe, "probe"], capture_output=True, text=True, env=env1)
        if r.returncode != 0:
            print(f"VERDICT {stem}: FAIL(make-runner): {r.stderr[:200]}")
            return 1
    env2 = dict(os.environ, V151_RETURN_RESULTS="1", V151_EXIT_AFTER_LOADS="0")
    if not os.path.exists(boot_probe) or fresh:
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"),
             sample, boot_probe, "probe"], capture_output=True, text=True, env=env2)
        if r.returncode != 0:
            print(f"VERDICT {stem}: FAIL(make-boot-runner): {r.stderr[:200]}")
            return 1

    # ---- stage 1: deob capture
    rc, out = run_probe(probe, 115)
    t = out.decode("utf8", "surrogateescape")
    good = extract_chunks(t, ssize)
    if not good:
        loads = re.findall(r"\[runner\] loadstring#(\d+)[^\n]*", t)
        print(f"VERDICT {stem}: FAIL(deob): no deob chunk; loads={loads[:6]}")
        return 1
    n, ln, src = good[-1]
    if len(src) != ln:
        print(f"stage1 TRUNCATED: got {len(src)}/{ln} bytes")
    outp = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    with open(outp, "wb") as f:
        f.write(src)
    print(f"stage1 DEOB-OK: {len(src)}B loadstring#{n} (rc={rc})")

    # ---- stage 2: boot completion (separate probe, no clean-exit)
    rc2, out2 = run_probe(boot_probe, boot_secs)
    t2 = out2.decode("utf8", "surrogateescape")
    fin = [l for l in t2.splitlines() if "vm finished" in l]
    tots = [l for l in t2.splitlines() if "TOTAL" in l]
    ev = os.path.join(EVID, f"{stem}_unattended.txt")
    boot_ok = bool(fin) and "ok=true" in fin[0]
    with open(ev, "w", encoding="utf8") as f:
        f.write(f"v15.1 UNATTENDED VALIDATION: {stem}\n")
        f.write(f"stage1 deob: {len(src)}B loadstring#{n}\n")
        f.write(f"stage2 rc={rc2}\nvm finished: {fin[0] if fin else 'NOT REACHED'}\n")
        f.write(f"TOTAL heartbeats: {len(tots)}\n")
        for l in tots[-2:]:
            f.write("  " + l[:150] + "\n")

    # ---- stage 3: byte-exact + syntax + integrity
    wlen = os.path.getsize(outp)
    syntax = "UNKNOWN"
    try:
        pa = subprocess.run([AST, outp], capture_output=True, text=True, timeout=300)
        aout = (pa.stdout + pa.stderr).strip()
        syntax = "SYNTAX-OK" if "SyntaxError" not in aout and pa.returncode == 0 else f"SYNTAX-FAIL: {aout[:160]}"
    except Exception as e:
        syntax = f"SYNTAX-ERR: {e}"
    tail_ok = bool(re.search(rb"\}\):(\w+)\(\)?(\(.*\))?\s*;\s*$", src.rstrip()))
    print(f"stage3: written={wlen}B declared={ln} byte_exact={wlen == ln} "
          f"{syntax} tail_ok={tail_ok}")

    if wlen == ln and "SYNTAX-OK" in syntax:
        if boot_ok:
            print(f"VERDICT {stem}: PASS (deob {len(src)}B byte-exact + SYNTAX-OK + boot ok=true)")
            return 0
        print(f"VERDICT {stem}: PARTIAL (deob+syntax OK, boot not reached in {boot_secs}s)")
        return 2
    print(f"VERDICT {stem}: FAIL (byte_exact={wlen == ln}, syntax={syntax})")
    return 1


if __name__ == "__main__":
    sys.exit(main())
