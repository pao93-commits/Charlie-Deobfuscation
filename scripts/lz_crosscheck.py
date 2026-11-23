#!/usr/bin/env python3
"""lz_crosscheck.py -- cross-validate the lua_mini interpreter against
bin/luau on the real 6a35e9 decompressor + real compressed blob.

Step 1: reconstruct blob1 from the y carrier (gsub).
Step 2: run f_A.lua in bin/luau on blob slice -> /tmp/lz_luau_out.bin
Step 3: run f_A.lua in lua_mini on the same slice -> compare
"""
import json, os, subprocess, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_mini
from lua_mini import LuaTable

REPO = '/home/z/my-project/Charlie-Deobfuscation'
TAG = '6a35e9'
MACH = os.path.join(REPO, f'results/machine_{TAG}')
OUTDIR = os.path.join(REPO, f'results/decomp_{TAG}')
os.makedirs(OUTDIR, exist_ok=True)


def load_text(name):
    return open(os.path.join(MACH, name), encoding='latin1').read()


def unesc_lua_str(s):
    return s


def parse_longstring(txt):
    import re
    txt = txt.strip()
    m = re.match(r'^\[(=*)\[', txt)
    assert m, txt[:60]
    lvl = len(m.group(1))
    opener = '[' + '=' * lvl + '['
    closer = ']' + '=' * lvl + ']'
    assert txt.startswith(opener) and txt.endswith(closer), (txt[:12], txt[-12:])
    body = txt[len(opener):len(txt) - len(closer)]
    if body.startswith('\n'):
        body = body[1:]
    return body
def parse_pattern(txt):
    import re
    m = re.match(r'^"(.*)"$', txt.strip(), re.S)
    assert m
    return m.group(1)


def parse_repl(txt):
    import re
    body = txt.strip()
    assert body.startswith('{') and body.endswith('}')
    body = body[1:-1]
    t = {}
    for m in re.finditer(r'\["((?:[^"\\]|\\.)*)"\]="((?:[^"\\]|\\.)*)"', body):
        k = m.group(1).replace('\\"', '"').replace('\\\\', '\\')
        v = m.group(2).replace('\\"', '"').replace('\\\\', '\\')
        t[k] = v
    return t


def reconstruct(carrier, pattern, repl):
    from luraph_decomp import lua_gsub, lua_sub
    s5 = lua_sub(carrier, 5)
    g, cnt = lua_gsub(s5, pattern, repl)
    return g, cnt


def main():
    # --- reconstruct blob ---
    carrier = parse_longstring(load_text('v_y.lua'))
    carrier2 = parse_longstring(load_text('v_z.lua'))
    pattern = parse_pattern(load_text('v_E.lua'))
    repl = parse_repl(load_text('v_X.lua'))
    print(f'carrier y: {len(carrier)} chars, z: {len(carrier2)} chars, pattern={pattern!r}, repl={len(repl)} entries')
    blob, cnt = reconstruct(carrier, pattern, repl)
    blob2, cnt2 = reconstruct(carrier2, pattern, repl)
    print(f'blob1: {len(blob)} bytes ({cnt} repls); blob2: {len(blob2)} bytes ({cnt2} repls)')
    open(os.path.join(OUTDIR, 'blob1.bin'), 'wb').write(blob.encode('latin1'))
    open(os.path.join(OUTDIR, 'blob2.bin'), 'wb').write(blob2.encode('latin1'))

    # --- write the luau cross-check runner ---
    fA = load_text('f_A.lua')
    runner = f'''--!nocheck
local __SRC = [====[{fA}]====]
local D = {{
  [2] = bit32.bnot, [4] = table.create, [11] = bit32.lshift, [19] = buffer.writeu8,
  [49] = bit32.band, [61] = buffer.readu32, [80] = bit32.bxor, [86] = buffer.copy,
  [92] = bit32.rshift, [111] = buffer.readu8, [117] = table.move, [110] = table.pack,
  [121] = buffer.create,
}}
D.V = function(self, D2) D2 %= 4294967296; if D2 ~= D2 then return 0; end; return D2 - D2 % 1; end
D.e = function(self, i, m)
  local N = bit32.band
  i, m = N(i, 4294967295), N(m, 4294967295)
  local Z, e2 = N(i, 65535), bit32.rshift
  local K, a, g = e2(i, 16), N(m, 65535), e2(m, 16)
  e2 = N(Z * a + bit32.lshift(N(Z * g + K * a, 65535), 16), 4294967295)
  N = nil
  repeat a = e2 % 4294967296
    if a ~= a then N = 0 break end
    N = a - a % 1
  until true
  return N
end
D.m = function(self, i, m, ...) local N = table.pack(...); table.move(N, 1, N.n, m + 1, i); end
local A = loadstring("return " .. __SRC)()
local blob = buffer.fromstring([====[{blob}]====])
local out = A(D, blob, 249705)
local f = io and io.open or nil
print("\\0LZLEN " .. buffer.len(out))
local hex = {{}}
for i = 0, math.min(buffer.len(out), 4096) - 1 do
  hex[#hex + 1] = string.format("%02x", buffer.readu8(out, i))
end
print("\\0LZHEAD " .. table.concat(hex))
'''
    rp = os.path.join(OUTDIR, 'lz_cross.luau')
    open(rp, 'w', encoding='latin1').write(runner)
    p = subprocess.run([os.path.join(REPO, 'luraph-deob/bin/luau'), rp],
                       capture_output=True, timeout=120)
    out = p.stdout.decode('latin1', errors='replace')
    err = p.stderr.decode('latin1', errors='replace')
    print('luau exit:', p.returncode)
    if p.returncode != 0:
        print('STDERR:', err[:600])
        return 1
    lzh = None
    lzlen = None
    for ln in out.split('\n'):
        if ln.startswith('\0LZLEN'):
            lzlen = int(ln.split(' ')[1])
        if ln.startswith('\0LZHEAD'):
            lzh = ln.split(' ', 1)[1]
    print('luau out len:', lzlen, 'head:', (lzh or '')[:80])
    # save for comparison
    json.dump({'len': lzlen, 'head': lzh}, open(os.path.join(OUTDIR, 'lz_luau_ref.json'), 'w'))

    # --- lua_mini side ---
    import luraph_decomp
    buf = luraph_decomp.Buf(blob.encode('latin1'))

    def readu8(b, off):
        return b.readu8(off)

    def writeu8(b, off, v):
        b.writeu8(off, v)

    def buffer_create(n):
        return luraph_decomp.Buf(bytes(int(n)))

    def buffer_copy(dest, doff, src, soff, count):
        need = doff + count
        if need > len(dest.b):
            dest.b.extend(bytes(need - len(dest.b)))
        dest.b[doff:doff + count] = src.b[soff:soff + count]

    def table_create(n):
        return LuaTable()

    def table_move(a1, f, e2, t, a2):
        i = f
        while i <= e2:
            a2.set(int(t + i - f), a1.get(int(i)))
            i += 1
        return a2

    def table_pack(*args):
        t = LuaTable()
        for i, v in enumerate(args):
            t.set(i + 1, v)
        t.set('n', len(args))
        return t

    D = {
        2: lambda x: lua_mini.M32 & ~int(x) & lua_mini.M32,
        4: table_create,
        11: lambda a, b: (int(a) << (int(b) & 31)) & lua_mini.M32,
        19: writeu8,
        49: lambda a, b: int(a) & int(b) & lua_mini.M32,
        61: lambda b, o: b.readu32(o),
        80: lambda a, b: int(a) ^ int(b) & lua_mini.M32,
        86: buffer_copy,
        92: lambda a, b: (int(a) >> (int(b) & 31)) & lua_mini.M32,
        111: readu8,
        117: table_move,
        110: table_pack,
        121: buffer_create,
    }
    # methods V/e/m from f_V.lua/f_e.lua/f_m.lua compiled by lua_mini
    D['V'] = lua_mini.compile_function(load_text('f_V.lua'), D, 'V')
    D['e'] = lua_mini.compile_function(load_text('f_e.lua'), D, 'e')
    D['m'] = lua_mini.compile_function(load_text('f_m.lua'), D, 'm')
    A = lua_mini.compile_function(fA, D, 'A')
    out = A(D, buf, 249705)
    n = len(out.b)
    head = out.b[:4096].hex()
    print('mini out len:', n, 'head:', head[:80])
    # compare
    ok_len = (lzlen == n)
    ok_head = (lzh == head[:len(lzh or '')])
    print('len match:', ok_len, 'head match:', ok_head)
    return 0 if (ok_len and ok_head) else 1


if __name__ == '__main__':
    sys.exit(main())
