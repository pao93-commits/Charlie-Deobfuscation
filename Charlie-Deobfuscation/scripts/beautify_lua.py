#!/usr/bin/env python3
"""beautify_lua.py v2 -- string-safe Lua/Luau pretty printer.
Newlines at statement boundaries; correct spacing between tokens.
usage: beautify_lua.py <in> <out>"""
import sys, re

def tokenize(src):
    toks = []
    i, n = 0, len(src)
    while i < n:
        c = src[i]
        if src.startswith('--', i):
            m = re.match(r'--\[(=*)\[', src[i:])
            if m:
                close = ']' + m.group(1) + ']'
                j = src.find(close, i + m.end())
                j = n if j < 0 else j + len(close)
            else:
                j = src.find('\n', i); j = n if j < 0 else j
            toks.append(('cmt', src[i:j])); i = j; continue
        m = re.match(r'\[(=*)\[', src[i:])
        if m and not re.match(r'\[\[?\d', src[i:]):  # avoid indexing like a[[1]]
            # long bracket string
            close = ']' + m.group(1) + ']'
            j = src.find(close, i + m.end())
            j = n if j < 0 else j + len(close)
            toks.append(('str', src[i:j])); i = j; continue
        if c in '"\'':
            j = i + 1
            while j < n:
                if src[j] == '\\': j += 2; continue
                if src[j] == c: j += 1; break
                j += 1
            else: j = n
            toks.append(('str', src[i:j])); i = j; continue
        if c.isdigit() or (c == '.' and i + 1 < n and src[i+1].isdigit()):
            m = re.match(r'0[xX][0-9a-fA-F]+|\d+\.?\d*(?:[eE][+-]?\d+)?|\.\d+', src[i:])
            t = m.group(0); toks.append(('num', t)); i += len(t); continue
        if c.isalpha() or c == '_':
            m = re.match(r'[A-Za-z_]\w*', src[i:])
            toks.append(('name', m.group(0))); i += m.end(); continue
        m = re.match(r'\.\.\.|\.\.|==|~=|<=|>=|//|::|[-+*/%^#().,;:{}[\]=<>]', src[i:])
        if m:
            toks.append(('op', m.group(0))); i += m.end(); continue
        toks.append(('ws', c)); i += 1
    return toks

KW_NEWLINE_AFTER_INDENT = {'do', 'then', 'repeat'}
KW_END = {'end', 'until'}

def alnum(c): return c.isalnum() or c == '_'

def beautify(src, indent='  '):
    toks = [t for t in tokenize(src) if t[0] != 'ws']
    out, depth = [], 0
    line = ''
    last = ''  # last emitted token text (never reset)

    def need_space(t):
        if not last: return False
        if alnum(last[-1]) and alnum(t[0]): return True
        if last[0] in '"\'' and t[0] in '"\'': return True
        if last[-1] == '-' and t[0] == '-': return True  # avoid -- comment
        return False

    def flush():
        nonlocal line
        s = line.strip()
        if s: out.append(indent * depth + s)
        line = ''

    for kind, t in toks:
        if kind == 'cmt':
            continue
        if need_space(t):
            line += ' '
        line += t
        last = t
        if t == ';' or t == ',' and False:
            flush(); continue
        if kind == 'name' and t in KW_NEWLINE_AFTER_INDENT:
            flush(); depth += 1; continue
        if kind == 'name' and t in KW_END:
            depth = max(0, depth - 1); flush(); continue
        if t == '{':
            depth += 1; continue
        if t == '}':
            depth = max(0, depth - 1); continue
        if t in ('.', ':') :
            pass
    flush()
    return '\n'.join(out)

if __name__ == '__main__':
    src = open(sys.argv[1], 'r', encoding='latin1').read()
    out = beautify(src)
    open(sys.argv[2], 'w', encoding='utf-8').write(out)
    print(f"wrote {sys.argv[2]} ({len(out)} chars, {out.count(chr(10))} lines)")
