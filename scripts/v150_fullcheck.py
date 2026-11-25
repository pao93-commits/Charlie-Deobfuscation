#!/usr/bin/env python3
"""v150_fullcheck.py -- full two-phase verification for one v15.0 sample.

Phase 1 (native minrun): machine boot with native Luau ops + executor-shim
env; captures the deobfuscated VM payload source (LSRC) and the bytecode
buffer vararg (PBUF). DECODE-PASS = both artifacts captured.

Phase 2 (engine sim): the captured payload runs in the js_prelude executor
environment with the bytecode buffer as chunk vararg. BOOT-PASS = exit 0 +
CAP1-RETURN with a function + HARNESS-DONE (VM booted and returned the
program function).

Usage: v150_fullcheck.py <stem> [--phase1-only]
Artifacts under work/v150/minrun/<stem>/ and work/v150/vmphases/<stem>/.
"""
import json
import os
import re
import subprocess
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SAMPLES = os.path.join(REPO, "samples", "v15_0")
MINRUN = os.path.join(REPO, "work", "v150", "minrun")
VMPH = os.path.join(REPO, "work", "v150", "vmphases")
RUN_SECONDS = int(os.environ.get("V150_RUN_SECONDS", "540"))


def run(cmd, timeout=None, out_path=None):
    kw = {}
    if out_path:
        f = open(out_path, "w", encoding="latin1")
        kw["stdout"] = f
    try:
        p = subprocess.run(cmd, cwd=REPO, stderr=subprocess.PIPE,
                           timeout=timeout, **kw)
        err = p.stderr.decode("latin1", "replace")
        code = p.returncode
        timed_out = False
    except subprocess.TimeoutExpired:
        err, code, timed_out = "", None, True
    if out_path:
        f.close()
    return code, err, timed_out


def main():
    if len(sys.argv) < 2:
        sys.exit("usage: v150_fullcheck.py <stem> [--phase1-only]")
    stem = sys.argv[1]
    phase1_only = "--phase1-only" in sys.argv
    sample = os.path.join(SAMPLES, stem + ".lua")
    if not os.path.exists(sample):
        sys.exit(f"missing sample {sample}")
    summary = {"stem": stem}

    # ---------- phase 1 ----------
    mdir = os.path.join(MINRUN, stem)
    os.makedirs(mdir, exist_ok=True)
    code, err, _ = run([sys.executable, os.path.join(REPO, "scripts", "v15_make_minrun.py"),
                        sample, mdir])
    if code != 0:
        sys.exit(f"minrun build failed: {err}")
    out1 = os.path.join(mdir, "out.txt")
    t0 = time.time()
    code, _, to = run([os.path.join(REPO, "bin", "luau"), "--codegen",
                       os.path.join(mdir, "minrun.luau")], RUN_SECONDS, out1)
    dt1 = time.time() - t0
    text1 = open(out1, encoding="latin1", errors="replace").read()
    ls = re.findall("\x00LOADSTRING\x00n=(\\d+) len=(\\d+) name=(.*)", text1)
    pbuf = re.findall("\x00PAYLOAD-BUF\x00i=(\\d+) len=(\\d+)", text1)
    probes = re.findall("\x00ENVPROBE\x00(\\S+)", text1)
    endm = re.search("\x00MINRUN-END\x00 ok=(\\w+) err=(.{0,300})", text1)
    phase1 = {
        "exit": code, "timed_out": to, "seconds": round(dt1, 1),
        "loadstrings": ls, "payload_bufs": pbuf, "envprobes": probes,
        "end": endm.groups() if endm else None,
    }
    artifacts = {}
    if ls:
        # capture the LARGEST loadstring source (the VM payload)
        n = max(ls, key=lambda x: int(x[1]))[0]
        mh = re.search("\x00LSRC" + n + "\x00([0-9a-f]+)", text1)
        if mh:
            artifacts["payload_src_hex_len"] = len(mh.group(1)) // 2
    if pbuf:
        i = pbuf[0][0]
        mb = re.search("\x00PBUF" + i + "\x00([0-9a-f]+)", text1)
        if mb:
            artifacts["bytecode_hex_len"] = len(mb.group(1)) // 2
    decode_pass = bool(ls) and bool(pbuf)
    summary["phase1"] = phase1
    summary["phase1_artifacts"] = artifacts
    summary["decode_pass"] = decode_pass
    print(f"[phase1] exit={code} to={to} {dt1:.1f}s ls={[(a, b) for a, b, _ in ls]} "
          f"bufs={pbuf} probes={probes[:12]}")
    print(f"[phase1] end={phase1['end']} artifacts={artifacts}")
    if not decode_pass:
        summary["verdict"] = "DECODE-FAIL"
        with open(os.path.join(mdir, "verdict.json"), "w") as f:
            json.dump(summary, f, indent=2)
        print(f"[verdict] {stem}: DECODE-FAIL")
        if "--phase1-only" not in sys.argv:
            sys.exit(1)
        return

    # persist artifacts
    vdir = os.path.join(VMPH, stem)
    os.makedirs(vdir, exist_ok=True)
    n = max(ls, key=lambda x: int(x[1]))[0]
    src_hex = re.search("\x00LSRC" + n + "\x00([0-9a-f]+)", text1).group(1)
    i = pbuf[0][0]
    buf_hex = re.search("\x00PBUF" + i + "\x00([0-9a-f]+)", text1).group(1)
    open(os.path.join(vdir, "payload_src.hex"), "w").write(src_hex)
    open(os.path.join(vdir, "payload_buf.hex"), "w").write(buf_hex)
    with open(os.path.join(vdir, "payload_src.lua"), "wb") as f:
        f.write(bytes.fromhex(src_hex))

    if phase1_only:
        summary["verdict"] = "DECODE-PASS"
        with open(os.path.join(mdir, "verdict.json"), "w") as f:
            json.dump(summary, f, indent=2)
        print(f"[verdict] {stem}: DECODE-PASS (payload {len(src_hex)//2}B, "
              f"bytecode {len(buf_hex)//2}B)")
        return

    # ---------- phase 2 ----------
    code, err, _ = run([sys.executable, os.path.join(REPO, "scripts", "v15_make_vmphase.py"),
                        os.path.join(vdir, "payload_src.lua"),
                        os.path.join(vdir, "payload_buf.hex"), vdir])
    if code != 0:
        sys.exit(f"vmphase build failed: {err}")
    out2 = os.path.join(vdir, "vmphase_out.txt")
    t0 = time.time()
    code, _, to = run([os.path.join(REPO, "bin", "luau"), "--codegen",
                       os.path.join(vdir, "harness_vmphase.luau")], RUN_SECONDS, out2)
    dt2 = time.time() - t0
    text2 = open(out2, encoding="latin1", errors="replace").read()
    chain = ["CAP1-BEGIN", "CAP1-END-STRINGS", "CAP1-TRACE", "CAP1-END-TRACE", "HARNESS-DONE"]
    found = {m: text2.find(m) for m in chain}
    order_ok = all(found[m] >= 0 for m in chain) and \
        found[chain[0]] < found[chain[1]] < found[chain[2]] < found[chain[3]] < found[chain[4]]
    retm = re.search("\x00CAP1-RETURN (\\d+)\\s*([^\\n]*)", text2)
    errm = re.search("\x00CAP1-RUNERR (.{0,200})", text2)
    boot_pass = (not to) and code == 0 and order_ok and retm is not None \
        and "function" in retm.group(2)
    summary["phase2"] = {
        "exit": code, "timed_out": to, "seconds": round(dt2, 1),
        "chain": found, "order_ok": order_ok,
        "return": retm.groups() if retm else None,
        "runerr": errm.group(1) if errm else None,
    }
    summary["boot_pass"] = boot_pass
    summary["verdict"] = "BOOT-PASS" if boot_pass else "BOOT-FAIL"
    with open(os.path.join(vdir, "verdict.json"), "w") as f:
        json.dump(summary, f, indent=2)
    print(f"[phase2] exit={code} to={to} {dt2:.1f}s chain={ {m: i >= 0 for m, i in found.items()} } "
          f"return={retm.groups() if retm else None} runerr={errm.group(1) if errm else None}")
    print(f"[verdict] {stem}: {summary['verdict']}")
    if not boot_pass:
        sys.exit(1)


if __name__ == "__main__":
    main()
