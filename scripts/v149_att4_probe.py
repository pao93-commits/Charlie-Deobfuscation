#!/usr/bin/env python3
"""v149_att4_probe.py -- v14.9 attachment-round probe runner (bfa33b1cc040408c
class: single interpreter loop `while true do local C=(A[Q]);`, program runs
inline to the honest task.cancel stop, NO payload loadstring).

Probe methodology = family-B (LESSONS 133/138) adapted:
  * operand arrays P/T/K/R/d/t/W are PASSED AS ARGUMENTS (plain upvalue reads
    are safe); the probe stashes them once for the post-stop dump;
  * per-step log = compact (pc:op accumulated in a table, printed once at the
    end -- no per-step print storm);
  * register snapshots: first 120 steps + every 20000th + last 60 (rolling);
  * post-stop: dump P/T/K/R/d/t/W at every executed pc (pcall each read);
  * NO method wraps, NO global stubs, NO tail edits -- source edit = the
    single probe injection only (source edits are FAST-DECODE-safe per
    LESSONS 143); quiet prelude = Roblox datatype shims only.

Usage: python3 scripts/v149_att4_probe.py <sample.lua> <out.luau> [max_steps]
"""
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, "scripts"))
from v151_make_quiet_runner import PRELUDE, long_bracket  # noqa: E402

LOOP = "while true do local C=(A[Q]);"
INJ = LOOP + "__PB(Q,C,j,P,T,K,R,d,t,W);"

PROBE = r"""
-- __PB: v14.9 interpreter probe (see scripts/v149_att4_probe.py header)
__PBN = 0
__PBCAP = %MAXSTEPS%
__PCS = {}          -- executed pc list (compact)
__OPS = {}          -- op per pc slot (last write wins on re-execution)
__STASHED = false
__PBT = nil         -- stashed operand arrays {P=,T=,K=,R=,d=,t=,W=}
__REGLINES = 0
local __RECENT = {}  -- rolling window of recent register snapshots
local __RN = 0
local __HEX = "0123456789abcdef"
local function __vrepr(v)
    local tv = type(v)
    if tv == "number" then
        if v == math.floor(v) and math.abs(v) < 2^53 then
            return tostring(v)
        end
        return string.format("%.17g", v)
    elseif tv == "string" then
        if #v <= 512 then return string.format("%q", v) end
        return "str(" .. tostring(#v) .. ")"
    elseif tv == "table" then
        local n = 0
        for _ in pairs(v) do n = n + 1; if n > 64 then break end end
        return "tbl(" .. tostring(n) .. ")@" .. tostring(__TID and __TID(v) or -1)
    elseif tv == "buffer" then
        return "buf(" .. tostring(buffer.len(v)) .. ")"
    elseif tv == "function" then
        return "fn"
    elseif tv == "boolean" or tv == "nil" then
        return tostring(v)
    end
    return tv
end
local function __regdump(j, tag)
    local acc = {}
    local n = 0
    for k, v in pairs(j) do
        if type(k) == "number" then
            n = n + 1
            acc[#acc + 1] = "r" .. k .. "=" .. __vrepr(v)
            if n >= 64 then break end
        end
    end
    print("__REG " .. tag .. " step" .. __PBN .. " " .. table.concat(acc, " "))
end
function __PB(Q, C, j, P, T, K, R, d, t, W)
    __PBN = __PBN + 1
    if __PBN > __PBCAP then return end
    if not __STASHED then
        __STASHED = true
        __PBT = {P = P, T = T, K = K, R = R, d = d, t = t, W = W}
    end
    __PCS[__PBN] = Q
    __OPS[Q] = C
    if __PBN <= 120 then
        __regdump(j, "early")
    elseif __PBN % 20000 == 0 then
        __regdump(j, "tick")
    end
    __RN = __RN + 1
    __RECENT[((__RN - 1) % 60) + 1] = "__REG late step" .. __PBN .. " pc" .. Q .. " " .. (function()
        local acc = {}
        local n = 0
        for k, v in pairs(j) do
            if type(k) == "number" then
                n = n + 1
                acc[#acc + 1] = "r" .. k .. "=" .. __vrepr(v)
                if n >= 48 then break end
            end
        end
        return table.concat(acc, " ")
    end)()
end
function __PBFLUSH()
    print("__STEPS " .. __PBN)
    -- recent register snapshots (last 60)
    for i = 1, 60 do
        local s = __RECENT[i]
        if s then print(s) end
    end
    if __PBT then
        print("__OPDUMP-BEGIN")
        for i = 1, math.min(__PBN, __PBCAP) do
            local pc = __PCS[i]
            local ok1, P0 = pcall(function() return __PBT.P[pc] end)
            local ok2, T0 = pcall(function() return __PBT.T[pc] end)
            local ok3, K0 = pcall(function() return __PBT.K[pc] end)
            local ok4, R0 = pcall(function() return __PBT.R[pc] end)
            local ok5, d0 = pcall(function() return __PBT.d[pc] end)
            local ok6, t0 = pcall(function() return __PBT.t[pc] end)
            local ok7, W0 = pcall(function() return __PBT.W[pc] end)
            print("__OPDUMP " .. i .. " pc=" .. pc
                .. " op=" .. tostring(__OPS[pc])
                .. " P=" .. __vrepr(ok1 and P0 or nil)
                .. " T=" .. __vrepr(ok2 and T0 or nil)
                .. " K=" .. __vrepr(ok3 and K0 or nil)
                .. " R=" .. __vrepr(ok4 and R0 or nil)
                .. " d=" .. __vrepr(ok5 and d0 or nil)
                .. " t=" .. __vrepr(ok6 and t0 or nil)
                .. " W=" .. __vrepr(ok7 and W0 or nil))
        end
        print("__OPDUMP-END")
    end
end
"""


def main():
    sample_path, out_path = sys.argv[1], sys.argv[2]
    max_steps = int(sys.argv[3]) if len(sys.argv) > 3 else 400000
    raw = open(sample_path, "rb").read()
    text = raw.decode("utf-8", "replace")
    assert text.count(LOOP) == 1, f"loop marker count={text.count(LOOP)}"
    patched = text.replace(LOOP, INJ, 1)
    pdata = patched.encode("utf-8", "surrogateescape") if patched != text else raw
    # re-encode carefully: source may contain non-utf8 bytes; do a byte-level
    # splice instead of a full re-decode roundtrip
    idx = raw.find(b"while true do local C=(A[Q]);")
    assert idx >= 0 and raw.count(b"while true do local C=(A[Q]);") == 1
    pdata = raw[:idx + len(LOOP.encode())] + \
        b"__PB(Q,C,j,P,T,K,R,d,t,W);" + raw[idx + len(LOOP.encode()):]
    lit = long_bracket(pdata).decode("utf8", errors="surrogateescape")
    probe = PROBE.replace("%MAXSTEPS%", str(max_steps))
    runner = probe + (PRELUDE.replace("%SAMPLE%", lit)
                      .replace("%TASKSHIM%", "false")
                      .replace("%GAMESHIM%", "false")
                      .replace("%ENVPROBE%", "false"))
    # flush the trace after the outer pcall completes (success or error)
    runner += "\n__PBFLUSH()\n"
    os.makedirs(os.path.dirname(os.path.abspath(out_path)) or ".", exist_ok=True)
    with open(out_path, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(runner)
    print(f"WROTE {out_path} ({len(runner)} bytes, sample {len(raw)}B, "
          f"probe-injected at byte {idx}, max_steps={max_steps})")


if __name__ == "__main__":
    main()
