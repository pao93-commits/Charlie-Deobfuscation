#!/usr/bin/env python3
"""v151 quiet capture: run the quiet runner (bounded, FAST-DECODE RULE) and
extract QDUMP chunks to deob_out/<stem>_deob_chunk.lua.

Usage: python3 scripts/v151_quiet_capture.py <stem> [seconds]
"""
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "runs")
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "deob_out")
SDIR = os.path.join(REPO, "samples", os.environ.get("V15X", "v15_1"))
BIN = os.path.join(REPO, "bin", "luau")


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 100
    sample = os.path.join(SDIR, stem + ".lua")
    runner = os.path.join(RUNS, f"quiet_{stem}.luau")
    if not os.path.exists(runner):
        r = subprocess.run(
            [sys.executable, os.path.join(REPO, "scripts", "v151_make_quiet_runner.py"),
             sample, runner], capture_output=True, text=True)
        if r.returncode != 0:
            print("MAKE FAIL:", r.stderr[:300]); return 1
        print(r.stdout.strip())
    outtxt = os.path.join(RUNS, f"{stem}_quiet1.txt")
    if not os.path.exists(outtxt) or os.environ.get("FORCE_RERUN") == "1":
        try:
            p = subprocess.run([BIN, "--codegen", runner], capture_output=True,
                               timeout=secs)
            out = p.stdout; rc = p.returncode; timed_out = False
        except subprocess.TimeoutExpired as e:
            out = e.stdout or b""; rc = -1; timed_out = True
        with open(outtxt, "wb") as f:
            f.write(out)
        print(f"run rc={rc} timed_out={timed_out} bytes={len(out)}")
        if timed_out:
            print("NOTE: timeout fired (program phase unbounded -> killed; "
                  "decode itself must have been fast if QDUMP present)")
    t = open(outtxt, encoding="utf8", errors="surrogateescape").read()
    # find OUTER-DONE / LOADFAIL status
    for tag in ("OUTER-LOADFAIL",):
        if tag in t:
            print(tag)
    done = [ln for ln in t.splitlines() if ln.startswith("OUTER-DONE")]
    print("status:", done[-1] if done else "(no OUTER-DONE -> killed during program phase)")
    # extract QDUMP blocks -- header: \x01QDUMP\x01<tag>\x01<idx>\x01<len>\n
    chunks = []
    i = 0
    while True:
        j = t.find("\x01QDUMP\x01", i)
        if j < 0:
            break
        p1 = j + 8                      # start of tag ("ls"/"ld")
        qidx_end = t.index("\x01", p1)  # \x01 after tag
        ln_end = t.index("\x01", qidx_end + 1)  # \x01 after idx
        nl = t.index("\n", ln_end + 1)  # header line ends with \n
        ln = int(t[ln_end + 1:nl])
        start = nl + 1                  # source starts on next line
        src = t[start:start + ln]
        endmark = t.find("\x01QEND\x01", start + ln)
        ok_end = endmark >= 0
        chunks.append((t[p1:qidx_end], ln, src, ok_end, t[qidx_end + 1:ln_end]))
        i = start + ln
    print(f"QDUMP chunks: {[(c[0], c[4], c[1], c[3]) for c in chunks]}")
    if not chunks:
        print("NO QDUMP CHUNKS")
        return 2
    # pick the largest chunk that is not the sample itself
    ssize = os.path.getsize(sample)
    good = [c for c in chunks if c[1] != ssize and c[1] > 1000 and c[3]]
    if not good:
        print("no suitable chunk (byte-end marker missing?)")
        good = [c for c in chunks if c[1] != ssize and c[1] > 1000]
        if not good:
            return 3
    tag, ln, src, _, qidx = max(good, key=lambda c: c[1])
    os.makedirs(OUTD, exist_ok=True)
    outp = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(src)
    print(f"WROTE {outp} ({len(src)}B, {tag}#{qidx}, declared {ln}B, "
          f"byte-exact={len(src) == ln})")
    print("HEAD:", repr(src[:120]))
    print("TAIL:", repr(src[-80:]))
    # extract VM data buffer(s) as hex (binary-safe capture)
    import re as _re
    bufs = []
    for m in _re.finditer(r"\x01QBUF\x01(\d+)\x01(\d+)\x01(\d+)\n([0-9a-f]+)\n", t):
        q, argi, blen, hexs = m.group(1), m.group(2), int(m.group(3)), m.group(4)
        ok = len(hexs) == blen * 2
        bufs.append((q, argi, blen, ok))
        hp = os.path.join(RUNS, f"{stem}_vmbuf_{q}_{argi}.hex")
        with open(hp, "w") as f:
            f.write(hexs)
        print(f"QBUF q={q} arg{argi} len={blen} hex_ok={ok} -> {hp}")
    # long STRING args (v14.6 VM data contract: program data as plain string)
    for m in _re.finditer(r"\x01QSB\x01(\d+)\x01(\d+)\x01(\d+)\n([0-9a-f]+)\n", t):
        q, argi, slen, hexs = m.group(1), m.group(2), int(m.group(3)), m.group(4)
        ok = len(hexs) == slen * 2
        hp = os.path.join(RUNS, f"{stem}_vmstr_{q}_{argi}.hex")
        with open(hp, "w") as f:
            f.write(hexs)
        print(f"QSB q={q} arg{argi} len={slen} hex_ok={ok} -> {hp}")
    if not bufs:
        print("NO QBUF (no buffer args captured)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
