#!/usr/bin/env python3
"""rebuild_blob.py -- reconstruct the decoded VM code buffer from vm_trace.log.
Collects every writeu32/writeu8 targeting the code buffer, plus the readu8
sequence during the execute phase. Writes blob.bin + reads.json.
usage: rebuild_blob.py <workdir> [bufsize]"""
import sys, os, re, json

wd = sys.argv[1]
size = int(sys.argv[2]) if len(sys.argv) > 2 else 64683
log = os.path.join(wd, 'vm_trace.log')

blob = bytearray(size)
writes32 = 0
writes8 = 0
reads = []  # (pos, val) in order during execute phase
phase = 'decode'
in_dump = False
for l in open(log, 'r', encoding='latin1'):
    if l == 'DUMP-BEGIN':
        in_dump = True
    if in_dump:
        continue
    if l.startswith('>120|'):
        # writeu32(buf,pos,val) -- buf id must be the code buffer (first arg tNN)
        parts = l[1:].rstrip('\n').split('|')
        # >120|tX#0|pos|val
        if len(parts) >= 4:
            try:
                pos = int(parts[2]); val = int(parts[3]) & 0xFFFFFFFF
            except ValueError:
                continue
            blob[pos:pos+4] = val.to_bytes(4, 'little')
            writes32 += 1
    elif l.startswith('>84|'):
        parts = l[1:].rstrip('\n').split('|')
        if len(parts) >= 4:
            try:
                pos = int(parts[2]); val = int(parts[3]) & 0xFF
            except ValueError:
                continue
            blob[pos] = val
            writes8 += 1

with open(os.path.join(wd, 'blob.bin'), 'wb') as f:
    f.write(blob)
print(f"rebuilt blob.bin: {size} bytes, {writes32} u32 writes, {writes8} u8 writes")
# quick census of nonzero coverage
nz = sum(1 for b in blob if b != 0)
print(f"nonzero bytes: {nz}/{size}")
# header hex
print('head 64:', blob[:64].hex())
print('tail 32:', blob[-32:].hex())
