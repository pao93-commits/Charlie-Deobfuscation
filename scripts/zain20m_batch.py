#!/usr/bin/env python3
"""zain20m_batch.py -- batch capture + devirt driver for the new corpus.

For each raw sample (Zain20m V15+ downloads and the v15.1-banner attachments):
  1. make the QUIET runner (byte-identical sample, global loadstring wrap)
  2. bounded run (FAST-DECODE RULE: slow = anti-tamper failure signal)
  3. extract the byte-exact inner deob chunk
  4. run the v15 devirt engine on the captured chunk

Usage: python3 scripts/zain20m_batch.py capture <stem> [secs]
       python3 scripts/zain20m_batch.py devirt  <stem>
"""
import os, sys, subprocess, re

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin', 'luau')

# stem -> (sample_path, workdir)
def registry():
    reg = {}
    zdir = os.path.join(REPO, 'samples', 'zain20m')
    wdir = os.path.join(REPO, 'work', 'zain20m')
    for fn in os.listdir(zdir):
        if fn.endswith('.lua') and not fn.startswith('_'):
            stem = fn[:-4]
            reg[stem] = (os.path.join(zdir, fn), wdir)
    adir = os.path.join(REPO, 'samples', 'attachments')
    for fn in ['loadstring8.txt', 'Lura Obfuscator v15.1.txt', 'message (4).txt']:
        p = os.path.join(adir, fn)
        if os.path.exists(p):
            stem = re.sub(r'[^A-Za-z0-9]+', '_', fn.rsplit('.', 1)[0]).strip('_')
            reg[stem] = (p, os.path.join(REPO, 'work', 'zain20m'))
    return reg


def capture(stem, secs=110):
    sample, wdir = registry()[stem]
    runs = os.path.join(wdir, 'runs')
    outd = os.path.join(wdir, 'deob_out')
    os.makedirs(runs, exist_ok=True)
    os.makedirs(outd, exist_ok=True)
    runner = os.path.join(runs, f'quiet_{stem}.luau')
    if not os.path.exists(runner):
        r = subprocess.run([sys.executable,
                            os.path.join(REPO, 'scripts', 'v151_make_quiet_runner.py'),
                            sample, runner], capture_output=True, text=True)
        if r.returncode != 0:
            print('MAKE FAIL:', r.stderr[:400])
            return 1
    outtxt = os.path.join(runs, f'{stem}_quiet1.txt')
    if not os.path.exists(outtxt) or os.environ.get('FORCE_RERUN') == '1':
        try:
            p = subprocess.run([BIN, '--codegen', runner], capture_output=True,
                               timeout=secs)
            out = p.stdout; rc = p.returncode; timed_out = False
        except subprocess.TimeoutExpired as e:
            out = e.stdout or b''; rc = -1; timed_out = True
        with open(outtxt, 'wb') as f:
            f.write(out)
        print(f'run rc={rc} timed_out={timed_out} bytes={len(out)}')
    t = open(outtxt, encoding='utf8', errors='surrogateescape').read()
    if 'OUTER-LOADFAIL' in t:
        print('OUTER-LOADFAIL')
    done = [ln for ln in t.splitlines() if ln.startswith('OUTER-DONE')]
    print('status:', done[-1] if done else '(no OUTER-DONE)')
    chunks = []
    i = 0
    while True:
        j = t.find('\x01QDUMP\x01', i)
        if j < 0:
            break
        p1 = j + 8
        qidx_end = t.index('\x01', p1)
        ln_end = t.index('\x01', qidx_end + 1)
        nl = t.index('\n', ln_end + 1)
        ln = int(t[ln_end + 1:nl])
        start = nl + 1
        src = t[start:start + ln]
        endmark = t.find('\x01QEND\x01', start + ln)
        chunks.append((t[p1:qidx_end], ln, src, endmark >= 0,
                       t[qidx_end + 1:ln_end]))
        i = start + ln
    print('QDUMP chunks:', [(c[0], c[4], c[1], c[3]) for c in chunks][:6])
    ssize = os.path.getsize(sample)
    good = [c for c in chunks if c[1] != ssize and c[1] > 1000 and c[3]]
    if not good:
        good = [c for c in chunks if c[1] != ssize and c[1] > 1000]
    if good:
        tag, ln, src, _, qidx = max(good, key=lambda c: c[1])
        kind = f'familyA {tag}#{qidx}'
    else:
        # Family B (inline VM, no loadstring call): the deob artifact IS the
        # sample body with the banner comment stripped (v151 convention).
        if 'OUTER-DONE ok=true' not in t:
            print('NO SUITABLE CHUNK and boot not ok')
            return 2
        raw = open(sample, encoding='utf8', errors='surrogateescape').read()
        lines = raw.split('\n')
        body = None
        for li, ln_ in enumerate(lines[:12]):
            m = re.match(r'^--.*?using Luraph Obfuscator v[0-9.]+\s*\[[^\]]*\]'
                         r'\s*(.*)$', ln_)
            if m and 'This file was' in ln_:
                rest = m.group(1)
                body = ([rest] if rest.strip() else []) + lines[li + 1:]
                break
        if body is None:
            body = lines
        src = '\n'.join(body)
        ln = len(src.encode('utf8', 'surrogateescape'))
        kind = 'familyB banner-stripped'
    outp = os.path.join(outd, f'{stem}_deob_chunk.lua')
    with open(outp, 'w', encoding='utf8', errors='surrogateescape') as f:
        f.write(src)
    print(f'WROTE {outp} ({len(src)}B, {kind}, declared {ln}B, '
          f'byte-exact={len(src) == ln})')
    print('TAIL:', repr(src[-60:]))
    return 0


def devirt(stem):
    _, wdir = registry()[stem]
    chunk = os.path.join(wdir, 'deob_out', f'{stem}_deob_chunk.lua')
    if not os.path.exists(chunk):
        print('no deob chunk for', stem)
        return 1
    outd = os.path.join(wdir, 'devirt')
    r = subprocess.run([sys.executable,
                        os.path.join(REPO, 'scripts', 'vtx15_devirt.py'),
                        'devirt', chunk, outd, stem],
                       capture_output=True, text=True)
    print(r.stdout[-2500:])
    if r.returncode != 0:
        print('DEVIRT FAIL:', r.stderr[-800:])
    return r.returncode


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'list':
        for stem in sorted(registry()):
            print(stem, registry()[stem][0])
    elif cmd == 'capture':
        sys.exit(capture(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 110))
    elif cmd == 'devirt':
        sys.exit(devirt(sys.argv[2]))
    else:
        raise SystemExit('usage: list|capture|devirt')
