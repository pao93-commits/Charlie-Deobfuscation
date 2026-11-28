#!/usr/bin/env python3
"""v152_constdrive.py -- materialize the v15.x lazy constant pools.

Strategy (empirical, no TQ transcription needed):
  1. Boot the sample in the QUIET harness with MINIMAL maker hooks (Rule 1:
     no per-step probes, no slot wraps, no decryptor edits) that STASH every
     table-valued maker argument into a global registry.
  2. After the honest stop (prog-run pcall error), a post-stop DRIVER runs in
     the harness: deep-scans the stashed tables for
       - cell-shaped tables ([4] == machine table, [6] = number),
       - proxy-shaped tables (rawget [-1] and [-2] present).
  3. For each proxy, reads P[1..CAP] (the __index -> CQ -> TQ chain decodes
     and memoizes on demand) and prints one __CONST line per value.

Output: work/trackb/v152/<stem>_consts.jsonl (+ recon summary printed).
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import longbracket as LB  # noqa: E402
import v151_boot_check as BOOT  # noqa: E402
import v152_capture as VC  # noqa: E402

OUT = os.environ.get('V15XOUT', os.path.join(REPO, 'work', 'trackb', 'v152'))
WORK = os.environ.get('V15XWORK', os.path.join(REPO, 'work', 'v152'))

STASH_HOOK = r"""
__STASH_N = 0
__STASH = {}
local function __stashv(v)
    if type(v) == "table" or type(v) == "buffer" then
        __STASH_N = __STASH_N + 1
        __STASH[__STASH_N] = v
    end
end
"""

# Post-stop driver: runs after the prog-run pcall (honest stop).
DRIVER = r"""
-- ===== post-stop constant materialization driver =====
print("__DRV begin")
do
    local M -- the machine table: has >= 80 numeric slots and a TQ method
    local cands = {}
    for i = 1, __STASH_N do
        local v = __STASH[i]
        if type(v) == "table" and type(rawget(v, "TQ")) == "function" then
            local n = 0
            for k in pairs(v) do
                if type(k) == "number" then n = n + 1 end
            end
            if n >= 80 then
                cands[#cands+1] = v
                if M == nil then M = v end
            end
        end
    end
    print("__DRVM n=" .. #cands .. (M and (" tid=" .. __TID(M)) or " tid=-1"))
    if M ~= nil then
        -- stash census
        local kinds = {}
        for i = 1, __STASH_N do
            local v = __STASH[i]
            local k = type(v)
            kinds[k] = (kinds[k] or 0) + 1
        end
        for k, n in pairs(kinds) do print("__STASHKIND " .. k .. " " .. n) end
        -- stash inventory: shape of each stashed value (post-boot state)
        for i = 1, __STASH_N do
            local v = __STASH[i]
            if type(v) == "table" then
                local arr, kv = 0, 0
                for k2, vv in pairs(v) do
                    if type(k2) == "number" then arr = arr + 1 else kv = kv + 1 end
                end
                local mt = getmetatable(v)
                local mts = "nomt"
                if type(mt) == "table" then
                    local parts = {}
                    for mk in pairs(mt) do parts[#parts+1] = tostring(mk) end
                    mts = "mt:" .. table.concat(parts, ",")
                end
                print("__ST " .. i .. " tid=" .. __TID(v) .. " arr=" .. arr
                      .. " kv=" .. kv .. " " .. mts)
            elseif type(v) == "buffer" then
                print("__ST " .. i .. " tid=-2 buf=" .. buffer.len(v))
            end
        end
        -- BFS scan from ALL stashed tables (union graph; bounded)
        local seen = {}
        local parents = {}
        local queue = {M}
        seen[M] = 0
        for i = 1, __STASH_N do
            local v = __STASH[i]
            if type(v) == "table" and seen[v] == nil then
                seen[v] = 1
                queue[#queue+1] = v
            end
        end
        local nq = 1
        while nq <= #queue and #queue < 12000 do
            local t = queue[nq]; nq = nq + 1
            local d = seen[t]
            if d < 6 then
                for k, v in pairs(t) do
                    if type(v) == "table" and seen[v] == nil then
                        seen[v] = d + 1
                        parents[v] = t
                        queue[#queue+1] = v
                    end
                end
            end
        end
        print("__BFS tables=" .. #queue)
        -- classify: cells + proxies
        local cells, proxies = {}, {}
        for t in pairs(seen) do
            if rawget(t, 4) == M and type(rawget(t, 6)) == "number" then
                cells[#cells+1] = t
            end
            if rawget(t, -1) ~= nil and rawget(t, -2) ~= nil then
                proxies[#proxies+1] = t
            end
        end
        print("__CLASS cells=" .. #cells .. " proxies=" .. #proxies)
        -- cell shapes (first 12)
        for i = 1, math.min(#cells, 12) do
            local c = cells[i]
            local parts = {}
            for kk = 1, 8 do
                local vv = rawget(c, kk)
                parts[#parts+1] = kk .. "=" .. (vv == M and "M" or type(vv))
            end
            for kk = -3, -1 do
                local vv = rawget(c, kk)
                parts[#parts+1] = kk .. "=" .. type(vv)
            end
            print("__CELL " .. __TID(c) .. " parent=" .. __TID(parents[c])
                  .. " {" .. table.concat(parts, ",") .. "}")
        end
        -- proxy shapes (first 12) + [-1] map sizes
        for i = 1, math.min(#proxies, 12) do
            local p = proxies[i]
            local m1 = rawget(p, -1)
            local m2 = rawget(p, -2)
            local m1n = 0
            if type(m1) == "table" then
                for _ in pairs(m1) do m1n = m1n + 1 end
            end
            local m2n = 0
            if type(m2) == "table" then
                for _ in pairs(m2) do m2n = m2n + 1 end
            end
            local mt = getmetatable(p)
            local mthas = (type(mt) == "table" and rawget(mt, "__index") ~= nil) and 1 or 0
            print("__PROXY " .. __TID(p) .. " parent=" .. __TID(parents[p])
                  .. " m1type=" .. type(m1) .. " m1n=" .. m1n
                  .. " m2type=" .. type(m2) .. " m2n=" .. m2n
                  .. " mtidx=" .. mthas)
        end
        -- cell[5] pool objects: dump their shape
        local pools = {}
        for i = 1, math.min(#cells, 40) do
            local p5 = rawget(cells[i], 5)
            if p5 ~= nil and type(p5) == "table" then pools[p5] = true end
        end
        local npool = 0
        for p in pairs(pools) do
            npool = npool + 1
            if npool <= 10 then
                local n = 0
                for _ in pairs(p) do n = n + 1 end
                print("__POOL tid=" .. __TID(p) .. " keys=" .. n
                      .. " parent=" .. __TID(parents[p]))
            end
        end
        print("__POOLS n=" .. npool)
        -- attempt materialization on every proxy with a __index metatable;
        -- iterate ONLY the const-slot keys (injected from the true stream)
        local mat = 0
        for pi = 1, #proxies do
            local p = proxies[pi]
            local mt = getmetatable(p)
            if type(mt) == "table" and rawget(mt, "__index") ~= nil then
                mat = mat + 1
                local m1 = rawget(p, -1)
                print("__MAT p=" .. __TID(p) .. " arrkeys=" .. #p
                      .. " m1type=" .. type(m1))
                local emitted = 0
                if type(m1) == "table" and __KEYS ~= nil then
                    for ni = 1, #__KEYS do
                        local k = __KEYS[ni]
                        if m1[k] ~= nil then
                            local ok, v = pcall(function() return p[k] end)
                            if not ok then
                                print("__CERR " .. __TID(p) .. " " .. k .. " "
                                      .. tostring(v):sub(1, 120))
                            elseif v ~= nil then
                                emitted = emitted + 1
                                local cl = __KEYCLASSES[k] or "?"
                                local tv = type(v)
                                if tv == "number" then
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " n "
                                          .. string.format("%.17g", v))
                                elseif tv == "string" then
                                    local hx = {}
                                    for j = 1, math.min(#v, 500) do
                                        hx[#hx+1] = string.format("%02x", string.byte(v, j))
                                    end
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " s" .. #v .. " "
                                          .. table.concat(hx))
                                elseif tv == "boolean" then
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " b " .. tostring(v))
                                elseif tv == "table" then
                                    -- dump 1 level of the record table
                                    local parts = {}
                                    local nn = 0
                                    for kk, vv2 in pairs(v) do
                                        nn = nn + 1
                                        if nn <= 64 then
                                            local t2 = type(vv2)
                                            if t2 == "number" then
                                                parts[#parts+1] = tostring(kk)
                                                    .. "=n" .. string.format("%.17g", vv2)
                                            elseif t2 == "string" then
                                                local hx2 = {}
                                                for j = 1, math.min(#vv2, 120) do
                                                    hx2[#hx2+1] = string.format("%02x", string.byte(vv2, j))
                                                end
                                                parts[#parts+1] = tostring(kk)
                                                    .. "=s" .. #vv2 .. ":"
                                                    .. table.concat(hx2)
                                            elseif t2 == "boolean" then
                                                parts[#parts+1] = tostring(kk)
                                                    .. "=b" .. tostring(vv2)
                                            else
                                                parts[#parts+1] = tostring(kk)
                                                    .. "=" .. t2
                                            end
                                        end
                                    end
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " t" .. nn .. " {"
                                          .. table.concat(parts, ",") .. "}")
                                elseif tv == "buffer" then
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " B" .. buffer.len(v))
                                else
                                    print("__C " .. __TID(p) .. " " .. k .. " "
                                          .. cl .. " " .. tv)
                                end
                            end
                            if emitted % 250 == 0 and emitted > 0 then
                                print("__PROG p=" .. __TID(p)
                                      .. " emitted=" .. emitted .. " at=" .. ni)
                            end
                            if emitted > 30000 then break end
                        end
                    end
                end
                print("__MATDONE p=" .. __TID(p) .. " emitted=" .. emitted)
            end
        end
        print("__MAT total_proxies=" .. mat)
    end
    print("__DRV end")
end
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    hooks = VC.find_hook_fns(root)
    print("hook fns:", len(hooks))

    edits = []
    # maker hooks: STASH ONLY (no dumps -- quietest possible instrumentation)
    for i, ((s, e), args) in enumerate(sorted(hooks, reverse=True)):
        hdr = re.compile(r'function\s*\(([^)]*)\)', re.S)
        m = hdr.match(src, s)
        if not m:
            continue
        argnames = [a for a in args if a != '...']
        call = ''.join('__stashv(%s);' % a for a in argnames)
        edits.append((m.end(), call))
    print("stash hooks:", len(edits))

    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]
    # stash helpers must precede the source (globals used by hooks)
    src = STASH_HOOK + src

    ppath = os.path.join(OUT, stem + '_constdrive.lua')
    with open(ppath, 'wb') as f:
        f.write(src.encode('latin-1'))
    r = subprocess.run([VC.ASTBIN, ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' + r.stderr.decode()[:300])
    print("patched chunk parses OK")

    hexs = ''
    if os.path.exists(hexfile):
        hexs = open(hexfile).read().strip()
    harness = BOOT.HARNESS
    harness = harness.replace('%GAMESHIM%', 'false')
    harness = harness.replace('%UNKGLOBALS%', '{}')
    harness = harness.replace('%DEOB%', LB.embed(src.encode('latin-1')).decode('latin-1'))
    harness = harness.replace('%HEX%', repr(hexs))
    harness = harness.replace('%STRHEXS%', "''")
    harness = harness.replace('%ENTRYOVERRIDE%', "''")
    if '%STRHEXS_EARLY%' in harness:
        harness = harness.replace('%STRHEXS_EARLY%', "''")
    # dumper + tid helpers precede the source
    harness = harness.replace('local DEOBSRC = ',
                              BOOT_SER + '\nlocal DEOBSRC = ', 1)
    # driver after the prog-run block (honest stop reached)
    prog_run = '''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r3 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r3[1])
                  .. (r3[1] and (" n=" .. tostring(r3.n)) or (" err=" .. tostring(r3[2]))))
        end
    end
DRIVER_HERE
elseif STRHEXS ~= "" then'''
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then''', prog_run, 1)
    if 'DRIVER_HERE' not in harness:
        sys.exit('prog-run anchor not found in harness template')
    keylua = build_key_lua(stem)
    harness = harness.replace('DRIVER_HERE', keylua + '\n' + DRIVER, 1)
    rpath = os.path.join(OUT, stem + '_constdrive_runner.luau')
    with open(rpath, 'w') as f:
        f.write(harness)
    print("runner:", rpath, "hex:", len(hexs) // 2, "bytes")
    rawpath = os.path.join(OUT, stem + '_constdrive_raw.txt')
    errpath = rawpath + '.err'
    with open(rawpath, 'w') as rawf, open(errpath, 'w') as errf:
        # stdbuf -o0: unbuffered stdio so a timeout kill keeps partial output
        # (lesson 59); direct file output (lesson 51)
        try:
            run = subprocess.run(['stdbuf', '-o0', VC.LUAU, rpath],
                                 stdout=rawf, stderr=errf, timeout=secs)
            print("rc:", run.returncode)
        except subprocess.TimeoutExpired:
            print("TIMEOUT after %ds" % secs)
    out = open(rawpath, errors='replace').read()
    errtxt = open(errpath, errors='replace').read()
    if errtxt:
        print("STDERR:", errtxt[:300])

    consts, marks = [], []
    for line in out.splitlines():
        if line.startswith('__C ') or line.startswith('__CERR') \
                or line.startswith('__MAT') or line.startswith('__DRV') \
                or line.startswith('__CELL') or line.startswith('__PROXY') \
                or line.startswith('__POOL') or line.startswith('__CLASS') \
                or line.startswith('__BFS') or line.startswith('__DRVM') \
                or line.startswith('__STASHKIND') or line.startswith('__MATDONE'):
            marks.append(line)
            if line.startswith('__C '):
                consts.append(line)
    with open(os.path.join(OUT, stem + '_consts.jsonl'), 'w') as f:
        f.write('\n'.join(consts) + '\n')
    print("consts captured:", len(consts))
    print('\n'.join(marks[:60]))


BOOT_SER = r"""
__TID_N = 0
__TIDS = setmetatable({}, {__mode = "k"})
function __TID(v)
    if type(v) ~= "table" then return -1 end
    local id = __TIDS[v]
    if id == nil then
        __TID_N = __TID_N + 1
        id = __TID_N
        __TIDS[v] = id
    end
    return id
end
"""

# const-op sets (v152_opsconst analysis, byte-verified):
B_READ = {13, 14, 35, 36, 37, 113, 115}
B_TGET = {32, 33, 34, 57, 58, 89, 90, 103, 104}
A_READ = {38, 39, 40}
A_TGET = {70, 71, 72}


def build_key_lua(stem):
    """Compute the const-slot key list from the TRUE stream (tb_replay output)
    and emit Lua __KEYS/__KEYCLASSES literals."""
    spath = os.path.join(OUT, stem + '_stream_plain.json')
    if not os.path.exists(spath):
        return '-- no stream_plain: keys unavailable\n'
    d = json.load(open(spath))
    h = d['h']
    keys, cls = [], {}
    for k in range(1, len(h)):
        v = h[k]
        if v is None:
            continue
        for ops, name in ((B_READ, 'B_READ'), (B_TGET, 'B_TGET'),
                          (A_READ, 'A_READ'), (A_TGET, 'A_TGET')):
            if v in ops:
                keys.append(k)
                cls[k] = name
                break
    print('const keys computed:', len(keys))
    lua = ['__KEYS = {' + ','.join(str(k) for k in keys) + '};']
    lua.append('__KEYCLASSES = {' + ','.join(
        '[%d]="%s"' % (k, cls[k]) for k in keys) + '};')
    return '\n'.join(lua)


if __name__ == '__main__':
    main()
