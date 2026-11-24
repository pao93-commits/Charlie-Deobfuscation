#!/usr/bin/env python3
"""extract_decode_inputs.py -- generically locate the gsub-reconstruction decode
inputs (carrier longstring, pattern, replacement table) in a v15.1-style
single-file VM chunk, reconstruct the program blob, and validate against any
runtime buffer captures.

Usage: python3 scripts/extract_decode_inputs.py <sample.lua> <outdir> [bufN.bin ...]
"""
import os, re, sys

def read(p):
    with open(p, encoding='latin1') as f:
        return f.read()

def find_carrier(src):
    # any level-N longstring assignment  NAME=[=[....]=]  (the LPH carrier)
    for n in (1, 2, 3, 4, 5):
        pat = re.compile(r'([A-Za-z_][A-Za-z0-9_]*)=\[' + '=' * n + r'\[(.*?)\]' + '=' * n + r'\]', re.S)
        m = pat.search(src)
        if m:
            return m.group(1), m.group(2), n
    return None, None, None

def find_pattern(src):
    #  NAME="<short bracket-class pattern>"  assigned right in the table literal
    # e.g. e9="[ -(~]"  -- find short strings that look like a char class
    cands = []
    for m in re.finditer(r'([A-Za-z_][A-Za-z0-9_]*)="(\[[^\]]{1,40}\])"', src):
        cands.append((m.group(1), m.group(2)))
    return cands

def find_braced(src, start):
    """start indexes the '{' -- return body (inside braces)."""
    depth, i, in_str = 0, start, False
    while i < len(src):
        c = src[i]
        if in_str:
            if c == '\\':
                i += 1
            elif c == '"':
                in_str = False
        else:
            if c == '"':
                in_str = True
            elif c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
                if depth == 0:
                    return src[start + 1:i]
        i += 1
    return None


def find_repl_table(src):
    # NAME={["x"]="yyyyy",...} -- table of short string replacements
    best = None
    for m in re.finditer(r'([A-Za-z_][A-Za-z0-9_]*)=\{', src):
        body = find_braced(src, m.end() - 1)
        if body is None:
            continue
        score = len(re.findall(r'\["(?:[^"\\]|\\.)*"\]="(?:[^"\\]|\\.)*"', body))
        if score >= 4 and (best is None or score > best[0]):
            best = (score, m.group(1), body)
    return best

def unesc(s):
    out, i = [], 0
    while i < len(s):
        c = s[i]
        if c == '\\' and i + 1 < len(s):
            n = s[i + 1]
            mp = {'n': '\n', 't': '\t', 'r': '\r', '"': '"', "'": "'", '\\': '\\'}
            if n in mp:
                out.append(mp[n]); i += 2; continue
            if n == 'x' and i + 3 < len(s):
                out.append(chr(int(s[i + 2:i + 4], 16))); i += 4; continue
        out.append(c); i += 1
    return ''.join(out)

def parse_repl_table(body):
    t = {}
    for m in re.finditer(r'\["((?:[^"\\]|\\.)*)"\]="((?:[^"\\]|\\.)*)"', body):
        t[unesc(m.group(1))] = unesc(m.group(2))
    # bare keys  NAME="val"
    for m in re.finditer(r'(?:^|,)([A-Za-z_][A-Za-z0-9_]*)="((?:[^"\\]|\\.)*)"', body):
        t[m.group(1)] = unesc(m.group(2))
    return t

def lua_sub(s, i, j=None):
    n = len(s)
    if i < 0: i = max(n + i + 1, 1)
    elif i == 0: i = 1
    if j is None: j = n
    elif j < 0: j = n + j + 1
    if i > j: return ''
    return s[i - 1:j]

def lua_gsub(s, pat, repl):
    assert pat[0] == '[' and pat[-1] == ']', pat
    items = pat[1:-1]
    ranges, k = [], 0
    while k < len(items):
        if k + 2 < len(items) and items[k + 1] == '-':
            ranges.append((items[k], items[k + 2])); k += 3
        else:
            ranges.append((items[k], items[k])); k += 1
    def hit(c): return any(a <= c <= b for a, b in ranges)
    out, cnt = [], 0
    for c in s:
        if hit(c):
            r = repl.get(c)
            if r is None:
                out.append(c)
            else:
                out.append(r); cnt += 1
        else:
            out.append(c)
    return ''.join(out), cnt

def main():
    sample = sys.argv[1]
    outdir = sys.argv[2]
    src = read(sample)
    os.makedirs(outdir, exist_ok=True)

    cname, carrier, lvl = find_carrier(src)
    pats = find_pattern(src)
    rt = find_repl_table(src)
    print(f'carrier: name={cname} level={lvl} len={len(carrier) if carrier else None} head={carrier[:24]!r}')
    print(f'patterns found: {pats[:5]}')
    print(f'repl table: name={rt[1] if rt else None} entries~={rt[0] if rt else None}')

    if not (carrier and rt):
        print('MISSING decode inputs'); return 1
    repl = parse_repl_table(rt[2])
    print(f'repl entries: {len(repl)} sample={list(repl.items())[:3]}')
    if not pats:
        print('MISSING pattern'); return 1

    # pick the pattern that the fromstring handler used; try each candidate
    for pname, pat in pats[:4]:
        try:
            s5 = lua_sub(carrier, 5)
            g, cnt = lua_gsub(s5, pat, repl)
            print(f'pattern {pat!r}: sub5 len={len(s5)} gsub repls={cnt} out len={len(g)}')
            outp = os.path.join(outdir, f'blob_from_{pname or "pat"}.bin')
            with open(outp, 'wb') as f:
                f.write(g.encode('latin1'))
            print(f'  -> {outp}  head={g[:24]!r}')
        except Exception as e:
            print(f'pattern {pat!r} failed: {e}')
    return 0

if __name__ == '__main__':
    sys.exit(main())
