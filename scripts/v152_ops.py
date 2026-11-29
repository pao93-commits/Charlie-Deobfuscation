#!/usr/bin/env python3
"""v152_ops.py -- extract + classify the v15.2 interpreter opcode bodies.

Slices each `while true do local DI=h[w];` dispatch tree out of the VM chunk,
walks the numeric range dispatch tree, and emits one file per interpreter:
work/trackb/v152/interp<k>_ops.txt with `== op NNN ==` bodies (verbatim),
plus an auto-classification summary (register/call/jump/const/global shapes).

Usage: python3 scripts/v152_ops.py <chunk> <outdir>
"""
import os, re, sys

def balanced_slice(src, i):
    """src[i] == '('; return (start, end) of the parenthesized expr inclusive."""
    assert src[i] == '('
    depth = 0
    j = i
    instr = None
    while j < len(src):
        c = src[j]
        if instr:
            if c == '\\':
                j += 2
                continue
            if c == instr:
                instr = None
        elif c in '"\'':
            instr = c
        elif c == '(':
            depth += 1
        elif c == ')':
            depth -= 1
            if depth == 0:
                return i, j + 1
        j += 1
    raise ValueError('unbalanced')

def find_loop_end(src, start):
    """Find the `end`/`until` that closes the block opened at start (index of
    the char after `do`). Block-depth rules: `function(`, `if`, `do`,
    `repeat` open a block; `end`/`until` close one. `while`/`for` keywords
    do NOT open a block (their `do` does); `elseif`/`else` do not either."""
    depth = 1  # the block we are inside
    i = start
    n = len(src)
    instr = None
    while i < n - 3:
        c = src[i]
        if instr:
            if c == '\\':
                i += 2
                continue
            if c == instr:
                instr = None
            i += 1
            continue
        if c in '"\'':
            instr = c
            i += 1
            continue
        if src.startswith('function(', i):
            depth += 1
            i += 9
            continue
        if src.startswith('if', i) and (i == 0 or not (src[i-1].isalnum() or src[i-1] == '_')) and (i + 2 >= n or not (src[i+2].isalnum() or src[i+2] == '_')):
            depth += 1
            i += 2
            continue
        if src.startswith('do', i) and (i == 0 or not (src[i-1].isalnum() or src[i-1] == '_')) and (i + 2 >= n or not (src[i+2].isalnum() or src[i+2] == '_')):
            depth += 1
            i += 2
            continue
        if src.startswith('repeat', i) and (i == 0 or not (src[i-1].isalnum() or src[i-1] == '_')):
            depth += 1
            i += 6
            continue
        if src.startswith('end', i) and (i == 0 or not (src[i-1].isalnum() or src[i-1] == '_')):
            depth -= 1
            if depth == 0:
                return i + 3
            i += 3
            continue
        if src.startswith('until', i) and (i == 0 or not (src[i-1].isalnum() or src[i-1] == '_')):
            depth -= 1
            if depth == 0:
                return i + 5
            i += 5
            continue
        i += 1
    raise ValueError('loop end not found')

def parse_dispatch(body):
    """body = the while-true body. Walk the if DI tree; yield (oprange, opbody).
    The body starts with locals (`local DI=h[w];`) then a nested `if DI>=X`
    range tree (nested ifs, rarely elseifs). Leaf = a body without top-level
    `if DI` dispatch = one opcode's implementation."""
    out = []
    def walk(text, lo, hi):
        # strip leading local statements
        stripped = text.strip()
        if stripped.startswith('local ') and 'if ' not in stripped.split(';')[0]:
            # keep the locals (they may bind decrypt helpers) but skip them
            # for dispatch detection
            k = stripped.index(';') + 1
            out.append((max(lo, 0), min(hi, 255), '__LOCALS__ ' + stripped[:k]))
            walk(stripped[k:], lo, hi)
            return
        if not re.match(r'if\s+DI\b', stripped):
            out.append((max(lo, 0), min(hi, 255), stripped))
            return
        parts = split_chain(stripped)
        if parts is None:
            out.append((max(lo, 0), min(hi, 255), stripped))
            return
        cond, then, rest = parts
        m = re.search(r'DI\s*([<>~])=?\s*(\d+)', cond)
        if not m:
            out.append((max(lo, 0), min(hi, 255), stripped))
            return
        op = m.group(1)
        n = int(m.group(2))
        if op == '>':
            walk(then, max(lo, n), hi)
            walk(rest, lo, n)
        elif op == '<':
            walk(then, lo, min(hi, n + 1))
            walk(rest, n + 1, hi)
        else:  # ~= n : then = DI/=n
            walk(then, lo, hi)  # treat as unresolved
    walk(body, -1, 10**9)
    return out

def split_chain(text):
    """Split `if COND then THEN elseif C2 then T2 ... else E end` at the top
    level. Returns (cond, then_body, rest) where rest = the elseif/else
    chain WITHOUT the closing `end`, or None if not an if-chain."""
    if not re.match(r'if\s', text):
        return None
    depth = 0
    i = 0
    instr = None
    n = len(text)
    while i < n:
        c = text[i]
        if instr:
            if c == '\\':
                i += 2
                continue
            if c == instr:
                instr = None
            i += 1
            continue
        if c in '"\'':
            instr = c
            i += 1
            continue
        if text.startswith('function(', i):
            depth += 1
            i += 9
            continue
        if text.startswith('if', i) and (i == 0 or not (text[i-1].isalnum() or text[i-1] == '_')):
            depth += 1
            i += 2
            continue
        if text.startswith('do', i) and (i == 0 or not (text[i-1].isalnum() or text[i-1] == '_')):
            depth += 1
            i += 2
            continue
        if text.startswith('repeat', i):
            depth += 1
            i += 6
            continue
        if depth == 0 and text.startswith('then', i) and (i == 0 or not (text[i-1].isalnum() or text[i-1] == '_')):
            cond = text[3:i]
            # find the matching end of the then-block
            j = i + 4
            depth2 = 0
            instr2 = None
            rest = None
            while j < n:
                c2 = text[j]
                if instr2:
                    if c2 == '\\':
                        j += 2
                        continue
                    if c2 == instr2:
                        instr2 = None
                    j += 1
                    continue
                if c2 in '"\'':
                    instr2 = c2
                    j += 1
                    continue
                if text.startswith('function(', j):
                    depth2 += 1
                    j += 9
                    continue
                if text.startswith('if', j) and (j == 0 or not (text[j-1].isalnum() or text[j-1] == '_')):
                    depth2 += 1
                    j += 2
                    continue
                if text.startswith('do', j) and (j == 0 or not (text[j-1].isalnum() or text[j-1] == '_')):
                    depth2 += 1
                    j += 2
                    continue
                if text.startswith('repeat', j):
                    depth2 += 1
                    j += 6
                    continue
                if depth2 == 0 and (text.startswith('elseif ', j) or text.startswith('else', j) and not text.startswith('elseif', j)):
                    # strip exactly one 'end' from then_body tail? No: the
                    # then body ends where the elseif/else begins.
                    then_body = text[i + 4:j]
                    rest = text[j:]
                    if rest.startswith('else'):
                        rest = rest[4:]
                        # else body runs to the final 'end'
                        if rest.rstrip().endswith('end'):
                            rest = rest.rstrip()[:-3]
                    else:
                        # elseif: re-arm as a new if-chain
                        rest = rest[len('elseif '):]
                        if rest.rstrip().endswith('end'):
                            rest = rest.rstrip()[:-3]
                        rest = 'if ' + rest
                    return cond, then_body, rest
                if text.startswith('end', j) and (j == 0 or not (text[j-1].isalnum() or text[j-1] == '_')):
                    if depth2 == 0:
                        then_body = text[i + 4:j]
                        return cond, then_body, None
                    depth2 -= 1
                    j += 3
                    continue
                j += 1
            return None
        if text.startswith('end', i) and (i == 0 or not (text[i-1].isalnum() or text[i-1] == '_')):
            depth -= 1
            i += 3
            continue
        i += 1
    return None

def main():
    chunk, outdir = sys.argv[1], sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    loops = [m.start() for m in re.finditer(r'while true do local (\w+)=(\w)\[(\w)\];', src)]
    print("dispatch loops at:", loops)
    summary = []
    for li, ls in enumerate(loops):
        do_at = src.index('do', ls) + 2
        end_at = find_loop_end(src, do_at)
        body = src[do_at:end_at]
        arms = parse_dispatch(body)
        f = os.path.join(outdir, 'interp%d_ops.txt' % li)
        with open(f, 'w') as fh:
            # write each arm ONCE with its resolved range (never expand: an
            # unresolved range can be unbounded and explode the disk)
            for lo, hi, text in arms:
                if text.startswith('__LOCALS__'):
                    fh.write('-- header: %s\n\n' % text)
                    continue
                fh.write('== op %d-%d ==\n%s\n\n' % (lo, hi - 1, text.strip()))
        summary.append((li, ls, len(arms), f))
        print("interp%d: %d arms -> %s" % (li, len(arms), f))
    # classification
    for li, ls, n, f in summary:
        txt = open(f).read()
        blocks = re.split(r'== op (\d+)-(\d+) ==\n', txt)
        classes = {}
        for k in range(1, len(blocks), 3):
            lo, hi = int(blocks[k]), int(blocks[k + 1])
            body = blocks[k + 2]
            cls = classify(lo, body)
            classes.setdefault(cls, []).append('%d-%d' % (lo, hi))
        print("interp%d classes:" % li)
        for cls, ops in sorted(classes.items()):
            print("   %-24s %s" % (cls, ops[:24]))

def classify(op, body):
    if re.search(r'U\[\w\[\w\]\]\s*=\s*U\[\w\[\w\]\]$', body.strip()):
        return 'move'
    if re.search(r'U\[\w\[\w\]\]\(\s*U\[\w\[\w\]\]\s*\)', body):
        return 'call1'
    if 'T[43]' in body or 'T[63]' in body:
        return 'coro'
    if re.search(r'\bw\s*=\s*[\w\[\]\+%*/ \-]+$', body.strip()):
        return 'jump?'
    if re.search(r'U\[\w\[\w\]\]\s*=[^=]', body):
        return 'reg-set'
    if re.search(r'\bw\s*=', body):
        return 'pc-set'
    return 'other'

if __name__ == '__main__':
    main()
