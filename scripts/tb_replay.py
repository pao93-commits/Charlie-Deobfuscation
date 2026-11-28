#!/usr/bin/env python3
"""tb_replay.py -- Track B static replay of the v15.2 block decryptor.

Ground truth (bde0c0e312f47bbc):
  op-78 @ w=16: seed N0 = bxor(D[16], band(bxor(X, band(rshift(X,29),7)), M29K))
  with D[16]=496348015, X=3712633891 -> N0 = 14673738 (runtime-observed);
  K = m[16]+1 = 85; count = Q[16] = 8957  (decrypts pcs 85..9041).
  Per iteration: N = mix(N); m[K] ^= N&127; D[K] ^= (N>>7)&127;
                 Q[K] ^= (N>>14)&127; h[K] ^= (N>>21)&127; K += 1.
  mix: N = band(bxor(N, shl(N,13)), M29K); N = bxor(N, rshift(N,13));
       N = band(bxor(N, shl(N,14)), M29K).   (M29K = 2^29-1)

Verifies the replay against (a) the pre-decryptor window (cipher) and
(b) the post-run FULL0 arrays (plain).  Emits the full decrypted stream.
"""
import json
import os
import sys

OUT = '/home/z/my-project/Charlie-Deobfuscation/work/trackb/v152'
M29K = 536870911
M32 = 0xFFFFFFFF


def mix(N):
    N = ((N ^ ((N << 13) & M29K)) & M29K) if False else (((N ^ (N << 13)) & M29K))
    N = N ^ (N >> 13)
    N = (N ^ ((N << 14) & M29K)) & M29K
    return N


def load_jsonl(name):
    out = {}
    with open(os.path.join(OUT, name)) as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if not ln:
                continue
            tab = ln.index('\t')
            out[ln[:tab]] = json.loads(ln[tab+1:])
    return out


def load_win(name):
    wins = []
    with open(os.path.join(OUT, name)) as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if ln.startswith('__WIN '):
                meta, _, body = ln[6:].partition(' {')
                kv = {}
                for tok in meta.split():
                    if '=' in tok:
                        k, v = tok.split('=', 1)
                        kv[k] = int(v) if v.lstrip('-').isdigit() else v
                kv['arrs'] = json.loads('{' + body.replace('nil', 'null'))
                wins.append(kv)
    return wins


def main():
    stem = sys.argv[1] if len(sys.argv) > 1 else 'bde0c0e312f47bbc'
    dumps = load_jsonl(stem + '_probe2.jsonl')
    wins = load_win(stem + '_probe2.win.txt')
    full = dumps['FULL0']
    h_pl = full[0]['arr']; m_pl = full[1]['arr']
    D_pl = full[2]['arr']; Q_pl = full[3]['arr']
    print('plain lens:', len(h_pl), len(m_pl), len(D_pl), len(Q_pl))

    # probe facts
    seed = None
    with open(os.path.join(OUT, stem + '_probe2.txt')) as f:
        for ln in f:
            if ln.startswith('__P D78S '):
                p = ln.split(' ')
                # __P D78S w D m Q N K tidh tidm tidD tidQ X TI
                seed = int(p[6])
                w = int(p[2]); Dw = int(p[3]); mw = int(p[4]); Qw = int(p[5])
                K0 = int(p[7]); X = int(p[12]); TI = int(p[13])
                print('D78S: w=%d D=%d m=%d Q=%d N0=%d K=%d X=%d TI=%d'
                      % (w, Dw, mw, Qw, seed, K0, X, TI))
                calc = Dw ^ (((X ^ ((X >> 29) & 7)) & M29K))
                print('seed formula check: calc=%d observed=%d match=%s'
                      % (calc, seed, calc == seed))
    win = wins[0]
    h_cp = win['arrs']['h']; m_cp = win['arrs']['m']
    D_cp = win['arrs']['D']; Q_cp = win['arrs']['Q']
    win_k = win['K']; win_cnt = win['cnt']
    klo = win_k - 2
    print('window: K=%d cnt=%d span=%d..%d (lens %d/%d/%d/%d)'
          % (win_k, win_cnt, klo, klo + len(h_cp) - 1,
             len(h_cp), len(m_cp), len(D_cp), len(Q_cp)))

    # REPLAY: decrypt cipher[h/m/D/Q][k] for k = K0 .. K0+cnt-1
    # NOTE: the JSON serializer dumps the array part 1..n, but the VM arrays
    # are 0-INDEXED -- plain_json[i] = array slot i+1.  Window slot p (read
    # directly as A[p]) therefore corresponds to plain_json[p-1].
    N = seed
    h_dc = list(h_cp); m_dc = list(m_cp); D_dc = list(D_cp); Q_dc = list(Q_cp)
    bad = 0
    checked = 0
    for i in range(win_cnt):
        N = mix(N)
        K = win_k + i
        wi = K - klo
        if wi < 0 or wi >= len(h_dc):
            continue
        h_dc[wi] ^= (N >> 21) & 127
        m_dc[wi] ^= N & 127
        D_dc[wi] ^= (N >> 7) & 127
        Q_dc[wi] ^= (N >> 14) & 127
        pj = K - 1   # plain_json index for array slot K
        if 0 <= pj < len(h_pl):
            checked += 1
            if h_dc[wi] != h_pl[pj] or m_dc[wi] != m_pl[pj] \
               or D_dc[wi] != D_pl[pj] or Q_dc[wi] != Q_pl[pj]:
                bad += 1
                if bad <= 3:
                    print('MISMATCH slot=%d dc=(%d,%d,%d,%d) plain=(%d,%d,%d,%d)'
                          % (K, h_dc[wi], m_dc[wi], D_dc[wi], Q_dc[wi],
                             h_pl[pj], m_pl[pj], D_pl[pj], Q_pl[pj]))
    print('replay checked %d instrs, mismatches %d' % (checked, bad))

    # opcode census of the decrypted stream (array slots 0..9046 = plain_json -1)
    from collections import Counter
    c = Counter(h_pl[84:9041])   # slots 85..9041
    print('opcode census (slots 85..9041):', dict(sorted(c.items())[:12]), '...')
    print('distinct:', len(c), 'max:', max(c), 'over255:', sum(1 for v in h_pl if v > 255))

    # emit the decrypted stream in TRUE 0-indexed slots
    outp = os.path.join(OUT, stem + '_stream_plain.json')
    with open(outp, 'w') as f:
        json.dump({'h': [h_pl[i - 1] if i >= 1 else None for i in range(len(h_pl))],
                   'm': [m_pl[i - 1] if i >= 1 else None for i in range(len(m_pl))],
                   'D': [D_pl[i - 1] if i >= 1 else None for i in range(len(D_pl))],
                   'Q': [Q_pl[i - 1] if i >= 1 else None for i in range(len(Q_pl))],
                   'note': 'index = true VM array slot (0-based); slot 0 unknown',
                   'decrypted_range': [85, 9041], 'seed': seed}, f)
    print('stream written:', outp)


if __name__ == '__main__':
    main()
