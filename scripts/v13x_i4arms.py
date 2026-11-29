#!/usr/bin/env python3
"""v13x_i4arms.py -- extract the v13.8.1 i4 interpreter's per-op handler
texts (byte-verified arm texts for the SEM map).

Method (lessons from the 2026-11-29 session):
  1. copy the sample; inject __PB(R4-1,cg,1,hg,Xg) at i4's loop head
     (after `local cg=Xg[0B101];R4=(R4+1);`) + a print-only probe prelude;
     normalize the i4 span's negated comparisons (not(cg>=N) -> cg< N,
     with spaces -- Luau lexes 0B101101then as one malformed token);
  2. cut the OUTER OQ state-machine repeat containing the i4 definition,
     build a SINGLE-LINE standalone (tree_set slices assume col==offset),
     run luau-ast, find the INNERMOST repeat whose JSON mentions __PB;
  3. tree_set the repeat body's if-chain with var 'cg' -> op -> arm text.

Usage: python3 scripts/v13x_i4arms.py <stem>   (sample in samples/v13_8_1/)
Output: work/v13_8_1/<stem>_i4arms.json + <stem>_i4exec_arms.txt
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
from v152_disasm import tree_set  # noqa: E402
from v152_ops_ast import stats_of  # noqa: E402

WORK = os.path.join(REPO, 'work', 'v13_8_1')
SDIR = os.path.join(REPO, 'samples', 'v13_8_1')
ASTBIN = os.path.join(REPO, 'bin', 'luau-ast')

PROBE_PRELUDE = '''
__PBN=0
function __PB(pc,op,mode,r,Xg)
    __PBN=__PBN+1
    if __PBN>20000 then return end
    local regs={}
    local n=#r
    local head="n="..tostring(n)
    for i=0,math.min(n,80) do
        local x=rawget(r,i)
        if x~=nil then
            local t=type(x)
            if t=="string" then
                local o={} for j=1,math.min(#x,60) do local b=string.byte(x,j)
                if b>=32 and b<=126 and b~=34 and b~=92 then o[j]=string.char(b)
                else o[j]=string.format("\\\\x%02X",b) end end
                regs[#regs+1]="r"..i.."=s"..#x..":"..table.concat(o)
            elseif t=="number" then regs[#regs+1]="r"..i.."="..tostring(x)
            elseif t=="table" then regs[#regs+1]="r"..i.."=TBL"
            else regs[#regs+1]="r"..i.."="..t end
        end
    end
    for k,x in next,r do
        local kt=type(k)
        if kt=="number" and (k%1~=0 or k<0 or k>n) then
            regs[#regs+1]="r"..tostring(k).."="..type(x)
        end
    end
    local insf={}
    if type(Xg)=="table" then
        for i=0,8 do local v=rawget(Xg,i)
            if v~=nil then insf[#insf+1]=i.."="..(type(v)=="number" and tostring(v) or type(v)) end
        end
    end
    print("__PB "..__PBN.." "..tostring(pc).." "..tostring(op).." "..tostring(mode)
        .." I{"..table.concat(insf,",").."} R{"..table.concat(regs,"|").."}")
end
'''


def build_probe(src):
    head = re.search(r'repeat local Xg=\(r4\[R4\]\);local cg=Xg\[0B101\];'
                     r'R4=\(R4\+1\);', src)
    assert head, 'i4 loop head not found'
    patched = src[:head.end()] + '__PB(R4-1,cg,1,hg,Xg);' + src[head.end():]
    marker = 'return(function('
    i = patched.find(marker)
    patched = patched[:i] + PROBE_PRELUDE + patched[i:]
    return patched


def normalize_negations(src):
    head = src.find('__PB(R4-1,cg,1,hg,Xg);')
    span_end = src.find('until', head)
    seg = src[head:span_end]
    for pat, rep in (
            (r'if not\(cg>=([\w.]+)\)then', r'if cg< \1 then'),
            (r'if not\(cg<([\w.]+)\)then', r'if cg>= \1 then'),
            (r'if not\(cg>([\w.]+)\)then', r'if cg<= \1 then'),
            (r'if not\(cg<=([\w.]+)\)then', r'if cg> \1 then'),
            (r'elseif not\(cg>=([\w.]+)\)then', r'elseif cg< \1 then'),
            (r'elseif not\(cg<([\w.]+)\)then', r'elseif cg>= \1 then')):
        seg = re.sub(pat, rep, seg)
    return src[:head] + seg + src[span_end:]


def find_outer_repeat_span(src):
    """AST-based: parse the probe-patched sample, find the INNERMOST
    repeat whose JSON mentions __PB (the i4 loop), return its absolute
    span via line-aware location mapping."""
    r = subprocess.run([ASTBIN, _tmp_path], capture_output=True)
    assert r.returncode == 0, r.stderr.decode()[:200]
    d = json.loads(r.stdout.decode('utf-8', errors='replace'))
    hits = []

    def walk(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatRepeat' and '"__PB"' in json.dumps(n):
                hits.append(n)
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)
    walk(d)
    assert hits, 'no __PB-carrying repeat found'
    def span(n):
        la, ca = n['location'].split(' - ')[0].split(',')
        lb, cb = n['location'].split(' - ')[1].split(',')
        return int(cb) - int(ca)
    target = min(hits, key=span)
    line_starts = [0]
    for m in re.finditer(r'\n', src):
        line_starts.append(m.end())

    def loc_to_off(loc):
        l, c = loc.split(',')
        return line_starts[int(l)] + int(c)
    ra, rb = target['location'].split(' - ')
    return loc_to_off(ra), loc_to_off(rb)


def main():
    stem = sys.argv[1]
    sample = os.path.join(SDIR, stem + '.lua')
    src = open(sample, 'rb').read().decode('latin-1')
    patched = build_probe(src)
    patched = normalize_negations(patched)
    ppath = os.path.join(WORK, 'runs', stem + '_vmprobe2.lua')
    os.makedirs(os.path.join(WORK, 'runs'), exist_ok=True)
    with open(ppath, 'w') as f:
        f.write(patched)
    globals()['_tmp_path'] = ppath

    # cut the outer repeat containing the i4 definition -> single line
    a, b = find_outer_repeat_span(patched)
    seg = patched[a:b]
    standalone = ('local cg,Xg,r4,R4,hg,VQ,mg,Q4,d4,_4,k4,b4,B4,z4,jQ,_g,eg,'
                  'Kg,Lg; r4,hg,Xg={},{},{};' + seg)
    spath = '/tmp/i4seg_%s.lua' % stem
    with open(spath, 'w') as f:
        f.write(standalone)
    r = subprocess.run([ASTBIN, spath], capture_output=True)
    assert r.returncode == 0, r.stderr.decode()[:200]
    d2 = json.loads(r.stdout.decode('utf-8', errors='replace'))
    hits = []

    def walk(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatRepeat':
                js = json.dumps(n)
                if '"__PB"' in js:
                    hits.append(n)
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)
    walk(d2)
    assert hits, 'no __PB-carrying repeat in standalone'
    # innermost = smallest span
    def span(n):
        la, ca = n['location'].split(' - ')[0].split(',')
        lb, cb = n['location'].split(' - ')[1].split(',')
        return int(cb) - int(ca)
    target = min(hits, key=span)
    body2 = stats_of(target['body'])
    arms = {}
    for st in body2:
        if st.get('type') == 'AstStatIf':
            for ranges, text in tree_set(standalone, st, [(0, 1 << 30)],
                                         'cg'):
                for lo, hi in ranges:
                    for op in range(lo, min(hi, 150) + 1):
                        prev = arms.get(op)
                        if prev is None or len(text) < len(prev):
                            arms[op] = text
    outp = os.path.join(WORK, stem + '_i4arms.json')
    with open(outp, 'w') as fo:
        json.dump({str(k): v for k, v in sorted(arms.items())}, fo)
    print('i4 arms:', len(arms), '->', outp)
    # dump the executed ops' arms if a trace exists
    tpath = os.path.join(WORK, 'runs', stem + '_vmtrace.txt')
    if os.path.exists(tpath):
        exec_ops = set()
        for ln in open(tpath):
            p = ln.split()
            if p and p[0] == '__PB':
                exec_ops.add(int(p[3]))
        lines = []
        for op in sorted(exec_ops):
            t = arms.get(op, '<<MISSING>>')
            lines.append(f'--- i4 op {op}:')
            lines.append(t if t else '<<EMPTY>>')
        apath = os.path.join(WORK, stem + '_i4exec_arms.txt')
        with open(apath, 'w') as fo:
            fo.write('\n'.join(lines))
        print('executed-op arms:', len(exec_ops), '->', apath)


if __name__ == '__main__':
    main()
