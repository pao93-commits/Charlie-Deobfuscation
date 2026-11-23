#!/usr/bin/env python3
"""luaq_groups.py -- offline group-packet decryptor for the Luaq v2.8.1 VM.

Decrypts per-proto encrypted groups (validated against the native PKT dump):
  pk(group-idx, proto, key, group{map,seed}, kind):
    E_str = 'LUAQ_ACCESS_V2\\0' + kind + '\\0' + str(g) + '\\0' + LE32(key)
    map_id = S(module_seed, E_str + '\\0')[:8]
    V      = group.map[map_id]               (32 bytes)
    derived= po(V, S(module_seed, E_str + '\\x01'))
    I: P2   = 'LUAQ_REGION_V1\\0' + kind + '\\0' + str(g)
    enc_key= S(derived, P2 + '\\0');  mac_key = S(derived, P2 + '\\x01')
    verify mac == S(mac_key, nonce + ct)     [nonce=seed[:12], mac=seed[12:44]]
    packet = LZSS(ChaCha(seed[44:], enc_key, nonce))

Kinds: 'P' op-groups (instruction streams, key = pV(oV,0)),
       'C' v-groups (constants, key = first accessor's G key),
       'F' B-groups (child protos, key = closure materialization key).
"""
import json, pathlib, struct, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_crypto import po, S_hash, chacha20_xor, lzss, pV

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'

protos = {int(p['pid']): p for p in json.load(open(D / 'protos.json'))}
pkts = json.load(open(D / 'packets.json'))  # native ground truth


def decrypt_group(proto, kind, g, group, key_num):
    """group = (map_hex{8:32}, seed_hex). Returns the decrypted packet bytes."""
    mmap_hex, seed_hex = group
    seed = bytes.fromhex(seed_hex)
    ok = bytes.fromhex(proto['ok'])
    key4 = struct.pack('<I', key_num & 0xFFFFFFFF)
    e_str = b'LUAQ_ACCESS_V2\x00' + kind.encode() + b'\x00' + str(g).encode() + b'\x00' + key4
    map_id = S_hash(ok, e_str + b'\x00')[:8]
    v_hex = mmap_hex.get(map_id.hex())
    if v_hex is None:
        return None, 'no map entry for ' + map_id.hex()
    V = bytes.fromhex(v_hex)
    derived = po(V, S_hash(ok, e_str + b'\x01'))
    p2 = b'LUAQ_REGION_V1\x00' + kind.encode() + b'\x00' + str(g).encode()
    enc_key = S_hash(derived, p2 + b'\x00')
    mac_key = S_hash(derived, p2 + b'\x01')
    nonce, mac, ct = seed[:12], seed[12:44], seed[44:]
    calc_mac = S_hash(mac_key, nonce + ct)
    if calc_mac != mac:
        return None, 'mac mismatch'
    plain = chacha20_xor(ct, enc_key, nonce)
    packet = lzss(plain)
    return packet, None


def groups_of(proto, field):
    """Rebuild the {8-hex -> 32-hex} maps + seeds from the PRD dump."""
    out = []
    for g in proto.get(field) or []:
        if g is None:
            out.append(None)
            continue
        mmap = {}
        for pair in g.get('k') or []:
            k, v = pair.split('.', 1)
            mmap[k] = v
        out.append((mmap, g.get('s')))
    return out


def main():
    ok_n, bad_n, skip_n = 0, 0, 0
    fails = []
    # native ground truth keyed by (pid, kind, group)
    native = {}
    for p in pkts:
        native[(int(p['pid']), p['kind'], int(p['g']))] = bytes.fromhex(p['data'])

    for pid, proto in sorted(protos.items()):
        # op-groups: key = pV(oV, 0)  (deterministic)
        oV = int(proto['oV'])
        key = pV(oV, 0)
        for gi, grp in enumerate(groups_of(proto, 'op'), 1):
            if grp is None:
                continue
            nat = native.get((pid, 'op', gi))
            packet, err = decrypt_group(proto, 'P', gi, grp, key)
            if err:
                skip_n += 1
                if err != 'no map entry':
                    fails.append((pid, 'op', gi, err))
                continue
            if nat is not None:
                if packet == nat:
                    ok_n += 1
                else:
                    bad_n += 1
                    fails.append((pid, 'op', gi, 'content mismatch'))
            else:
                # no native truth: count as decrypted
                ok_n += 1
    print(f"op-groups: ok={ok_n} bad={bad_n} skip={skip_n}")
    for f in fails[:6]:
        print("  fail:", f)


if __name__ == '__main__':
    main()
