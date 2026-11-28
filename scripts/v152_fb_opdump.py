#!/usr/bin/env python3
"""v152_fb_opdump.py -- post-stop OPERAND DUMP for the v15.2 FAMILY B VM.

The operand arrays (j/p/Y/h/w/z) are lazy-decode proxies: indexing them from
a probe DURING the run desyncs the stream (LESSONS probe-safety rule). But
the VM's own arm reads decode+memoize the executed pcs' operands, so AFTER
the honest stop a driver can read them back:

  1. inject __STASH(...) at the [38] interpreter-builder head (stash-only
     hook, constdrive-proven pattern: no wrapping, params by reference)
  2. run the standard xsg probe trace (248 steps, cancel stop)
  3. post-stop: for every executed pc, read j/p/Y/h/w/z via pcall'd
     indexing of the stashed arrays -> __OP lines (values + raw reprs)

Output: work/trackb/v152/<stem>_fbopdump.txt (+ the xsg trace refresh)
"""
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

TID = r"""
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

STASH = r"""
__STASHN = 0
__STASHES = {}
function __STASH(...)
    __STASHN = __STASHN + 1
    if __STASHN <= 64 then
        __STASHES[__STASHN] = table.pack(...)
    end
end
"""

PROBE = r"""
__PBM = "__PBM__"
__PBN = 0
__PBPCLIST = {}
-- global so the harness-side post-stop driver can reuse it
function __val(v)
    local t = type(v)
    if t == "number" then
        if v == math.floor(v) and math.abs(v) < 2^53 then
            return tostring(v)
        end
        return string.format("%.17g", v)
    elseif t == "string" then
        local n = #v
        local out = {}
        local cap = math.min(n, 400)
        for i = 1, cap do
            local b = string.byte(v, i)
            if b >= 32 and b <= 126 and b ~= 34 and b ~= 92 then
                out[i] = string.char(b)
            else
                out[i] = string.format("\\x%02X", b)
            end
        end
        local s = table.concat(out)
        if n > cap then
            return "s" .. n .. ":" .. s .. "..TRUNC"
        end
        return "s" .. n .. ":" .. s
    elseif t == "table" then
        return "t" .. __TID(v)
    elseif t == "function" then
        return "fn"
    elseif t == "boolean" then
        return v and "true" or "false"
    else
        return t .. "?"
    end
end
function __PB(pc, op, tf, X, S, T, v, f, G, j, p, Y, h, w, z, a, r)
    __PBN = __PBN + 1
    if __PBN > 40000 then return end
    __PBPCLIST[__PBN] = pc
    print("__PB " .. tostring(__PBN) .. " " .. tostring(pc) .. " "
        .. tostring(op) .. " " .. tostring(tf))
    local buf = {}
    buf[#buf + 1] = "X=" .. __val(X)
    buf[#buf + 1] = "S=" .. __val(S)
    buf[#buf + 1] = "T=" .. __val(T)
    buf[#buf + 1] = "v=" .. __val(v)
    buf[#buf + 1] = "f=" .. __val(f)
    buf[#buf + 1] = "G=" .. __val(G)
    -- register snapshot (array part then hash part)
    local regs = {}
    local n = #r
    local head = "n=" .. tostring(n)
    local mt = getmetatable(r)
    if mt ~= nil then head = head .. " MT=t" .. tostring(__TID(mt)) end
    regs[#regs + 1] = head
    for i = 0, n do
        local x = rawget(r, i)
        if x ~= nil then regs[#regs + 1] = "r" .. i .. "=" .. __val(x) end
    end
    for k, x in next, r do
        local kt = type(k)
        if kt == "number" then
            if k % 1 ~= 0 or k < 0 or k > n then
                regs[#regs + 1] = "r" .. tostring(k) .. "=" .. __val(x)
            end
        elseif kt == "string" then
            regs[#regs + 1] = "r[" .. k .. "]=" .. __val(x)
        end
    end
    buf[#buf + 1] = "R{" .. table.concat(regs, "|") .. "}"
    print(table.concat(buf, " "))
end
"""

POSTSTOP = r"""
-- post-stop operand dump: the run has ended at the honest stop; reading
-- the stashed operand arrays is best-effort (pcall per read) because
-- never-executed operand slots were never memoized by the VM's own reads.
print("== POSTSTOP opdump ==")
local function rd1(t, pc)
    if type(t) ~= "table" and type(t) ~= "userdata" then
        return "nil", "notable:" .. type(t)
    end
    local ok, v = pcall(function() return t[pc] end)
    if not ok then
        return "nil", "ERR"
    end
    return __val(v), type(v)
end
local N = __PBPCLIST.n or #__PBPCLIST
if N == 0 and __PBPCLIST[1] == nil then
    -- probes stored by index 1..N, not sequential ipairs-able if sparse
    N = 0
    for k in next, __PBPCLIST do
        if type(k) == "number" and k > N then N = k end
    end
end
for si, st in ipairs(__STASHES) do
    if type(st) == "table" and st.n == 16 then
        -- [38] params: (T,I,U,l,z,w,w,_,h,j,j,j,p,E,W,Y)
        -- lexical names bind to the LAST duplicate: j=st[12], w=st[7]
        local arrnames = {{"I", 2}, {"z", 5}, {"w2", 7}, {"h", 9},
                          {"j", 12}, {"p", 13}, {"Y", 16}}
        for i = 1, N do
            local pc = __PBPCLIST[i]
            if pc ~= nil then
                local parts = {"__OP", tostring(si), tostring(pc)}
                for _, an in ipairs(arrnames) do
                    local v, ty = rd1(st[an[2]], pc)
                    parts[#parts + 1] = an[1] .. "=" .. v
                    parts[#parts + 1] = "(" .. ty .. ")"
                end
                print(table.concat(parts, " "))
            end
        end
    else
        print("STASH " .. tostring(si) .. " skipped (n="
              .. tostring(type(st) == "table" and st.n or "?") .. ")")
    end
end
print("== POSTSTOP done ==")
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    from v152_ops_ast import loc_of, stats_of

    hits = []

    def rec(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('value') is True:
                hits.append(n)
            for v in n.values():
                rec(v)
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    loops = []
    for lp in hits:
        blk = lp.get('body')
        body = stats_of(blk)
        if not body:
            continue
        a, b = loc_of(body[0])
        head = src[a:a + 40]
        mm = re.match(r'local (\w+)(?:,(\w+))?=(\w+)\[(\w+)\];', head)
        if mm and mm.group(3) == 'I' and mm.group(4) == 'W':
            loops.append((a, mm.group(1)))
    loops.sort()
    print('family-B loop heads found:', loops)
    assert len(loops) == 3, 'expected 3 family-B loops'

    edits = []
    for a, opvar in loops:
        head_end = a + len(re.match(r'local (\w+)(?:,(\w+))?=\w\[\w\];',
                                    src[a:a + 40]).group(0))
        edits.append((head_end,
                      '__PB(W,%s,TF,X,S,T,v,f,G,j,p,Y,h,w,z,a,r);' % opvar))
    # [38] interpreter-builder head: stash the params (T,I,U,l,z,w,w,_,h,
    # j,j,j,p,E,W,Y) by reference -- stash-only hook, no wrapping.
    m38 = re.search(r'\[38\]=function\(T,I,U,l,z,w,w,_,h,j,j,j,p,E,W,Y\)',
                    src)
    assert m38, '[38] interpreter-builder not found'
    at38 = m38.end()
    edits.append((at38, '__STASH(T,I,U,l,z,w,w,_,h,j,j,j,p,E,W,Y);'))
    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]
    src = TID + '\n' + STASH + '\n' + PROBE + '\n' + src
    src = src.replace('__PBM = "__PBM__"', '__PBM = "xsg"', 1)
    assert '__PBM = "xsg"' in src
    ppath = os.path.join(OUT, stem + '_fbopdump.lua')
    with open(ppath, 'wb') as fo:
        fo.write(src.encode('latin-1'))
    r = subprocess.run([VC.ASTBIN, ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' + r.stderr.decode()[:400])
    print('patched chunk parses OK')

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
    harness = harness.replace('''else
    if r1[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
end
''', '''else
    if r1[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r1[2]) == "function" then
            local r4 = table.pack(pcall(r1[2]))
            print("PROG-RUN ok=" .. tostring(r4[1])
                  .. (r4[1] and (" n=" .. tostring(r4.n)) or (" err=" .. tostring(r4[2]))))
            %POSTSTOP%
        end
    end
end
'''.replace('%POSTSTOP%', POSTSTOP), 1)
    rpath = os.path.join(OUT, stem + '_fbopdump_runner.luau')
    with open(rpath, 'w') as fo:
        fo.write(harness)
    print('runner:', rpath)
    rawpath = os.path.join(OUT, stem + '_fbopdump_raw.txt')
    with open(rawpath, 'w') as rawf, open(rawpath + '.err', 'w') as errf:
        try:
            run = subprocess.run(['stdbuf', '-o0', VC.LUAU, rpath],
                                 stdout=rawf, stderr=errf, timeout=secs)
            print('rc:', run.returncode)
        except subprocess.TimeoutExpired:
            print('TIMEOUT after %ds' % secs)
    out = open(rawpath, errors='replace').read()
    # refresh the merged probe trace from THIS run (same probes)
    lines = out.splitlines()
    recs = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('__PB '):
            rich = ''
            if i + 1 < len(lines) and not lines[i + 1].startswith('__PB ') \
                    and lines[i + 1].startswith(('X=', 'R{')):
                rich = lines[i + 1]
                i += 1
            recs.append(ln + (' | ' + rich if rich else ''))
        i += 1
    with open(os.path.join(OUT, stem + '_fbtrace.txt'), 'w') as fo:
        fo.write('\n'.join(recs) + '\n')
    opdump = [l for l in lines if l.startswith('__OP ')]
    stashmarks = [l for l in lines if l.startswith(('STASH ', '== POSTSTOP'))]
    with open(os.path.join(OUT, stem + '_fbopdump.txt'), 'w') as fo:
        fo.write('\n'.join(opdump) + '\n')
    print('steps:', len(recs), ' opdump lines:', len(opdump))
    print('\n'.join(stashmarks[:6]))
    # sample
    for l in opdump[:3]:
        print(l[:200])


if __name__ == '__main__':
    main()
