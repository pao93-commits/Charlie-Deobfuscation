#!/usr/bin/env python3
"""vtx_audit_devirt.py -- strict S1-S8 audit over the DEVIRTUALIZED outputs
(work/devirt/*/*_devirt.lua) + any Track B lifted artifacts. Writes
work/devirt_audit/DEVIRT_REPORT.md + devirt_strict.json."""
import glob
import json
import os
import sys
from collections import defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import vtx_strict_rules as S  # noqa: E402


def main():
    pats = [os.path.join(REPO, 'work', 'devirt', '*', '*_devirt.lua'),
            os.path.join(REPO, 'work', 'trackb', 'v152', '*_lifted.lua')]
    files = []
    for p in pats:
        files.extend(sorted(glob.glob(p)))
    report = {}
    for f in files:
        fam = os.path.basename(os.path.dirname(f))
        report.setdefault(fam, {})[os.path.basename(f)] = S.audit_file(f)
    lines = ['# STRICT AUDIT: devirtualized outputs (S1-S8)', '',
             '| family | files | strict-pass | failures |', '|---|---|---|---|']
    total = npass = 0
    for fam in sorted(report):
        per = report[fam]
        n = len(per)
        p = sum(1 for r in per.values() if r['verdict'].startswith('STRICT-PASS'))
        total += n
        npass += p
        fails = defaultdict(int)
        for r in per.values():
            if r['verdict'] != 'STRICT-PASS':
                for c in r['verdict'][len('FAIL:'):].split('+'):
                    fails[c] += 1
        lines.append('| %s | %d | %d | %s |' % (
            fam, n, p, ', '.join(f'{k}:{v}' for k, v in sorted(fails.items())) or '-'))
    lines.append('')
    lines.append('TOTAL: %d/%d strict-pass' % (npass, total))
    outdir = os.path.join(REPO, 'work', 'devirt_audit')
    os.makedirs(outdir, exist_ok=True)
    with open(os.path.join(outdir, 'DEVIRT_REPORT.md'), 'w') as f:
        f.write('\n'.join(lines) + '\n')
    with open(os.path.join(outdir, 'devirt_strict.json'), 'w') as f:
        json.dump(report, f, indent=1)
    print('\n'.join(lines))


if __name__ == '__main__':
    main()
