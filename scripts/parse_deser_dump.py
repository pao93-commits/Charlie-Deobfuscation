#!/usr/bin/env python3
"""parse_deser_dump.py -- parse a deser dump.txt into a Python object graph
and a summary. Tables become dicts (t<id>), buffers hex, functions f<id>.

Usage: python3 scripts/parse_deser_dump.py <dump.txt> <out.json> [--summary]
"""
import json, re, sys


def parse(path):
    tables = {}      # tid -> dict key->value
    bufparts = {}    # (tid, key) -> {off: hex}
    root = None
    payload = None
    nlog = None
    calls = []
    done = False
    for ln in open(path, encoding='latin1'):
        if not ln.startswith('\0'):
            continue
        ln = ln.rstrip('\n')
        rec = ln[1:]
        if rec.startswith('ROOT '):
            root = rec.split(' ')[1]
        elif rec.startswith('PAYLOAD '):
            payload = rec.split(' ')[1]
        elif rec.startswith('NLOG '):
            nlog = int(rec.split(' ')[1])
        elif rec.startswith('DONE'):
            done = True
        elif rec.startswith('DK '):
            # DK <tid> <key> <v>
            parts = rec.split(' ', 3)
            tid, key, v = parts[1], parts[2], parts[3] if len(parts) > 3 else ''
            tables.setdefault(tid, {})[key] = v
        elif rec.startswith('DB '):
            # DB <tid> <key> <off> <hex>  -- keep head only (first 512 bytes)
            parts = rec.split(' ', 4)
            tid, key, off = parts[1], parts[2], int(parts[3])
            hexs = parts[4] if len(parts) > 4 else ''
            key2 = (tid, key)
            if off < 512:
                bufparts.setdefault(key2, {})[off] = hexs[:1024]
            bufparts.setdefault(key2 + ('len',), {})[off] = len(hexs) // 2 + off
        elif rec.startswith('LG '):
            calls.append(rec[3:].split(' '))
    # assemble buffers (head only)
    done_keys = set()
    for bk, parts in list(bufparts.items()):
        tid, key = bk[0], bk[1]
        if len(bk) != 2 or bk in done_keys:
            continue
        done_keys.add(bk)
        head = ''.join(parts[o] for o in sorted(parts))[:1024]
        ln = bufparts.get((tid, key, 'len'), {})
        total = max(ln.values()) if ln else len(head) // 2
        tables.setdefault(tid, {})[key] = 'bufhead:%d:%s' % (total, head[:512])
    # convert values
    out = {}
    for tid, d in tables.items():
        conv = {}
        for k, v in d.items():
            conv[k] = convval(v)
        out[tid] = conv
    return {'root': root, 'payload': payload, 'nlog': nlog, 'done': done,
            'tables': out, 'calls': calls}


def convval(v):
    if v.startswith('t') and v[1:].isdigit():
        return 'REF:' + v
    if v.startswith('f') and v[1:].isdigit():
        return 'FN:' + v
    if v.startswith('bufhex:'):
        return v
    if v.startswith('buf') and v[3:].isdigit():
        return 'BUF:' + v[3:]
    if v.startswith('s') and ':' in v:
        ln, rest = v[1:].split(':', 1)
        return 'STR(len=' + ln + ')'
    if v.startswith('"') or v.startswith("'"):
        return 'RAWSTR:' + v[:120]
    if v == 'true' or v == 'false' or v == 'n':
        return v
    try:
        return int(v)
    except ValueError:
        try:
            return float(v)
        except ValueError:
            return 'OTHER:' + v


def main():
    dump, outj = sys.argv[1], sys.argv[2]
    r = parse(dump)
    json.dump(r, open(outj, 'w'), indent=0)
    print('root:', r['root'], 'payload:', r['payload'], 'nlog:', r['nlog'],
          'done:', r['done'], 'tables:', len(r['tables']))
    if r['root']:
        rt = r['tables'].get(r['root'][1:], {})
        for k in sorted(rt.keys(), key=lambda x: (len(x), x)):
            v = rt[k]
            vs = json.dumps(v)[:150]
            print(f'  [{k}] = {vs}')


if __name__ == '__main__':
    main()
