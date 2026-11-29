#!/usr/bin/env python3
"""v15.1 regex integrity rules -- verify every deob output is REAL readable
code, not a dump.

Rules per output file:
  R1 NON-EMPTY & SIZE: >= 1000 bytes.
  R2 NO HEADERS: must NOT contain a "deobfuscated by" / tool-generated banner.
  R3 LUA SYNTAX FAMILY: parses with bin/luau-ast (rc==0).
  R4 READABLE-CODE SHAPE: > 60% of lines start with a code-ish char
     (letter, digit, local, end, ), etc.) -- rules out binary dumps.
  R5 STRUCTURE MARKERS: contains expected VM payload markers
     (setmetatable / function / end) and the loader tail pattern
     '}):<entry>(...);' for 2-stage payloads (report-only for 1-stage).
  R6 NO BULK BINARY: printable-ASCII ratio >= 0.85 of all bytes.
  R7 NO PLACEHOLDER RESIDUE: no 'TODO', 'XXX', 'FIXME', 'undefined', 'NaN '
     as standalone tokens.
  R8 DECLARED LENGTH: work/<ver>/run_evidence records the declared
     loadstring length; file size must equal it (byte-exact contract).

Usage: python3 scripts/v151_integrity.py            # check all
       python3 scripts/v151_integrity.py <stem>...  # check subset
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CORPUS = os.environ.get("INTEG_CORPUS", "v151")  # v151 | v149 | v148
CORPUS_DIR = {"v151": "v15_1", "v149": "v14_9", "v148": "v14_8"}
OUTD = os.path.join(REPO, "work", CORPUS, "deob_out")
AST = os.path.join(REPO, "bin", "luau-ast")
SDIR = os.path.join(REPO, "samples", CORPUS_DIR[CORPUS])

HEADER_PAT = re.compile(r"deobfuscated\s+by|deobfuscated\s+with|--\s*\[==\[.*deobf", re.I)
PLACEHOLDER_PAT = re.compile(r"\bTODO\b|\bFIXME\b|\bXXX\b|\bundefined\b|【|\____")
TAIL_PAT = re.compile(rb"\}\):(\w+)\(.*\)?\s*;\s*$")
CODEISH = re.compile(r"^[A-Za-z0-9_(\)]")


def check_file(path, declared_len=None):
    name = os.path.basename(path)
    res = {"file": name, "rules": {}, "fail": []}
    raw = open(path, "rb").read()
    res["size"] = len(raw)

    # R1
    ok = len(raw) >= 1000
    res["rules"]["R1_nonempty"] = ok
    if not ok:
        res["fail"].append("R1 size<1000")

    # R2 headers
    text_head = raw[:4000].decode("utf8", "surrogateescape")
    ok = not HEADER_PAT.search(text_head)
    res["rules"]["R2_no_header"] = ok
    if not ok:
        res["fail"].append("R2 tool header present")

    # R3 syntax
    try:
        p = subprocess.run([AST, path], capture_output=True, text=True, timeout=300)
        ok = p.returncode == 0 and "SyntaxError" not in (p.stdout + p.stderr)
    except Exception:
        ok = False
    res["rules"]["R3_syntax"] = ok
    if not ok:
        res["fail"].append("R3 syntax")

    # R4 code shape
    lines = raw.split(b"\n")
    if lines:
        codeish = sum(1 for l in lines if l and CODEISH.match(l.decode("latin1", "replace")))
        ratio = codeish / len(lines)
    else:
        ratio = 0
    res["rules"]["R4_codeish_ratio"] = round(ratio, 3)
    ok = ratio > 0.6
    if not ok:
        res["fail"].append(f"R4 codeish={ratio:.2f}")

    # R5 structure markers (family-adaptive: setmetatable-based VMs (v15.1) or
    # table-literal VMs ({...function...}):X(); (v14.8/v14.9) both qualify)
    t = raw.decode("latin1")
    tail_ok = bool(TAIL_PAT.search(raw.rstrip()))
    structure_ok = ("function" in t) and ("setmetatable" in t or tail_ok)
    res["rules"]["R5_structure"] = structure_ok
    res["rules"]["R5_tail_loader"] = tail_ok
    if not structure_ok:
        res["fail"].append("R5 missing structure markers")

    # R6 printable ratio
    printable = sum(1 for b in raw if 32 <= b < 127 or b in (9, 10, 13))
    pratio = printable / max(1, len(raw))
    res["rules"]["R6_printable"] = round(pratio, 3)
    ok = pratio >= 0.85
    if not ok:
        res["fail"].append(f"R6 printable={pratio:.2f}")

    # R7 placeholders
    ok = not PLACEHOLDER_PAT.search(t)
    res["rules"]["R7_no_placeholder"] = ok
    if not ok:
        res["fail"].append("R7 placeholder residue")

    # R8 declared length
    if declared_len is not None:
        ok = len(raw) == declared_len
        res["rules"]["R8_declared_len"] = f"{len(raw)}=={declared_len}"
        if not ok:
            res["fail"].append(f"R8 size {len(raw)} != declared {declared_len}")
    return res


def declared_lens_from_runs():
    """Parse declared payload lengths from saved capture runs."""
    out = {}
    run_dir = os.path.join(REPO, "work", CORPUS, "runs")
    for fn in os.listdir(run_dir):
        if not (fn.endswith("_r1.txt") or fn.endswith("_natcap.txt") or fn.endswith("_natcap_bg.txt")):
            continue
        stem = fn.replace("_r1.txt", "").replace("_natcap_bg.txt", "").replace("_natcap.txt", "")
        ssize = None
        sp = os.path.join(SDIR, stem + ".lua")
        if os.path.exists(sp):
            ssize = os.path.getsize(sp)
        raw = open(os.path.join(run_dir, fn), "rb").read()
        MB = b"\x01@LOADSTRING_SRC@\x01"
        i = 0
        while True:
            j = raw.find(MB, i)
            if j < 0:
                break
            p2 = j + len(MB)
            a = raw.index(b"@", p2)
            n = int(raw[p2:a])
            b2 = raw.index(b"@", a + 1)
            ln = int(raw[a + 1:b2])
            i = b2 + 2 + ln
            if ssize is not None and ln != ssize and ln > 1000:
                out[stem] = ln
    return out


def main():
    stems = [a for a in sys.argv[1:] if not a.startswith("-")]
    declared = declared_lens_from_runs()
    files = sorted(os.listdir(OUTD)) if os.path.isdir(OUTD) else []
    targets = []
    for f in files:
        if not f.endswith("_deob_chunk.lua"):
            continue
        stem = f.replace("_deob_chunk.lua", "")
        if stems and stem not in stems:
            continue
        targets.append((os.path.join(OUTD, f), stem))
    if not targets:
        print("no deob outputs found")
        return 1
    npass = 0
    for path, stem in targets:
        r = check_file(path, declared.get(stem))
        verdict = "PASS" if not r["fail"] else "FAIL: " + "; ".join(r["fail"])
        print(f"{stem}: {verdict}  (size={r['size']} codeish={r['rules']['R4_codeish_ratio']} "
              f"printable={r['rules']['R6_printable']} tail={r['rules']['R5_tail_loader']})")
        npass += 0 if r["fail"] else 1
    print(f"\n{npass}/{len(targets)} outputs pass all regex integrity rules")
    return 0 if npass == len(targets) else 2


if __name__ == "__main__":
    sys.exit(main())
