#!/usr/bin/env python3
"""fpdiff_theirs.py v2 -- run the battery under their envlog, extract key=value
lines from the --@N print statements."""
import os
import re
import subprocess
import sys

HERE = "/home/z/my-project/tw152/deobf"
sys.path.insert(0, HERE)
import harness as H

battery = open("/home/z/my-project/scripts/fp_battery.luau", encoding="utf-8").read()
cfg = {"time_budget": 20}
h = H.build_harness(battery, cfg, {})
hp = os.path.join(HERE, "bin", "luau")
tmp = "/tmp/batt_theirs.luau"
with open(tmp, "w", encoding="utf-8") as f:
    f.write(h)
r = subprocess.run([hp, tmp], capture_output=True, timeout=120)
out = r.stdout.decode("latin-1")
lines = []
for m in re.finditer(r'--@\d+ \s*print\("([a-z0-9]+=.*?)"\)', out):
    lines.append(m.group(1).replace('\\"', '"').replace("\\n", "\n"))
for ln in lines:
    print(ln)
print("lines=%d" % len(lines), file=sys.stderr)
if "-- run status" in out:
    print(re.search(r"-- run status:.*", out).group(0)[:120], file=sys.stderr)
