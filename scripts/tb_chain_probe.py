#!/usr/bin/env python3
"""Track B: align M29 (pre-run maker args) vs FULL0 (post-run arrays) for
bde0c0e312f47bbc; derive the block-decryptor N-sequence from plaintext/cipher
XOR at the known-decrypted range, verify the mix recurrence, and test whether
the chain forward-computes past the runtime stop (pc 148)."""
import json, sys

DUMP = '/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152/bde0c0e312f47bbc_dump.jsonl'
STEPS = '/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152/bde0c0e312f47bbc_steps.txt'

M29K = 536870911  # 2^29-1
M32 = 0xFFFFFFFF

def load():
    pre = post = None
    steps = []
    with open(DUMP) as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if not ln:
                continue
            tab = ln.index('\t')
            tag, js = ln[:tab], json.loads(ln[tab+1:])
            if tag == 'M29':
                pre = js
            elif tag.startswith('FULL') and post is None:
                post = js
    with open(STEPS) as f:
        for ln in f:
            ln = ln.strip()
            if ln.startswith('__S S '):
                parts = ln.split(' ')
                # __S S step w h[w] h[w] m[w] Q[w]
                steps.append(tuple(int(x) for x in parts[2:7]))
    return pre, post, steps

def arr(v, k):
    if isinstance(v, dict) and 'arr' in v:
        return v['arr']
    return None

def main():
    pre, post, steps = load()
    # dumps are JSON arrays: M29 = 18 maker args; FULL0 = [h,m,D,Q,J,E,W,u,X,f,TI]
    print('M29 args len:', len(pre), ' FULL len:', len(post))
    h_pre = arr(pre[3], 'arr') or pre[3].get('arr')
    D_pre = pre[1].get('arr')
    Q_pre = pre[8].get('arr')
    h_post = post[0].get('arr')
    m_post = post[1].get('arr')
    D_post = post[2].get('arr')
    Q_post = post[3].get('arr')
    for name, a in [('h_pre', h_pre), ('D_pre', D_pre), ('Q_pre', Q_pre),
                    ('h_post', h_post), ('m_post', m_post), ('D_post', D_post), ('Q_post', Q_post)]:
        print(name, 'len', len(a) if a else None)

    # diff h pre vs post
    diffs = [i for i in range(len(h_pre)) if i < len(h_post) and h_pre[i] != h_post[i]]
    ranges = []
    if diffs:
        s = p = diffs[0]
        for d in diffs[1:]:
            if d != p + 1:
                ranges.append((s, p)); s = d
            p = d
        ranges.append((s, p))
    print('h mutation ranges (pre->post):', ranges[:20], 'total diffs', len(diffs))

    # where does decrypted-looking h end in post?
    first_big = next((i for i, v in enumerate(h_post) if v > 300), None)
    print('first h_post value >300 at pc:', first_big)
    print('h_post[143..156]:', h_post[143:157])
    print('h_pre[143..156]: ', h_pre[143:157])

    # steps census
    from collections import Counter
    ops = Counter(s[2] for s in steps)
    print('steps:', len(steps), 'op histogram:', dict(sorted(ops.items())))
    print('decryptor steps (ops 57/76/78/14/22/17/74/64):',
          [(s[0], s[1], s[2], s[3], s[4]) for s in steps if s[2] in (57, 76, 78, 14, 22, 17, 74, 64)])

if __name__ == '__main__':
    main()
