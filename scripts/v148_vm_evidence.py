#!/usr/bin/env python3
"""Run a Luraph v14.8 DIRECT-VM sample and capture execution evidence.

The direct-VM family (0942/2b8e/e816/c12b/7dd30/d555/432ae/2f30/9140) has no
decode phase: the sample IS the VM table + entry call. Evidence of it running
= vm-entry deferral, vm-table wrap, and the VM's method-call TOTAL snapshots.

Writes work/v148/run_evidence/<name>_vm_run.txt with the boot lines, the
TOTAL heartbeat trajectory, and the final storm statistics.

Usage: python3 scripts/v148_vm_evidence.py <sample.lua> [timeout_sec]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau")
OUT_DIR = os.path.join(REPO, "work", "v148", "run_evidence")
RUNS = os.path.join(REPO, "work", "v148", "runs")


def main():
    sample = os.path.abspath(sys.argv[1])
    timeout = int(sys.argv[2]) if len(sys.argv) > 2 else 545
    name = os.path.basename(sample).replace(".lua", "")
    os.makedirs(OUT_DIR, exist_ok=True)
    os.makedirs(RUNS, exist_ok=True)
    probe = os.path.join(RUNS, f"probe_{name}.luau")
    r = subprocess.run(
        [sys.executable, os.path.join(REPO, "scripts", "v148_make_runner.py"), sample, probe, "probe"],
        capture_output=True, text=True,
    )
    if r.returncode != 0:
        print("MAKE FAIL:", r.stderr[:300])
        return 1
    try:
        p = subprocess.run([BIN, "--codegen", probe], capture_output=True, timeout=timeout)
        out = p.stdout
        rc = p.returncode
    except subprocess.TimeoutExpired as e:
        out = e.stdout or b""
        rc = -1
    text = out.decode("utf8", "surrogateescape")
    lines = text.split("\n")
    boot = [l for l in lines if "vm-entry deferred" in l or "vm-table wrapped" in l or "vm running under trace" in l]
    wrapped = re.search(r"\[runner\] wrapped keys \((\d+)\): (.{0,200})", text)
    loads = re.findall(r"\[runner\] loadstring#(\d+) type=string len=(\d+) name=(.*?) ok=(\w+)", text)
    tot = re.findall(r"\[vm\] TOTAL #(\d+) t=([\d.]+) HOT: (.{0,110})", text)
    hotlast = tot[-1] if tot else None
    finished = [l for l in lines if "vm finished ok=" in l or "payload finished" in l]
    ev = []
    ev.append(f"sample: {name} ({os.path.getsize(sample)} bytes)")
    ev.append(f"run: bin/luau --codegen probe, {timeout}s window, exit={rc}")
    ev.append(f"loadstrings observed: {[(n, l, nm[:24], ok) for n, l, nm, ok in loads]}")
    ev.append(f"vm boot: {boot}")
    if wrapped:
        ev.append(f"wrapped method count: {wrapped.group(1)}")
    ev.append(f"vm TOTAL heartbeats: {len(tot)}")
    if hotlast:
        ev.append(f"last heartbeat: TOTAL #{hotlast[0]} t={hotlast[1]}")
        ev.append(f"hot methods: {hotlast[2]}")
    ev.append(f"finished: {finished}")
    dest = os.path.join(OUT_DIR, f"{name}_vm_run.txt")
    with open(dest, "w") as f:
        f.write("\n".join(ev) + "\n")
    print("\n".join(ev))
    print("->", dest)
    return 0


if __name__ == "__main__":
    sys.exit(main())
