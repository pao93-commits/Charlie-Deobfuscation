#!/usr/bin/env python3
"""v152_analyze.py -- analyze the FULL dump + STEP trace of the v15.2
ground-truth capture: array identities, decrypted-region census, executed
trace structure."""
import json
import sys

sys.path.insert(0, '/home/z/my-project/Charlie-Deobfuscation/scripts')
from v152_resolve import load, resolve, deref  # noqa: E402

def main():
    jsonl = sys.argv[1]
    steps = sys.argv[2]
    proto = load(jsonl)
    fulls = proto.get('FULL0') or []
    print("FULL0 dumps:", len(fulls))
    d = fulls[-1]
    args, idmap = resolve(d)
    names = ['h', 'm', 'D', 'Q', 'J', 'E', 'W', 'u', 'X', 'f', 'TI']
    for i, a in enumerate(args):
        tgt = deref(a, idmap)
        if isinstance(tgt, dict) and 'arr' in tgt:
            arr = tgt['arr']
            nums = [v for v in arr if isinstance(v, (int, float))]
            small = [v for v in nums if 0 <= v <= 80]
            print("arg[%d] %s: n=%d numeric=%d small(0-80)=%d head=%s" % (
                i, names[i] if i < len(names) else '?', len(arr), len(nums), len(small),
                arr[:12]))
        elif isinstance(tgt, dict) and 'buf' in tgt:
            print("arg[%d] %s: BUF n=%d" % (i, names[i] if i < len(names) else '?', tgt['n']))
        elif isinstance(tgt, dict) and 'kv' in tgt:
            print("arg[%d] %s: tbl kv=%d %s" % (i, names[i] if i < len(names) else '?',
                                                len(tgt.get('kv') or {}),
                                                list((tgt.get('kv') or {}).items())[:5]))
        else:
            print("arg[%d] %s: %r" % (i, names[i] if i < len(names) else '?', tgt))
    # executed trace
    trace = []
    for ln in open(steps):
        p = ln.split()
        if len(p) >= 6 and p[0] == '__S':
            trace.append((int(p[2]), int(p[3]), int(p[4]), int(p[5]), int(p[6])))
    print("steps:", len(trace))
    pcs = [t[0] for t in trace]
    print("pc range: %d..%d, unique pcs: %d" % (min(pcs), max(pcs), len(set(pcs))))
    # loop detection: pc revisits
    from collections import Counter
    c = Counter(pcs)
    revisits = {k: v for k, v in c.items() if v > 1}
    print("revisited pcs:", dict(sorted(revisits.items())))
    # where does h[w] change between visits of the same pc?
    for pc in sorted(revisits):
        vals = [t[1] for t in trace if t[0] == pc]
        if len(set(vals)) > 1:
            print("  pc %d h changed: %s" % (pc, vals))
    # the last 20 steps
    print("last steps:", trace[-20:])

if __name__ == '__main__':
    main()
