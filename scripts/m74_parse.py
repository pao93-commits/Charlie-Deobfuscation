#!/usr/bin/env python3
"""m74_parse.py -- parse the m74 deserialized program stream using the container
format documented by the attached anti-tamper reconstruction (m.container.parse).

Container (per reconstruction, 0-based buffer reads):
  num(b,p): b0<128 -> b0,p+1
            else a=b0-128, c=b1: c<128 -> a+c*128, p+2
            else c=c-128, d=b2: a*128+c+d*16384, p+3   (note: no -128 on d)
            else a+c*128+(d-128)*16384+b3*2097152, p+4
  parse(b,p):
    n=num; n-=10746
    flag = b[p] != 0 ; p+=1
    index array: n varints
    t=num ; heap = b[p:p+t] ; p+=t
    k=num
"""
import json, struct, sys

STREAM = '/home/z/my-project/work/m74/prog_stream.bin'

def num(b, p):
    a = b[p]
    if a < 128:
        return a, p + 1
    a -= 128
    c = b[p + 1]
    if c < 128:
        return a + c * 128, p + 2
    c -= 128
    d = b[p + 2]
    if d < 128:
        return a * 128 + c + d * 16384, p + 3
    return a + c * 128 + (d - 128) * 16384 + b[p + 3] * 2097152, p + 4

OFFSETS = {1:102307,2:1868,3:107320,4:2250,5:95655,6:144653,7:27374,8:80255,9:109101,
10:115294,11:108893,12:95469,13:107338,14:109175,15:114670,16:94451,17:114889,18:114700,
19:102336,20:20000,21:415571865,22:95712,23:1841,24:27344,25:20136,26:83201,27:94389,
28:2201,29:116652,30:415541707,31:1846,32:80238,33:115059,34:116803,35:27431,36:94418,
37:94140,38:94178,39:94398,40:115249}

def parse_container(b, p):
    n, p = num(b, p)
    n -= 10746
    if not (0 <= n <= 100000):
        raise ValueError('bad count %d at %d' % (n + 10746, p))
    flag = b[p] != 0
    p += 1
    idx = []
    for i in range(n):
        v, p = num(b, p)
        idx.append(v)
    t, p = num(b, p)
    if not (0 <= t <= len(b)):
        raise ValueError('bad heap size %d at %d' % (t, p))
    heap = b[p:p + t]
    p += t
    k, p = num(b, p)
    return dict(n=n, flag=flag, index=idx, heap=t, heap_off=p - t, k=k, end=p)

def main():
    b = open(STREAM, 'rb').read()
    print('stream len', len(b))
    ok = {}
    for pid in sorted(OFFSETS):
        off = OFFSETS[pid]
        if off >= len(b):
            print('%2d off=%-9d OUT OF RANGE' % (pid, off))
            continue
        try:
            c = parse_container(b, off)
            ok[pid] = c
            print('%2d off=%-9d n=%-6d flag=%-5s heap=%-7d@%-7d k=%-10d end=%d' %
                  (pid, off, c['n'], c['flag'], c['heap'], c['heap_off'], c['k'], c['end']))
        except Exception as e:
            print('%2d off=%-9d FAIL %s' % (pid, off, e))
    print('parsed', len(ok), 'of', len(OFFSETS))
    json.dump({str(k): v for k, v in ok.items()}, open('/home/z/my-project/work/m74/containers.json', 'w'))

if __name__ == '__main__':
    main()
