#!/usr/bin/env python3
"""convert_dispatch.py -- convert a session-21 deser graph.json into the
l2_sim2 dispatch.json format (work/l2/v151_<tag>_dispatch.json).

Mapping:
  - the 4 biggest numeric tables -> the four streams (by descending count:
    S, z, a, K -- same convention l2_sim2.build() expects)
  - the kept buffer (bufhead/full hex) -> the header table's n5 blob entry
    (full hex; if the graph only holds a head, re-read the full dump for the
    DB rows of that buffer)
  - other kept tables -> T-blocks (meta + entries) so the sim's t4 scan finds
    n5/n6; the offsets table = the biggest non-stream numeric table under the
    header's n6 key when present, else the numeric companion table
"""
import json, os, re, sys

BASE = '/home/z/my-project/Charlie-Deobfuscation'


def load_full_graph(tag):
    """Re-parse the deser dump with FULL buffer hex (parse_deser_dump truncates)."""
    import importlib.util
    spec = importlib.util.spec_from_file_location('pdd', f'{BASE}/scripts/parse_deser_dump.py')
    pdd = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(pdd)
    tables, bufparts = {}, {}
    root = payload = None
    kept = {}
    for ln in open(f'{BASE}/results/deser_{tag}/dump.txt', encoding='latin1'):
        if not ln.startswith('\0'):
            continue
        rec = ln[1:].rstrip('\n')
        if rec.startswith('ROOT '):
            root = rec.split(' ')[1]
        elif rec.startswith('PAYLOAD '):
            payload = rec.split(' ')[1]
        elif rec.startswith('DK '):
            parts = rec.split(' ', 3)
            tid, key, v = parts[1], parts[2], parts[3] if len(parts) > 3 else ''
            tables.setdefault(tid, {})[key] = v
        elif rec.startswith('DB '):
            parts = rec.split(' ', 4)
            tid, key, off = parts[1], parts[2], int(parts[3])
            hexs = parts[4] if len(parts) > 4 else ''
            bufparts.setdefault((tid, key), {})[off] = hexs
        elif rec.startswith('LG '):
            pass
    for (tid, key), parts in bufparts.items():
        full = ''.join(parts[o] for o in sorted(parts))
        tables.setdefault(tid, {})[key] = 'bufhex:' + full
    return root, payload, tables


def main():
    tag = sys.argv[1]
    root, payload, tables = load_full_graph(tag)
    # tables: tid -> {key: value-string}
    # numeric arrays: per tid, entries with digit keys and integer values
    streams = []   # (tid, count, {i: v})
    others = []    # (tid, {i: v})
    bufs = []      # (tid, key, hex)
    for tid, d in tables.items():
        nums = {}
        for k, v in d.items():
            if k.isdigit() and re.fullmatch(r'-?\d+', v):
                nums[int(k)] = int(v)
        if len(nums) >= 500:
            streams.append((tid, len(nums), nums))
        elif nums:
            others.append((tid, nums))
        for k, v in d.items():
            if v.startswith('bufhex:'):
                bufs.append((tid, k, v[7:]))
    streams.sort(key=lambda x: -x[1])
    print('streams:', [(t, c) for t, c, _ in streams])
    print('buffers:', [(t, k, len(h)) for t, k, h in bufs])
    print('other numeric tables:', [(t, len(n)) for t, n in others])

    if len(streams) < 4:
        sys.exit('need 4 streams')
    blob_hex = None
    # the interpreter blob = the buffer stored in the HEADER table (a table
    # holding both a buffer entry and refs to numeric tables, e.g. t194[7]),
    # NOT the raw embedded input and not the factory-flow buffer
    hdr_tid = None
    numeric_tids = {t for t, _, _ in streams} | {t for t, _ in others}
    root_tid = None
    for ln2 in open(f'{BASE}/results/deser_{tag}/dump.txt', encoding='latin1'):
        if ln2.startswith(chr(0) + 'ROOT '):
            root_tid = ln2.split(' ')[1].strip()
            break
    def ref_target(v):
        if v.startswith('REF:'):
            return v[4:]
        if re.fullmatch(r't\d+', v):
            return v
        return None

    for tid, d in tables.items():
        has_buf = any(v.startswith('bufhex:') for v in d.values())
        has_ref = any(ref_target(v) in numeric_tids for v in d.values())
        if has_buf and has_ref and tid != root_tid:
            if hdr_tid is None or len(d) < len(tables.get(hdr_tid, {})):
                hdr_tid = tid
    if hdr_tid:
        for key2, v2 in tables.get(hdr_tid, {}).items():
            if v2.startswith('bufhex:'):
                blob_hex = v2[7:]
                blob_src = (hdr_tid, key2)
                break
        print('header table:', hdr_tid, 'blob:', blob_src, len(blob_hex or '') // 2, 'bytes')
    if not blob_hex:
        sys.exit('no header blob found')
    header_ref_entries = {k: v for k, v in tables.get(hdr_tid, {}).items()
                          if not v.startswith('bufhex:')}

    # offsets table: the companion numeric table (typically 9-1116 entries)
    offs = None
    if others:
        others.sort(key=lambda x: -len(x[1]))
        offs = others[0]
    print('offsets candidate:', offs[0] if offs else None, len(offs[1]) if offs else 0)

    def Tblock(tid):
        return {'meta': f'{tid} #0', 'entries': {}}

    out_tables = {}
    # T<orig> naming: reuse original tids
    for tid, cnt, nums in streams:
        tb = Tblock(tid)
        tb['meta'] = f'{tid} #{cnt} pairs={cnt}'
        for i, v in nums.items():
            tb['entries'][f'{tid}.n{i}'] = str(v)
        out_tables[tid] = tb
    # header table: build T-HDR with n5=blob, n6=offsets
    hdr_entries = {}
    hdr_entries['THDR.n5'] = 'buf' + blob_hex
    # preserve the header table's non-buffer entries (REFs etc.) so the sim
    # can see the {4: offsets, 5: lazy, 6: false} layout
    for k2, v2 in header_ref_entries.items():
        hdr_entries['THDR.' + k2] = v2
    if offs:
        for i, v in offs[1].items():
            hdr_entries[f'THDR.n6.n{i}'] = str(v)
        out_tables[offs[0]] = {'meta': f'{offs[0]} #{len(offs[1])} pairs={len(offs[1])}',
                               'entries': {f'{offs[0]}.n{i}': str(v) for i, v in offs[1].items()}}
    out_tables['THDR'] = {'meta': 't4 #4 pairs=4', 'entries': hdr_entries}
    # keep other numeric tables too
    for tid, nums in others[1:]:
        out_tables.setdefault(tid, {'meta': f'{tid} #{len(nums)} pairs={len(nums)}',
                                    'entries': {f'{tid}.n{i}': str(v) for i, v in nums.items()}})
    # emit ALL remaining non-empty tables (wrappers {0=REF}, protos, lazy
    # tables) so the simulator sees the full object graph
    for tid, d in tables.items():
        if tid == 't0':
            continue
        if tid in out_tables:
            # merge missing (non-numeric) entries into the existing block
            es = out_tables[tid].setdefault('entries', {})
            for k2, v2 in d.items():
                kk2 = f'{tid}.{k2}'
                if kk2 not in es:
                    es[kk2] = v2 if not v2.startswith('bufhex:') else 'buf' + v2[7:]
            continue
        es = {}
        for k2, v2 in d.items():
            es[f'{tid}.{k2}'] = v2 if not v2.startswith('bufhex:') else 'buf' + v2[7:]
        if es:
            out_tables[tid] = {'meta': f'{tid} #0 pairs={len(es)}', 'entries': es}
    # preserve the kept-registry (log-id -> graph-id map) as its own block
    import importlib.util as _ilu
    _t0 = {}
    # re-read the raw dump's LG lines for the kept map (t0 block)
    for _ln in open(f'{BASE}/results/deser_{tag}/dump.txt', encoding='latin1'):
        if _ln.startswith(chr(0) + 'DK t0 kept'):
            parts = _ln[1:].split(' ', 3)
            _t0['t0.' + parts[2]] = parts[3]
    if _t0:
        out_tables['t0'] = {'meta': 'kept registry', 'entries': _t0}
    disp = {
        'slot': 'deser',
        'hdr': '|' + '|'.join(str(x) for x in [0, 0]),
        'tables': out_tables,
        'buffers': {},
    }
    outp = f'{BASE}/work/l2/v151_{tag}_dispatch.json'
    json.dump(disp, open(outp, 'w'))
    print('->', outp, f'({os.path.getsize(outp)} bytes)')


if __name__ == '__main__':
    main()
