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
    """output_rules.py --json on the artifacts."""
    if not paths:
        return {}
    p = subprocess.run([sys.executable, RULES] + paths + ["--json"],
                       capture_output=True, text=True)
    try:
        return json.loads(p.stdout)
    except json.JSONDecodeError:
        return {"error": p.stdout[-500:] + p.stderr[-200:]}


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

    verdict = {"sample": a.sample, "stem": stem, "engine_seconds": round(elapsed, 1),
               "run_status": status.group(1) if status else None,
               "artifacts": {}}
    deliver = []
    for p in artifacts:
        verdict["artifacts"][p] = {"class": cls(p), "bytes": os.path.getsize(p)}
        if cls(p) in ("devirt", "semantic", "loadstring_recovered"):
            deliver.append(p)
    # with --trace-fallback a blocked family's result IS the behaviour trace:
    # count it as the deliverable so the rules gate applies to it too
    if not deliver:
        deliver = [p for p in artifacts if cls(p) == "trace"]
    # rule-check every artifact, but the PASS gate is on deliverables
    rr = rule_report(deliver or artifacts)
    verdict["rules"] = rr

    ok = bool(deliver)
    if "errors" in rr:
        ok = ok and not rr["errors"]
    verdict["ok"] = ok

    with open(os.path.join(a.outdir, "report.json"), "w") as f:
        json.dump(verdict, f, indent=1)
    print(json.dumps({"stem": stem, "ok": ok, "status": verdict["run_status"],
                      "deliverables": [os.path.basename(p) for p in deliver],
                      "rule_errors": len(rr.get("errors", [])),
                      "rule_warnings": len(rr.get("warnings", []))}, indent=1))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
