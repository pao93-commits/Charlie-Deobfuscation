#!/usr/bin/env python3
"""v152_progtrace.py -- trace the PROGRAM VM (the two `local x,b=h[w];`
dispatch loops) of a v15.2 chunk.

probe2 traced only the DI (loader) loop. The program phase runs in the
x,b loops (f==97 -> loop0, f==46 -> loop1). This tracer instruments ONLY
those two loop heads with a minimal per-step __P probe (quiet-runner
policy: no slot wraps, no tail edits), then runs the boot + prog phase to
the honest stop and dumps the executed prefix.

Output: work/trackb/v152/<stem>_progtrace.txt  (one __PS line per step)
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


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    # generic while-true scan (family A + family B interpreter heads)
    def _rec(n, out):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('value') is True:
                out.append(n)
            for v in n.values():
                _rec(v, out)
        elif isinstance(n, list):
            for v in n:
                _rec(v, out)
    wnodes = []
    _rec(root, wnodes)
    from v152_ops_ast import loc_of as _loc, stats_of as _stats
    loops = []
    for lp in wnodes:
        blk = lp.get('body')
        body = _stats(blk)
        if not body:
            continue
        a, b = _loc(body[0])
        wa, _we = _loc(lp)
        loops.append((wa, _we, a, src[a:a + 40]))
    edits = []
    n_probe = 0
    # generic interpreter-loop probes: any while-true whose first statement
    # is `local V[,V2]=ARR[PC];` (family A: local x,b=h[w]; family B:
    # local IF=I[W]; / local l=I[W]; / local l,_=I[W];)
    HEADRX = re.compile(r'local (\w+)(?:,(\w+))?=(\w+)\[(\w+)\];')
    for ws, we, bs, head in loops:
        mm = HEADRX.match(head)
        if not mm:
            continue
        opvar, _, arrvar, pcvar = mm.group(1), mm.group(2), mm.group(3), mm.group(4)
        probe = '__PS(%s,%s,%s);' % (pcvar, opvar, arrvar)
        edits.append((bs + len('local ' + mm.group(1)
                               + ((',' + mm.group(2)) if mm.group(2) else '')
                               + '=' + arrvar + '[' + pcvar + '];'), probe))
        n_probe += 1
    print('interpreter-loop probes injected:', n_probe)
    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]
    src = TID + '\n__PSN = 0\nfunction __PS(pc, op, oparr)\n' \
        '    __PSN = __PSN + 1\n' \
        '    if __PSN <= 40000 then\n' \
        '        print("__PS " .. __PSN .. " " .. tostring(pc) .. " "\n' \
        '            .. tostring(op) .. " " .. tostring(oparr))\n' \
        '    end\nend\n' + src

    ppath = os.path.join(OUT, stem + '_progtrace.lua')
    with open(ppath, 'wb') as fo:
        fo.write(src.encode('latin-1'))
    r = subprocess.run([VC.ASTBIN, ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' + r.stderr.decode()[:300])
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
    prog_run = '''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r3 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r3[1])
                  .. (r3[1] and (" n=" .. tostring(r3.n)) or (" err=" .. tostring(r3[2]))))
        end
    end
elseif STRHEXS ~= "" then'''
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then''', prog_run, 1)
    # no-data path (family B: the noargs boot returns the interpreter fn --
    # call it to run the program phase)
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

    rpath = os.path.join(OUT, stem + '_progtrace_runner.luau')
    with open(rpath, 'w') as fo:
        fo.write(harness)
    print('runner:', rpath, 'hex:', len(hexs) // 2, 'bytes')
    rawpath = os.path.join(OUT, stem + '_progtrace_raw.txt')
    with open(rawpath, 'w') as rawf, open(rawpath + '.err', 'w') as errf:
        try:
            run = subprocess.run(['stdbuf', '-o0', VC.LUAU, rpath],
                                 stdout=rawf, stderr=errf, timeout=secs)
            print('rc:', run.returncode)
        except subprocess.TimeoutExpired:
            print('TIMEOUT after %ds' % secs)
    out = open(rawpath, errors='replace').read()
    steps = [l for l in out.splitlines() if l.startswith('__PS ')]
    marks = [l for l in out.splitlines()
             if l.startswith(('TAILSHAPE', 'VMT', 'VM-FINISHED', 'BOOT',
                              'PROG-RUN', 'VMBUF'))]
    with open(os.path.join(OUT, stem + '_progtrace.txt'), 'w') as fo:
        fo.write('\n'.join(steps) + '\n')
    print('steps captured:', len(steps))
    print('\n'.join(marks[:12]))
    # quick census of executed pcs
    pcs = [int(l.split(' ')[1]) for l in steps]
    if pcs:
        print('pc range:', min(pcs), '..', max(pcs))
        print('first 12 pcs:', pcs[:12])


if __name__ == '__main__':
    main()
