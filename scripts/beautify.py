#!/usr/bin/env python3
"""beautify.py -- Luau pretty-printer: converts minified deobfuscator output
into properly indented, one-statement-per-line source.

Method: parse with bin/luau-ast (exact statement locations), then insert
newlines + indentation at statement boundaries and block edges. Only
whitespace is inserted, so the output is guaranteed semantically identical.

Usage: python3 beautify.py IN.luau OUT.luau [--tab N]
"""
import json
import re
import subprocess
import sys

import os as _os
AST = _os.environ.get('LUAU_AST') or '/home/z/my-project/Charlie-Deobfuscation/bin/luau-ast'


def ast_json(path):
    p = subprocess.run([AST, path], capture_output=True, timeout=600)
    if p.returncode != 0:
        raise RuntimeError('luau-ast failed: ' + p.stderr.decode('utf8', 'replace')[:300])
    # the AST JSON may echo raw payload bytes (invalid UTF-8); decode losslessly
    out = p.stdout.decode('utf8', 'surrogateescape')
    return json.loads(out)['root']


def loc_span(loc):
    a = tuple(int(x) for x in loc.split(' - ')[0].split(','))
    b = tuple(int(x) for x in loc.split(' - ')[1].split(','))
    return a, b


# statement -> (body_field, ...)  blocks that get indent+1
BODY_FIELDS = {
    'AstStatIf': ['thenbody', 'elsebody'],
    'AstStatFor': ['body'],
    'AstStatForIn': ['body'],
    'AstStatWhile': ['body'],
    'AstStatDo': ['body'],
    'AstStatRepeat': ['body'],
}


def line_start_offsets(lines):
    offs = [0]
    for ln in lines:
        offs.append(offs[-1] + len(ln) + 1)
    return offs


def pos_to_offset(pos, offs):
    line, col = pos
    return offs[line] + col


def collect_marks(node, indent, marks, text, offs):
    """Walk the AST; mark statement starts, nested function bodies and
    block-end keywords with their target indent."""
    if not isinstance(node, dict):
        return
    t = node.get('type')

    if t == 'AstExprFunction':
        body = node.get('body')
        if isinstance(body, dict) and body.get('type') == 'AstStatBlock':
            if body.get('location'):
                _, end_pos = loc_span(body['location'])
                end_off = pos_to_offset(end_pos, offs)
                if text[end_off:end_off + 3] == 'end':
                    marks.append((end_off, indent))
            collect_marks(body, indent + 1, marks, text, offs)
        return

    if t == 'AstStatBlock':
        for st in node.get('body', []):
            stloc = st.get('location')
            if stloc:
                a, _ = loc_span(stloc)
                marks.append((pos_to_offset(a, offs), indent))
            collect_marks(st, indent, marks, text, offs)
        return

    # statement: handle its block-bodied fields explicitly
    for field in BODY_FIELDS.get(t, []):
        body = node.get(field)
        if not isinstance(body, dict):
            continue
        bt = body.get('type')
        if bt == 'AstStatBlock':
            # 'else' keyword sits just before the elsebody block
            if field == 'elsebody':
                bstart = pos_to_offset(loc_span(body['location'])[0], offs)
                head = text[max(0, bstart - 6):bstart].rstrip()
                if head.endswith('else'):
                    marks.append((bstart - (5 if head[-5:] == ' else' else 4), indent))
            if body.get('location'):
                _, end_pos = loc_span(body['location'])
                end_off = pos_to_offset(end_pos, offs)
                kw = 'until' if t == 'AstStatRepeat' else 'end'
                if text[end_off:end_off + len(kw)] == kw:
                    marks.append((end_off, indent))
            collect_marks(body, indent + 1, marks, text, offs)
        elif bt == 'AstStatIf':
            # elseif chain: nested if starts at the 'elseif' keyword
            a, _ = loc_span(body['location'])
            off = pos_to_offset(a, offs)
            for back in (0, 1, 7):
                seg = text[off - 6 - back:off - back]
                if seg == 'elseif':
                    marks.append((off - 6 - back, indent))
                    break
            collect_marks(body, indent, marks, text, offs)

    # generic recursion into remaining fields (skip handled body fields)
    for k, v in node.items():
        if k in ('location', 'type') or k in BODY_FIELDS.get(t, []):
            continue
        if isinstance(v, dict):
            collect_marks(v, indent, marks, text, offs)
        elif isinstance(v, list):
            for x in v:
                if isinstance(x, dict):
                    collect_marks(x, indent, marks, text, offs)


def beautify(src, tab='    '):
    lines = src.split('\n')
    offs = line_start_offsets(lines)
    root = ast_json('/tmp/_beautify_input.luau')
    marks = []
    collect_marks(root, 0, marks, src, offs)
    # apply marks: insert newline+indent at each position, sorted desc
    out = src
    seen = set()
    for off, indent in sorted(marks, key=lambda m: -m[0]):
        if off in seen or off <= 0 or off >= len(out):
            continue
        seen.add(off)
        ins = '\n' + tab * indent
        # skip if a newline already sits immediately before (avoid blank lines)
        before = out[:off].rstrip(' \t')
        if before.endswith('\n'):
            # already on its own line: replace trailing whitespace with indent
            out = out[:off] + out[off:]
            # find the line start and rewrite its leading whitespace
            ls = before.rfind('\n') + 1
            out = out[:ls] + tab * indent + out[off:]
        else:
            out = out[:off] + ins + out[off:]
    # tidy: strip horizontal whitespace before newlines, collapse blank runs
    out = re.sub(r'[ \t]+\n', '\n', out)
    out = re.sub(r'\n{3,}', '\n\n', out)
    return out


def neutralize_goto(src):
    """bin/luau-ast's build does not parse goto/::label:: statements. For the
    LOCATION pass only, blank them to spaces (length-preserving) so the AST
    parse succeeds; the beautified OUTPUT still contains the original goto
    text because beautify() inserts whitespace into the original source."""
    out = list(src)
    import re as _re
    for m in _re.finditer(r'::\s*\w+\s*::\s*;?|\bgoto\b\s+\w+\s*;?', src):
        for k in range(m.start(), m.end()):
            out[k] = ' '
    return ''.join(out)


def main():
    inp, outp = sys.argv[1], sys.argv[2]
    # binary-safe + raw-byte tolerant: deob chunks may carry non-UTF8 bytes
    # (surrogateescape); goto/::label:: neutralized for the AST location pass
    src = open(inp, "rb").read().decode("utf8", "surrogateescape")
    if "::" in src or "goto" in src:
        open('/tmp/_beautify_input.luau', 'w', encoding='utf8',
             errors="surrogateescape").write(neutralize_goto(src))
    else:
        open('/tmp/_beautify_input.luau', 'w', encoding='utf8',
             errors="surrogateescape").write(src)
    res = beautify(src)
    open(outp, 'w', encoding='utf8', errors="surrogateescape").write(res)
    print('beautified %s -> %s (%d -> %d bytes)' % (inp, outp, len(src), len(res)))


if __name__ == '__main__':
    main()
