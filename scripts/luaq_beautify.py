#!/usr/bin/env python3
"""luaq_beautify.py -- fast whitespace-only pretty printer for single-line
machine-generated Luau (Luaq parts). Token-based: inserts newlines and tabs
at statement boundaries and block edges; adds separation spaces around
keywords (the only tokens whose gluing would change meaning). Strings and
comments are lexed correctly (long brackets, escapes), so their contents
never affect layout. Output is semantically identical to the input.

Usage: python3 luaq_beautify.py IN OUT [TAB]
"""
import re, sys, pathlib

def lex(src):
    """Yield (kind, text, pos, endpos) skipping whitespace only."""
    i, n = 0, len(src)
    toks = []
    while i < n:
        c = src[i]
        if c in ' \t\r\n':
            i += 1; continue
        if c == '-' and i+1 < n and src[i+1] == '-':
            m = re.match(r'^--\[(=*)\[', src[i:])
            if m:
                close = ']' + m.group(1) + ']'
                j = src.find(close, i)
                j = n if j < 0 else j + len(close)
                toks.append(('comment', src[i:j], i, j)); i = j; continue
            j = src.find('\n', i); j = n if j < 0 else j
            toks.append(('comment', src[i:j], i, j)); i = j; continue
        if c == '"' or c == "'":
            q = c; j = i+1
            while j < n:
                if src[j] == '\\': j += 2; continue
                if src[j] == q: j += 1; break
                j += 1
            toks.append(('string', src[i:j], i, j)); i = j; continue
        m = re.match(r'^\[(=*)\[', src[i:])
        if m:
            close = ']' + m.group(1) + ']'
            j = src.find(close, i)
            j = n if j < 0 else j + len(close)
            toks.append(('string', src[i:j], i, j)); i = j; continue
        if c.isdigit() or (c == '.' and i+1 < n and src[i+1].isdigit()):
            m = re.match(r'^0[xX][0-9a-fA-F]+|^[0-9]+\.?[0-9]*(?:[eE][+-]?[0-9]+)?', src[i:])
            toks.append(('number', m.group(0), i, i+m.end())); i += m.end(); continue
        m = re.match(r'^[A-Za-z_][A-Za-z0-9_]*', src[i:])
        if m:
            toks.append(('name', m.group(0), i, i+m.end())); i += m.end(); continue
        for op in ('==','~=','<=','>=','//','::','...','+=','-=','*=','/=','%=','^=','..'):
            if src.startswith(op, i):
                toks.append(('op', op, i, i+len(op))); i += len(op); break
        else:
            toks.append(('op', c, i, i+1)); i += 1
    return toks

KEYWORDS = {'and','break','continue','do','else','elseif','end','false','for',
            'function','if','in','local','nil','not','or','repeat','return',
            'then','true','until','while'}
EXPR_END_TEXT = {')', ']', '}'}

def beautify(src, tab='    '):
    raw = lex(src)
    toks = [t for t in raw if t[0] != 'comment']
    out = []
    depth = 0
    N = len(toks)

    def gap():
        """single space if the previous emission isn't already separated"""
        if out and not out[-1].endswith(' ') and not out[-1].endswith('\n'):
            out.append(' ')

    def newline(d=None):
        out.append('\n' + tab * max(d if d is not None else depth, 0))

    i = 0
    prev_kind, prev_text = None, None
    while i < N:
        kind, text, pos, endpos = toks[i]
        if kind == 'name':
            if text == 'function':
                # function [NAME] ( params ) -- find closing paren of header
                gap()
                out.append('function ')
                j = i + 1
                pc = 0
                while j < N:
                    k2, t2, p2, e2 = toks[j]
                    if t2 == '(':
                        pc += 1; out.append(t2); j += 1; continue
                    if t2 == ')':
                        pc -= 1; out.append(t2)
                        if pc == 0:
                            break
                        j += 1; continue
                    out.append(t2); j += 1
                newline(depth + 1)
                depth += 1
                i = j + 1
                prev_kind, prev_text = 'name', ')'
                continue
            if text in ('while', 'for', 'repeat', 'if'):
                gap()
                out.append(text + ' ')
                depth += 1
                i += 1
                prev_kind, prev_text = 'name', text
                continue
            if text == 'do':
                # loop-header do: while/for already opened the block
                is_header = prev_kind in ('name', 'number', 'string') and \
                            prev_text not in ('return', 'then', 'else', 'elseif', 'end', 'do', 'local', 'in') or \
                            (prev_kind == 'op' and prev_text in EXPR_END_TEXT)
                gap()
                out.append('do ')
                if not is_header:
                    newline(depth + 1)
                    depth += 1
                i += 1
                prev_kind, prev_text = 'name', 'do'
                continue
            if text == 'then':
                out.append(' then')
                newline(depth)      # body of if is at current depth (if opened it)
                i += 1
                prev_kind, prev_text = 'name', 'then'
                continue
            if text == 'else':
                depth -= 1
                newline(depth)
                out.append('else')
                newline(depth + 1)
                depth += 1
                i += 1
                prev_kind, prev_text = 'name', 'else'
                continue
            if text == 'elseif':
                depth -= 1
                newline(depth)
                out.append('elseif ')
                depth += 1
                i += 1
                prev_kind, prev_text = 'name', 'elseif'
                continue
            if text == 'end':
                depth -= 1
                newline(depth)
                out.append('end ')
                i += 1
                prev_kind, prev_text = 'name', 'end'
                continue
            if text == 'until':
                depth -= 1
                newline(depth)
                out.append('until ')
                i += 1
                prev_kind, prev_text = 'name', 'until'
                continue
            if text in ('local', 'return', 'break', 'continue'):
                newline(depth)
                out.append(text + ' ')
                i += 1
                prev_kind, prev_text = 'name', text
                continue
            if text in KEYWORDS:
                gap()
                out.append(text + ' ')
                i += 1
                prev_kind, prev_text = 'name', text
                continue
            out.append(text)
            i += 1
            prev_kind, prev_text = 'name', text
            continue
        if kind == 'op' and text == ';':
            out.append(';')
            newline(depth)
            i += 1
            prev_kind, prev_text = 'op', ';'
            continue
        if kind == 'op' and text == '..':
            # avoid number..number ambiguity: space around concat
            gap(); out.append(' .. ')
            i += 1
            prev_kind, prev_text = 'op', '..'
            continue
        if kind == 'op' and text == '-' and out and out[-1].endswith('-'):
            out.append(' ')   # avoid '--' comment creation
        out.append(text)
        i += 1
        prev_kind, prev_text = kind, text

    res = ''.join(out)
    res = re.sub(r'\n[ \t]*\n+', '\n', res)
    return res

def verify_tokens(orig_path, pretty_path):
    """token-stream equivalence check: original vs beautified must lex to the
    same significant token sequence (comments/whitespace aside)."""
    a = pathlib.Path(orig_path).read_text(encoding='utf-8', errors='replace')
    b = pathlib.Path(pretty_path).read_text(encoding='utf-8', errors='replace')
    ta = [t[:2] for t in lex(a)]
    tb = [t[:2] for t in lex(b)]
    # comments in the original are dropped by beautify; compare modulo comments
    ta = [t for t in ta if t[0] != 'comment']
    tb = [t for t in tb if t[0] != 'comment']
    return ta == tb, len(ta), len(tb)

def main():
    inp, outp = sys.argv[1], sys.argv[2]
    src = pathlib.Path(inp).read_text(encoding='utf-8', errors='replace')
    pretty = beautify(src)
    pathlib.Path(outp).write_text(pretty, encoding='utf-8')
    ok, na, nb = verify_tokens(inp, outp)
    status = 'TOKENS-EQUAL' if ok else 'TOKEN-MISMATCH'
    print(f'{inp} -> {outp}: {len(src)} -> {len(pretty)} bytes, '
          f'{pretty.count(chr(10))} lines, {status} ({na}/{nb})')
    if not ok:
        sys.exit(2)

if __name__ == '__main__':
    main()
