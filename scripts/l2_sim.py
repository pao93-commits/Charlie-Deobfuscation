#!/usr/bin/env python3
"""l2_sim.py -- static simulator for the Luraph v15.1 L2 payload VM (loop variant 0).
Executes the captured dispatch streams concretely; env/proto/call values become
Symbolic markers; junk cycles are pruned by pc-visit budgets.
usage: l2_sim.py <key> [--maxsteps N] [--log FILE]
"""
import json, re, sys, struct

KEY = sys.argv[1]
MAXSTEPS = 800000
LOGF = None
args = sys.argv[2:]
if '--maxsteps' in args:
    MAXSTEPS = int(args[args.index('--maxsteps') + 1])
if '--log' in args:
    LOGF = args[args.index('--log') + 1]

BASE = '/home/z/my-project/Charlie-Deobfuscation'
disp = json.load(open(f'{BASE}/work/l2/{KEY}_dispatch.json'))
opsmap = json.load(open(f'{BASE}/work/l2/{KEY}_loop0_ops.json'))['ops']

M32 = 0xFFFFFFFF

class Sym:
    __slots__ = ('tag',)
    def __init__(self, tag): self.tag = tag
    def __repr__(self): return f'<{self.tag}>'

def toint(v):
    if isinstance(v, Sym): return v
    if v is None: return None
    u = v % (2 ** 32)
    if u != u: return 0
    return int(u - (u % 1)) if u == u else 0

def band(*vs): return int.__and__ and int.__and__(*())  # placeholder

def band(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('band')
    return (int(a) & int(b)) & M32
def bxor(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('bxor')
    return (int(a) ^ int(b)) & M32
def lshift(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('lsh')
    return (int(a) << int(b)) & M32
def rshift(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('rsh')
    return (int(a) >> int(b)) & M32
def bor(a, b):
    if isinstance(a, Sym) or isinstance(b, Sym): return Sym('bor')
    return (int(a) | int(b)) & M32

def num(v):
    return isinstance(v, (int, float)) and not isinstance(v, bool)

# ---- load streams ----
t = disp['tables']
def nums(tid):
    es = t[tid]['entries']; out = {}
    for k, v in es.items():
        m = re.match(r'^T\d+\.n(\d+)$', k)
        if m and re.fullmatch(r'-?\d+', v):
            out[int(m.group(1))] = int(v)
    return out

# identify stream tables by size (per-build arg positions differ)
cands = []
for tid, tb in t.items():
    es = tb['entries']
    cnt = sum(1 for k in es if re.match(r'^T\d+\.n\d+$', k) and re.fullmatch(r'-?\d+', es[k]))
    if cnt > 1000:
        cands.append((tid, cnt, nums(tid)))
cands.sort(key=lambda x: -x[1])
streams = [c[2] for c in cands]
print(f'stream tables: {[(c[0], c[1]) for c in cands]}')

# per-build mapping via hdr arg order (2153b layout):
# params(r,i,g,T,u,z,X,P,S,I,K,a,a,a,l,l,l,C) args: t1,regcnt,g,T,u,z,X,P,S,I,K,a,a,a,l,l,l,C
hdr_parts = disp['hdr'].split('|')[1:]
# find the arg tokens matching our stream tables by entry counts
def arg_is_table(tok):
    return tok.startswith('t')
# 2153b fixed positions (validated): S=idx8, z=idx5, K=idx10, u/z wrapper idx5...
# generic: the four >1000 tables = [K?, S?, z?, a?] -- map by matching per-op usage later.
# For 2153b: K=t1990 (opcodes), S=t1982, z=t1985, a=t1979
# dispatch json table ids: T9=t1982(13189), T6=t1985(13187), T14=t1979(13186), T11=t1990(13185)
# sizes distinguish: K is smallest? sizes: 13189>13187>13186>13185
srt = sorted(cands, key=lambda x: -x[1])
S = srt[0][2]; z = srt[1][2]; a = srt[2][2]; K = srt[3][2]
if KEY == 'v151_2153b':
    S = nums('T9'); z = nums('T6'); a = nums('T14'); K = nums('T11')

# header (t4): blob + offsets + lazy
t4 = None
for tid, tb in t.items():
    es = tb['entries']
    if any(k.endswith('.n5') and es[k].startswith('buf') for k in es):
        t4 = es
        break
assert t4 is not None
import binascii
b5 = [v for k, v in t4.items() if re.match(r'^T\d+\.n5$', k)][0]
blob = bytearray(binascii.unhexlify(b5.split(':', 2)[2]))
offsets = {}
for k, v in t4.items():
    m = re.match(r'^T\d+\.n6\.n(\d+)$', k)
    if m and re.fullmatch(r'-?\d+', v):
        offsets[int(m.group(1))] = int(v)
print(f'blob {len(blob)}B, offsets {len(offsets)}')

# reg count & start pc from hdr numbers
hdr_nums = [int(x) for x in hdr_parts if re.fullmatch(r'\d+', x)]
print('hdr numeric args:', hdr_nums)

k = {}
G = 3801618951; O = 2657633538; o_ = 1493721340; w_ = 3751027613
D = None
log = []
visits = {}
loopsel = None
startpc = None
regcnt = None
# 2153b: T=239 (loopsel), I=13139 (start), i=196 (regcnt)
if KEY == 'v151_2153b':
    loopsel, startpc, regcnt = 239, 13139, 196

assert loopsel is not None

def get(st, idx):
    if isinstance(idx, Sym): return Sym('idx')
    return st.get(int(idx))

def setk(idx, v):
    if isinstance(idx, Sym): return
    k[int(idx)] = v

def rdbuf_u8(p): return blob[p] if 0 <= p < len(blob) else None
def wrbuf_u8(p, v): blob[p] = v & 0xFF
def rdbuf_u32(p): return struct.unpack('<I', blob[p:p + 4])[0]
def wrbuf_u32(p, v): blob[p:p + 4] = struct.pack('<I', v & M32)

pc = startpc
steps = 0
halt = None
while steps < MAXSTEPS:
    steps += 1
    visits[pc] = visits.get(pc, 0) + 1
    if visits[pc] > 400:
        halt = f'junk-cycle at pc={pc}'
        break
    rt = get(K, pc)
    if rt is None:
        halt = f'pc={pc} opcode nil'
        break
    rt = int(rt)
    Sd, zd, ad = get(S, pc), get(z, pc), get(a, pc)
    log.append((pc, rt, Sd, zd, ad))
    if rt == 39:
        halt = 'RETURN op39'
        break
    elif rt == 7:
        D = Sd; pc = int(ad) + 1
        halt = f'op7 D-switch to {D}'
        break
    elif rt == 15:
        pc = int(k[int(Sd)])
        continue
    elif rt == 31:
        pc = int(ad)
        continue
    elif rt == 3:
        setk(Sd, k.get(int(zd), None) if not isinstance(zd, Sym) else Sym('mv'))
    elif rt == 13:
        setk(ad, Sd)
    elif rt == 32:
        setk(Sd, get(z, pc))  # u delegates to z
    elif rt == 9:
        setk(Sd, (k.get(int(ad)) - zd) if num(k.get(int(ad))) else Sym('sub'))
    elif rt == 14:
        setk(zd, (k.get(int(ad)) - k.get(int(Sd))) if num(k.get(int(ad))) and num(k.get(int(Sd))) else Sym('sub'))
    elif rt == 36:
        v = k.get(int(zd))
        setk(ad, (v + Sd) if num(v) else Sym('add'))
    elif rt == 37:
        v = k.get(int(Sd))
        setk(ad, (v - get(z, pc)) if num(v) else Sym('sub'))
    elif rt == 18:
        v = k.get(int(Sd))
        setk(zd, (ad * v) if num(v) else Sym('mul'))
    elif rt == 24:
        va, vb = k.get(int(ad)), k.get(int(Sd))
        setk(zd, (va * vb) if num(va) and num(vb) else Sym('mul'))
    elif rt == 8:
        va, vb = k.get(int(Sd)), k.get(int(zd))
        setk(ad, (va // vb) if num(va) and num(vb) and vb else Sym('div'))
    elif rt == 5:
        it, gt, Tt = ad, k.get(int(zd)), Sd
        if num(gt):
            ut = gt & M32; zt = Tt & M32
            gt2 = ut & 0xFFFF; Tt2 = (ut >> 16) & 0xFFFF
            Xt = zt & 0xFFFF; Pt = (zt >> 16) & 0xFFFF
            zt2 = (gt2 * Xt + (((gt2 * Pt + Tt2 * Xt) & 0xFFFF) << 16)) & M32
            setk(it, toint(zt2))
        else:
            setk(it, Sym('mul32'))
    elif rt == 29:
        setk(ad, toint(k.get(int(Sd))))
    elif rt == 26:
        v = k.get(int(Sd))
        setk(ad, (v == zd) if not isinstance(v, Sym) else Sym('cmp'))
    elif rt == 17:
        v = k.get(int(zd))
        setk(Sd, (v <= ad) if num(v) else Sym('cmp'))
    elif rt == 4:
        setk(ad, (Sd <= get(z, pc)))
    elif rt == 25:
        Gv = k.get(int(zd)); G = Gv if num(Gv) else G
    elif rt == 27:
        Ov = k.get(int(zd)); O = Ov if num(Ov) else O
    elif rt == 38:
        ov = k.get(int(zd)); o_ = ov if num(ov) else o_
    elif rt == 30:
        setk(zd, G)
    elif rt == 21:
        setk(Sd, O)
    elif rt == 33:
        tv = k.get(int(Sd)); iv = k.get(int(ad)); vv = k.get(int(zd))
        if isinstance(tv, dict):
            tv[iv] = vv
        else:
            log.append(('SYM', 'settable', tv, iv, vv))
    elif rt == 34:
        tv = k.get(int(ad)); iv = k.get(int(Sd))
        if isinstance(tv, dict):
            setk(zd, tv.get(iv))
        else:
            setk(zd, Sym('get'))
            log.append(('SYM', 'gettable', tv, iv))
    elif rt in (28, 35):
        log.append(('SYM', 'proto-lookup', ad, k.get(int(zd)) if rt == 28 else None))
        setk(Sd if rt == 28 else zd, Sym('proto'))
    elif rt in (0, 6, 12, 16, 19):
        log.append(('SYM', 'call', rt, k.get(int(zd)) if rt in (0, 12, 16) else k.get(int(Sd))))
        if rt == 12: setk(zd, Sym('ret'))
        if rt == 16: setk(zd, Sym('ret'))
        if rt == 0: log.append(('SYM', 'call0-args', k.get(int(zd))))
    elif rt == 23:
        J, F = zd, Sd
        i2 = {'n': F - J + 1}
        for x in range(J, F + 1):
            i2[x - J + 1] = k.get(x)
        setk(ad, i2)
    elif rt == 22:
        log.append(('SYM', 'vararg', ad, Sd))
        setk(Sd, {'n': 0})
    elif rt == 1:
        setk(Sd, Sym(f'machine[{ad}]'))
    elif rt == 2:
        log.append(('SYM', 'proto-set', Sd, k.get(int(ad)), get(z, pc)))
    elif rt in (10, 11):
        log.append(('MORPH', rt))
        # op10: mutate streams from hash chain
        if rt == 10:
            F = bxor(zd, (bxor(w_, (rshift(w_, 29) & 7))) & 536870911) & M32
            J = Sd + 1
            for itn in range(1, int(ad) + 1):
                F = band(bxor(F, lshift(F, 13)), 536870911)
                F = bxor(F, rshift(F, 13))
                F = band(bxor(F, lshift(F, 14)), 536870911)
                if J in S: S[J] = bxor(S[J], rshift(F, 0) & 127)
                if J in z: z[J] = bxor(z[J], rshift(F, 7) & 127)
                if J in a: a[J] = bxor(a[J], rshift(F, 14) & 127)
                if J in K: K[J] = bxor(K[J], rshift(F, 21) & 127)
                J += 1
            K[pc] = 20
        else:
            it = Sd
            Tt = offsets
            ut = bxor(Tt.get(it, 0), 212796629)
            Tt[it] = ut
            pos = ut + 1
            utv = rdbuf_u8(pos)
            if utv < 128:
                zt, Xp = utv, pos + 1
            else:
                Pt = rdbuf_u8(pos + 1)
                if Pt < 128: zt, Xp = utv - 128 + Pt * 128, pos + 2
                else:
                    St = rdbuf_u8(pos + 2)
                    if St < 128: zt, Xp = (utv - 128) * 128 + (Pt - 128) + St * 16384, pos + 3
                    else:
                        It2 = rdbuf_u8(pos + 3)
                        zt, Xp = utv - 128 + (Pt - 128) * 128 + (St - 128) * 2097152 + It2 % 128 * 16384 + (It2 - It2 % 128) * 2097152, pos + 4
            gt = k.get(int(Sd)) if not isinstance(Sd, Sym) else None
            utm = (gt * 16843009) & M32 if num(gt) else None
            Pt2 = Xp + zt % 4
            if utm is not None:
                p3 = Xp
                while p3 < Pt2:
                    wrbuf_u32(p3, bxor(rdbuf_u32(p3), utm)); p3 += 4
                p4 = Pt2
                while p4 < Xp + zt:
                    wrbuf_u8(p4, bxor(rdbuf_u8(p4), gt & M32)); p4 += 1
            S[pc] = 236; z[pc] = 177; a[pc] = 145; K[pc] = 20
    else:
        halt = f'unhandled op {rt} at pc={pc}'
        break
    pc += 1

print(f'steps={steps} pc={pc} halt={halt}')
from collections import Counter
opc = Counter(l[1] for l in log if isinstance(l[1], int))
print('opcode histogram:', dict(sorted(opc.items())))
syms = Counter(l[1] for l in log if isinstance(l[1], str))
print('symbolic events:', dict(syms))
if LOGF:
    with open(LOGF, 'w') as f:
        for l in log:
            f.write(repr(l) + '\n')
    print('log written', LOGF)
