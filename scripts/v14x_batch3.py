#!/usr/bin/env python3
"""v14x batch driver: process N samples (capture + boot + integrity) in one go.

Follows the 3-3-3 rule: caller passes exactly 3 stems per invocation, commits
after each batch. FAST-DECODE RULE: every run bounded; decode must be fast.

Usage: python3 scripts/v14x_batch3.py <samples_dir> <work_dir> <stem1> [stem2] [stem3] ...
"""
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENVBASE = dict(os.environ)


ENV_BOUNDARY = ("cancel", "GetService", "SortOrder", "FindFirstChild",
                "Humanoid", "wait", "Player", "Instance", "hookfunction",
                'new', "FillDirection", "UIListLayout", "BackgroundColor",
                "TextButton", "Frame")


def natural_stop(boot_out, wdir=None, stem=None):
    if "VMT-OK entry=" in boot_out and any(tok in boot_out for tok in ENV_BOUNDARY):
        return True
    # env-boundary stops can fire BEFORE the VMT returns (program phase runs
    # inside the chain call) -- cross-check the unmodified quiet run: the SAME
    # env-boundary error there = honest NATURAL-STOP (LESSONS 24/60 class).
    if wdir and stem:
        qf = os.path.join(REPO, "work", wdir, "runs", f"{stem}_quiet1.txt")
        if os.path.exists(qf):
            q = open(qf, encoding="utf8", errors="surrogateescape").read()
            if "OUTER-DONE ok=false" in q and any(tok in q for tok in ENV_BOUNDARY):
                return True
    return False


def run(cmd, env, timeout):
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout,
                           env=env)
        return r.stdout + "\n" + r.stderr, r.returncode, False
    except subprocess.TimeoutExpired as e:
        return ((e.stdout or "") + "\n" + (e.stderr or "")), -1, True


def main():
    sdir, wdir = sys.argv[1], sys.argv[2]
    stems = sys.argv[3:]
    if sdir.startswith("samples/"):
        sdir = sdir[len("samples/"):]
    env = dict(ENVBASE, V15XWORK=wdir, V15X=sdir)
    rows = []
    for s in stems:
        cap, rc1, to1 = run([sys.executable, "scripts/v151_capture_family_b.py", s],
                            env, 200)
        size = 0
        chunk = os.path.join(REPO, "work", wdir, "deob_out", f"{s}_deob_chunk.lua")
        if os.path.exists(chunk):
            size = os.path.getsize(chunk)
        boot, rc2, to2 = run([sys.executable, "scripts/v151_boot_check.py", s, "120"],
                             env, 260)
        boot_ok = "BOOT-OK" in boot
        nat = natural_stop(boot, wdir, s)
        shape = ""
        for ln in boot.splitlines():
            if ln.strip().startswith("TAILSHAPE"):
                shape = ln.strip().split()[1]
        rows.append((s, size, shape, boot_ok or nat, to1 or to2))
        verdict = 'OK' if boot_ok else ('NATURAL-STOP' if nat else 'FAIL')
        print(f"[{s[:12]}] size={size} shape={shape or '?'} "
              f"boot={verdict} to1={to1} to2={to2}")
        if not (boot_ok or nat):
            tail = [ln for ln in boot.splitlines()
                    if ln.strip() and not ln.startswith("evidence")]
            print("   boot tail:", " | ".join(x.strip() for x in tail[-4:])[:300])
    print("\nSUMMARY:", ", ".join(
        f"{s[:8]}:{'OK' if b else 'FAIL'}" for s, _, _, b, _ in rows))


if __name__ == "__main__":
    main()
