#!/usr/bin/env python3
"""v152_resolve.py -- resolve __DUMP jsonl refs into a flat object graph and
summarize the per-proto maker args (opcodes/operands/constant tables)."""
import json
import sys

def load(jsonl):
    proto = {}
    for ln in open(jsonl):
        tag, js = ln.rstrip('\n').split('\t', 1)
        try:
            proto.setdefault(tag, []).append(json.loads(js))
        except Exception:
            pass
    return proto

def resolve(d):
    """d = one dump arg list with {'t':'ref','id':N} nodes.
    Returns a Python graph: tables -> dict {'arr': [...], 'kv': {...}, 'id': N}."""
    idmap = {}

    def walk(x):
        if isinstance(x, list):
            return [walk(v) for v in x]
        if isinstance(x, dict):
            t = x.get('t')
            if t == 'ref':
                return {'ref': x['id']}
            if t == 'tbl':
                i = x['id']
                node = idmap.get(i)
                if node is None:
                    node = {'id': i, 'arr': [], 'kv': {}, 'mt': None}
                    idmap[i] = node
                    mt = x.get('mt')
                    if isinstance(mt, dict) and mt.get('t') == 'tbl':
                        node['mt'] = walk(mt)
                    arr = x.get('arr') or []
                    node['arr'] = [None if v is None else walk(v) for v in arr]
                    for k, v in (x.get('kv') or {}).items():
                        node['kv'][k] = walk(v)
                return {'ref': i}
            if t == 'buf':
                return {'buf': x.get('hex', ''), 'n': x.get('n')}
            if t == 'str':
                return x.get('v')
            if t == 'num':
                return x.get('v')
            if t == 'bool':
                return x.get('v')
            return t
        return x

    out = [walk(v) for v in d]
    return out, idmap

def deref(x, idmap, depth=0):
    if isinstance(x, dict) and 'ref' in x and depth < 20:
        return idmap.get(x['ref'], {'unknown-ref': x['ref']})
    return x

def kind(x):
    x = x if not (isinstance(x, dict) and 'ref' in x) else {'ref': x['ref']}
    if isinstance(x, dict):
        if 'ref' in x:
            return 'ref->%d' % x['ref']
        if 'buf' in x:
            return 'buf(%s)' % x['n']
        return 'tbl(arr=%d,kv=%d)' % (len(x.get('arr') or []), len(x.get('kv') or {}))
    if isinstance(x, str):
        return 'str(%d) %r' % (len(x), x[:40])
    return repr(x)

def main():
    jsonl = sys.argv[1]
    tag = sys.argv[2] if len(sys.argv) > 2 else 'M29'
    proto = load(jsonl)
    runs = proto.get(tag) or []
    print("tag %s: %d captured calls" % (tag, len(runs)))
    for ri, d in enumerate(runs):
        args, idmap = resolve(d)
        print("--- call %d: %d args, %d tables ---" % (ri, len(args), len(idmap)))
        for i, a in enumerate(args):
            tgt = deref(a, idmap)
            print("  [%d] %s" % (i, kind(a)))
            if isinstance(tgt, dict) and 'arr' in tgt:
                arr = tgt['arr']
                nums = [v for v in arr if isinstance(v, (int, float))]
                if len(nums) > len(arr) * 0.9 and len(nums) > 8:
                    print("      numeric array n=%d min=%s max=%s head=%s" % (
                        len(arr), min(nums), max(nums), arr[:10]))
                else:
                    for j, v in enumerate(arr[:8]):
                        print("      [%d] %s" % (j, kind(v)))
                kv = tgt.get('kv') or {}
                for k, v in list(kv.items())[:8]:
                    print("      kv[%s] %s" % (k, kind(v)))
        # table census: big numeric arrays
        bigs = []
        for i, t in idmap.items():
            arr = t.get('arr') or []
            nums = [v for v in arr if isinstance(v, (int, float))]
            if len(nums) > 64:
                bigs.append((i, len(arr), min(nums), max(nums)))
        print("  big numeric tables:", bigs)

if __name__ == '__main__':
    main()
