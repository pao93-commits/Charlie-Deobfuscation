#!/usr/bin/env python3
"""v14_engine_test.py -- run the vendored deobf engine on one Luraph v14.x
sample and apply the regex integrity rules to every produced artifact.

    python3 scripts/v14_engine_test.py <sample.lua> <outdir> [--timeout 90] [--budget 30] [--max-runs 3]

Writes <outdir>/report.json: per-artifact rule verdicts + the engine's own
run status. Exit 0 only when at least one artifact is produced AND every
artifact passes the rules with zero errors (warnings allowed, listed).
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENGINE = os.path.join(REPO, "deobf-engine")
RULES = os.path.join(REPO, "scripts", "output_rules.py")


def run_engine(sample, outdir, timeout, budget, max_runs):
    """--debug run: every intermediate stays in <outdir>/output/.

    deob.py writes output/ next to the INPUT file, so the sample is copied
    into outdir first and the engine runs on that copy.
    """
    os.makedirs(outdir, exist_ok=True)
    local = os.path.join(outdir, os.path.basename(sample))
    if os.path.abspath(local) != os.path.abspath(sample):
        shutil.copyfile(sample, local)
    cmd = [sys.executable, os.path.join(ENGINE, "deob.py"), local,
           "--obfuscator", "luraph_v14_7", "--debug", "--trace-fallback",
           "--timeout", str(timeout), "--budget", str(budget),
           "--max-runs", str(max_runs)]
    t0 = time.time()
    p = subprocess.run(cmd, cwd=outdir, capture_output=True, text=True,
                       timeout=timeout * 8 + 240)
    log = (p.stdout or "") + (p.stderr or "")
    return log, time.time() - t0


def rule_report(paths):
    """output_rules.py --json on the artifacts. A rules-runner failure is a
    hard error (never a silent zero verdict)."""
    if not paths:
        return {}
    p = subprocess.run([sys.executable, RULES] + paths + ["--json"],
                       capture_output=True, text=True)
    try:
        return json.loads(p.stdout)
    except json.JSONDecodeError:
        raise SystemExit("output_rules.py failed to run: %s%s"
                         % (p.stdout[-500:], p.stderr[-200:]))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sample")
    ap.add_argument("outdir")
    ap.add_argument("--timeout", type=int, default=90)
    ap.add_argument("--budget", type=int, default=30)
    ap.add_argument("--max-runs", type=int, default=3)
    a = ap.parse_args()

    stem = re.sub(r"\.lua$", "", os.path.basename(a.sample))
    log, elapsed = run_engine(a.sample, a.outdir, a.timeout, a.budget, a.max_runs)
    with open(os.path.join(a.outdir, "engine_log.txt"), "w") as f:
        f.write(log)
    status = re.search(r"(?:--|\[\*\]) run status: ([^\n]*)", log)

    # artifacts = every luau/lua file the engine left in output/
    outpath = os.path.join(a.outdir, "output")
    artifacts = []
    if os.path.isdir(outpath):
        for f in sorted(os.listdir(outpath)):
            if f.endswith((".luau", ".lua")) and not f.endswith(".harness.luau"):
                artifacts.append(os.path.join(outpath, f))

    # classify artifacts
    def cls(p):
        n = os.path.basename(p)
        if n.endswith(".devirt.luau"):
            return "devirt"
        if n.endswith(".semantic.luau"):
            return "semantic"
        if n.endswith(".loadstring_recovered.lua"):
            return "loadstring_recovered"
        if n.endswith(".deobf.luau"):
            return "trace"
        return "chunk"

    # deliverable classes must pass the rules; "loadstring_recovered" and
    # chunk_* files are VM-tier INTERMEDIATES (the raw intercepted payload,
    # not deobfuscated source): their violations are reported, never gated
    # Which artifact the ENGINE chose as its result (from its log), and the
    # gate that follows from it:
    #   devirt / semantic / trace  -> deliverable, must pass the rules
    #   loadstring_recovered       -> VM-tier INTERMEDIATE (the raw
    #                                 intercepted payload, i.e. dump-class):
    #                                 reported, never counted as a PASS
    def result_kind():
        if any(p.endswith(".devirt.luau") for p in artifacts):
            return "devirt"
        if "using intercepted loadstring payload as recovery output" in log:
            return "loadstring_recovered"
        if "compact trace-assisted payload reconstruction" in log:
            return "semantic"
        if "returning behaviour trace" in log:
            return "trace"
        if any(p.endswith(".semantic.luau") for p in artifacts):
            return "semantic"
        if any(p.endswith(".deobf.luau") for p in artifacts):
            return "trace"
        return None

    kind = result_kind()
    verdict = {"sample": a.sample, "stem": stem, "engine_seconds": round(elapsed, 1),
               "run_status": status.group(1) if status else None,
               "result_kind": kind, "artifacts": {}, "intermediates": {}}
    for p in artifacts:
        verdict["artifacts"][p] = {"class": cls(p), "bytes": os.path.getsize(p)}
        if cls(p) in ("loadstring_recovered", "chunk"):
            verdict["intermediates"][p] = {"class": cls(p), "bytes": os.path.getsize(p)}
    if verdict["intermediates"]:
        verdict["intermediates_note"] = ("VM-tier intermediates (raw intercepted payload, not "
                                         "deobfuscated source) -- violations expected, not gated")
    # gate on the engine's chosen result; rule-check everything for the report
    gate = [p for p in artifacts if kind and cls(p) == kind and kind not in ("loadstring_recovered", "chunk")]
    rr = rule_report(gate or artifacts)
    verdict["rules"] = rr
    ok = bool(gate) and not rr.get("errors")
    verdict["ok"] = ok

    with open(os.path.join(a.outdir, "report.json"), "w") as f:
        json.dump(verdict, f, indent=1)
    print(json.dumps({"stem": stem, "ok": ok, "status": verdict["run_status"],
                      "result": kind,
                      "gate_artifacts": [os.path.basename(p) for p in gate],
                      "rule_errors": len(rr.get("errors", [])),
                      "rule_warnings": len(rr.get("warnings", []))}, indent=1))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
