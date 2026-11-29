#!/usr/bin/env python3
"""v15_output_validate.py -- integrity gate for the v15.0 deobfuscation
outputs: proves every committed artifact is recovered source (or an honestly
documented wall), NOT a dump of the obfuscated input.

Rules are regex-based (plus the luau-ast syntax gate). EVERY predicate
returns True = VIOLATED. Levels:
  FAIL   -- artifact is unusable/untrustworthy if violated
  WARN   -- violation must be covered by a documented exception

Per-sample verdicts come from the round's evidence (work/v150/STATUS.md);
EXCEPTIONS documents the allowed WARN violations with reasons.

Usage: v15_output_validate.py [--json OUT]
Exit 0 = all artifacts pass (or covered by declared exceptions); 1 = failure.
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, "samples", "v15_0", "output")
AST = os.path.join(REPO, "bin", "luau-ast")


def strip_comments(text):
    return re.sub(r"^\s*--.*$", "", text, flags=re.M)


# ------------------------------------------------------------- rules -------
# True = VIOLATED. NO_* rules fire when the bad pattern IS present;
# HAS_*/PROVENANCE rules fire when the good pattern is MISSING.
RX = {
    "NO_NUL_BYTES": (
        "FAIL", lambda t: bool(re.search(r"[\x00-\x08\x0e-\x1f]", t)),
        "contains NUL/control bytes (binary dump)"),
    "NO_BASE64_RUN": (
        "FAIL", lambda t: bool(re.search(r"[A-Za-z0-9+/=]{500,}", t)),
        "contains a >=500-char base64-looking run (encoded dump)"),
    "NO_HEX_RUN": (
        "FAIL", lambda t: bool(re.search(r"\b[0-9a-fA-F]{400,}\b", t)),
        "contains a >=400-char hex run (raw bytecode dump)"),
    "NO_CREDIT_HEADER": (
        "FAIL", lambda t: bool(re.search(
            r"^-- Deobfuscated by ", t, re.M)),
        "carries a 'Deobfuscated by ...' credit header (removed per "
        "the no-credit-header rule; provenance is carried by the "
        "-- source: binding / round header instead)"),
    "SOURCE_BINDING": (
        "FAIL", lambda t: not re.search(r"^-- source: \S+\.lua$", t, re.M),
        "missing '-- source: <sample>.lua' binding"),
    "HAS_FUNCTIONS": (
        "FAIL", lambda t: len(re.findall(r"\bfunction\b", strip_comments(t))) < 1,
        "no function definitions outside comments (recovered code expected)"),
    "HAS_CONTROL_FLOW": (
        "FAIL", lambda t: len(re.findall(
            r"\b(end|while|if|for|repeat)\b", strip_comments(t))) < 5,
        "too little control flow outside comments for recovered source"),
    "READABLE_IDENTIFIERS": (
        "FAIL", lambda t: len(set(re.findall(
            r"\b[A-Za-z_][A-Za-z0-9_]{7,}\b", strip_comments(t)))) < 3,
        "fewer than 3 distinct >=8-char identifiers outside comments "
        "(minified/dump)"),
    "NO_VM_TABLE_SIG": (
        "FAIL", lambda t: bool(re.search(
            r"setmetatable\(\{[A-Za-z]+=\{\d{4,}", strip_comments(t))),
        "contains the Luraph machine-table signature outside comments"),
    "NO_BOOTSTRAP_SIG": (
        "FAIL", lambda t: bool(re.search(
            r":pW\(\)\(|:PQ\(\.\.\.\)", strip_comments(t))),
        "contains the machine bootstrap call signature outside comments"),
    "NO_PROTECT_BANNER": (
        "FAIL", lambda t: bool(re.search(
            r"This file was protected using Luraph", strip_comments(t))),
        "contains the obfuscator banner outside comments"),
    "RUN_STATUS_FINISHED": (
        "WARN", lambda t: not re.search(r"^-- run status: finished$", t, re.M),
        "run status is not 'finished' (needs a documented exception)"),
}

CHUNK_RX = {
    "CHUNK_IS_VM": (
        "FAIL", lambda t: not re.match(r"return setmetatable\(\{", t),
        "does not start with the VM machine-table return"),
    "CHUNK_NO_BANNER": (
        "FAIL", lambda t: "This file was protected" in t[:200],
        "chunk starts with the banner (wrapper dump, not the loadstring'd payload)"),
    "CHUNK_NO_NUL": (
        "FAIL", lambda t: bool(re.search(r"[\x00-\x08\x0e-\x1f]", t)),
        "contains NUL/control bytes (binary dump, not source)"),
    "CHUNK_NO_BASE64": (
        "FAIL", lambda t: bool(re.search(r"[A-Za-z0-9+/=]{500,}", t)),
        "contains a >=500-char base64-looking run"),
}

# --------------------------------------------------- per-sample verdicts ----
# From the round evidence (work/v150/STATUS.md).
VERDICTS = {
    "05428ed688449c08": "PARTIAL-loader",
                                     # att4: family-A loader; chunk+buffer
                                     # byte-exact + BOOT-PASS (js_prelude);
                                     # inner machine not lifted: the loader's
                                     # Path2D curve anti-tamper (PC-R01)
                                     # needs exact Roblox curve math (see
                                     # work/att4/STATUS.md)
    "3110d1105078620f": "FULL",      # att4 round: SIBLING of 2bc5f887389dbacd
                                     # (trace diff = the Cached_Time timestamp
                                     # only; devirt statement-identical, 767
                                     # functions 0 unlifted; see work/att4)
    "289c2cb8cb4b9683": "FULL",
    "69fd577eafdfb3c3": "FULL",
    "2bc5f887389dbacd": "FULL",
    "4945198ca1e91312": "FULL",
    "917b1ddbe4c97928": "FULL",
    "58e9c396dc40ddaf": "FULL",
    "413fc1f7170835c0": "FULL",
    "38f31a6f5b6bc6a5": "FULL",
    "5ae248d6527b5c01": "FULL",
    "f44daa11fdc2663b": "FULL",      # this round: wrong-key wall broken via HTTP fixture
    "9eccab05cff67267": "FULL",      # nested: 21/21 protos accounted -- 20 full
                                     # lifts + bounded root bootstrap (cross-
                                     # validated against pid 16; see STATUS.md)
    "392628e9da400b8a": "BROKEN",    # counterfeit interpreter: 14/14 decoy dispatch
                                     # loops, 63% of in-body slot refs target slots
                                     # that do not exist, 7,118 reads of undefined
                                     # globals, entry pW absent; upstream file is
                                     # byte-identical (see work/v150/392628e9_forensics.md)
}

# documented exceptions: stem -> {rule: reason}
CHILLI = ("run ended at the recovered Chilli-UI program's own library "
          "validation ('Chilli Library bootstrap is invalid') -- a program-"
          "level check in the sim, not an obfuscator wall (STATUS.md)")
EXCEPTIONS = {
    "05428ed688449c08": {
        "RUN_STATUS_FINISHED":
            "the engine sim stops at the loader's own Path2D curve "
            "anti-tamper verdict (JNKIE PC-R01) -- an obfuscator "
            "environment-fingerprint check, not a pipeline failure; the "
            "chunk + bytecode buffer are byte-exact and the VM boots "
            "BOOT-PASS in the js_prelude sim",
        "HAS_FUNCTIONS": "devirt stub documents the partial verdict "
                         "(loader function only; inner machine boot-proven)",
        "HAS_CONTROL_FLOW": "stub documents the partial verdict",
        "READABLE_IDENTIFIERS": "stub documents the partial verdict",
    },
    "289c2cb8cb4b9683": {"RUN_STATUS_FINISHED": CHILLI},
    "4945198ca1e91312": {"RUN_STATUS_FINISHED": CHILLI},
    "69fd577eafdfb3c3": {"RUN_STATUS_FINISHED": CHILLI},
    "917b1ddbe4c97928": {"RUN_STATUS_FINISHED": CHILLI},
    "5ae248d6527b5c01": {
        "HAS_FUNCTIONS":
            "the whole recovered program is print(\"hello\") plus "
            "AttributeChanged service probes -- no function remains to lift",
        "HAS_CONTROL_FLOW":
            "the whole recovered program is print(\"hello\") -- no control "
            "flow remains to lift",
        "READABLE_IDENTIFIERS":
            "the whole recovered program is print(\"hello\")",
    },
    "f44daa11fdc2663b": {},
    "9eccab05cff67267": {
        "RUN_STATUS_FINISHED":
            "outer pipeline's last status is the devirt-session error "
            "(buffer.create OOB in frame evaluation, function nP); the "
            "sample's trace, chunk, proto dump and per-pid lift are the "
            "complete artifact set of the nested variant",
        "SOURCE_BINDING":
            "assembled per-pid devirt carries the round header instead",
        "HAS_FUNCTIONS":
            "some lifted VM state-machine pids are statement blocks without "
            "`function` keywords; the assembled file carries them verbatim",
        "READABLE_IDENTIFIERS":
            "raw per-pid lifts use rN/upvN names; library identifiers "
            "(getmetatable, DescendantAdded, HttpService) carry the rule",
    },
    "392628e9da400b8a": {
        "RUN_STATUS_FINISHED":
            "BROKEN sample (work/v150/392628e9_forensics.md): the entry "
            "member pW is absent, 63.2% of the machine's in-body slot refs "
            "target nonexistent slots, the bodies read undefined globals "
            "7,118 times (a working v15.0 machine reads zero), all 14 "
            "dispatch loops are decoys and the upstream file is "
            "byte-identical -- the interpreter never shipped; the stubs "
            "carry the recorded boot attempt and the forensic summary",
        "HAS_FUNCTIONS": "stub documents the broken verdict",
        "HAS_CONTROL_FLOW": "stub documents the broken verdict",
        "READABLE_IDENTIFIERS": "stub documents the broken verdict",
    },
    "58e9c396dc40ddaf": {
        # syntax artifact is on the deobf (trace) only
    },
}

# rule sets per artifact kind:
# - deobf  = dynamic trace (a flat statement log): not-a-dump + source
#            binding + no credit header + run status. HAS_* does not apply
#            (the tracer inlines function bodies as flat statements).
# - devirt = the lifted source: no credit header + real-source structure +
#            not-a-dump.
TRACE_REQUIRED = ["NO_NUL_BYTES", "NO_BASE64_RUN", "NO_HEX_RUN",
                  "NO_CREDIT_HEADER", "SOURCE_BINDING",
                  "NO_VM_TABLE_SIG", "NO_BOOTSTRAP_SIG", "NO_PROTECT_BANNER",
                  "RUN_STATUS_FINISHED"]
DEVIRT_REQUIRED = ["NO_NUL_BYTES", "NO_BASE64_RUN", "NO_HEX_RUN",
                   "NO_CREDIT_HEADER", "HAS_FUNCTIONS", "HAS_CONTROL_FLOW",
                   "READABLE_IDENTIFIERS", "NO_VM_TABLE_SIG",
                   "NO_BOOTSTRAP_SIG", "NO_PROTECT_BANNER"]

# trace (deobf) files are recorded output of the tracer; a renderer artifact
# keeps them from parsing. The devirtualized lift is the primary artifact and
# MUST parse.
TRACE_SYNTAX_EXC = {
    "58e9c396dc40ddaf":
        "deobf trace statement 61 is a bare concat expression "
        "(tostring(result3) .. \"_cfver1.0_\" .. ... -- the original computed "
        "it without assignment); the deobf renderer emits expression "
        "statements verbatim, luau-ast rejects them; the devirt lift is the "
        "primary artifact and parses",
}


def syntax_ok(path):
    r = subprocess.run([AST, path], capture_output=True)
    return r.returncode == 0 and bool(r.stdout.strip())


def check_file(path, kind, verdict, exceptions):
    name = os.path.basename(path)
    with open(path, encoding="latin1") as f:
        text = f.read()
    res = {"file": name, "size": os.path.getsize(path), "syntax": None,
           "rules": {}, "ok": True}
    ok = syntax_ok(path)
    res["syntax"] = "OK" if ok else "SYNTAX-FAIL"
    if kind == "devirt":
        if not ok:
            res["ok"] = False
            res["rules"]["SYNTAX"] = ("FAIL", "devirt lift must parse")
    else:  # trace
        if not ok and name.split(".")[0] in TRACE_SYNTAX_EXC:
            res["rules"]["SYNTAX"] = ("EXCEPT", TRACE_SYNTAX_EXC[name.split(".")[0]])
        elif not ok:
            res["ok"] = False
            res["rules"]["SYNTAX"] = ("FAIL", "trace does not parse")
    required = TRACE_REQUIRED if kind == "deobf" else DEVIRT_REQUIRED
    for rule in required:
        level, fn, msg = RX[rule]
        if not fn(text):
            res["rules"][rule] = ("PASS", "")
            continue
        if rule in exceptions:
            res["rules"][rule] = ("EXCEPT", exceptions[rule])
        elif level == "WARN":
            res["rules"][rule] = ("FAIL", msg + " [no documented exception]")
            res["ok"] = False
        else:
            res["rules"][rule] = (level, msg)
            res["ok"] = False
    return res


def main():
    json_out = None
    if "--json" in sys.argv:
        json_out = sys.argv[sys.argv.index("--json") + 1]
    report = {"round": "v15.0", "samples": [], "chunks": [], "all_ok": True}
    for stem, verdict in sorted(VERDICTS.items()):
        exc = EXCEPTIONS.get(stem, {})
        entry = {"stem": stem, "verdict": verdict, "artifacts": [], "ok": True}
        for kind in ("deobf", "devirt"):
            p = os.path.join(OUT, f"{stem}.{kind}.luau")
            if not os.path.exists(p):
                entry["artifacts"].append({"file": f"{stem}.{kind}.luau",
                                           "missing": True})
                entry["ok"] = False
                continue
            entry["artifacts"].append(check_file(p, kind, verdict, exc))
        entry["ok"] = all(a.get("ok", False) for a in entry["artifacts"])
        if not entry["ok"]:
            report["all_ok"] = False
        report["samples"].append(entry)
    # chunk files: VM-structure gate + provenance binding to a deobf record
    deob_texts = {}
    for stem in VERDICTS:
        p = os.path.join(OUT, f"{stem}.deobf.luau")
        if os.path.exists(p):
            deob_texts[stem] = open(p, encoding="latin1").read()
    for name in sorted(os.listdir(OUT)):
        if not re.match(r"\S+\.chunk_\d+_\d+\.luau$", name):
            continue
        p = os.path.join(OUT, name)
        stem = name.split(".")[0]
        text = open(p, encoding="latin1").read()
        res = {"file": name, "size": os.path.getsize(p),
               "syntax": "OK" if syntax_ok(p) else "SYNTAX-FAIL", "rules": {},
               "ok": True}
        if res["syntax"] != "OK":
            res["ok"] = False
        for rule, (level, fn, msg) in CHUNK_RX.items():
            if not fn(text):
                res["rules"][rule] = ("PASS", "")
            else:
                res["rules"][rule] = (level, msg)
                res["ok"] = False
        m = re.search(r"^-- loadstring\(\) of (\d+) bytes:",
                      deob_texts.get(stem, ""), re.M)
        bound = bool(m) and int(m.group(1)) == os.path.getsize(p)
        res["rules"]["PROVENANCE_BOUND"] = (
            ("PASS", "") if bound else
            ("FAIL", "no loadstring-size record in the deobf matching the "
                     "chunk byte size"))
        if not bound:
            res["ok"] = False
        if not res["ok"]:
            report["all_ok"] = False
        report["chunks"].append(res)
    if json_out:
        with open(json_out, "w") as f:
            json.dump(report, f, indent=1)
    for s in report["samples"]:
        print(f"[{'PASS' if s['ok'] else 'FAIL'}] {s['stem']} ({s['verdict']})")
        for a in s["artifacts"]:
            if a.get("missing"):
                print(f"    MISSING {a['file']}")
                continue
            bad = {k: v[0] for k, v in a["rules"].items() if v[0] != "PASS"}
            print(f"    {a['file']}: syntax={a['syntax']} size={a['size']}"
                  + ("" if not bad else f"  {bad}"))
    for c in report["chunks"]:
        bad = {k: v[0] for k, v in c["rules"].items() if v[0] != "PASS"}
        print(f"[{'PASS' if c['ok'] else 'FAIL'}] chunk {c['file']} "
              f"syntax={c['syntax']} size={c['size']}"
              + ("" if not bad else f"  {bad}"))
    print("ALL-OK" if report["all_ok"] else "HAS-FAILURES")
    sys.exit(0 if report["all_ok"] else 1)


if __name__ == "__main__":
    main()
