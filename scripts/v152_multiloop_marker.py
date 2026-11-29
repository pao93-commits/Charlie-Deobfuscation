#!/usr/bin/env python3
"""v152_multiloop_marker.py -- stage-1 loop-coverage marker for huge
multi-VM chunks (BloxFruits class): inject a tiny __LB(id) marker at EVERY
while-true interpreter-style loop head (`local V[,V2]=ARR[PC];`), run
bounded, and report which loops execute (in first-hit order).

Marker runs must be FAST-DECODE-safe: __LB = one table insert + counter,
no prints per step (the full per-step dump happens in stage 2 on the
executed loops only).

Usage: python3 scripts/v152_multiloop_marker.py <chunk> <out.luau> [max_steps]
Output: <out>.txt (the run) -> parse __LBHIT lines.
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, "scripts"))
from v151_make_quiet_runner import PRELUDE, long_bracket  # noqa: E402

HEAD_RX = re.compile(r"while true do local (\w+)(?:,(\w+))?=(\w+)\[(\w+)\];")

MARKER = r"""
__LBHITS = {}
__LBN = 0
__LBCAP = %MAXSTEPS%
function __LB(id)
    __LBN = __LBN + 1
    if __LBN <= __LBCAP then
        local n = __LBHITS[id]
        if n then
            __LBHITS[id] = n + 1
        else
            __LBHITS[id] = 1
            print("__LBNEW " .. id .. " @step" .. __LBN)
        end
    end
end
function __LBFLUSH()
    print("__LBSTEPS " .. __LBN)
    local ids = {}
    for id in pairs(__LBHITS) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
        print("__LBCOUNT " .. id .. " " .. __LBHITS[id])
    end
end
"""


def main():
    chunk, out = sys.argv[1], sys.argv[2]
    max_steps = int(sys.argv[3]) if len(sys.argv) > 3 else 2000000
    raw = open(chunk, "rb").read()
    text = raw.decode("latin-1")
    edits = []
    ids = {}
    for k, m in enumerate(HEAD_RX.finditer(text), start=1):
        head_end = m.end()
        edits.append((head_end, "__LB(%d);" % k))
        ids[k] = (m.start(), m.group(1), m.group(3), m.group(4))
    print("loops marked: %d" % len(ids))
    for at, txt in sorted(edits, reverse=True):
        text = text[:at] + txt + text[at:]
    marker = MARKER.replace("%MAXSTEPS%", str(max_steps))
    lit = long_bracket(text.encode("latin-1")).decode("utf8",
                                                      errors="surrogateescape")
    runner = marker + (PRELUDE.replace("%SAMPLE%", lit)
                       .replace("%TASKSHIM%", "false")
                       .replace("%GAMESHIM%", "false")
                       .replace("%ENVPROBE%", "false"))
    runner += "\n__LBFLUSH()\n"
    os.makedirs(os.path.dirname(os.path.abspath(out)) or ".", exist_ok=True)
    with open(out, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(runner)
    with open(out + ".ids", "w") as f:
        for k in sorted(ids):
            a, opv, arr, pcv = ids[k]
            f.write("%d %d opvar=%s arr=%s pcvar=%s\n" % (k, a, opv, arr, pcv))
    print("WROTE", out)


if __name__ == "__main__":
    main()
