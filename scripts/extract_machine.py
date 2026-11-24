#!/usr/bin/env python3
"""extract_machine.py -- split a v15.1 single-file VM chunk into its machine
table pieces: named handler methods (NAME=function...end), numeric slots
([NN]=expr), and simple fields (NAME=expr). Writes results/machine_<tag>/NNN_*.lua
plus slots.json + entry.json (main loop + entry state).

Usage: python3 scripts/extract_machine.py <sample-or-chunk.lua> <tag>
"""
import json, os, re, sys

def find_braced(src, start):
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
                    return i
        i += 1
    return -1

def find_lstring_end(src, start, lvl):
    pat = ']' + '=' * lvl + ']'
    j = src.find(pat, start)
    return j

def main():
    sample = sys.argv[1]
    tag = sys.argv[2]
    REPO = '/home/z/my-project/Charlie-Deobfuscation'
    outdir = os.path.join(REPO, f'results/machine_{tag}')
    os.makedirs(outdir, exist_ok=True)
    src = open(sample, encoding='latin1').read()

    # top-level shape: return setmetatable({...}, {...?}):ENTRY()(...)
    m = re.search(r'return setmetatable\(\{', src)
    assert m, 'no setmetatable({ found'
    tbl_open = m.end() - 1
    tbl_close = find_braced(src, tbl_open)
    body = src[tbl_open + 1:tbl_close]
    # after the table: optional second table arg + :ENTRY()(...)
    tail = src[tbl_close + 1:tbl_close + 200]
    em = re.search(r'\):([A-Za-z_][A-Za-z0-9_]*)\(\)\(', tail)
    entry = em.group(1) if em else None

    pieces = []          # (key, kind, body)
    i, n = 0, len(body)
    while i < n:
        c = body[i]
        if c in ' \n\t;':
            i += 1; continue
        if c == ',':
            i += 1; continue
        # key part
        km = re.match(r'\[(\d+)\]=', body[i:])
        nm = re.match(r'([A-Za-z_][A-Za-z0-9_]*)=', body[i:])
        if km:
            key, kind = int(km.group(1)), 'slot'
            i += km.end()
        elif nm:
            key, kind = nm.group(1), 'named'
            i += nm.end()
        else:
            # positional / unknown -- skip a char
            i += 1; continue
        # value: function / longstring / braced table / string / other expr up to top-level comma
        if body[i:i + 8] == 'function':
            # find matching 'end' with nesting (if/while/for/do/function)
            depth = 0
            j = i
            tok = re.compile(r'\b(function|if|for|while|do|end|repeat|until)\b')
            pend_do = 0
            while j < n:
                tm = tok.search(body, j)
                if not tm:
                    raise RuntimeError(f'unterminated function for key {key}')
                w = tm.group(1)
                if w == 'function' or w == 'if' or w == 'for' or w == 'while':
                    depth += 1
                    j = tm.end()
                elif w == 'repeat':
                    depth += 1
                    j = tm.end()
                elif w == 'do':
                    # 'for ... do' / 'while ... do' already counted; bare do counts
                    if pend_do == 0:
                        depth += 1
                    pend_do = 0
                    j = tm.end()
                elif w == 'end' or w == 'until':
                    depth -= 1
                    j = tm.end()
                    if depth == 0:
                        break
                else:
                    j = tm.end()
                # for/while need their do consumed without double-count:
                if w in ('for', 'while'):
                    dm = re.match(r'\s*do\b', body[j:])
                    if dm:
                        j += dm.end()
                    else:
                        pend_do = 1
                if w in ('if',):
                    # each 'end' closes one if; handled by depth
                    pass
            val = body[i:j]
            i = j
        elif body[i] == '{':
            j = find_braced(body, i)
            val = body[i:j + 1]
            i = j + 1
        elif body[i:i + 2] in ('"[', "'[") or (body[i] in '"\''):
            q = body[i]
            j = i + 1
            while j < n:
                if body[j] == '\\':
                    j += 2; continue
                if body[j] == q:
                    break
                j += 1
            val = body[i:j + 1]
            i = j + 1
        else:
            lm = re.match(r'\[(=*)\[', body[i:])
            if lm:
                lvl = len(lm.group(1))
                j = find_lstring_end(body, i + lm.end(), lvl)
                val = body[i:j + len(']' + '=' * lvl + ']')]
                i = j + len(']' + '=' * lvl + ']')
            else:
                # plain expr up to top-level comma at depth 0 (covers true/false/nil/numbers/exprs)
                j = i
                depth = 0
                while j < n:
                    cj = body[j]
                    if cj == '{':
                        depth += 1
                    elif cj == '}':
                        depth -= 1
                    elif cj == ',' and depth == 0:
                        break
                    j += 1
                val = body[i:j]
                i = j
        pieces.append((key, kind, val))

    slots, named = {}, {}
    for key, kind, val in pieces:
        if kind == 'slot':
            slots[key] = val
        else:
            named[key] = val

    # write out
    with open(os.path.join(outdir, 'slots.json'), 'w') as f:
        json.dump({str(k): v for k, v in sorted(slots.items())}, f, indent=1)
    funcs = {k: v for k, v in named.items() if v.startswith('function')}
    idx = 0
    order = []
    for k, v in named.items():
        fn = f'{idx:03d}_{k}.lua'
        with open(os.path.join(outdir, fn), 'w', encoding='latin1') as f:
            f.write(f'-- named field {k!r} (kind={ "function" if v.startswith("function") else "value" })\n')
            f.write(('local q = {[' + repr(k).replace("'", '"') + ']=' + v + '\n') if not v.startswith('function') else ('-- function ' + k + '\nlocal q = function\n' + v))
        order.append(k)
        idx += 1
    meta = {
        'entry': entry,
        'named_order': order,
        'slot_count': len(slots),
        'named_count': len(named),
        'func_names': [k for k, v in named.items() if v.startswith('function')],
        'value_fields': {k: (v[:120] + ('...' if len(v) > 120 else '')) for k, v in named.items() if not v.startswith('function')},
    }
    with open(os.path.join(outdir, 'meta.json'), 'w') as f:
        json.dump(meta, f, indent=1)
    print(json.dumps({k: v for k, v in meta.items() if k != 'value_fields'}, indent=1))
    print('value fields:')
    for k, v in meta['value_fields'].items():
        print(f'  {k} = {v}')
    print(f'-> {outdir}')

if __name__ == '__main__':
    main()
