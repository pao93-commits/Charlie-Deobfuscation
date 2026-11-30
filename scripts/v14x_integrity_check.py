#!/usr/bin/env python3
"""Back-catalog integrity check: apply regex rules R1-R7 to the committed
v14.8 / v14.9 deob chunks (v14.7 had a different deliverable class:
runs-to-completion samples, no chunk outputs -- checked separately).

Rules adapted to the v14.x chunk shape `local Z=...;return({...}):X();`:
  R1 nonblank, R2 syntax (luau-ast), R3 vm-structure tail `}):<entry>();`,
  R4 no banner, R5 no header, R6 readable (functions>10, printable>90%),
  R7 sample-pair: a matching obfuscated sample exists in samples/v14_X/.
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau-ast")

TAIL = re.compile(r"\}\s*\)\s*:\s*(\w+)\s*\(\s*\)\s*;\s*$")


def check(path, sdir):
    stem = os.path.basename(path).split("_deob_chunk")[0]
    res = {"stem": stem, "rules": {}}
    raw = open(path, "rb").read()
    t = raw.decode("utf8", "surrogateescape")
    res["size"] = len(raw)
    res["rules"]["R1_nonblank"] = len(raw) > 1000
    r = subprocess.run([BIN, path], capture_output=True, timeout=120)
    res["rules"]["R2_syntax"] = r.returncode == 0
    m = TAIL.search(t)
    res["entry"] = m.group(1) if m else None
    res["rules"]["R3_vm_structure"] = m is not None
    res["rules"]["R4_no_banner"] = "protected using Luraph" not in t
    res["rules"]["R5_no_header"] = "deobfuscated by" not in t.lower()
    nfun = len(re.findall(r"\bfunction\b", t))
    printable = sum(1 for b in raw if 32 <= b < 127 or b in (9, 10, 13))
    res["rules"]["R6_readable"] = (nfun > 10 and printable / max(1, len(raw)) > 0.9
                                   and "\x00" not in t)
    res["rules"]["R7_sample_pair"] = os.path.exists(os.path.join(sdir, stem + ".lua"))
    return res


if __name__ == "__main__":
    targets = [
        (os.path.join(REPO, "work", "v149", "deob_out"),
         os.path.join(REPO, "samples", "v14_9")),
        (os.path.join(REPO, "work", "v148", "deob_out"),
         os.path.join(REPO, "samples", "v14_8")),
    ]
    RULES = ["R1_nonblank", "R2_syntax", "R3_vm_structure", "R4_no_banner",
             "R5_no_header", "R6_readable", "R7_sample_pair"]
    rows = []
    for outd, sdir in targets:
        if not os.path.isdir(outd):
            continue
        for f in sorted(os.listdir(outd)):
            if f.endswith("_deob_chunk.lua"):
                rows.append(check(os.path.join(outd, f), sdir))
    lines = ["# v14.8 + v14.9 back-catalog integrity report (rules R1-R7)", "",
             "| corpus | sample | size | entry | " + " | ".join(RULES) + " | PASS |",
             "|---|---|---|---|" + "|".join(["---"] * len(RULES)) + "|---|"]
    npass = 0
    for r in rows:
        ok = all(r["rules"].values())
        npass += ok
        corpus = "v14.9" if r["stem"] in (
            "1cbbc01d3bdfffc3", "1d15a018dc5c5b9f", "2358f7701ef122a8",
            "77dca39661a9917e", "ab0cc948f848bf0c", "bd874ba30272d915",
            "e462eaaccbac09b0") else "v14.8"
        lines.append(
            f"| {corpus} | {r['stem']} | {r['size']} | :{r['entry']} | " +
            " | ".join("OK" if r["rules"][k] else "FAIL" for k in RULES) +
            f" | {'PASS' if ok else 'FAIL'} |")
    lines.append("")
    lines.append(f"RESULT: {npass}/{len(rows)} chunks pass all rules")
    rep = os.path.join(REPO, "work", "integrity_report_v14.md")
    open(rep, "w").write("\n".join(lines) + "\n")
    print("\n".join(lines))
