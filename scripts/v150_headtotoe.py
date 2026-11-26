#!/usr/bin/env python3
"""v150_headtotoe.py -- build + run the composite capture harness for one
v15.0 sample, then verify the full-lifecycle marker chain.

Usage: v150_headtotoe.py <stem> [--build-only]
  stem = sample basename under samples/v15_0/ (e.g. 392628e9da400b8a)

Steps:
  1. bin/luau-ast samples/v15_0/<stem>.lua -> work/v150/runs/<stem>/sample_ast.json
  2. scripts/v15_make_capture.py -> work/v150/runs/<stem>/harness_capture.luau
  3. bin/luau --codegen harness_capture.luau -> run_output.txt (bounded)
  4. verify marker chain CAP1-BEGIN .. HARNESS-DONE, exit 0

PASS = all markers present in order + exit 0.
"""
import json
import os
import re
import subprocess
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SAMPLES = os.path.join(REPO, "samples", "v15_0")
BIN = os.path.join(REPO, "bin")
RUNS = os.path.join(REPO, "work", "v150", "runs")
RUN_SECONDS = int(os.environ.get("V150_RUN_SECONDS", "540"))

MARKERS = [
    "CAP1-BEGIN",
    "BOOT-START",
    "CAP1-END-STRINGS",
    "CAP1-TRACE",
    "CAP1-END-TRACE",
    "HARNESS-DONE",
]


def run(cmd, **kw):
    return subprocess.run(cmd, cwd=REPO, capture_output=True, text=True,
                          errors="replace", **kw)


def main():
    if len(sys.argv) < 2:
        sys.exit("usage: v150_headtotoe.py <stem> [--build-only]")
    stem = sys.argv[1]
    build_only = "--build-only" in sys.argv
    sample = os.path.join(SAMPLES, stem + ".lua")
    outdir = os.path.join(RUNS, stem)
    os.makedirs(outdir, exist_ok=True)
    if not os.path.exists(sample):
        sys.exit(f"missing sample {sample}")

    # 1. AST
    ast_path = os.path.join(outdir, "sample_ast.json")
    if not os.path.exists(ast_path):
        t0 = time.time()
        r = run([os.path.join(BIN, "luau-ast"), sample])
        if r.returncode != 0 or not r.stdout.strip():
            sys.exit(f"luau-ast failed: {r.stderr[:400]}")
        with open(ast_path, "w", encoding="latin1") as f:
            f.write(r.stdout)
        print(f"[1] luau-ast ok ({time.time()-t0:.1f}s, {len(r.stdout)} bytes)")
    else:
        print("[1] luau-ast cached")

    # 2. harness
    harness = os.path.join(outdir, "harness_capture.luau")
    if not os.path.exists(harness):
        call_cap = os.environ.get("V150_CALL_CAP", "6000000")
        r = run([sys.executable, os.path.join(REPO, "scripts", "v15_make_capture.py"),
                 sample, ast_path, outdir, call_cap])
        if r.returncode != 0:
            sys.exit(f"make_capture failed: {r.stderr[-600:]}")
        print(f"[2] {r.stdout.strip()}")
    else:
        print(f"[2] harness cached ({os.path.getsize(harness)} bytes)")
    if build_only:
        return

    # 3. run
    out_txt = os.path.join(outdir, "run_output.txt")
    t0 = time.time()
    timed_out = False
    try:
        with open(out_txt, "w", encoding="latin1") as f:
            p = subprocess.run([os.path.join(BIN, "luau"), "--codegen", harness],
                               cwd=REPO, stdout=f, stderr=subprocess.PIPE,
                               timeout=RUN_SECONDS)
    except subprocess.TimeoutExpired:
        timed_out = True
        p = None
    dt = time.time() - t0
    if timed_out:
        print(f"[3] run TIMEOUT after {dt:.1f}s, output {os.path.getsize(out_txt)} bytes")
    else:
        print(f"[3] run exit={p.returncode} ({dt:.1f}s), output "
              f"{os.path.getsize(out_txt)} bytes; stderr={p.stderr.decode('latin1')[:200]!r}")

    # 4. markers
    with open(out_txt, encoding="latin1", errors="replace") as f:
        text = f.read()
    pos, order_ok = -1, True
    hits = []
    for m in MARKERS:
        i = text.find(m)
        hits.append((m, i))
        if i < 0 or i < pos:
            order_ok = False
        pos = max(pos, i)
    mcdone = re.search(r"\x00C done\x00 ok=(\w+) payload=(\S+) calls=(\d+) reads=(\d+)", text)
    boot = {
        "cdone_ok": mcdone.group(1) if mcdone else None,
        "cdone_payload": mcdone.group(2) if mcdone else None,
        "cdone_calls": int(mcdone.group(3)) if mcdone else None,
        "payload_line": "\x00PAYLOAD\x00 ok=" in text,
        "payload_ok": bool(re.search(r"\x00PAYLOAD\x00 ok=true", text)),
        "capture-limit": "CAPTURE-LIMIT" in text,
        "read-limit": "READ-LIMIT" in text,
        "boot_error": (re.search(r"\x00C-ERR\x00(.{0,300})", text) or [None, None])[1]
                      if "\x00C-ERR\x00" in text else None,
    }
    verdict = "PASS" if (p and p.returncode == 0 and order_ok
                         and boot["cdone_ok"] == "true"
                         and (boot["cdone_calls"] or 0) > 0) else "FAIL"
    print(f"[4] markers: {[(m, i >= 0) for m, i in hits]} order_ok={order_ok}")
    print(f"[4] boot: {boot}")
    summary = {
        "stem": stem, "verdict": "TIMEOUT" if timed_out else verdict,
        "exit": p.returncode if p else None,
        "seconds": round(dt, 1), "markers": {m: i >= 0 for m, i in hits},
        "order_ok": order_ok, "boot": boot,
        "output_bytes": os.path.getsize(out_txt),
    }
    with open(os.path.join(outdir, "verdict.json"), "w") as f:
        json.dump(summary, f, indent=2)
    print(f"[5] VERDICT {stem}: {verdict}")
    if timed_out:
        sys.exit(2)


if __name__ == "__main__":
    main()
