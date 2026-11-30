#!/usr/bin/env python3
"""vtx_batch.py -- devirt batch driver (3-3-3 rule).

For each sample in a version dir:
  1. extract structure (closures + keys) from the deob chunk
  2. rewrite -> <stem>_devirt.lua (string decode + rename + VM drop)
  3. verify: (a) luau-ast syntax OK, (b) strict rules verdict,
     (c) structural checks (closure count, all closures function(o) shape,
         dropped-VM byte accounting)

Usage: python3 scripts/vtx_batch.py <samples_dir> <out_dir> [stem1 stem2 ...]
Env: VTX_LIMIT=N (process first N), VTX_SECONDS=syntax timeout
"""
import os, sys, glob, json, subprocess, re

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import importlib.util
spec = importlib.util.spec_from_file_location('vtx', os.path.join(REPO, 'scripts', 'vtx_devirt.py'))
vtx = importlib.util.module_from_spec(spec)
_vsrc = open(os.path.join(REPO, 'scripts', 'vtx_devirt.py')).read().replace(
    "if __name__ == '__main__':\n    main()", "")
exec(_vsrc, vtx.__dict__)

spec2 = importlib.util.spec_from_file_location('sr', os.path.join(REPO, 'scripts', 'vtx_strict_rules.py'))
sr = importlib.util.module_from_spec(spec2)
_ssrc = open(os.path.join(REPO, 'scripts', 'vtx_strict_rules.py')).read().replace(
    "if __name__ == '__main__':\n    main()", "")
exec(_ssrc, sr.__dict__)

BIN = os.path.join(REPO, 'bin')

def check_syntax(path, timeout=110):
    try:
        r = subprocess.run([os.path.join(BIN, 'luau-ast'), path],
                           capture_output=True, timeout=timeout)
        return r.returncode == 0 and r.stdout.startswith(b'{"root"'), \
            (r.stderr or b'').decode('latin-1')[:200]
    except subprocess.TimeoutExpired:
        return False, 'luau-ast TIMEOUT'

def process_one(chunk, outdir):
    stem = os.path.basename(chunk).split('_deob_chunk')[0].split('.lua')[0]
    res = {'stem': stem}
    text = open(chunk, 'r', encoding='latin-1').read()
    # 1. extract
    try:
        parsed = vtx.parse_chunk(text)
        args = [a.encode('latin-1') for a in parsed['args']]
        ci, ki = vtx.find_closures(args)
        if ci is None:
            res['verdict'] = 'SKIP:no-closures-table'
            return res
        clos = vtx.split_closures(args[ci].decode('latin-1'))
        if not clos:
            res['verdict'] = 'SKIP:loader-variant(empty closures table; program is the LPH payload string)'
            return res
        res['vm_bytes'] = len(parsed['vm_body'])
        res['chunk_bytes'] = len(text)
        res['n_closures'] = len(clos)
        res['keys_idx'] = ki
        res['closures_shape_ok'] = all(
            re.match(r'^function\(\w*\)', c.strip()) for c in clos)
        res['closure_bytes'] = sum(len(c) for c in clos)
        # 2. rewrite
        outpath = vtx.rewrite_chunk(text, stem, outdir)
        res['devirt'] = outpath
        res['devirt_bytes'] = os.path.getsize(outpath)
        # 3a. syntax
        ok, err = check_syntax(outpath)
        res['syntax'] = 'OK' if ok else 'FAIL:' + err
        # 3b. strict rules
        aud = sr.audit_file(outpath)
        res['strict'] = aud['verdict']
        res['strict_detail'] = {k: aud[k]['score'] for k in
                                ('S1_state_machine', 'S2_memo_cache',
                                 'S3_escaped_ascii', 'S4_single_letter',
                                 'S5_opaque_const', 'S6_vm_dispatch',
                                 'S7_key_table', 'S8_vm_only_real_code')}
        # 3c. structural: the output must contain every closure's role count
        outtxt = open(outpath, encoding='latin-1').read()
        res['progs_in_output'] = outtxt.count('local function prog')
        res['verdict'] = 'DEVIRT-PASS' if (ok and res['progs_in_output'] == len(clos)
                                           and res['closures_shape_ok']
                                           and aud['verdict'].startswith('STRICT-PASS')) \
            else 'DEVIRT-FAIL'
    except vtx.ErrNoOuterCall as e:
        tail = text[-40:].replace('\n', ' ')
        if '}):' in tail:
            res['verdict'] = 'SKIP:table-literal-VM (data-driven; bytecode-lifter class)'
        else:
            res['verdict'] = 'ERROR:structure-unparsed tail=' + tail
    except Exception as e:
        res['verdict'] = 'ERROR:' + repr(e)[:150]
    return res

def main():
    samples_dir = sys.argv[1]
    outdir = sys.argv[2]
    only = sys.argv[3:]
    os.makedirs(outdir, exist_ok=True)
    limit = int(os.environ.get('VTX_LIMIT', '0'))
    chunks = sorted(glob.glob(os.path.join(samples_dir, '*_deob_chunk.lua')))
    if only:
        chunks = [c for c in chunks
                  if os.path.basename(c).split('_deob_chunk')[0] in only]
    if limit:
        chunks = chunks[:limit]
    results = []
    for ch in chunks:
        r = process_one(ch, outdir)
        results.append(r)
        print(json.dumps(r))
    npass = sum(1 for r in results if r.get('verdict') == 'DEVIRT-PASS')
    report = {'total': len(results), 'pass': npass, 'results': results}
    rp = os.path.join(outdir, 'devirt_batch_report.json')
    if os.path.exists(rp) and not only and not limit:
        old = json.load(open(rp))
        report['total'] += old.get('total', 0)
        report['pass'] += old.get('pass', 0)
        report['results'] = old.get('results', []) + report['results']
    json.dump(report, open(rp, 'w'), indent=1)
    print(f'BATCH: {npass}/{len(results)} DEVIRT-PASS (cumulative {report["pass"]}/{report["total"]})')

if __name__ == '__main__':
    main()
