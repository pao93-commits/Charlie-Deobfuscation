#!/usr/bin/env python3
"""v152_fb_opdump.py -- post-stop OPERAND DUMP for the v15.2 FAMILY B VM
(generic across builds: 5569e537 / aba1f1ef / af47cc61 / ec572d80).

Finds the interpreter trio by its PROLOGUE SHAPE (register file + the four
mode locals `local r=O(T);local T,G,X,iI;`) rather than by fixed names,
injects:
  __PB(<pc>,<op>,<MODE>,<regfile>)  at each of the three loop heads
  a first-step __STASH(<arrays from the loop bodies>, <regfile>)
then runs the quiet harness (noargs path -> returned interpreter) and
post-stop dumps the operand arrays at every executed pc.

LESSONS probe-safety: NEVER index the operand arrays during the run; only
pc/op/mode scalars + the register file (plain table) are read live. The
arrays are read back post-stop (the VM's own arm reads memoized them).

Output: work/trackb/v152/<stem>_fbtrace.txt / _fbopdump.txt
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
from v152_ops_ast import loc_of, stats_of  # noqa: E402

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
-- __STASH(names_table, arr1, arr2, ...) -- names travel with the stash
function __STASH(...)
    __STASHN = __STASHN + 1
    if __STASHN <= 64 then
        __STASHES[__STASHN] = table.pack(...)
    end
end
__STASHED = {}
"""


PROBE = r"""
__PBREV = __PBREV__
__PBN = 0
__PBPCLIST = {}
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
function __PB(pc, op, tf, r)
    __PBN = __PBN + 1
    if __PBN > 40000 then return end
    __PBPCLIST[__PBN] = pc
    print("__PB " .. tostring(__PBN) .. " " .. tostring(pc) .. " "
        .. tostring(op) .. " " .. tostring(tf))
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
    print("R{" .. table.concat(regs, "|") .. "}")
end
"""

POSTSTOP = r"""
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
local N = 0
for k in next, __PBPCLIST do
    if type(k) == "number" and k > N then N = k end
end
-- __PBREV: iterate the executed-pc list in reverse. A hung on-demand
-- decode kills the process at ONE pc; forward+reverse runs merge to
-- maximize coverage (python-side union of the two dump files).
local order = {}
for i = 1, N do
    if __PBPCLIST[i] ~= nil then order[#order + 1] = __PBPCLIST[i] end
end
if __PBREV then
    local rev = {}
    for i = #order, 1, -1 do rev[#rev + 1] = order[i] end
    order = rev
end
for si, st in ipairs(__STASHES) do
    if type(st) == "table" and st.n and st.n >= 2 then
        local names = st[1]
        for _, pc in ipairs(order) do
            local parts = {"__OP", tostring(si), tostring(pc)}
            for ai = 2, st.n do
                local nm = names[ai - 1] or ("a" .. ai)
                if type(st[ai]) == "table" or type(st[ai]) == "userdata" then
                    local v, ty = rd1(st[ai], pc)
                    parts[#parts + 1] = nm .. "=" .. v
                    parts[#parts + 1] = "(" .. ty .. ")"
                else
                    parts[#parts + 1] = nm .. "=nil"
                    parts[#parts + 1] = "(skip)"
                end
            end
            print(table.concat(parts, " "))
        end
    end
end
print("== POSTSTOP done ==")
"""


# manual trio specs for builds whose shape defeats the auto-finder:
# stem -> [(head_off, pcvar, opvar, regfile), ...] in source order;
# tf reported by the probe = loop index (1-based)
TRIO_OVERRIDES = {
    # att4: f4185968c47329c4 = a FOUR-loop h-pcvar VM (extends the family-B
    # 3-loop model); regfile i in all loops; overrides give all 4 loops
    # att4: 281533c6e10aa575 = FIVE loops in TWO pcvar groups
    # (Q: loader VM loops 1-2, regfile r; c: program VM loops 3-5, regfile o)
    # att4: 3708a45d8b57c469 (BloxFruits, 3.7MB) = multi-VM file; the
    # marker round (v152_multiloop_marker.py, 456 loops marked) showed only
    # the classic trio executes (ids 110/111/112 = 241 steps)
    # att4: fb22d7e487fceab2 (bf_main chunk, 489546B + 1145537B buffer):
    # 4-loop Z-pcvar VM; marker round (17 loops marked) -> ids 6-9 execute
    # att4: 15aeeebd75513a05 (celsius chunk, 191435B + 304690B buffer):
    # 2-loop _-pcvar VM (loops 5/6 of 7; ids from the marker round)
    '15aeeebd75513a05': [
        (104099, '_', 'MJ', 'N'),
        (146521, '_', 'M', 'N'),
    ],
    'fb22d7e487fceab2': [
        (87152, 'Z', 'Is', 'F'),
        (106165, 'Z', 'V', 'F'),
        (124702, 'Z', 'V', 'F'),
        (144872, 'Z', 'V', 'F'),
    ],
    '3708a45d8b57c469': [
        (655957, 'p', 'pn', 'i'),
        (663609, 'p', 'v', 'i'),
        (672508, 'p', 'v', 'i'),
    ],
    '281533c6e10aa575': [
        (16996, 'Q', 'hB', 'r'),
        (25582, 'Q', 'hB', 'r'),
        (336282, 'c', 'qB', 'o'),
        (344479, 'c', 'q', 'o'),
        (353470, 'c', 'q', 'o'),
    ],
    'f4185968c47329c4': [
        (235554, 'h', 'oQ', 'i'),
        (243772, 'h', 'S', 'i'),
        (252325, 'h', 'S', 'i'),
        (266504, 'h', 'o', 'i'),
    ],
    'af47cc614d349e10': [
        (18757, 'C', 'l', 'j'),
        (35599, 'M', 'qh', 'H'),
        (63852, 'M', 'U', 'H'),
    ],
}


def find_trio(src, root):
    """Locate the family-B interpreter: prologue `local REG=FN(PC);local
    A,B,C,MODE;` + the following while-true dispatch loops with heads
    `local OP[,V2]=ARR[PC];`. Returns (prologue_off, regfile, pcvar, mode,
    [(head_off, opvar, arr)])."""
    cands = []
    for m in re.finditer(r'local (\w+)=\w+\(\w+\);local (\w+),(\w+),(\w+),(\w+);',
                         src):
        cands.append(m)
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
        if mm:
            loops.append((a, mm.group(1), mm.group(3), mm.group(4), lp))
    loops.sort()
    best = None
    for m in cands:
        pro = m.start()
        pcvar = m.group(2)
        mode = m.group(5)
        regfile = m.group(1)
        trio = [lp for lp in loops if lp[0] > pro and lp[3] == pcvar]
        # trio = first 3 loops after the prologue sharing the pcvar
        trio = trio[:3]
        if len(trio) == 3:
            span = trio[2][0] - pro
            if best is None or span < best[0]:
                best = (span, pro, regfile, pcvar, mode, trio)
    if best is not None:
        _span, pro, regfile, pcvar, mode, trio = best
        arrs = [(t[0], t[1], t[2]) for t in trio]
        return pro, regfile, pcvar, mode, arrs, None
    # FALLBACK (no prologue shape): group interpreter-style loops by pcvar;
    # the family-B trio = the largest same-pcvar group (>=3 loops), regfile
    # = the most frequent upvalue assignment target in those loop bodies.
    from collections import Counter
    groups = {}
    for a, opvar, arr, pcvar, lp in loops:
        groups.setdefault(pcvar, []).append((a, opvar, arr, pcvar, lp))
    gpc, glist = max(groups.items(), key=lambda t: len(t[1]))
    if len(glist) < 3:
        sys.exit('interpreter trio not found (no prologue, no pcvar group)')
    trio = glist[:3]
    locals_set = set(re.findall(r'\blocal\s+[\w,\s]+', src))
    cnt = Counter()
    for a, opvar, arr, pcvar, lp in trio:
        end = trio[trio.index((a, opvar, arr, pcvar, lp)) + 1][0] \
            if trio.index((a, opvar, arr, pcvar, lp)) + 1 < len(trio) \
            else a + 200000
        for mm in re.finditer(r'(\w+)\[[^\]]+\]\s*=', src[a:end]):
            nm = mm.group(1)
            if not re.search(r'\blocal\b[^\n]*\b%s\b' % re.escape(nm),
                             src[a:end]):
                cnt[nm] += 1
    regfile = cnt.most_common(1)[0][0] if cnt else '?'
    pro = trio[0][0]
    pcvar = gpc
    mode = 'IDX'
    arrs = [(t[0], t[1], t[2]) for t in trio]
    print('trio via pcvar-group fallback: regfile=%s pcvar=%s' % (regfile, pcvar))
    return pro, regfile, pcvar, mode, arrs, None


def _names_for_loop(src, a, pcvar, span=90000):
    """Operand-array names indexed inside one loop body (upvalue arrays)."""
    body = src[a:a + span]
    names = []
    for mm in re.finditer(r'(\w+)\[' + re.escape(pcvar) + r'\]', body):
        if mm.group(1) not in names:
            names.append(mm.group(1))
    return names


def array_names_in_loops(src, trio, pcvar):
    """All NAME[pcvar] identifiers indexed inside the three loop bodies
    (the operand arrays of this interpreter)."""
    names = []
    for i, (a, opvar, arr) in enumerate(trio):
        end = trio[i + 1][0] if i + 1 < len(trio) else a + 200000
        for mm in re.finditer(r'(\w+)\[' + re.escape(pcvar) + r'\]', src[a:end]):
            if mm.group(1) not in names:
                names.append(mm.group(1))
    return names


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    over = TRIO_OVERRIDES.get(stem)
    if over:
        # override tuples: (head_off, pcvar, opvar, regfile); tf = loop idx
        pro = over[0][0]
        loops_info = []
        for li, (a, pcv, opv_, rgf) in enumerate(over, start=1):
            head = re.match(r'local (\w+)(?:,(\w+))?=(\w+)\[(\w+)\];',
                            src[a:a + 40])
            nm = array_names_in_loops(
                src, [(t[0], t[2], t[3] and src[t[0]:t[0] + 0] or '') or
                      (t[0], t[2], '') for t in over], pcv) \
                if False else _names_for_loop(src, a, pcv)
            loops_info.append((a, pcv, opv_, rgf, str(li), nm))
            print('override loop %d at %d pc=%s op=%s regfile=%s arrays=%s'
                  % (li, a, pcv, opv_, rgf, nm))
        pro, regfile, pcvar, mode = pro, over[0][3], over[0][1], 'IDX'
    else:
        pro, regfile, pcvar, mode, arrs, _ = find_trio(src, root)
        loops_info = []
        for li, (a, opvar, arr) in enumerate(arrs, start=1):
            nm = _names_for_loop(src, a, pcvar)
            me = mode if mode != 'IDX' else str(li)
            rgf = regfile
            loops_info.append((a, pcvar, opvar, rgf, me, nm))
        print('interpreter prologue at', pro, 'regfile', regfile,
              'pc', pcvar, 'mode', mode)
        print('trio loops:', arrs)

    edits = []
    for li, (a, pcv, opv_, rgf, me, nm) in enumerate(loops_info, start=1):
        hm = re.search(r'local (\w+)(?:,(\w+))?=\w\[\w\];', src[a:a + 60])
        head_end = a + hm.end()
        edits.append((head_end,
                      '__PB(%s,%s,%s,%s);' % (pcv, opv_, me, rgf)))
        stashargs = ','.join(nm + [rgf])
        edits.append((head_end,
                      '\nif not __STASHED[%d] then __STASHED[%d]=true; '
                      '__STASH(%s,%s); end\n'
                      % (li, li, json_names(nm + ['__REG']), stashargs)))
    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]
    rev = bool(os.environ.get('REVERSE'))
    src = TID + '\n' + STASH + '\n' + PROBE + '\n' + src
    src = src.replace('__PBREV = __PBREV__', '__PBREV = %s' % ('true' if rev else 'false'), 1)
    src = src.replace('function __STASH(...)',
                      'function __SETNAMES(t) __STASHNAMES = t end\n'
                      'function __STASH(...)', 1)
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
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
''', '''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r4 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r4[1])
                  .. (r4[1] and (" n=" .. tostring(r4.n)) or (" err=" .. tostring(r4[2]))))
            %POSTSTOP%
        end
    end
'''.replace('%POSTSTOP%', POSTSTOP), 1)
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
    rev = bool(os.environ.get('REVERSE'))
    suffix = '_rev' if rev else ''
    rawpath = os.path.join(OUT, stem + '_fbopdump_raw%s.txt' % suffix)
    with open(rawpath, 'w') as rawf, open(rawpath + '.err', 'w') as errf:
        try:
            run = subprocess.run(['stdbuf', '-o0', VC.LUAU, rpath],
                                 stdout=rawf, stderr=errf, timeout=secs)
            print('rc:', run.returncode)
        except subprocess.TimeoutExpired:
            print('TIMEOUT after %ds' % secs)
    out = open(rawpath, errors='replace').read()
    lines = out.splitlines()
    recs = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('__PB '):
            rich = ''
            if i + 1 < len(lines) and lines[i + 1].startswith('R{'):
                rich = lines[i + 1]
                i += 1
            recs.append(ln + (' | ' + rich if rich else ''))
        i += 1
    with open(os.path.join(OUT, stem + '_fbtrace.txt'), 'w') as fo:
        fo.write('\n'.join(recs) + '\n')
    opdump = [l for l in lines if l.startswith('__OP ')]
    marks = [l for l in lines if l.startswith(('STASH', '== POSTSTOP',
                                               'PROG-RUN', 'BOOT-OK',
                                               'VM-FINISHED'))]
    with open(os.path.join(OUT, stem + '_fbopdump%s.txt' % suffix), 'w') as fo:
        fo.write('\n'.join(opdump) + '\n')
    print('steps:', len(recs), ' opdump lines:', len(opdump))
    print('\n'.join(marks[:8]))
    for l in opdump[:2]:
        print(l[:190])


def json_names(names):
    return '{"' + '","'.join(names) + '"}'


if __name__ == '__main__':
    main()
