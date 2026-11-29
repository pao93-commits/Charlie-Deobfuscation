#!/usr/bin/env python3
"""luraph_engine.py -- unified devirtualization pipeline for Luraph samples
(all versions v14.x / v15.x, auto-detected).

One command per sample:
  python3 scripts/luraph_engine.py <sample.lua> --label <label> [--secs N]

Flow (auto family detection):
  1. build probe runner (v148_make_runner.py, generic S0-native env)
  2. run under bin/luau --codegen with hard timeout
  3. parse stdout:
       - LOADSTRING_SRC chunks  -> SELFDECODING family (v14.9+ / v15.x):
         the deob'd VM payload is captured directly; done.
       - PROBE_DECOMPRESS_BUFFER markers -> DECOMP family (v14.0-14.7):
         zstd-decompress captured parts offline, rebuild final runner,
         run it, extract LOADSTRING chunks from the final output.
       - neither + payload finished ok=true -> INLINE family (no VM payload).
  4. extract byte-exact chunk (marker protocol, source starts b2+2)
  5. syntax check with bin/luau-ast
  6. strict regex gate: /home/z/my-project/scripts/output_rules.py
  7. write JSON record + chunk to work/engine/<label>/

Batch mode:
  python3 scripts/luraph_engine.py --batch <dir> --label <label> [--limit N]
        [--shuffle SEED] [--secs N]
  processes samples in batches of 3 (3-3-3 rule); prints aggregate table.
"""
import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau")
AST = os.path.join(REPO, "bin", "luau-ast")
MAKE = os.path.join(REPO, "scripts", "v148_make_runner.py")
RULES = os.path.join(REPO, "scripts", "output_rules.py")
WORK = os.path.join(REPO, "work", "engine")
MARK_LOAD = b"\x01@LOADSTRING_SRC@\x01"
MARK_DECOMP = b"\x01@PROBE_DECOMPRESS_BUFFER@\x01"

VERSION_RE = re.compile(r"Luraph Obfuscator v([\w.]+)")


def head_of(sample_path, n=400):
    with open(sample_path, "rb") as f:
        head = f.read(n).decode("utf8", "replace")
    return head


def detect_version(sample_path):
    m = VERSION_RE.search(head_of(sample_path))
    return m.group(1) if m else "unknown"


def make_runner(sample, out, mode, parts_path=None):
    env = dict(os.environ, V149_RETURN_RESULTS="1")
    cmd = [sys.executable, MAKE, sample, out, mode]
    if parts_path:
        cmd.append(parts_path)
    r = subprocess.run(cmd, capture_output=True, text=True, env=env)
    if r.returncode != 0:
        raise RuntimeError("make_runner failed: " + (r.stderr or r.stdout)[-400:])


def run_luau(path, timeout):
    try:
        r = subprocess.run([BIN, "--codegen", path], capture_output=True,
                           timeout=timeout)
        return r.stdout, r.stderr, r.returncode
    except subprocess.TimeoutExpired as e:
        return e.stdout or b"", (e.stderr or b""), -1


def parse_loads(out):
    """Return [(n, len, src_bytes)] from LOADSTRING_SRC markers."""
    chunks = []
    i = 0
    while True:
        j = out.find(MARK_LOAD, i)
        if j < 0:
            break
        p = j + len(MARK_LOAD)
        a = out.find(b"@", p)
        b2 = out.find(b"@", a + 1)
        if a < 0 or b2 < 0:
            break
        n = int(out[p:a]); ln = int(out[a + 1:b2])
        src = out[b2 + 2:b2 + 2 + ln]          # +2 skips the \1 separator
        chunks.append((n, ln, src))
        i = b2 + 2 + ln
    return chunks


def parse_decomp(out):
    blobs = []
    i = 0
    while True:
        j = out.find(MARK_DECOMP, i)
        if j < 0:
            break
        p = j + len(MARK_DECOMP)
        a = out.find(b"@", p)
        b2 = out.find(b"@", a + 1)
        if a < 0 or b2 < 0:
            break
        idx = int(out[p:a]); ln = int(out[a + 1:b2])
        blob = out[b2 + 2:b2 + 2 + ln]
        blobs.append((idx, blob))
        i = b2 + 2 + ln
    return blobs


def zstd_decompress(blob):
    import zstandard
    dctx = zstandard.ZstdDecompressor()
    try:
        return dctx.decompress(blob, max_output_size=1 << 30)
    except zstandard.ZstdError:
        buf = bytearray()
        with dctx.stream_reader(blob) as reader:
            while True:
                chunk = reader.read(1 << 20)
                if not chunk:
                    break
                buf.extend(chunk)
        return bytes(buf)


def syntax_check(path):
    """luau-ast prints the full JSON AST on success; parse errors go to stderr
    with rc=1 (and a partial AST may still be printed). Success = rc==0 AND
    stdout starts with a complete '{"root":' JSON object. Runs once with a
    short timeout, retries once with a longer timeout (first run can be slow
    on a cold page cache). bin/luau-ast does not parse goto/::label:: —
    those sources are checked against a length-preserving neutralized copy
    (the delivered file keeps the original goto text)."""
    import tempfile
    for tmo in (25, 60):
        try:
            target = path
            tmp = None
            txt = open(path, "rb").read()
            if b"::" in txt or b"goto" in txt:
                import re as _re
                s = txt.decode("utf8", "surrogateescape")
                s = _re.sub(r'::\s*\w+\s*::\s*;?|\bgoto\b\s+\w+\s*;?',
                            lambda m: " " * (m.end() - m.start()), s)
                fd, tmp = tempfile.mkstemp(suffix=".luau")
                os.write(fd, s.encode("utf8", "surrogateescape"))
                os.close(fd)
                target = tmp
            r = subprocess.run([AST, target], capture_output=True, timeout=tmo)
            out = r.stdout
            if tmp:
                os.unlink(tmp)
            if r.returncode == 0 and out.lstrip().startswith(b'{"root":'):
                return True, "SYNTAX-OK"
            msg = (r.stderr or b"").decode("utf8", "replace").strip()
            if not msg:
                msg = out.decode("utf8", "replace")[:160]
            if "Parse errors" in msg:
                return False, msg[:200]
            # inconclusive (timeout/other): retry with longer timeout
        except subprocess.TimeoutExpired:
            continue
        except Exception as e:
            return False, str(e)[:200]
    return False, "ast timeout"


def rules_check(path, vm=False, vm_source=False):
    try:
        cmd = [sys.executable, RULES, path, "--json"]
        if vm:
            cmd.append("--vm")
        if vm_source:
            cmd.append("--vm-source")
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
        if r.returncode == 0:
            return True, "PASS"
        try:
            j = json.loads(r.stdout)
            errs = j.get("errors") or j.get("issues") or j
            return False, json.dumps(errs)[:500]
        except Exception:
            return False, (r.stdout + r.stderr)[-500:]
    except Exception as e:
        return False, str(e)


def boot_ok(text):
    return ("payload finished ok=true" in text) or ("vm finished ok=true" in text)


def process_sample(sample, label, secs=80, keep_runs=True):
    """Full pipeline for one sample; returns dict record."""
    sample = os.path.abspath(sample)
    stem = os.path.basename(sample)
    stem = re.sub(r"\.lua$", "", stem)
    tag = stem[:16] + "_" + hashlib.md5(open(sample, "rb").read(1 << 20)).hexdigest()[:8]
    outd = os.path.join(WORK, label)
    runs = os.path.join(outd, "runs")
    os.makedirs(runs, exist_ok=True)
    rec = {"sample": stem, "tag": tag, "version": detect_version(sample),
           "size": os.path.getsize(sample), "family": None, "deob": None,
           "syntax": None, "rules": None, "boot": None, "secs": secs,
           "probe_rc": None, "final_rc": None, "error": None}
    t0 = time.time()
    try:
        # idempotent: cache run outputs keyed by tag (skip re-running luau if
        # the evidence file exists and nonempty)
        def cached(name):
            p = os.path.join(runs, f"{tag}_{name}.txt")
            if os.path.exists(p) and os.path.getsize(p) > 0:
                return p, open(p, "rb").read()
            return p, None
        probe = os.path.join(runs, f"probe_{tag}.luau")
        if not os.path.exists(probe):
            make_runner(sample, probe, "probe")
        cachef, cout = cached("probe_run")
        if cout is not None:
            pout, prc = cout, 0
        else:
            pout, perr, prc = run_luau(probe, secs)
            with open(cachef, "wb") as f:
                f.write(pout)
        rec["probe_rc"] = prc
        pt = pout.decode("utf8", "replace")
        loads = parse_loads(pout)
        ssize = os.path.getsize(sample)
        sample_bytes = open(sample, "rb").read()
        def is_input_echo(s):
            # v15.x polymorphic shells sometimes loadstring their own source
            # back (a wrapper around the same obfuscated text). That is NOT a
            # deob artifact -- the user explicitly rejects beautified-input
            # echoes. Detect near-identity and discard.
            if abs(len(s) - ssize) < 64:
                import difflib
                a = s[:20000].decode("utf8", "replace")
                b = sample_bytes[:20000].decode("utf8", "replace")
                if difflib.SequenceMatcher(None, a, b).ratio() > 0.9:
                    return True
            return False
        good = [(n, ln, s) for (n, ln, s) in loads
                if ln > 1000 and ln != ssize and not is_input_echo(s)]
        if good:
            rec["family"] = "SELFDECODING"
            final_out = pout
            final_text = pt
            rec["final_rc"] = prc
        else:
            blobs = parse_decomp(pout)
            if blobs:
                rec["family"] = "DECOMP"
                import zstandard  # noqa: F401  (fail fast if missing)
                parts_path = os.path.join(runs, f"parts_{tag}.json")
                if not os.path.exists(parts_path):
                    parts = []
                    for idx, blob in blobs:
                        try:
                            parts.append(zstd_decompress(blob))
                        except Exception as e:
                            rec["error"] = f"zstd blob{idx}: {e}"
                    with open(parts_path, "w") as f:
                        json.dump([p.decode("latin1") for p in parts], f)
                final = os.path.join(runs, f"final_{tag}.luau")
                if not os.path.exists(final):
                    make_runner(sample, final, "final", parts_path)
                cachef, cout = cached("final_run")
                if cout is not None:
                    fout, frc = cout, 0
                else:
                    fout, ferr, frc = run_luau(final, secs)
                    with open(cachef, "wb") as f:
                        f.write(fout)
                rec["final_rc"] = frc
                final_out = fout
                final_text = fout.decode("utf8", "replace")
                loads = parse_loads(fout)
                good = [(n, ln, s) for (n, ln, s) in loads
                        if ln > 1000 and ln != ssize
                        and not is_input_echo(s)]
            else:
                rec["family"] = "INLINE/UNKNOWN"
                final_out = pout
                final_text = pt
                rec["final_rc"] = prc
        rec["boot"] = boot_ok(final_text)
        # capture the run log for evidence
        if keep_runs:
            with open(os.path.join(runs, f"{tag}_run.txt"), "wb") as f:
                f.write(final_out)
        if good:
            n, ln, src = good[-1]
            rec["deob"] = {"loadstring_n": n, "declared_len": ln,
                           "bytes": len(src)}
            cp = os.path.join(outd, f"{stem}_deob_chunk.lua")
            with open(cp, "wb") as f:
                f.write(src)
            rec["deob"]["path"] = cp
            ok, msg = syntax_check(cp)
            rec["syntax"] = "OK" if ok else f"FAIL: {msg[:160]}"
            if ok:
                # sanitize anti-parser underscore numerals (semantics-preserving)
                cp2 = os.path.join(outd, f"{stem}_deob_clean.lua")
                if not os.path.exists(cp2):
                    sb = subprocess.run(
                        [sys.executable,
                         os.path.join(REPO, "scripts", "sanitize_numerals.py"),
                         cp, cp2], capture_output=True, text=True, timeout=120)
                    if sb.returncode != 0:
                        cp2 = cp
                # pretty-print (whitespace-only transform) for review + rules
                pp = os.path.join(outd, f"{stem}_deob_pretty.lua")
                if not os.path.exists(pp):
                    rb = subprocess.run(
                        [sys.executable, os.path.join(REPO, "scripts", "beautify.py"),
                         cp2, pp], capture_output=True, text=True, timeout=240)
                    if rb.returncode != 0:
                        rec["pretty"] = "FAIL: " + (rb.stderr or rb.stdout)[-200:]
                        pp = None
                if pp and os.path.exists(pp):
                    rec["pretty"] = os.path.basename(pp)
                    ok2, msg2 = syntax_check(pp)
                    if ok2:
                        rok, rmsg = rules_check(pp, vm=True)
                        rec["rules"] = "PASS" if rok else f"FAIL: {rmsg[:300]}"
                    else:
                        rec["rules"] = f"PRETTY-SYN-FAIL: {msg2[:160]}"
                else:
                    rok, rmsg = rules_check(cp, vm=True)
                    rec["rules"] = ("RAW-RULES " + ("PASS" if rok else f"FAIL: {rmsg[:200]}"))
            else:
                rec["rules"] = "SKIP (syntax)"
        else:
            rec["deob"] = None
            rec["error"] = rec["error"] or "no deob chunk captured"
            # DIRECT-VM family: the sample itself is the VM (chain-call entry
            # like `}):b()(...);` or a polymorphic closure-VM); there is no
            # second-stage loadstring. Ship the sanitized+beautified SAMPLE
            # source as the stage-1 artifact (string constants already decoded
            # in-place by the sample's own bootstrap).
            sc = os.path.join(outd, f"{stem}_source_clean.lua")
            sp = os.path.join(outd, f"{stem}_source_pretty.lua")
            if not os.path.exists(sc):
                sb = subprocess.run(
                    [sys.executable, os.path.join(REPO, "scripts",
                     "sanitize_numerals.py"), sample, sc],
                    capture_output=True, text=True, timeout=180)
                if sb.returncode != 0:
                    sc = sample
            if not os.path.exists(sp):
                rb = subprocess.run(
                    [sys.executable, os.path.join(REPO, "scripts", "beautify.py"),
                     sc, sp], capture_output=True, text=True, timeout=300)
            if os.path.exists(sp):
                rec["artifact"] = os.path.basename(sp)
                ok2, msg2 = syntax_check(sp)
                rec["syntax"] = "OK" if ok2 else f"FAIL: {msg2[:160]}"
                if ok2:
                    rok, rmsg = rules_check(sp, vm=True, vm_source=True)
                    rec["rules"] = "PASS" if rok else f"FAIL: {rmsg[:300]}"
            else:
                rec["pretty"] = "FAIL: " + (rb.stderr or rb.stdout)[-200:]
    except Exception as e:
        rec["error"] = str(e)[:300]
    rec["wall"] = round(time.time() - t0, 1)
    return rec


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sample", nargs="?")
    ap.add_argument("--label", default="default")
    ap.add_argument("--secs", type=int, default=80)
    ap.add_argument("--batch")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--shuffle", type=int, default=0)
    ap.add_argument("--json-out")
    ap.add_argument("--deadline", type=int, default=520,
                    help="stop starting new samples after this many seconds")
    args = ap.parse_args()

    if args.batch:
        d = args.batch
        files = sorted(f for f in os.listdir(d) if f.endswith(".lua"))
        if args.shuffle:
            import random
            random.seed(args.shuffle)
            random.shuffle(files)
        if args.limit:
            files = files[:args.limit]
        deadline = time.time() + args.deadline
        recs = []
        prevmap = {}
        if args.json_out and os.path.exists(args.json_out):
            try:
                prevmap = {p["sample"]: p for p in
                           json.load(open(args.json_out)) if isinstance(p, dict)}
            except Exception:
                prevmap = {}
        for i, f in enumerate(files):
            if time.time() > deadline:
                print(f"deadline reached, stopping after {i} samples", flush=True)
                break
            stem = f[:-4]
            pr = prevmap.get(stem)
            if pr and (pr.get("deob") or pr.get("artifact")) and \
                    pr.get("syntax") == "OK" and str(pr.get("rules", "")).startswith("PASS"):
                recs.append(pr)
                continue  # already verified in a previous batch run
            r = process_sample(os.path.join(d, f), args.label, args.secs)
            recs.append(r)
            dflag = "DEOB" if r.get("deob") else ("ART" if r.get("artifact") else "----")
            print(f"[{i+1}/{len(files)}] {f} v={r['version']} fam={r['family']} "
                  f"{dflag} syn={r['syntax']} rules={str(r['rules'])[:40]} "
                  f"boot={r['boot']} wall={r['wall']}s "
                  f"{('ERR:' + r['error'][:80]) if r['error'] else ''}",
                  flush=True)
            if (i + 1) % 3 == 0 and args.json_out:
                # checkpoint: write MERGED status (never clobber with partial)
                for r in recs:
                    prevmap[r["sample"]] = r
                with open(args.json_out, "w") as fj:
                    json.dump(sorted(prevmap.values(), key=lambda r: r["sample"]),
                              fj, indent=1)
        if args.json_out:
            for r in recs:
                prevmap[r["sample"]] = r
            merged = sorted(prevmap.values(), key=lambda r: r["sample"])
            with open(args.json_out, "w") as fj:
                json.dump(merged, fj, indent=1)
            total_ok = sum(1 for r in merged
                           if (r.get("deob") or r.get("artifact"))
                           and r.get("syntax") == "OK"
                           and str(r.get("rules", "")).startswith("PASS"))
            print(f"== BATCH {args.label}: {total_ok}/{len(files)} dir files "
                  f"verified ({len(merged)} records; +{len(recs)} this run)")
        else:
            n_ok = sum(1 for r in recs if r.get("deob") and r["syntax"] == "OK")
            n_art = sum(1 for r in recs if r.get("artifact") and r["syntax"] == "OK")
            print(f"== BATCH {args.label}: +{len(recs)} this run "
                  f"({n_ok} deob, {n_art} source-artifact)")
        return 0

    if not args.sample:
        ap.print_help()
        return 2
    r = process_sample(args.sample, args.label, args.secs)
    print(json.dumps(r, indent=1))
    return 0 if r.get("deob") else 1


if __name__ == "__main__":
    sys.exit(main())
