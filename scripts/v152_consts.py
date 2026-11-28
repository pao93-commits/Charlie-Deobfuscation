#!/usr/bin/env python3
"""v152_consts.py -- static decryption of the v15.2 VM constant buffer.

Data decryptor ops (17/74/64) decrypt regions of the data buffer u[4]:
  op 17: state_idx = m[w]; seed = bxor(D[w], mixpart(X))
  op 74: state_idx = m[w]; seed = bxor(D[w], mixpart(TI))
  op 64: state_idx = D[w]; seed = Q[w]
  cell ^= 221202151 (toggle); off = cell+1; len = varint(buf[off]);
  data ^= seed*16843009 (4-wide) + seed (tail).

TRUE instruction values: slots 1..84 = the pre-run maker dump (M29 param4);
slots 85..9041 = the verified op-78 chain replay (window^mix-chain); the
executed decryptor set = the runtime trace (the post-run array has the
h[w]=20 self-rewrites, so the trace is the source of truth there).
"""
import json
import os
import sys

OUT = os.environ.get('V15XOUT', '/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152')
M29K = 536870911
MASK32 = 0xFFFFFFFF
XOR_K = 221202151


def mix(N):
    N = (N ^ ((N << 13) & M29K)) & M29K
    N = N ^ (N >> 13)
    N = (N ^ ((N << 14) & M29K)) & M29K
    return N


def mixpart(K):
    return (K ^ (((K >> 29) & 7) & M29K)) & M29K


def varint(buf, off):
    b0 = buf[off]
    if b0 < 128:
        return b0, off + 1
    b1 = buf[off + 1]
    if b1 < 128:
        return (b0 - 128) * 128 + b1, off + 2
    b2 = buf[off + 2]
    if b2 < 128:
        return (b0 - 128) * 128 + (b1 - 128) * 16384 + b2, off + 3
    b3 = buf[off + 3]
    return ((b0 - 128) * 16384 + (b1 - 128) * 2097152 + (b2 - 128)
            + b3 % 128 * 128 + (b3 - b3 % 128) * 2097152), off + 4


def load_true_stream(stem):
    """TRUE static instruction values for slots 1..9041: the pre-run maker
    dump for slots 1..84, the verified op-78 chain replay for 85..9041
    (all four arrays -- the post-run dump carries the decryptor
    self-rewrites m[w]=79/112/... which must NOT be used)."""
    dumps = {}
    with open(os.path.join(OUT, stem + '_probe2.jsonl')) as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if not ln:
                continue
            tab = ln.index('\t')
            dumps[ln[:tab]] = json.loads(ln[tab+1:])
    m29 = dumps['M29']
    h_pre = m29[3]['arr']            # pre-run opcode array (1-based dump)
    m_pre = m29[14]['arr']
    D_pre = m29[1]['arr']
    Q_pre = m29[8]['arr']
    win = None
    for ln in open(os.path.join(OUT, stem + '_probe2.win.txt')):
        if ln.startswith('__WIN D78W '):
            meta, _, body = ln[6:].partition(' {')
            kv = {}
            for tok in meta.split():
                if '=' in tok:
                    k, v = tok.split('=', 1)
                    kv[k] = int(v)
            kv['arrs'] = json.loads('{' + body.replace('nil', 'null'))
            win = kv
    seed = win['seed'] if 'seed' in win else None
    if seed is None:
        for ln in open(os.path.join(OUT, stem + '_probe2.txt')):
            if ln.startswith('__P D78S '):
                seed = int(ln.split(' ')[6])
    N = seed
    h = {}; m = {}; D = {}; Q = {}
    for slot in range(1, min(85, len(h_pre) + 1)):
        h[slot] = h_pre[slot - 1]
        m[slot] = m_pre[slot - 1] if slot - 1 < len(m_pre) else None
        D[slot] = D_pre[slot - 1] if slot - 1 < len(D_pre) else None
        Q[slot] = Q_pre[slot - 1] if slot - 1 < len(Q_pre) else None
    klo = win['K'] - 2
    for i in range(win['cnt']):
        N = mix(N)
        K = win['K'] + i
        wi = K - klo
        h[K] = win['arrs']['h'][wi] ^ ((N >> 21) & 127)
        m[K] = win['arrs']['m'][wi] ^ (N & 127)
        D[K] = win['arrs']['D'][wi] ^ ((N >> 7) & 127)
        Q[K] = win['arrs']['Q'][wi] ^ ((N >> 14) & 127)
    return dumps, h, m, D, Q


def main():
    stem = sys.argv[1] if len(sys.argv) > 1 else 'bde0c0e312f47bbc'
    WORKDIR = os.environ.get('V15XWORK', '/home/z/my-project/Charlie-Deobfuscation/work/v152')
    dumps, h, mtrue, Dtrue, Qtrue = load_true_stream(stem)
    m29 = dumps['M29']
    u = m29[7]
    u5 = u['arr'][4]['arr']
    hexfile = os.path.join(WORKDIR, 'runs', stem + '_vmbuf_1_1.hex')
    full = bytes.fromhex(open(hexfile).read().strip())
    # align u[4] against the post-run dump (anchor match): offset 2000
    post0 = bytes.fromhex(dumps['FULL0'][7]['arr'][3]['hex'])
    base = full.find(post0[20000:20200]) - 20000
    if base < 0:
        base = len(full) - len(post0)
    buf = bytearray(full[base:base + len(post0)])
    print('buffer bytes:', len(buf), ' base offset:', base,
          ' state cells:', len(u5))

    X = TI = None
    for ln in open(os.path.join(OUT, stem + '_probe2.txt')):
        if ln.startswith('__P D78S '):
            p = ln.split(' ')
            X, TI = int(p[12]), int(p[13])
    mx, mti = mixpart(X), mixpart(TI)
    print('X =', X, ' TI =', TI, ' mixpart(X) =', mx, ' mixpart(TI) =', mti)

    # decryptor slots: op-17 / op-64 / op-74 (coalesced arm, h==74)
    OP17 = 'local hI,xI,JI=m[w],l(D[w],(I(l(X,(I(p(X,29),7))),536870911))),u[5];'
    OP64 = 'local hI,xI,JI=D[w],Q[w],u[5];'
    OP74ARM = 'local hI=w;if DI>=73'
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import v152_disasm as VD
    chunk = os.path.join(WORKDIR, 'deob_out', stem + '_deob_chunk.lua')
    src = open(chunk, 'rb').read().decode('latin-1')
    root = json.load(open('/tmp/_v152_ast.json'))
    armsA = VD.extract_tree(src, root, 'DI')

    allslots = []   # (pc, op, state_idx_fn, seed_fn)
    for pc in sorted(h):
        if pc > 9041:
            continue
        tx = VD.resolve(armsA, h[pc])
        if tx is None:
            continue
        if tx.startswith(OP17):
            allslots.append((pc, 17))
        elif tx.startswith(OP64):
            allslots.append((pc, 64))
        elif tx.startswith(OP74ARM) and h[pc] == 74:
            allslots.append((pc, 74))
    from collections import Counter
    print('decryptor slots:', len(allslots),
          dict(Counter(op for _, op in allslots)))

    # executed calls in trace order
    executed = []
    seen = set()
    for ln in open(os.path.join(OUT, stem + '_steps.txt')):
        p = ln.split(' ')
        if len(p) >= 7 and p[1] == 'S':
            pc, op = int(p[2]), int(p[3])
            if pc not in seen and op in (17, 74, 64):
                seen.add(pc)
                executed.append((pc, op))
    print('executed decryptor calls (trace order):', len(executed))

    state = {i + 1: v for i, v in enumerate(u5)}
    regions = []

    def do_decrypt(op, si, seed):
        cell = state.get(si, 0) ^ XOR_K
        state[si] = cell
        off = cell + 1
        if not (0 <= off < len(buf)):
            return None
        ln, off2 = varint(buf, off)
        if ln is None or off2 + ln > len(buf):
            return (off, off2, None)
        key = (seed * 16843009) & MASK32
        end = off2 + ln
        wb = (end - off2) - ((end - off2) % 4)
        for pos in range(off2, off2 + wb, 4):
            cur = int.from_bytes(buf[pos:pos+4], 'little')
            buf[pos:pos+4] = ((cur ^ key) & MASK32).to_bytes(4, 'little')
        for pos in range(off2 + wb, end):
            buf[pos] ^= seed & 0xFF
        return (off, off2, ln)

    def params(pc, op):
        m = None
        # operand arrays: from the plain dump (1-based json = slot-1)
        return m

    def operand(arrtrue, slot):
        return arrtrue.get(slot)

    def call(pc, op):
        if op == 17:
            si = operand(mtrue, pc)
            seed = (operand(Dtrue, pc) or 0) ^ mx
        elif op == 74:
            si = operand(mtrue, pc)
            seed = (operand(Dtrue, pc) or 0) ^ mti
        else:
            si = operand(Dtrue, pc)
            seed = operand(Qtrue, pc) or 0
        r = do_decrypt(op, si, seed)
        regions.append((pc, op, si, seed, r))

    for pc, op in executed:
        call(pc, op)
    # VERIFICATION: after replaying the executed calls, the buffer must
    # match the post-run FULL0 dump exactly
    post_arr = dumps['FULL0'][7]['arr'][3]
    post = bytes.fromhex(post_arr['hex'])
    diff = [i for i in range(min(len(post), len(buf))) if post[i] != buf[i]]
    print('VERIFICATION executed-calls replay vs post-run buffer: diff bytes =',
          len(diff))
    state = {k: v for k, v in state.items()}  # keep toggled state
    for pc, op in allslots:
        if pc not in seen:
            call(pc, op)

    ok = sum(1 for *_, r in regions if r and r[2])
    print('regions decrypted:', ok, '/', len(regions))
    with open(os.path.join(OUT, stem + '_constbuf.json'), 'w') as f:
        json.dump({'bufhex': buf.hex(),
                   'regions': [{'pc': pc, 'op': op, 'state': si,
                                'seed': seed, 'off': r[0] if r else None,
                                'data_off': r[1] if r else None,
                                'len': r[2] if r else None}
                               for pc, op, si, seed, r in regions]}, f)
    printable = 0
    samples = []
    for pc, op, si, seed, r in regions:
        if not r or r[2] is None:
            continue
        seg = bytes(buf[r[1]:r[1] + r[2]])
        runs = []
        cur = bytearray()
        for b in seg:
            if 32 <= b < 127:
                cur.append(b)
            else:
                if len(cur) >= 4:
                    runs.append(cur.decode())
                cur = bytearray()
        if len(cur) >= 4:
            runs.append(cur.decode())
        if runs:
            printable += 1
            samples.append((pc, runs[:8]))
    print('regions with printable strings:', printable, '/', ok)
    for pc, runs in samples[:40]:
        print(' slot %5d: %s' % (pc, runs))


if __name__ == '__main__':
    main()
