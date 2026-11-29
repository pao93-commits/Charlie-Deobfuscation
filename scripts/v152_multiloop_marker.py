#!/usr/bin/env python3
"""v152_multiloop_marker.py -- stage-1 loop-coverage marker for huge
multi-VM chunks (BloxFruits class): inject a tiny __LB(id) marker at EVERY
while-true interpreter-style loop head (`local V[,V2]=ARR[PC];`), run
bounded, and report which loops execute (in first-hit order).

Marker runs must be FAST-DECODE-safe: __LB = one table insert + counter,
no prints per step (the full per-step dump happens in stage 2 on the
executed loops only).

Usage: python3 scripts/v152_multiloop_marker.py <chunk> <out.luau> [max_steps] [hexfile]
  hexfile = optional VM buffer hex (family-A chunk contract: replayed as
            the entry's first vararg via the BOOT harness, like fb_opdump)
Output: <out>.txt (the run) -> parse __LBHIT lines.
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, "scripts"))
import longbracket as LB  # noqa: E402
import v151_boot_check as BOOT  # noqa: E402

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
    src2 = marker + text
    hexfile = sys.argv[4] if len(sys.argv) > 4 else None
    hexs = open(hexfile).read().strip() if hexfile else ""
    harness = BOOT.HARNESS
    harness = harness.replace("%GAMESHIM%", "false")
    harness = harness.replace("%UNKGLOBALS%", "{}")
    harness = harness.replace("%DEOB%", LB.embed(
        src2.encode("latin-1")).decode("latin-1"))
    harness = harness.replace("%HEX%", repr(hexs))
    harness = harness.replace("%STRHEXS%", "''")
    harness = harness.replace("%ENTRYOVERRIDE%", "''")
    if "%STRHEXS_EARLY%" in harness:
        harness = harness.replace("%STRHEXS_EARLY%", "''")
    # the family-A entry RETURNS the program fn -- call it (the fb_opdump
    # PROG-RUN pattern, without the poststop dump)
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
''', '''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r4 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r4[1])
                  .. (r4[1] and (" n=" .. tostring(r4.n)) or (" err=" .. tostring(r4[2]))))
        end
    end
''', 1)
    runner = harness + "\n__LBFLUSH()\n"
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
