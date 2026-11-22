#!/usr/bin/env python3
"""seq_theirs.py -- run one sample through THEIR harness (raw, no plugin) with
ptrace/getlog enabled; dump ordered env-activity lines."""
import os
import re
import subprocess
import sys

HERE = "/home/z/my-project/tw152/deobf"
sys.path.insert(0, HERE)
import harness as H

sample = sys.argv[1]
outp = sys.argv[2]
src = open(sample, "rb").read().decode("latin-1")
cfg = {"time_budget": 30, "ptrace": True, "getlog": True, "spin": True}
h = H.build_harness(src, cfg, {})
tmp = "/tmp/seq_theirs.luau"
with open(tmp, "w", encoding="utf-8") as f:
    f.write(h)
r = subprocess.run([os.path.join(HERE, "bin", "luau"), tmp], capture_output=True, timeout=300)
out = r.stdout.decode("latin-1")
# machine lines: anything between ENVLOG markers that is not a trace statement
lines = []
for ln in out.split("\n"):
    s = ln.strip()
    if not s or s.startswith("--@") or s.startswith("-- ") or s == "ENVLOG-BEGIN" or s == "ENVLOG-END":
        if s.startswith("-- run status") or s.startswith("--   ") or "-- statements recorded" in s:
            lines.append(s)
        continue
    lines.append(s)
with open(outp, "w") as f:
    f.write("\n".join(lines[:4000]) + "\n")
print("lines:", len(lines), file=sys.stderr)
st = re.search(r"-- run status:.*", out)
print(st.group(0)[:120] if st else "no status", file=sys.stderr)
