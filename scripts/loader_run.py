#!/usr/bin/env python3
"""loader_run.py -- run a v15.1 compressed loader (machine table + entry
method) statically under lua_mini, capturing everything loadstring receives.

Usage: python3 scripts/loader_run.py <tag> [max_steps]
Requires: results/machine_<tag>/{slots.json,f_*.lua,v_*.lua} (extract_machine_ast output)
Writes:   results/decomp_<tag>/chunks/*.txt + report.json
"""
import json, os, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_mini
from lua_mini import LuaTable, LuaFunction
import luraph_decomp as LD

REPO = '/home/z/my-project/Charlie-Deobfuscation'
M32 = LD.M32


def slot_factory(name):
    """Map a slot source string (e.g. 'buffer.readu8') to a Python callable."""
    B = LD.Buf

    def rd8(b, off):
        return b.readu8(int(off))

    def wr8(b, off, v):
        b.writeu8(int(off), v)

    def rd32(b, off):
        return b.readu32(int(off))

    def wr32(b, off, v):
        b.writeu32(int(off), v)

    def bcreate(n):
        return B(bytes(int(n or 0)))

    def bfromstring(s):
        return B(s.encode('latin1') if isinstance(s, str) else bytes(s))

    def btostring(b):
        return bytes(b.b).decode('latin1')

    def blen(b):
        return len(b.b)

    def bcopy(d, do, s, so, c):
        need = do + c
        if need > len(d.b):
            d.b.extend(bytes(need - len(d.b)))
        d.b[do:do + c] = s.b[so:so + c]

    def bfill(b, off, v, n=None):
        nn = int(n if n is not None else len(b.b) - off)
        for i in range(off, off + nn):
            b.writeu8(i, v)

    def tcreate(*a):
        return LuaTable()

    def tmove(a1, f, e, t, a2=None):
        f, e, t = int(f), int(e), int(t)
        i = 0
        vals = []
        while f + i <= e:
            vals.append(a1.get(f + i))
            i += 1
        j = 0
        for v in vals:
            a2.set(t + j, v)
            j += 1
        return a2

    def tpack(*args):
        t = LuaTable()
        for i, v in enumerate(args):
            t.set(i + 1, v)
        t.set('n', len(args))
        return t

    def tconcat(t, sep=',', i=1, j=None):
        parts = []
        k = int(i)
        jj = j if j is not None else t.length()
        while k <= jj:
            v = t.get(k)
            parts.append(LD_str(v))
            k += 1
        return sep.join(parts)

    def LD_str(v):
        return lua_mini.tostr(v)

    def gsub(s, pat, repl):
        if isinstance(repl, LuaTable):
            g, n = LD.lua_gsub(s, pat, {k: v for k, v in repl.hash.items()})
            return g, n
        if callable(repl):
            out, cnt = [], 0
            import re as _re
            # minimal: char-class only
            g, n = LD.lua_gsub(s, pat, {})
            return g, n
        return s.replace(pat, repl), 0

    def lsub(s, i, j=None):
        return LD.lua_sub(s, int(i), int(j) if j is not None else None)

    def tostring(v):
        if isinstance(v, LuaFunction):
            return 'function: 0x%08x' % id(v)
        return LD_str(v)

    def luatype(v):
        if v is None:
            return 'nil'
        if isinstance(v, bool):
            return 'boolean'
        if isinstance(v, (int, float)):
            return 'number'
        if isinstance(v, str):
            return 'string'
        if isinstance(v, LuaTable):
            return 'table'
        if isinstance(v, (LuaFunction,)) or callable(v):
            return 'function'
        return 'userdata'

    def bxor(a, b):
        return (int(a) ^ int(b)) & M32

    def band(a, b):
        return int(a) & int(b) & M32

    def bor(a, b):
        return int(a) | int(b) & M32

    def bnot(a):
        return (~int(a)) & M32

    def lshift(a, b):
        return (int(a) << (int(b) & 31)) & M32

    def rshift(a, b):
        return (int(a) >> (int(b) & 31)) & M32

    def _pcall(interp, fn, *args):
        try:
            r = interp.call(fn, list(args))
            return [True] + list(r)
        except Exception as ex:
            return [False, str(ex)[:400]]

    table = {
        'buffer.readu8': rd8, 'buffer.readu32': rd32, 'buffer.writeu8': wr8,
        'buffer.writeu32': wr32, 'buffer.create': bcreate,
        'buffer.fromstring': bfromstring, 'buffer.tostring': btostring,
        'buffer.len': blen, 'buffer.copy': bcopy, 'buffer.fill': bfill,
        'table.create': tcreate, 'table.move': tmove, 'table.pack': tpack,
        'table.concat': tconcat,
        'string.gsub': gsub, 'string.sub': lsub,
        'tostring': tostring, 'type': luatype,
        'bit32.bxor': bxor, 'bit32.band': band, 'bit32.bor': bor,
        'bit32.bnot': bnot, 'bit32.lshift': lshift, 'bit32.rshift': rshift,
        'bit32.lrotate': lambda a, b: ((int(a) << (int(b) & 31)) | (int(a) >> (32 - (int(b) & 31)))) & M32,
        'bit32.rrotate': lambda a, b: ((int(a) >> (int(b) & 31)) | (int(a) << (32 - (int(b) & 31)))) & M32,
        'bit32.countlz': lambda a: 32 - int(a).bit_length(),
        'bit32.countrz': lambda a: (~int(a) & M32).bit_length() and ((~int(a) & M32) & -(~int(a) & M32)).bit_length() - 1 if (~int(a) & M32) else 32,
        'assert': lambda v, msg=None: (_ for _ in ()).throw(AssertionError(str(msg or 'assertion failed'))) if not v else v,
        'error': lambda msg=None: (_ for _ in ()).throw(RuntimeError(str(msg))),
        'select': lambda i, *a: a[int(i) - 1:] if isinstance(i, str) else a[:int(i)],
        'unpack': lambda t, i=1, j=None: [t.get(k) for k in range(int(i), (int(j) if j is not None else t.length()) + 1)],
    }
    return table.get(name)


def main():
    tag = sys.argv[1]
    machdir = os.path.join(REPO, f'results/machine_{tag}')
    outdir = os.path.join(REPO, f'results/decomp_{tag}')
    os.makedirs(os.path.join(outdir, 'chunks'), exist_ok=True)
    meta = json.load(open(os.path.join(machdir, 'meta.json')))
    slots_src = json.load(open(os.path.join(machdir, 'slots.json')))

    # build the machine table D
    D = {}

    # slots
    for k, src in slots_src.items():
        n = int(k)
        impl = slot_factory(src)
        if impl is not None:
            D[n] = impl
        else:
            sys.stderr.write(f'WARNING: no impl for slot [{n}] = {src[:40]}\n')

    # values: C (powers), X (repl), E (pattern), y/z (carriers)
    import re
    for name in meta.get('value_names', []):
        p = os.path.join(machdir, f'v_{name}.lua')
        if not os.path.exists(p):
            continue
        txt = open(p, encoding='latin1').read().strip()
        if txt.startswith('[='):
            m = re.match(r'^\[(=*)\[', txt)
            lvl = len(m.group(1))
            opener = '[' + '=' * lvl + '['
            closer = ']' + '=' * lvl + ']'
            body = txt[len(opener):len(txt) - len(closer)]
            if body.startswith('\n'):
                body = body[1:]
            D[name] = body
        elif txt.startswith('{'):
            t = LuaTable()
            for mm in re.finditer(r'\[(\-?\d+)\]=([^,\}]+)', txt):
                t.set(int(mm.group(1)), float(mm.group(2)))
            for mm in re.finditer(r'\["((?:[^"\\]|\\.)*)"\]="((?:[^"\\]|\\.)*)"', txt):
                k = mm.group(1).replace('\\"', '"').replace('\\\\', '\\')
                v = mm.group(2).replace('\\"', '"').replace('\\\\', '\\')
                t.set(k, v)
            # bare sequential items after [0]=
            seq = re.match(r'^\{\[(\-?\d+)\]=(.*)\}$', txt)
            if seq and name == 'C':
                start = int(seq.group(1))
                rest = seq.group(2)
                items = [x.strip() for x in rest.split(',') if x.strip()]
                t.set(start, float(items[0]))
                for i2, it in enumerate(items[1:], start + 1):
                    t.set(i2, float(it))
            D[name] = t
        elif txt.startswith('"'):
            D[name] = txt[1:-1]
        else:
            sys.stderr.write(f'value {name}: unparsed {txt[:40]!r}\n')

    # functions
    for name in meta.get('func_names', []):
        p = os.path.join(machdir, f'f_{name}.lua')
        if not os.path.exists(p):
            sys.stderr.write(f'MISSING f_{name}.lua\n')
            continue
        src = open(p, encoding='latin1').read()
        D[name] = lua_mini.compile_function(src, D, name)

    interp = lua_mini.get_interp(D)

    # loadstring capture
    captured = []

    def loadstring(text, chunkname=None):
        captured.append((chunkname or '?', text))
        marker = ('CHUNK', len(captured) - 1)
        return marker

    D[32] = loadstring

    def pcall(fn, *args):
        try:
            r = interp.call(fn, list(args))
            return [True] + list(r)
        except Exception as ex:
            return [False, str(ex)[:500]]

    D[5] = pcall

    entry = meta['entry_candidates'][0] if meta.get('entry_candidates') else None
    if entry is None or entry not in D:
        sys.exit(f'entry {entry} not found')

    t0 = time.time()
    rets = interp.call(D[entry], [D])
    dt = time.time() - t0
    print(f'entry {entry}() returned {len(rets)} values in {dt:.2f}s')
    for i, r in enumerate(rets):
        print(f'  ret[{i}]: {type(r).__name__} {str(r)[:80]!r}')
    print(f'captured {len(captured)} loadstring calls')
    rep = {'entry': entry, 'seconds': dt, 'captured': [], 'returns': []}
    for i, (cn, text) in enumerate(captured):
        fn = os.path.join(outdir, 'chunks', f'chunk_{i}_{(cn or "x").replace("/", "_")}.luau')
        with open(fn, 'w', encoding='latin1') as f:
            f.write(text)
        rep['captured'].append({'i': i, 'chunkname': cn, 'len': len(text), 'path': fn})
        print(f'  chunk[{i}] name={cn!r} len={len(text)} head={text[:60]!r}')
    json.dump(rep, open(os.path.join(outdir, 'loader_report.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
