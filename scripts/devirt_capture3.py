#!/usr/bin/env python3
"""devirt_capture3.py -- capture the VM constant pool of every program closure
using the canonical v14.7/v14.8 Roblox env (scripts/v148_make_runner.py
PRELUDE) instead of the minimal shim that aborted at boot.

The env preamble is everything in PRELUDE before `local SRC = __SRC_LIT__`;
it is a complete, behavior-backed Roblox surface (game/Instance/task/...).
We append the CELL dumper + the closure table swap and run the chunk.

Usage: devirt_capture3.py <chunk.lua> <outdir> [seconds]
"""
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin')
sys.path.insert(0, os.path.join(REPO, 'scripts'))

import vtx_devirt as V  # noqa: E402
import v148_make_runner as M  # noqa: E402

DUMPER = r'''
local TOSTR, TTYPE, TPAIRS, TRAWGET, TFMT, TSUB =
    tostring, type, pairs, rawget, string.format, string.sub

local function identity_of(v)
    if TTYPE(v) ~= "function" and TTYPE(v) ~= "table" then return nil end
    local env = getfenv(0)
    if TTYPE(env) ~= "table" then return nil end
    local ok = pcall(function() return TPAIRS(env) end)
    if not ok then return nil end
    for name, g in TPAIRS(env) do
        if g == v then return name end
        if TTYPE(g) == "table" then
            for k2, v2 in TPAIRS(g) do
                if v2 == v then return name .. "." .. TOSTR(k2) end
            end
        end
    end
    return nil
end

local function ser(v, depth)
    local t = TTYPE(v)
    if t == "nil" then return "nil" end
    if t == "boolean" then return v and "true" or "false" end
    if t == "number" then return TFMT("%.17g", v) end
    if t == "string" then
        local s = v
        if #s > 300 then s = TSUB(s, 1, 300) .. "...(" .. #v .. ")" end
        return TFMT("%q", s)
    end
    if t == "function" then
        local id = identity_of(v)
        return id and ("FN<" .. id .. ">") or "FN<anon>"
    end
    if t == "table" then
        local id = identity_of(v)
        if id then return "TAB<" .. id .. ">" end
        local sn = TRAWGET(v, "__stubname")
        if sn then return "STUB<" .. TOSTR(sn) .. ">" end
        if depth > 2 then return "TAB{...}" end
        local parts = {}
        local cnt = 0
        for k, vv in TPAIRS(v) do
            cnt = cnt + 1
            if cnt > 60 then parts[#parts + 1] = "..." break end
            parts[#parts + 1] = "[" .. ser(k, depth + 1) .. "]=" .. ser(vv, depth + 1)
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "UD"
end

local function safe(v)
    local ok, s = pcall(TOSTR, v)
    if ok and TTYPE(s) == "string" then return s end
    return "<obj>"
end

local __DUMPED = {}
local __OUT = {}
function __DUMP(tag, ...)
    if __DUMPED[tag] then return end
    __DUMPED[tag] = true
    local n = select("#", ...)
    for i = 1, n do
        local v = select(i, ...)
        if TTYPE(v) == "table" then
            for k, vv in TPAIRS(v) do
                local ok, s = pcall(ser, vv, 0)
                print("CELL tag=" .. safe(tag) .. " k=" .. safe(k)
                    .. " v=" .. (ok and s or ("<ser-err:" .. safe(s) .. ">")))
            end
        else
            local ok, s = pcall(ser, v, 0)
            print("CELL tag=" .. safe(tag) .. " k=@arg v="
                .. (ok and s or ("<ser-err:" .. safe(s) .. ">")))
        end
    end
end
function __DUMPFLUSH()
    for _, line in ipairs(__OUT) do print(line) end
    print("CTXDUMPS-DONE " .. #__OUT)
end
'''


def env_preamble(sample_size):
    p = M.PRELUDE
    i = p.index('local SRC = __SRC_LIT__')
    env = p[:i]
    reps = {
        '__MODE__': '"final"',
        '__RETURN_RESULTS__': 'true',
        '__EXIT_AFTER_LOADS__': '0',
        '__SAMPLE_SIZE__': str(sample_size),
        '__DUMP_VMSTATE__': 'false',
        '__TRACE_VM__': 'false',
        '__SRC_DUMP__': 'false',
        '__NO_DEFER__': 'true',
        '__DEFER_FIRST_ONLY__': 'false',
        '__CLOCK_SCALE__': 'nil',
        '__UNPACK_PROBE__': 'false',
        '__BLOCK_TRACE__': 'false',
        '__FNV_TRACE__': 'false',
        '__BUF_DUMP__': 'false',
        '__STR_TRACE__': 'false',
        '__ENV_TRACE__': 'false',
        '__FINAL_PARTS__': '{}',
        '__DB_IMPL__': 'function() error("no-db") end',
    }
    for k, v in reps.items():
        env = env.replace(k, v)
    return env


def main():
    chunk = sys.argv[1]
    outdir = sys.argv[2]
    seconds = float(sys.argv[3]) if len(sys.argv) > 3 else 90.0
    os.makedirs(outdir, exist_ok=True)
    stem = os.path.basename(chunk).split('_deob_chunk')[0].split('.lua')[0]
    text = open(chunk, 'r', encoding='latin-1').read()
    parsed = V.parse_chunk(text)
    args = [a.encode('latin-1') for a in parsed['args']]
    ci, ki = V.find_closures(args)
    if ci is None:
        print('NO CLOSURES TABLE')
        return 2
    clos = V.split_closures(args[ci].decode('latin-1'))
    lines = [env_preamble(len(text)), DUMPER]
    wrapdefs = []
    for i, cl in enumerate(clos, 1):
        lines.append(f"local __PROG{i}raw = " + cl)
        lines.append(
            f"local __PROG{i} = function(...)\n"
            f"  pcall(__DUMP, {i}, ...)\n"
            f"  return __PROG{i}raw(...)\nend")
        wrapdefs.append(f"__PROG{i}")
    lines.append("local __PROGTAB = {" + ", ".join(wrapdefs) + "}")
    head = "\n".join(lines)
    newargs = []
    for i, a in enumerate(args):
        if i == ci:
            newargs.append("__PROGTAB")
        else:
            newargs.append(a.strip().decode('latin-1'))
    src = head + "\nlocal __RUNOK, __RUNERR = pcall(function(...)\n" \
        + parsed['vm_body'] + ")(" + ", ".join(newargs) + ")(...);\n" \
        + "end)\n__DUMPFLUSH()\n" \
        + 'print(string.format("RUN-STOP ok=%s err=%s", tostring(__RUNOK), tostring(__RUNERR)))\n'
    runner_path = os.path.join(outdir, f'{stem}_cap3_runner.lua')
    open(runner_path, 'w', encoding='latin-1').write(src)
    r = subprocess.run([os.path.join(BIN, 'luau-ast'), runner_path],
                       capture_output=True, timeout=110)
    if not (r.returncode == 0 and r.stdout.startswith(b'{"root"')):
        print('SYNTAX FAIL:', (r.stderr or r.stdout[:300]).decode('latin-1')[:500])
        return 2
    try:
        r = subprocess.run([os.path.join(BIN, 'luau'), runner_path],
                           capture_output=True, timeout=seconds)
        out = r.stdout.decode('latin-1', 'replace') + '\n--stderr--\n' + r.stderr.decode('latin-1', 'replace')
    except subprocess.TimeoutExpired as e:
        out = (e.stdout or b'').decode('latin-1', 'replace') + '\n--TIMEOUT--\n'
    open(os.path.join(outdir, f'{stem}_cells.txt'), 'w', encoding='latin-1').write(out)
    print(f'CELLS: {out.count("CELL tag=")}  closures={len(clos)}')
    for l in out.splitlines():
        if 'RUN-STOP' in l or 'CTXDUMPS-DONE' in l:
            print(l[:200])
    return 0


if __name__ == '__main__':
    sys.exit(main())
