#!/usr/bin/env python3
"""d033_stage1.py -- static stage-1 decode of d_1793999488.8057005-033.txt

Reimplements the loader's c() state machine exactly:
  1. expanded = gsub(sub(payload, 5), "[ -$z-~]", y_table)   (10 special chars -> 5-char tokens)
  2. buf = buffer.fromstring(expanded)
  3. stride-5 walk: word40 = readu32(b,W) + readu8(b,W+4)*2^32
     value = (b0-37)*85^3 + (b1-37)*85^1 + (b2-37)*85^0 + (b3-37)*85^4 + (b4-37)*85^2
     writeu32 at packed position (in-place compaction, 4 bytes per word)
  4. result: compacted u32 buffer (len = 4/5 * expanded)

Then B(C, buf, out_size) -- the context-mixed arithmetic decoder + LZ77 --
is reimplemented in d033_stage2 (C build for speed).
"""
import re
import sys

SRC = '/home/z/my-project/upload/d_1793999488.8057005-033.txt'


def extract_literal(text, name):
    """extract  name = [==[ ... ]==]  literal content (long-bracket level 2)"""
    pat = name + ' = [==['
    i = text.find(pat)
    if i == -1:
        raise SystemExit('literal %s opener not found' % name)
    j = text.find(']==]', i + len(pat))
    if j == -1:
        raise SystemExit('literal %s closer not found' % name)
    return text[i + len(pat):j]


# y substitution table from the loader source (exact)
Y_TABLE = {
    '|': 'wHcOG',
    ' ': 'e]mvn',
    '~': 'uQYJR',
    '!': ',Z/t;',
    '$': 'sqC@?',
    '}': '&X)08',
    '#': 'bGs,?',
    'z': '\\Ou=3',
    '"': '=&YSY',
    '{': 'GnW_>',
}

PATTERN_CHARS = set(chr(c) for c in list(range(0x20, 0x2E)) + list(range(0x7A, 0x7F)))
# chars in class but NOT in y table are kept as-is by gsub (table value nil keeps match)


def expand(text):
    out = []
    for ch in text:
        if ch in PATTERN_CHARS and ch in Y_TABLE:
            out.append(Y_TABLE[ch])
        else:
            out.append(ch)
    return ''.join(out)


def compact(expanded):
    """stride-5 base-85 -> packed u32 buffer (little-endian u32s)."""
    data = expanded.encode('latin-1')
    n_words = len(data) // 5
    out = bytearray(n_words * 4)
    p85 = [614125, 85, 1, 52200625, 7225]   # digit multipliers b0..b4
    for w in range(n_words):
        o = w * 5
        v = 0
        for k in range(5):
            v += (data[o + k] - 37) * p85[k]
        if v >= 1 << 32:
            raise SystemExit('word overflow at %d: %d' % (w, v))
        out[w * 4] = v & 0xFF
        out[w * 4 + 1] = (v >> 8) & 0xFF
        out[w * 4 + 2] = (v >> 16) & 0xFF
        out[w * 4 + 3] = (v >> 24) & 0xFF
    return bytes(out)


def main():
    text = open(SRC, encoding='latin-1').read()
    P = extract_literal(text, 'P')
    v = extract_literal(text, 'v')
    print('P literal: %d chars, head %r' % (len(P), P[:12]))
    print('v literal: %d chars, head %r' % (len(v), v[:12]))

    for name, lit, expect in (('P', P, 188910), ('v', v, 1688228)):
        body = lit[4:]          # sub(lit, 5): drop first 4 chars ("LPHx")
        exp = expand(body)
        print('%s: body=%d expanded=%d (special count=%d)' % (
            name, len(body), len(exp), sum(1 for c in body if c in Y_TABLE and c in PATTERN_CHARS)))
        comp = compact(exp)
        print('%s compacted: %d bytes -> arith decode output size %d' % (
            name, len(comp), expect))
        open('/tmp/d033_%s_compact.bin' % name, 'wb').write(comp)


if __name__ == '__main__':
    main()
