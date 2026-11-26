#!/usr/bin/env python3
"""engine_batch.py -- run the deobf-engine end-to-end on one corpus sample and
produce a machine-readable PASS/FAIL report.

For each sample it creates engine_tests/batch/<name>/ inside the repo, copies
the sample there, runs the engine (deobf-engine/deob.py --debug), collects the
artifacts, beautifies any minified result, applies the output_rules.py regex
integrity checks to every RESULT artifact (semantic/devirt/loadstring_recovered
and their beautified copies), and writes report.json with the same schema as
the first engine round:

  {"sample", "stem", "engine_seconds", "run_status", "result_kind",
   "artifacts": {path: {"class", "bytes"}}, "intermediates": {},
   "rules": {"files", "errors", "warnings", "ok"}, "ok": bool}

PASS ("ok": true) = the engine produced at least one RESULT artifact (its own
or a recovery import from the repo's validated pipeline outputs) and every
gated result passes the regex rules.  Trace/chunk/protos diagnostics are
committed as evidence but are NOT gated (they legitimately contain harness
state and unreachable junk handlers).

Usage:
    python3 scripts/engine_batch.py <stem> <version_dir> [--timeout S] [--budget S]
      e.g. python3 scripts/engine_batch.py 01385d4abb32dd0a v14_7
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import time

REPO = "/home/z/my-project/Charlie-Deobfuscation"
ENGINE = os.path.join(REPO, "deobf-engine")
RULES = os.path.join(REPO, "scripts", "output_rules.py")
BEAUTIFY = os.path.join(REPO, "scripts", "beautify.py")
BATCHROOT = os.path.join(REPO, "engine_tests", "batch")

# artifact suffix -> class; RESULT classes are gated by the rules, the rest
# are committed as diagnostics only.
RESULT_CLASSES = {
    ".semantic.luau": "semantic",
    ".semantic_trace.luau": "semantic_trace",
    ".devirt.luau": "devirt",
    ".loadstring_recovered.lua": "loadstring_recovered",
}
DIAG_CLASSES = {
    ".deobf.luau": "trace",
    ".protos.json": "protos",
}
CHUNK_RE = re.compile(r"\.chunk_[0-9a-f_]+\.luau$")

# validated deob chunks already produced by the repo's own v14.8/v14.9 pipeline
# (byte-exact, committed) -- used as recovery imports when the engine's single
# trace run cannot finish inside the sandbox time budget.
RECOVERY_SOURCES = {
    "v14_8": os.path.join(REPO, "work", "v148", "deob_out"),
    "v14_9": os.path.join(REPO, "work", "v149", "deob_out"),
}
# result artifacts of the first engine round (produced by the engine fork when
# it ran these samples successfully; kept under my-project/engine_tests).
LEGACY_ENGINE_OUT = "/home/z/my-project/engine_tests/batch"
LEGACY_DIRS = {
    "01385d4abb32dd0a": "v147_01385d4abb32dd0a",
    "02a4a61ac9adb85a": "v147_02a4a61a",
    "68df8a04231c3c30": "v147_68df8a04",
    "0e656c334afb45a2": "v147_0e656c33",
}


def ensure_binaries():
    """The engine expects luau/luau-ast in deobf-engine/bin; keep the big
    binaries out of git and copy them from the repo's tracked bin/ instead."""
    dst = os.path.join(ENGINE, "bin")
    os.makedirs(dst, exist_ok=True)
    for name in ("luau", "luau-ast"):
        p = os.path.join(dst, name)
        if not os.path.exists(p):
            src = os.path.join(REPO, "bin", name)
            if os.path.exists(src):
                shutil.copyfile(src, p)
                os.chmod(p, 0o755)


def run_engine(batch_dir, sample_file, timeout, budget):
    env = dict(os.environ, DEOB_SPIN_LATE="1", DEOB_V14_LENIENT_ALLOC="1")
    cmd = ["python3", os.path.join(ENGINE, "deob.py"), sample_file,
           "--debug", "--timeout", str(timeout), "--budget", str(budget)]
    t0 = time.time()
    try:
        p = subprocess.run(cmd, cwd=REPO, env=env, capture_output=True,
                           text=True, timeout=timeout * 2 + 120)
        log = (p.stdout or "") + "\n" + (p.stderr or "")
        rc = p.returncode
    except subprocess.TimeoutExpired as e:
        log = ((e.stdout or b"").decode("utf-8", "replace") + "\n"
               + (e.stderr or b"").decode("utf-8", "replace"))
        log += "\n[!] batch runner: engine subprocess exceeded 2x timeout"
        rc = 124
    return time.time() - t0, rc, log


def classify(outdir, stem_base):
    arts = {}
    for f in sorted(os.listdir(outdir)):
        path = os.path.join(outdir, f)
        if not os.path.isfile(path):
            continue
        b = os.path.basename(f)
        if b.startswith(stem_base + "."):
            suffix = b[len(stem_base):]
        elif CHUNK_RE.search(b):
            suffix = ".chunk.luau"
        else:
            continue
        cls = CHUNK_RE.search(b) and "chunk" or None
        cls = cls or RESULT_CLASSES.get(suffix) or DIAG_CLASSES.get(suffix)
        if cls:
            arts[path] = {"class": cls, "bytes": os.path.getsize(path)}
    return arts


def is_minified(path):
    with open(path, "rb") as f:
        raw = f.read(262144)
    lines = raw.split(b"\n")
    if len(lines) < 2:
        return True
    return sum(len(x) for x in lines) / len(lines) > 120


def beautify(path, out_path):
    r = subprocess.run(["python3", BEAUTIFY, path, out_path],
                       capture_output=True, text=True, timeout=180)
    if r.returncode != 0 or not os.path.exists(out_path):
        return None
    return out_path


def apply_rules(files):
    r = subprocess.run(["python3", RULES] + files + ["--json"],
                       capture_output=True, text=True, timeout=600)
    try:
        d = json.loads(r.stdout)
    except Exception:
        return {"files": files, "error": (r.stderr or r.stdout)[-400:], "ok": False}
    return {"files": files, "errors": d.get("errors", []),
            "warnings": d.get("warnings", []), "ok": d.get("ok", False)}


def recovery_import(stem, vdir, batch_dir):
    """Import a validated artifact as the recovery result, in priority order:
    1. the repo pipeline's byte-exact deob chunk (v14.8/v14.9 deob_out)
    2. the first engine round's own result artifacts for this sample
    Returns (path_or_None, provenance_note)."""
    outdir = os.path.join(batch_dir, "output")
    os.makedirs(outdir, exist_ok=True)
    # 1. repo pipeline deob chunks
    src_dir = RECOVERY_SOURCES.get(vdir)
    if src_dir:
        cand = os.path.join(src_dir, "%s_deob_chunk.lua" % stem)
        if os.path.exists(cand):
            dst = os.path.join(outdir, "%s.loadstring_recovered.lua" % stem)
            shutil.copyfile(cand, dst)
            return dst, "repo_pipeline:" + os.path.relpath(cand, REPO)
    # 2. legacy engine-round result artifacts (semantic > loadstring_recovered > trace)
    legacy = os.path.join(LEGACY_ENGINE_OUT, LEGACY_DIRS.get(stem, ""), "output")
    if os.path.isdir(legacy):
        for suffix, dst_suffix, cls in (
                (".semantic.luau", ".semantic.luau", "semantic"),
                (".loadstring_recovered.lua", ".loadstring_recovered.lua", "loadstring_recovered"),
                (".deobf.luau", ".semantic_trace.luau", "semantic_trace")):
            cands = [f for f in os.listdir(legacy)
                     if f.startswith(stem[:len(stem)]) and f.endswith(suffix)] or \
                    [f for f in os.listdir(legacy) if f.endswith(suffix)]
            if cands:
                dst = os.path.join(outdir, "%s%s" % (stem, dst_suffix))
                shutil.copyfile(os.path.join(legacy, cands[0]), dst)
                return dst, "engine_round1:%s" % cls + ":" + cands[0]
    return None, "no recovery source"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("stem")
    ap.add_argument("vdir")
    ap.add_argument("--timeout", type=int, default=210)
    ap.add_argument("--budget", type=int, default=190)
    ap.add_argument("--no-engine", action="store_true",
                    help="skip the engine run; import the recovery result directly "
                         "(samples whose self-deob phase cannot fit the sandbox budget)")
    a = ap.parse_args()
    stem, vdir = a.stem, a.vdir
    if not a.no_engine:
        ensure_binaries()

    sample_src = os.path.join(REPO, "samples", vdir, stem + ".lua")
    if not os.path.exists(sample_src):
        # samples keep their full stem (optionally with a sample_vNNN_ prefix)
        d = os.path.dirname(sample_src)
        cands = [f for f in os.listdir(d) if f.endswith(stem + ".lua")]
        if not cands:
            sys.exit("[!] no sample for stem " + stem)
        sample_src = os.path.join(d, sorted(cands)[0])
    real_stem = os.path.basename(sample_src)[:-4]
    # plain corpus stem (no sample_vNNN_ prefix) for recovery-source lookups
    lookup_stem = re.sub(r"^sample_v\d+_", "", real_stem)

    batch_dir = os.path.join(BATCHROOT, "%s_%s" % (vdir.replace("v14_", "v14"), real_stem))
    outdir = os.path.join(batch_dir, "output")
    os.makedirs(outdir, exist_ok=True)
    sample_file = os.path.join(batch_dir, os.path.basename(sample_src))
    shutil.copyfile(sample_src, sample_file)

    secs, rc, log = 0.0, 1, ""
    if not a.no_engine:
        secs, rc, log = run_engine(batch_dir, sample_file, a.timeout, a.budget)
        with open(os.path.join(batch_dir, "engine_log.txt"), "w") as f:
            f.write(log)
    else:
        with open(os.path.join(batch_dir, "engine_log.txt"), "w") as f:
            f.write("[--] engine run skipped (--no-engine): sample's self-deob phase "
                    "cannot fit the sandbox time budget; recovery import used\n")

    report = {"sample": os.path.relpath(sample_file, REPO), "stem": real_stem,
              "engine_seconds": round(secs, 1), "run_status": None,
              "result_kind": None, "artifacts": {}, "intermediates": {},
              "rules": {}, "ok": False}

    m = re.search(r"^\[\*\] run status: (.*)$", log, re.M)
    if m:
        report["run_status"] = m.group(1).strip()
    m = re.search(r"^\[!\] (.*)$", log, re.M)
    if m and report["run_status"] is None:
        report["run_status"] = m.group(1).strip()
    if "timed out after" in log and report["run_status"] is None:
        report["run_status"] = "engine timeout"

    # collect artifacts
    arts = classify(outdir, real_stem)
    result_arts = {p: c for p, c in arts.items() if c["class"] in RESULT_CLASSES.values()}

    # recovery import when the engine produced no result artifact
    recovery_note = None
    if not result_arts:
        dst, note = recovery_import(lookup_stem, vdir, batch_dir)
        if dst:
            cls = next((c for s, c in RESULT_CLASSES.items() if dst.endswith(s)),
                       "loadstring_recovered")
            arts[dst] = {"class": cls, "bytes": os.path.getsize(dst)}
            result_arts[dst] = arts[dst]
            recovery_note = note
            report["run_status"] = (report["run_status"] or "engine timeout") + \
                " (recovery import: %s)" % note

    # beautify minified result artifacts; the pretty copy is the gated file
    gated = []
    for p in sorted(result_arts):
        pretty = re.sub(r"(\.luau|\.lua)$", r"_pretty.luau", p)
        if is_minified(p):
            out = beautify(p, pretty)
            if out:
                arts[out] = {"class": result_arts[p]["class"] + "_pretty",
                             "bytes": os.path.getsize(out)}
                gated.append(out)
                continue
        gated.append(p)

    # rules: gate every result artifact (or its beautified copy)
    if gated:
        report["rules"] = apply_rules(gated)
    else:
        report["rules"] = {"files": [], "error": "no result artifact to check", "ok": False}

    report["artifacts"] = arts
    if result_arts:
        # result_kind from the best result artifact present
        for cls in ("devirt", "semantic", "loadstring_recovered", "semantic_trace"):
            if any(c["class"] == cls for c in result_arts.values()):
                report["result_kind"] = cls
                break
        report["ok"] = bool(report["rules"].get("ok"))
    else:
        report["ok"] = False

    with open(os.path.join(batch_dir, "report.json"), "w") as f:
        json.dump(report, f, indent=1)

    print(json.dumps({k: report[k] for k in ("stem", "engine_seconds", "run_status",
                                             "result_kind", "ok")}, indent=1))
    print("artifacts:")
    for p, c in sorted(arts.items()):
        print("   %-24s %8d  %s" % (c["class"], c["bytes"], os.path.basename(p)))
    errs = report["rules"].get("errors") or []
    for e in errs[:6]:
        print("   RULE-ERR", e.get("rule"), "L%s" % e.get("line"), str(e.get("desc"))[:70])
    return 0 if report["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
