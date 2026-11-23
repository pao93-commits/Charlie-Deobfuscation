#!/usr/bin/env python3
"""luaq_semgen.py -- semantic spec generator for every Luaq handler.

Parses the read-section of each raw handler body (pretty/H.luau) into a
READ PROGRAM: a command list that the lifter replays per instruction with
the actual operand values.

Commands:
  ('read',  pos, target)   raw operand value -> target (name / p[i] / U[i])
  ('zz',    pos, target)   zigzag(operand)  -> target
  ('list',  cnt_pos, start, step, slot)
                           operand list build: count=ops[cnt_pos],
                           items = ops[start .. start+count*step]
  ('cursor',target, off)   ops[k+off] -> target (tail read), k advances
  ('kset',  n)             operand cursor k = n

Plus per-handler: scratch aliases, the core text, slot/zz/name bindings.

Output: work/luaq/handler_specs.json
"""
import json, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
H = (ROOT / 'work' / 'luaq' / 'pretty' / 'H.luau').read_text()
prog = json.load(open(ROOT / 'work' / 'luaq' / 'dump' / 'program.json'))

READ_CALL = re.compile(
    r'o\((\w+)\[(\d+|k|k\+1|U|U\+1)\],(\w+)\[(\d+|k|k\+1|U|U\+1)\],(\w+)\)')
K_SET = re.compile(r'[^a-zA-Z0-9_](k|U)=(\d+);')
LIST_HEAD = re.compile(
    r'do local (\w+)=(?:\(\w+ and )?o\((\w+)\[(\d+)\],(\w+)\[(\d+)\],'
    r'(\w+)\)(?: or \w+\(\)\))?; if \1(?:>|~=|\*2)')


def handler_body(magic):
    for probe in (f'if Z=={magic} and P==R and k==Y and P[1]==Z then',
                  f'if not (Z=={magic} and P==R and k==Y and P[1]==Z) then'):
        i = H.find(probe)
        if i >= 0:
            j = H.find('S=w[d]-g;', i)
            return H[i:j]
    return ''


def get_core(body):
    ms = list(re.finditer(r'[a-zA-Z0-9_]+,G=[a-zA-Z0-9_]+\(\);', body))
    if not ms:
        ms = list(re.finditer(r'[a-zA-Z0-9_]+,G=\w+\[\d+\],\w+;', body))
    core = body[ms[-1].end():] if ms else body
    return re.sub(r'\s+', ' ', core).strip()


def classify(body, m):
    """Classify a read-call by its LHS / following-zigzag context."""
    pre = body[max(0, m.start() - 240):m.start()]
    post = body[m.end():m.end() + 170]
    arg = m.group(2)
    # LHS candidates: array-element or plain name (conditional allowed)
    am = re.search(r'(\w+)\[(\d+)\]=(?:\(\w+ and )?\(?$', pre)
    nm = re.search(r'(\w+)=(?:\(\w+ and )?\(?$', pre)
    if am:
        arr, slot = am.group(1), int(am.group(2))
        # zigzag into a slot: NAME[slot]=TEMP%2==0...
        zm = re.search(rf'{arr}\[{slot}\]=(\w+)%2==0 and \1/2 or '
                       rf'-\(\1\+1\)/2;', post)
        if zm:
            return ('zz', arg, f'{arr}[{slot}]')
        return ('elem', arg, (arr, slot))
    if nm:
        name = nm.group(1)
        zm = re.search(rf'(\w+)={name}%2==0 and {name}/2 or '
                       rf'-\({name}\+1\)/2;', post)
        if zm:
            return ('zz', arg, zm.group(1))
        # zigzag into a scratch slot: p[i]=TEMP%2==0 ...
        zm2 = re.search(rf'(\w+)\[(\d+)\]={name}%2==0 and {name}/2 or '
                        rf'-\({name}\+1\)/2;', post)
        if zm2:
            return ('zz', arg, f'{zm2.group(1)}[{zm2.group(2)}]')
        return ('direct', arg, name)
    return (None, arg, None)


def extract(magic):
    body = handler_body(magic)
    if not body:
        return {'error': 'not found'}
    body = re.sub(r'\s+', ' ', body)
    scratch = re.findall(r'local ([A-Za-z_]\w*)=U;', body)
    # list-head spans: (start_of_head, end_of_loop, cnt_pos, start, step, slot)
    lists = []
    for m in LIST_HEAD.finditer(body):
        cnt_pos = int(m.group(3))
        seg = body[m.end():m.end() + 800]
        kset = re.search(r'(?:k|U)=(\d+);', seg)
        if not kset:
            continue
        start = int(kset.group(1))
        kinc = re.search(r'(?:k|U)=(?:k|U)\+(\d+);', seg)
        step = int(kinc.group(1)) if kinc else 1
        # loop end: block-depth scan from the loop header's 'do' (the loop
        # that follows the cursor=N; assignment, not the trim-loop before it)
        kset_at = m.end() + kset.start()
        for_at = body.find('for', kset_at + 3, kset_at + 200)
        do_at = body.find(' do ', for_at) if for_at >= 0 else -1
        lend = m.end()
        if do_at >= 0:
            d = 0
            for tm in re.finditer(r'( do | end | function | if | repeat | until )',
                                  body[do_at:do_at + 2500]):
                t = tm.group(1)
                if t in (' do ', ' function ', ' if ', ' repeat '):
                    d += 1
                elif t in (' end ', ' until '):
                    d -= 1
                    if d == 0:
                        lend = do_at + tm.end()
                        break
        tail = seg[kset.end():]
        sm = re.search(r'([UIQVE])\[(\d+)\]=(\w+);', tail)
        slot = f'{sm.group(1)}[{sm.group(2)}]' if sm else None
        lists.append({'span': (m.start(), lend if lend > for_at else m.end()),
                      'cnt_pos': cnt_pos, 'start': start, 'step': step,
                      'slot': slot})
    # build the read program -- walk the section in document order
    readprog = []
    k_cur = None
    pos = 0
    # list spans sorted by position; emit the ('list') command when reached
    lists_sorted = sorted(lists, key=lambda l: l['span'][0])
    li_idx = 0
    while li_idx < len(lists_sorted) or True:
        nxt = READ_CALL.search(body, pos)
        # emit any list whose head starts before the next read
        while (li_idx < len(lists_sorted)
               and (nxt is None or lists_sorted[li_idx]['span'][0] < nxt.start())):
            l = lists_sorted[li_idx]
            readprog.append(('list', l['cnt_pos'], l['start'], l['step'],
                             l['slot']))
            li_idx += 1
        if nxt is None:
            break
        if any(l['span'][0] <= nxt.start() < l['span'][1] for l in lists):
            pos = nxt.end()
            continue
        # skip list-head / count-check temps: do local T=<read>; if T~=.. / T>#P
        pre_ctx = body[max(0, nxt.start() - 40):nxt.start()]
        post_ctx = body[nxt.end():nxt.end() + 90]
        if re.search(r'do local \w+=(?:\(\w+ and )?$', pre_ctx) \
                and re.match(r'(?: or \w+\(\)\))?\)?; if \w+(?:~=|>)',
                             post_ctx):
            pos = nxt.end()
            continue
        seg = body[pos:nxt.start()]
        for km in K_SET.finditer(seg):
            k_cur = int(km.group(1))
            readprog.append(('kset', k_cur))
        kind, arg, val = classify(body, nxt)
        if arg.isdigit():
            p = int(arg)
            if kind == 'direct':
                readprog.append(('read', p, val))
            elif kind == 'zz':
                readprog.append(('zz', p, val))
            elif kind == 'elem':
                arr, slot = val
                readprog.append(('read', p, f'{arr}[{slot}]'))
            elif kind is None:
                readprog.append(('read', p, f'?{p}'))
        elif arg in ('k', 'k+1', 'U', 'U+1'):
            off = 1 if arg in ('k+1', 'U+1') else 0
            if kind == 'direct':
                readprog.append(('cursor', val, off))
            elif kind == 'elem':
                arr, slot = val
                readprog.append(('cursor', f'{arr}[{slot}]', off))
            else:
                readprog.append(('cursor', f'?k{off}', off))
            k_cur = (k_cur if k_cur is not None else 0) + 1
        adv = body[nxt.end():nxt.end() + 80]
        tkm = re.match(r'; (?:k|U)=(?:k|U)\+(\d+);', adv)
        pos = nxt.end() + (tkm.end() if tkm else 0)
    # direct-item lists: heads with G[i] item writes and SLOT=G
    # assignment but no k=N cursor (e.g. 36185/31700/55945)
    for m in re.finditer(
            r'do local (\w+)=(?:\(\w+ and )?o\((\w+)\[(\d+)\],(\w+)\[(\d+)\],'
            r'(\w+)\)(?: or \w+\(\)\))?; if \1(?:>|~=|\*2)', body):
        cnt_pos = int(m.group(3))
        seg = body[m.end():m.end() + 900]
        kset = re.search(r'(?:k|U)=(\d+);', seg[:220])
        if kset:
            continue  # cursor form: handled by the walk
        # the slot assignment terminates the block: SLOT=G; end ;
        # (the V[..]=G cache write inside `if not G then` also precedes an
        #  `end` -- prefer the non-V final assignment)
        cands = [c for c in re.finditer(
            r'([UIQVE])\[(\d+)\]=(\w+); end ;', seg)]
        sm = next((c for c in cands if c.group(1) != 'V'), None)
        if sm is None and cands:
            sm = cands[-1]
        if not sm:
            continue
        arr = sm.group(3)
        if not re.search(rf'{arr}\[1\]=', seg):
            continue
        readprog.append(('listdirect', cnt_pos, arr,
                         f'{sm.group(1)}[{sm.group(2)}]'))
    return {'readprog': readprog, 'scratch': scratch,
            'lists': [{'cnt_pos': l['cnt_pos'], 'start': l['start'],
                       'step': l['step'], 'slot': l['slot']} for l in lists],
            'core': get_core(body)[:9000]}


def main():
    magics = sorted({i['magic'] for p in prog['protos']
                     for i in p['instructions']})
    specs = {}
    for mg in magics:
        specs[str(mg)] = extract(mg)
    out = ROOT / 'work' / 'luaq' / 'handler_specs.json'
    out.write_text(json.dumps(specs, indent=1))
    print(f'{len(specs)} specs written to {out}')
    for mg in ('5177', '2372', '56223', '9768', '44716', '64581'):
        print(mg, '->', json.dumps(specs[mg]['readprog'])[:400])


if __name__ == '__main__':
    main()
