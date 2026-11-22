#!/usr/bin/env python3
"""run_v14_engine.py -- drive the upstream v14.x engine end-to-end (first
empirical test on Linux). Uses the upstream deobf package directly.
"""
import argparse
import os
import sys
import time

DEOBF = '/home/z/my-project/research/luraph-v15-v14.x-deobfuscator/Deobfuscator/deobf'
sys.path.insert(0, DEOBF)

from obfuscators.base import Job  # noqa: E402


class Args:
    """Minimal argparse.Namespace stand-in with the defaults deob.py provides."""
    def __init__(self, d):
        self.__dict__.update(d)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('input')
    ap.add_argument('--engine', default='luraph_v14_7')
    ap.add_argument('--timeout', type=float, default=600.0)
    ap.add_argument('--budget', type=float, default=60.0)
    ap.add_argument('--debug', action='store_true')
    ap.add_argument('--no-devirt', action='store_true')
    ap.add_argument('--luau', default='/home/z/my-project/luraph-deob/Charlie-Deobfuscation/luraph-deob/bin/luau')
    a = ap.parse_args()

    engine_mod = a.engine
    mod = __import__(f'obfuscators.{engine_mod}', fromlist=['*'])
    eng = None
    for attr in dir(mod):
        obj = getattr(mod, attr)
        if isinstance(obj, type) and attr.startswith('Luraph'):
            eng = obj()
    if eng is None:
        print('no engine class found in', engine_mod)
        return 2

    src = open(a.input, encoding='latin1').read()
    outdir = os.path.join(os.path.dirname(os.path.abspath(a.input)), 'engine_out_' + a.engine)
    os.makedirs(outdir, exist_ok=True)
    job = Job(
        input_path=a.input,
        source=src,
        args=Args({
            'timeout': a.timeout,
            'budget': a.budget,
            'debug': a.debug,
            'no_devirt': a.no_devirt,
            'executor': 'roblox',
            'studio': False,
            'strings': False,
            'raw': False,
            'no_fold': False,
            'keep_harness': a.debug,
            'no_tidy': False,
            'no_hooks': False,
            'max_runs': 12,
            'devirt_rounds': 200,
            'luau': a.luau,
            'input_text': None,
            'trace_fallback': False,
            'keep_work': a.debug,
            'cfg': [],
            'port': None,
        }),
        trace_path=os.path.join(outdir, 'trace.jsonl'),
        debug=a.debug,
        obfuscator=eng.name,
    )
    t0 = time.time()
    try:
        result = eng.deobfuscate(job)
        status = getattr(result, 'status', None) or (result if isinstance(result, str) else 'done')
        print(f'ENGINE RESULT: {status}')
        print(f'elapsed: {time.time()-t0:.1f}s')
        # list produced files
        for f in sorted(os.listdir(outdir)):
            print('  out:', f, os.path.getsize(os.path.join(outdir, f)))
        return 0
    except Exception as e:
        import traceback
        print(f'ENGINE FAILED after {time.time()-t0:.1f}s: {type(e).__name__}: {e}')
        traceback.print_exc()
        return 1


if __name__ == '__main__':
    sys.exit(main())
