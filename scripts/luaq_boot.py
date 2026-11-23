#!/usr/bin/env python3
"""luaq_boot.py -- FULL OFFLINE boot decryptor for the Luaq v2.8.1 payload.

Replicates H's boot chain entirely offline (no execution):
  1. payload fields (W container from the kit factory source)
  2. G = po(base93(N), base93([88]))          boot key
  3. b = base93([34])                          12-byte nonce
  4. V = base93(blob[6:])                       decoded blob (221,244 B)
  5. k_auth = S(G, 'LUAQ_LOCAL_AUTHENTICATION_KEY_V3\\0' + UUID)
     auth:    S(k_auth, 'LUAQ_LOCAL_PAYLOAD_V3\\0'+UUID+'\\0'+b+V) == base93(Y)
  6. k_enc  = S(G, 'LUAQ_LOCAL_ENCRYPTION_KEY_V3\\0' + UUID)
  7. E = ChaCha20(V, k_enc, b)                 decrypted blob
  8. chunk = LZSS(E)                           serialized root proto

Validated against the native boot artifacts (blob_* dumps from the trace).
"""
import json, pathlib, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_crypto import base93, po, S_hash, chacha20_xor, lzss, pV

ROOT = pathlib.Path(__file__).resolve().parent.parent
F = json.load(open(ROOT / 'work' / 'luaq' / 'payload_fields.json'))


def unescape_lua(lit):
    """Parse a Lua double-quoted string literal to bytes."""
    assert lit.startswith('"') and lit.endswith('"')
    body = lit[1:-1]
    out = bytearray()
    i = 0
    while i < len(body):
        c = body[i]
        if c == '\\':
            nxt = body[i + 1]
            if nxt == '\\':
                out.append(92); i += 2
            elif nxt == '"':
                out.append(34); i += 2
            elif nxt == "'":
                out.append(39); i += 2
            elif nxt == 'n':
                out.append(10); i += 2
            elif nxt.isdigit():
                j = i + 1
                num = ''
                while j < len(body) and body[j].isdigit() and len(num) < 3:
                    num += body[j]; j += 1
                out.append(int(num)); i = j
            else:
                out.append(ord(nxt)); i += 2
        else:
            out.append(ord(c)); i += 1
    return out.decode('latin1')


def fld(name):
    v = F[name]
    if v.startswith('[=[') and v.endswith(']=]'):
        return v[3:-3]
    if v.startswith('"'):
        return unescape_lua(v)
    return v


UUID = '9122f83d-7807-4dc8-961d-1730899feffe'

blob_raw = fld('a')
blob = blob_raw[5:] if blob_raw.startswith('LUAQ%') else blob_raw
print(f"blob: {len(blob_raw)} chars (prefix LUAQ%: {blob_raw[:5]})")

N, K88, K34, Y = fld('N'), fld('[88]'), fld('[34]'), fld('Y')

G = po(base93(N), base93(K88))
b = base93(K34)
V = base93(blob)
print(f"G (boot key): {G.hex()}")
print(f"b (nonce):    {b.hex()} ({len(b)} bytes)")
print(f"V (decoded):  {len(V)} bytes; head {V[:8].hex()}")
assert V == (ROOT / 'work' / 'luaq' / 'dump' / 'blob_221244_b31a1308.bin').read_bytes(), "V mismatch"

k_auth = S_hash(G, b'LUAQ_LOCAL_AUTHENTICATION_KEY_V3\x00' + UUID.encode())
print(f"k_auth: {k_auth.hex()}")

auth_str = b'LUAQ_LOCAL_PAYLOAD_V3\x00' + UUID.encode() + b'\x00' + b + V
auth = S_hash(k_auth, auth_str)
want_auth = base93(Y)
print(f"auth computed:  {auth.hex()}")
print(f"auth expected:  {want_auth.hex()}")
print(f"AUTH CHECK: {'PASS' if auth == want_auth else 'FAIL'}")

k_enc = S_hash(G, b'LUAQ_LOCAL_ENCRYPTION_KEY_V3\x00' + UUID.encode())
print(f"k_enc:  {k_enc.hex()}")

E = chacha20_xor(V, k_enc, b)
print(f"E (decrypted): {len(E)} bytes; head {E[:12].hex()}")

chunk = lzss(E)
print(f"chunk (LZSS):  {len(chunk)} bytes; head {chunk[:16].hex()}")
want = (ROOT / 'work' / 'luaq' / 'dump' / 'blob_221239_00020000.bin').read_bytes()
print(f"CHUNK MATCHES NATIVE: {chunk == want}")

(ROOT / 'work' / 'luaq' / 'dump' / 'root_chunk_offline.bin').write_bytes(chunk)
print("saved work/luaq/dump/root_chunk_offline.bin")
