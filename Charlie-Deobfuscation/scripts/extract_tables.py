#!/usr/bin/env python3
"""extract_tables.py -- pull the parsed program tables from vm_trace.log WLOG.
Writes tables.json: {tid: {key: value}} with strings decoded from %q form.
usage: extract_tables.py <workdir>"""
import sys, os, json

wd = sys.argv[1]
log = os.path.join(wd, 'vm_trace.log')
lines = open(log, 'r', encoding='latin1').read().split('\n')
wi = next(i for i, l in enumerate(lines) if l == 'WLOG-BEGIN')
we = next(i for i, l in enumerate(lines) if l == 'WLOG-END')
wlog = lines[wi+1:we]

def unq(s):
    # Lua %q string: "..." with escapes
    body = s[1:-1]
    out = []
    i = 0
    while i < len(body):
        c = body[i]
        if c == '\\':
            n = body[i+1]
            if n == 'n': out.append('\n'); i += 2
            elif n == 'r': out.append('\r'); i += 2
            elif n == 't': out.append('\t'); i += 2
            elif n == '"': out.append('"'); i += 2
            elif n == '\\': out.append('\\'); i += 2
            elif n == 'x' or n == 'X':
                out.append(chr(int(body[i+2:i+4], 16))); i += 4
            elif n.isdigit():
                out.append(chr(int(body[i+1:i+4], 8) & 0xFF)); i += 4
            elif n == 'z':
                j = i + 2
                while j < len(body) and body[j] in ' \t\n': j += 1
                i = j
            elif n == '\n':
                out.append('\n'); i += 2
            else: out.append(n); i += 2
        else:
            out.append(c); i += 1
    return ''.join(out)

tables = {}
creates = {}
for l in wlog:
    parts = l.split('|')
    if l.startswith('C '):
        creates[parts[0][2:]] = parts[1]
    elif l.startswith('W '):
        tid, k = parts[0][2:], parts[1]
        v = '|'.join(parts[2:])
        if v.startswith('"'):
            tables.setdefault(tid, {})[k] = {'str': unq(v)}
        elif v.startswith('t') and '#' in v:
            tables.setdefault(tid, {})[k] = {'tab': v.split('#')[0]}
        elif v.startswith('fn'):
            tables.setdefault(tid, {})[k] = {'fn': v}
        elif v in ('true', 'false'):
            tables.setdefault(tid, {})[k] = {'bool': v == 'true'}
        elif v == 'nil':
            tables.setdefault(tid, {})[k] = None
        else:
            try:
                tables.setdefault(tid, {})[k] = {'num': float(v)}
            except ValueError:
                tables.setdefault(tid, {})[k] = {'raw': v}

out = {'creates': creates, 'tables': tables}
with open(os.path.join(wd, 'tables.json'), 'w') as f:
    json.dump(out, f)
print('tables:', {k: len(v) for k, v in tables.items()})
print('creates:', creates)
