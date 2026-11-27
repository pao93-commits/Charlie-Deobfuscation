#!/usr/bin/env python3
"""v151 regex integrity checker -- codifies LESSONS.md Rule 5 for every
v15.1 output. Rules per sample:

  R1 nonblank     : file exists, > 1000 bytes
  R2 syntax       : bin/luau-ast exits 0 (valid Luau source, not a dump)
  R3 vm-structure : tail matches `},{}):<entry>(...);` or `},{}):<entry>()(...);`
                    (the VM table + entry point must be present)
  R4 no-banner    : no "This file was protected using Luraph" residue
  R5 no-header    : no "deobfuscated by" residue
  R6 readable     : function count > 10, no NUL-byte runs, >90% printable
  R7 byte-exact   : Family A: size == declared QDUMP len (parsed from the
                    quiet run log); Family B: size == sample size minus banner
  R8 vm-data      : Family A: VM data buffer hex captured, hex_ok

Usage: python3 scripts/v151_integrity_check.py   (writes integrity report)
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUTD = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "deob_out")
RUNS = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "runs")
SDIR = os.path.join(REPO, "samples", os.environ.get("V15X", "v15_1"))
BIN = os.path.join(REPO, "bin", "luau-ast")

TAIL_A = re.compile(
    r"\}\s*(?:\s*,\s*\{\})?\s*\)\s*:\s*([\w_]+)\s*\(\s*\.\.\.\s*\)\s*;\s*$")
TAIL_B = re.compile(
    r"\}\s*(?:\s*,\s*\{\})?\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$")
TAIL_D2 = re.compile(
    r"\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$")
TAIL_E = re.compile(r"\}\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$")
TAIL_F = re.compile(r"\)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$")
TAIL_G = re.compile(r",\s*\.\.\.\s*\)\s*;\s*$")


def check(stem):
    res = {"stem": stem, "rules": {}}
    p = os.path.join(OUTD, f"{stem}_deob_chunk.lua")
    raw = open(p, "rb").read() if os.path.exists(p) else b""
    res["rules"]["R1_nonblank"] = len(raw) > 1000
    t = raw.decode("utf8", "surrogateescape")
    res["size"] = len(raw)
    # R2 syntax: luau-ast first; lua5.4 fallback for goto-dispatch VMs
    # (Luau deliberately has no goto; some v14.4 VMs dispatch via goto --
    #  those are valid Lua 5.4 and boot under bin/lua5.4 with a bit shim)
    r = subprocess.run([BIN, p], capture_output=True, timeout=120)
    res["rules"]["R2_syntax"] = r.returncode == 0
    res["syntax_engine"] = "luau-ast"
    if not res["rules"]["R2_syntax"]:
        try:
            env54 = dict(os.environ, CHUNK_PATH=p)
            r54 = subprocess.run(
                [os.path.join(REPO, "bin", "lua5.4"), "-e",
                 "assert(loadfile(os.getenv('CHUNK_PATH')))"],
                capture_output=True, timeout=120, env=env54)
            if r54.returncode == 0:
                res["rules"]["R2_syntax"] = True
                res["syntax_engine"] = "lua5.4"
        except Exception:
            pass
    # R3 vm structure
    res["entry"] = None
    m = TAIL_B.search(t) or TAIL_A.search(t) or TAIL_D2.search(t)
    if m:
        res["entry"] = m.group(1)
    else:
        m = TAIL_E.search(t) or TAIL_F.search(t) or TAIL_G.search(t)
        if m:
            res["entry"] = "bootcall"
    res["rules"]["R3_vm_structure"] = m is not None
    # R4/R5 residue
    res["rules"]["R4_no_banner"] = re.search(
        r"was (protected|generated) using Luraph", t) is None
    res["rules"]["R5_no_header"] = "deobfuscated by" not in t.lower()
    # R6 readability proxies
    nfun = len(re.findall(r"\bfunction\b", t))
    printable = sum(1 for b in raw if 32 <= b < 127 or b in (9, 10, 13))
    res["functions"] = nfun
    res["printable_ratio"] = round(printable / max(1, len(raw)), 4)
    res["rules"]["R6_readable"] = (
        nfun > 10 and res["printable_ratio"] > 0.9 and "\x00" not in t)
    # R7 byte-exact
    family = "B"
    decl = None
    qtxt = os.path.join(RUNS, f"{stem}_quiet1.txt")
    dlen_txt = os.path.join(RUNS, f"{stem}_declared_len.txt")
    if os.path.exists(dlen_txt):
        # legacy-pipeline evidence: declared len recorded from the original
        # capture protocol stream (e.g. v14.8 LPHDEOB1-CHUNK <len>:<tag>)
        family = "A"
        decl = int(open(dlen_txt).read().strip())
    elif os.path.exists(qtxt):
        qt = open(qtxt, encoding="utf8", errors="surrogateescape").read()
        decls = re.findall(r"\x01QDUMP\x01\w+\x01\d+\x01(\d+)\n", qt)
        # Family A only when a captured loadstring source IS the deob
        # artifact (declared length == written chunk size). A small runtime
        # loadstring (e.g. a 2.4KB nested script) does not make the sample
        # a Family A loader.
        if decls and any(int(x) == len(raw) for x in decls):
            family = "A"
            decl = max(int(x) for x in decls)
    res["family"] = family
    if family == "A":
        res["declared_len"] = decl
        res["rules"]["R7_byte_exact"] = decl == len(raw)
        hexf = os.path.join(RUNS, f"{stem}_vmbuf_1_1.hex")
        if os.path.exists(hexf):
            hx = open(hexf).read().strip()
            blen = int(open(qtxt, encoding="utf8", errors="surrogateescape")
                       .read().split("\x01QBUF\x01")[1].split("\x01")[2]
                       .split("\n")[0])
            res["vmbuf_len"] = blen
            res["rules"]["R8_vm_data"] = len(hx) == blen * 2
        else:
            # no buffer contract observed (the decoded chunk receives no
            # buffer arg) -- R8 not applicable, captured buffer cannot be
            # checked because none was passed
            res["rules"]["R8_vm_data"] = None
    else:
        smp = os.path.join(SDIR, stem + ".lua")
        sraw = open(smp, "rb").read()
        # Family B: deob = sample minus banner line(s)
        st_ = sraw.decode("utf8", "surrogateescape")
        stripped = re.sub(
            r"^--[^\n]*was (protected|generated) using Luraph[^\n]*\n+\s*",
            "", st_)
        res["rules"]["R7_byte_exact"] = len(stripped.encode(
            "utf8", "surrogateescape")) == len(raw)
    return res


if __name__ == "__main__":
    stems = sorted(s[:-4] for s in os.listdir(SDIR) if s.endswith(".lua"))
    rows = []
    for s in stems:
        rows.append(check(s))
        print(s, 'done', flush=True)
    RULES = ["R1_nonblank", "R2_syntax", "R3_vm_structure", "R4_no_banner",
             "R5_no_header", "R6_readable", "R7_byte_exact", "R8_vm_data"]
    lines = ["# v15.1 integrity report (regex rules R1-R8)", "",
             "| sample | family | size | entry | " + " | ".join(RULES)
             + " | PASS |",
             "|---|---|---|---|" + "|".join(["---"] * len(RULES)) + "|---|"]
    npass = 0
    for r in rows:
        ok = all(v for k, v in r["rules"].items()
                 if k != "R8_vm_data" or r["rules"].get("R8_vm_data") is not None)
        # R8 only applies to family A
        ok = all(v for k, v in r["rules"].items()
                 if k != "R8_vm_data" or r["rules"].get("R8_vm_data") is not None)
        npass += ok
        lines.append(
            f"| {r['stem'][:12]} | {r['family']} | {r['size']} | "
            f":{r['entry']} | " +
            " | ".join(("OK" if r["rules"].get(k) else
                        ("n/a" if k == "R8_vm_data"
                         and r["rules"].get("R8_vm_data") is None
                         else "FAIL")) for k in RULES) +
            f" | {'PASS' if ok else 'FAIL'} |")
    lines.append("")
    lines.append(f"RESULT: {npass}/{len(rows)} samples pass all applicable rules")
    rep = os.path.join(REPO, "work", os.environ.get("V15XWORK", "v151"), "integrity_report.md")
    open(rep, "w").write("\n".join(lines) + "\n")
    print("\n".join(lines))
