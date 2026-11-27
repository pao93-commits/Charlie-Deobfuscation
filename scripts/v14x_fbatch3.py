#!/usr/bin/env python3
"""F-loader batch driver: quiet-capture + boot + integrity for N loader samples.

Usage: python3 scripts/v14x_fbatch3.py <samples_dir> <work_dir> <stem1> [stem2] [stem3]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


ENV_BOUNDARY = ("cancel", "GetService", "SortOrder", "FindFirstChild",
                "Humanoid", "wait", "Player", "Instance", "hookfunction",
                ".new'")


def natural_stop(boot_out):
    return ("VMT-OK entry=" in boot_out
            and any(tok in boot_out for tok in ENV_BOUNDARY))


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
    env = dict(os.environ, V15XWORK=wdir, V15X=sdir)
    rows = []
    for s in stems:
        cap, rc1, to1 = run([sys.executable, "scripts/v151_quiet_capture.py", s, "150"],
                            env, 220)
        m = re.search(r"WROTE (\S+_deob_chunk\.lua) \((\d+)B, s#\d+, declared (\d+)B, byte-exact=(\w+)\)", cap)
        size, declared, exact = 0, 0, "?"
        if m:
            size, declared, exact = int(m.group(2)), int(m.group(3)), m.group(4)
        boot, rc2, to2 = run([sys.executable, "scripts/v151_boot_check.py", s, "120"],
                             env, 260)
        boot_ok = "BOOT-OK" in boot
        nat = natural_stop(boot)
        verdict = 'OK' if boot_ok else ('NATURAL-STOP' if nat else 'FAIL')
        rows.append((s, size, declared, exact, boot_ok or nat))
        print(f"[{s[:12]}] chunk={size} declared={declared} exact={exact} "
              f"boot={verdict}")
        if not boot_ok or exact == "False":
            for ln in (cap + boot).splitlines():
                if any(k in ln for k in ("status:", "QDUMP chunks", "BOOT-",
                                         "VMT-", "TAILSHAPE", "LOADFAIL")):
                    print("   ", ln.strip()[:220])
    print("\nSUMMARY:", ", ".join(
        f"{s[:8]}:{'OK' if b and e == 'True' else 'CHECK'}"
        for s, _, _, e, b in rows))


if __name__ == "__main__":
    main()
