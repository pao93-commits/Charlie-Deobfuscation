#!/usr/bin/env python3
"""v152_fb_probe.py -- rich per-step probe of the v15.2 FAMILY B interpreter.

Instruments the THREE family-B dispatch loops (heads `local IF=I[W];` /
`local l=I[W];` / `local l,_=I[W];`) with a __PB probe that dumps, per step:
  step, pc, op, TF(loop mode), X, S, T-tid, v/f/G (loop2 carried locals),
  operand values j/p/Y/h/w/z at W, a-cell (a[p[W]]) = {5]=key,[6]=pool tid},
  and a REGISTER SNAPSHOT (array part + hash part).

Quiet-runner policy preserved: no slot wraps, no tail edits, no VM-method
wraps, no global auto-stubs; the harness keeps the standard loadstring/load
wrap only. FAST-DECODE RULE: bounded run, timeout, never wait out a storm.

Output: work/trackb/v152/<stem>_fbtrace_raw.txt -> parsed <stem>_fbtrace.txt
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

PROBE = r"""
__PBM = "__PBM__"
__PBN = 0
local function __val(v)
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
    elseif t == "thread" then
        return "th" .. __TID_coro(v)
    else
        return t .. "?"
    end
end
__TID_coro = function(v) return 0 end
function __PB(pc, op, tf, X, S, T, v, f, G, j, p, Y, h, w, z, a, r)
    __PBN = __PBN + 1
    if __PBN > 40000 then return end
    print("__PB " .. tostring(__PBN) .. " " .. tostring(pc) .. " "
        .. tostring(op) .. " " .. tostring(tf))
    local buf = {}
    if __PBM == "xsg" or __PBM == "full" then
        buf[#buf + 1] = "X=" .. __val(X)
        buf[#buf + 1] = "S=" .. __val(S)
        buf[#buf + 1] = "T=" .. __val(T)
        buf[#buf + 1] = "v=" .. __val(v)
        buf[#buf + 1] = "f=" .. __val(f)
        buf[#buf + 1] = "G=" .. __val(G)
    end
    if __PBM == "ops" or __PBM == "full" then
        buf[#buf + 1] = "j=" .. __val(j[pc])
        buf[#buf + 1] = "p=" .. __val(p[pc])
        buf[#buf + 1] = "Y=" .. __val(Y[pc])
        buf[#buf + 1] = "h=" .. __val(h[pc])
        buf[#buf + 1] = "w=" .. __val(w[pc])
        buf[#buf + 1] = "z=" .. __val(z[pc])
    end
    -- NOTE: never index `a` here: a-cell / pool __index chains are lazy
    -- decoders with stream-state side effects (probe with wrong offsets
    -- errors and desyncs the boot; FAST-DECODE lesson applied to probes).
    -- register snapshot (array part then hash part); all modes except ops
    if __PBM ~= "ops" then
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
    end
    print(table.concat(buf, " "))
end
"""


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    noinject = bool(os.environ.get('NOINJECT'))
    # DEFAULT = xsg: X/S/T/v/f/G reprs + register snapshot. NEVER 'full' or
    # 'ops': indexing the operand arrays (j/p/Y/h/w/z) triggers their lazy
    # decode __index with stream-state side effects -> readu8(nil) error and
    # a desynced boot (verified 2026-11-29; LESSONS probe-safety rule).
    minimal = os.environ.get('PROBE_ARGS', 'xsg')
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
    if not noinject:
        probe_tpl = '__PB(W,%s,TF,X,S,T,v,f,G,j,p,Y,h,w,z,a,r);'
        for a, opvar in loops:
            # exact injection point: right after the full head statement
            head_end = a + len(re.match(r'local (\w+)(?:,(\w+))?=\w\[\w\];',
                                        src[a:a + 40]).group(0))
            edits.append((head_end, probe_tpl % opvar))
    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]
    src = TID + '\n' + PROBE + '\n' + src
    # dispatch mode via global __PBM: ops = operand values at pc;
    # regs = register snapshot; xsg = X/S/T/v/f/G reprs; full = all three.
    src = src.replace('__PBM = "__PBM__"', '__PBM = "%s"' % minimal, 1)
    assert '__PBM = "' + minimal in src, '__PBM substitution failed'
    ppath = os.path.join(OUT, stem + '_fbprobe.lua')
    with open(ppath, 'wb') as fo:
        fo.write(src.encode('latin-1'))
    r = subprocess.run([VC.ASTBIN, ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' +
                 r.stderr.decode()[:400])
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
    # family B noargs path: the boot returns the interpreter fn -- call it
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
        end
    end
end
''', 1)
    rpath = os.path.join(OUT, stem + '_fbprobe_runner.luau')
    with open(rpath, 'w') as fo:
        fo.write(harness)
    print('runner:', rpath, 'hex:', len(hexs) // 2, 'bytes')
    rawpath = os.path.join(OUT, stem + '_fbtrace_raw.txt')
    with open(rawpath, 'w') as rawf, open(rawpath + '.err', 'w') as errf:
        try:
            run = subprocess.run(['stdbuf', '-o0', VC.LUAU, rpath],
                                 stdout=rawf, stderr=errf, timeout=secs)
            print('rc:', run.returncode)
        except subprocess.TimeoutExpired:
            print('TIMEOUT after %ds' % secs)
    out = open(rawpath, errors='replace').read()
    # merge header + rich line into one record:
    #   __PB <n> <pc> <op> <tf> | X=.. S=.. T=.. v=.. f=.. G=.. R{..}
    lines = out.splitlines()
    recs = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('__PB '):
            rich = ''
            if i + 1 < len(lines) and not lines[i + 1].startswith('__PB ') \
                    and (lines[i + 1].startswith(('X=', 'R{', 'j='))):
                rich = lines[i + 1]
                i += 1
            recs.append(ln + (' | ' + rich if rich else ''))
        i += 1
    marks = [l for l in lines
             if l.startswith(('TAILSHAPE', 'VMT', 'VM-FINISHED', 'BOOT',
                              'PROG-RUN', 'VMBUF'))]
    with open(os.path.join(OUT, stem + '_fbtrace.txt'), 'w') as fo:
        fo.write('\n'.join(recs) + '\n')
    print('steps captured:', len(recs))
    print('\n'.join(marks[:12]))


if __name__ == '__main__':
    main()
