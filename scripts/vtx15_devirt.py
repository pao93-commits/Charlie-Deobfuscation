#!/usr/bin/env python3
"""vtx15_devirt.py -- Devirtualization engine for v15.x setmetatable chunks
(user directive: "from now on i want only devirtualizations, not deobfuscations").

v15.x deob chunks have the shape

    return setmetatable({ ENTRIES },{}):o9()(...);

ENTRIES mix four kinds of members:
  * stdlib slots            [N]=string.pack / [N]=pairs ...
  * numeric constants       [N]=3.41E9
  * VM infrastructure       name=function(q,b,N,...)if Q<=101 then ... return <op>,... end
                            (binary dispatch trees) and nested inner VMs
                            (instruction-array interpreters, NESTED_VM)
  * program closures        [N]=function(...) ... REAL program code ... end
  * decoys / anti-tamper    small LCG state machines (%268435456), no strings

The engine splits the outer table block-aware, classifies every function
entry, extracts the PROGRAM closures, renames identifiers, decodes strings,
and emits <stem>_devirt.lua + <stem>_manifest.json.  Validation is done by
bin/luau-ast + vtx_strict_rules.audit_file.

Usage:
  python3 scripts/vtx15_devirt.py analyze  <chunk> [outdir]
  python3 scripts/vtx15_devirt.py devirt   <chunk> <outdir>
"""
import os, re, sys, json, subprocess

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))

from vtx_devirt import depth_scan, skip_string, skip_lbracket
from vtx_strict_rules import audit_file

# ---------------------------------------------------------------- features

API_MARKERS = [
    b'Instance.new', b'GetService', b':Connect', b'task.wait', b'task.spawn',
    b'task.defer', b'Enum.', b'Color3', b'UDim', b'Vector3', b'Vector2',
    b'CFrame', b'os.clock', b'os.time', b'math.rad', b'math.max', b'math.min',
    b'string.format', b'string.split', b':GetChildren', b':GetDescendants',
    b':FindFirstChild', b'WorldToViewport', b'FireServer', b'getgenv',
    b'getrawmetatable', b'newcclosure', b'hookmetamethod', b'Drawing.new',
    b'Raycast', b'AssemblyLinear', b'Humanoid', b'Character', b' Players',
    b'require(', b'RemoteEvent', b'rep(', b'%.1f', b'table.insert',
    b'table.remove', b'pcall', b'flag(', b'isOn(', b'moveWindow',
    b'VirtualInput', b'VirtualUser', b'rawget', b'setmetatable',
]

DISPATCH_RE = re.compile(rb'return \d+,')
CMP_RE = re.compile(rb'if \w+<=?\d+')
SLOT_RE = re.compile(rb'\w\[[0-9]{1,3}\]')
LCG_RE = re.compile(rb'%268435456')
INSTR_RE = re.compile(rb'\w\[\w\[\w\]\s*\]')


def strings_in(val):
    """All quoted string literals (short strings only). Tolerant fallback:
    unterminated/odd quotes are skipped rather than aborting the scan."""
    out = []
    i, n = 0, len(val)
    while i < n:
        c = val[i:i+1]
        if c in (b'"', b"'"):
            try:
                j = skip_string(val, i)
            except ValueError:
                j = i + 1
                i = j
                continue
            out.append(val[i+1:j-1])
            i = j
            continue
        i += 1
    return out


def natural(s):
    """Heuristic natural-text test: lowercase letters dominate, vowels are
    present, and there are no long non-word symbol runs (encrypted LPH blobs
    are uppercase/symbol soup with vowel patterns that defeat naive tests)."""
    if len(s) < 6:
        return False
    lower = sum(1 for ch in s if 0x61 <= ch <= 0x7A)
    if lower / max(1, len(s)) < 0.55:
        return False
    vowels = sum(1 for ch in s if ch in b'aeiou')
    if vowels / max(1, lower) < 0.30:
        return False
    # no 12+ char run without a space or common punctuation
    if re.search(rb'[^\s]{24,}', s):
        return False
    return True


def real_text_strings(val):
    """String literals that look like real program text (>=5 chars,
    natural-text heuristic)."""
    out = []
    for s in strings_in(val):
        if natural(s):
            out.append(s)
    return out


def fun_features(val):
    feats = {
        'len': len(val),
        'dispatch': len(DISPATCH_RE.findall(val)),
        'cmps': len(CMP_RE.findall(val)),
        'slots': len(SLOT_RE.findall(val)),
        'lcg': len(LCG_RE.findall(val)),
        'instr': len(INSTR_RE.findall(val)),
        'apis': [m.decode('latin-1') for m in API_MARKERS if m in val],
        'rstrs': len(real_text_strings(val)),
        'sample_strings': [s.decode('latin-1', 'replace')[:40]
                           for s in real_text_strings(val)[:6]],
    }
    return feats


DECOMP_MARK = (b'Decompression Error', b'LPH!', b'LPH&', b'LPH@')


def classify_fun(val):
    """Classify a function-valued entry."""
    if (any(mk in val for mk in DECOMP_MARK[:1])
            or b'LPH!' in val[:4096] or b'LPH&' in val[:4096]
            or b'LPH@' in val[:4096]
            or b'= 4, 6, 64, 4, 14, 4, 16, 3, 3, 8, 8' in val[:4096]
            or b'4, 6, 64, 4, 14, 4, 16, 3, 3, 8, 8' in val[:256]):
        return 'VM_DECOMP', fun_features(val)
    f = fun_features(val)
    n_apis = len(f['apis'])
    # nested inner VM: opcode dispatch + instruction-array fetches
    # (interpreter protos); tolerates embedded string pools
    if (f['instr'] >= 8 and f['dispatch'] >= 40 and f['cmps'] >= 150) or (
            f['instr'] >= 400 and f['cmps'] >= 300):
        return 'NESTED_VM', f
    if f['instr'] >= 8 and f['rstrs'] <= 2 and n_apis <= 3:
        return 'NESTED_VM', f
    # LCG decoy / anti-tamper state machine: pure modular arithmetic
    if f['lcg'] >= 1 and n_apis == 0 and f['rstrs'] == 0:
        return 'DECOY', f
    # VM handler: dense binary dispatch, no real text
    if f['dispatch'] >= 6 and f['rstrs'] == 0 and n_apis == 0:
        return 'VM_HANDLER', f
    if f['dispatch'] >= 6 and f['cmps'] >= 8 and n_apis <= 1 and f['rstrs'] == 0:
        return 'VM_HANDLER', f
    # program closure: real APIs and/or real text strings
    spaced = [s for s in strings_in(val)
              if len(s) >= 10 and b' ' in s and natural(s)]
    if n_apis >= 2 or (n_apis >= 1 and f['rstrs'] >= 2 and spaced):
        return 'PROG', f
    if f['rstrs'] >= 3 and n_apis >= 1:
        return 'PROG', f
    # small helpers
    if f['len'] < 400 and f['dispatch'] == 0 and n_apis == 0:
        return 'SMALL', f
    if n_apis == 0 and f['rstrs'] == 0:
        return 'VM_HANDLER' if f['dispatch'] >= 3 else 'SMALL', f
    return 'AMBIG', f


# ---------------------------------------------------------------- parsing

BLOCK_OPEN = (b'function', b'if', b'do', b'repeat')
BLOCK_CLOSE = (b'end', b'until')
EXPR_IF_PREV_CHARS = b'=(,{'
EXPR_IF_PREV_WORDS = (b'return', b'and', b'or', b'not')


def scan15(body, i=0, start_depth=1, collect_commas=True):
    """Block-aware scanner with aggressive Luau if-expression cleanup.

    A separator comma requires bracket depth == start_depth AND block == 0
    (commas of multiple assignment inside function bodies sit at depth 1
    too, so paren depth alone over-splits; block tracking alone breaks on
    Luau if-expressions which have no `end`).

    If-expression handling: an `if` is an EXPRESSION (never opens a block)
    when preceded by '=(,{' or return/and/or/not, by the word `if`, or when
    it is the first token after `then`/`else` of another if-expression.
    Expression-ifs are pushed on a stack (with depth); the stack is
    AGGRESSIVELY popped (while top >= current depth) on `;`, `,`, `end`,
    `until`, `)` and `}` so stale entries can never re-arm the nested-if
    detector on later statement-ifs."""
    depth = start_depth
    block = 0
    commas = []
    ifexpr = []
    expect_expr = False
    last_sig = b''
    last_word = b''
    n = len(body)

    def pop_to(d):
        while ifexpr and ifexpr[-1] >= d:
            ifexpr.pop()

    while i < n:
        c = body[i:i+1]
        if c in (b'"', b"'"):
            try:
                i = skip_string(body, i)
            except ValueError:
                i += 1
            last_sig, last_word, expect_expr = b'"', b'', False
            continue
        if c == b'[' and i + 1 < n and (body[i+1:i+2] == b'[' or
                                        body[i+1:i+2] == b'='):
            if re.match(rb'\[(=*)\[', body[i:i+64]):
                i = skip_lbracket(body, i)
                last_sig, last_word, expect_expr = b']', b'', False
                continue
        if c == b'-' and body[i:i+2] == b'--':
            j = body.find(b'\n', i)
            if re.match(rb'--\[(=*)\[', body[i:i+8]):
                i = skip_lbracket(body, i + 2)
            else:
                i = (j + 1) if j >= 0 else n
            last_sig, last_word, expect_expr = b'\n', b'', False
            continue
        if (0x41 <= body[i] <= 0x5A) or (0x61 <= body[i] <= 0x7A) or body[i] == 0x5F:
            j = i
            while j < n and ((0x41 <= body[j] <= 0x5A) or (0x61 <= body[j] <= 0x7A)
                             or (0x30 <= body[j] <= 0x39) or body[j] == 0x5F):
                j += 1
            word = body[i:j]
            if word == b'if':
                expr_ctx = ((last_sig and last_sig in EXPR_IF_PREV_CHARS) or
                            last_word in EXPR_IF_PREV_WORDS or
                            last_word == b'if' or
                            expect_expr)
                if expr_ctx:
                    ifexpr.append(depth)
                else:
                    block += 1
            elif word in BLOCK_OPEN:
                block += 1
            elif word in BLOCK_CLOSE:
                block -= 1
                pop_to(depth)
            expect_expr = False
            last_sig, last_word = b'\0', word
            i = j
            continue
        if c in (b'(', b'{', b'['):
            depth += 1
        elif c in (b')', b'}', b']'):
            depth -= 1
            pop_to(depth)
        elif c == b',' and depth == start_depth and block == 0 and collect_commas:
            commas.append(i)
        if c in (b';', b','):
            pop_to(depth)
        if expect_expr and not c.isspace():
            if not (0x41 <= body[i] <= 0x5A or 0x61 <= body[i] <= 0x7A
                    or body[i] == 0x5F):
                expect_expr = False
        if not c.isspace():
            last_sig, last_word = c, b''
        if last_word in (b'then', b'else') and ifexpr:
            expect_expr = True
        i += 1
    return commas, i


def scan_flat(body, i=0, start_depth=1, collect_commas=True):
    """Paren-depth-only scanner (strings / long brackets / comments skipped).

    At bracket depth == start_depth inside a Lua table constructor, EVERY
    comma is an entry separator by grammar, so no block tracking is needed
    (and Luau if-expressions cannot break it)."""
    depth = start_depth
    commas = []
    n = len(body)
    while i < n:
        c = body[i:i+1]
        if c in (b'"', b"'"):
            try:
                i = skip_string(body, i)
            except ValueError:
                i += 1
            continue
        if c == b'[' and i + 1 < n and (body[i+1:i+2] == b'[' or
                                        body[i+1:i+2] == b'='):
            if re.match(rb'\[(=*)\[', body[i:i+64]):
                i = skip_lbracket(body, i)
                continue
        if c == b'-' and body[i:i+2] == b'--':
            j = body.find(b'\n', i)
            if re.match(rb'--\[(=*)\[', body[i:i+8]):
                i = skip_lbracket(body, i + 2)
            else:
                i = (j + 1) if j >= 0 else n
            continue
        if c in (b'(', b'{', b'['):
            depth += 1
        elif c in (b')', b'}', b']'):
            depth -= 1
        elif c == b',' and depth == start_depth and collect_commas:
            commas.append(i)
        i += 1
    return commas, i


def split_outer_table(b):
    """Split the outer setmetatable table into (kind,key,value) entries."""
    i = b.index(b'setmetatable(') + len('setmetatable(')
    if b[i:i+1] != b'{':
        raise ValueError('no outer table')
    body = b[i+1:]
    commas, endidx = scan15(body)
    spans, prev = [], 0
    for c in commas:
        spans.append(body[prev:c]); prev = c + 1
    spans.append(body[prev:endidx])
    entries = []
    for part in spans:
        part = part.strip()
        if not part:
            continue
        m = re.match(rb'\[(\d+)\]\s*=(.*)', part, re.S)
        if m:
            key, val = m.group(1).decode(), m.group(2).strip()
            kind = 'num'
        else:
            m2 = re.match(rb'([A-Za-z_][A-Za-z_0-9]*)\s*=(.*)', part, re.S)
            if m2:
                key, val = m2.group(1).decode(), m2.group(2).strip()
                kind = 'name'
            else:
                key, val = None, part
                kind = 'pos'
        entries.append({'kind': kind, 'key': key, 'val': val})
    return entries


def value_kind(val):
    if val.startswith(b'function'):
        return 'function'
    if re.match(rb'^-?\d+(\.\d+([eE][-+]?\d+)?)?$', val):
        return 'number'
    if val[:1] in (b'"', b"'"):
        return 'string'
    if re.match(rb'^\[=*\[', val):
        return 'longstring'
    if val[:1] == b'{':
        return 'table'
    if re.match(rb'^[A-Za-z_][A-Za-z_0-9]*(\.[A-Za-z_][A-Za-z_0-9]*)+$', val):
        return 'global'
    return 'other'


# ---------------------------------------------------------------- rewrite

def decode_strings_raw(raw):
    """Decode \\xNN / \\NNN / \\u{...} / \\z escapes in string literals."""
    def sub_one(m):
        s = m.group(0)
        body = s[1:-1]
        out = []
        i = 0
        while i < len(body):
            c = body[i]
            if c != '\\':
                out.append(c); i += 1; continue
            nxt = body[i+1] if i+1 < len(body) else ''
            if nxt == 'x':
                h = re.match(r'\\x([0-9A-Fa-f]{2})', body[i:])
                if h:
                    out.append(chr(int(h.group(1), 16))); i += h.end(); continue
            if nxt == 'u':
                h = re.match(r'\\u\{([0-9A-Fa-f]+)\}', body[i:])
                if h:
                    out.append(chr(int(h.group(1), 16))); i += h.end(); continue
            if nxt == 'z':
                i += 2
                while i < len(body) and body[i] in ' \t\r\n':
                    i += 1
                continue
            if nxt.isdigit():
                h = re.match(r'\\(\d{1,3})', body[i:])
                if h:
                    out.append(chr(int(h.group(1)))); i += h.end(); continue
            out.append(nxt if nxt else '\\')
            i += 2 if nxt else 1
        return "'" + ''.join(out).replace("\\", "\\\\").replace("'", "\\'") + "'"

    out, i, n = [], 0, len(raw)
    while i < n:
        c = raw[i]
        if c in ('"', "'"):
            j = i + 1
            while j < n:
                if raw[j] == '\\':
                    j += 2; continue
                if raw[j] == c:
                    j += 1; break
                j += 1
            seg = raw[i:j]
            try:
                seg.encode('latin-1').decode('ascii')
            except (UnicodeDecodeError, UnicodeEncodeError):
                out.append(seg); i = j; continue
            if '\\x' in seg or '\\u{' in seg or re.search(r'\\\d', seg) or '\\z' in seg:
                out.append(sub_one(re.match(r'.*', seg, re.S)))
            else:
                out.append(seg)
            i = j
            continue
        out.append(c)
        i += 1
    return ''.join(out)


def rename_token(code, mapping):
    out, i, n = [], 0, len(code)
    while i < n:
        c = code[i]
        if c in ('"', "'"):
            j = i + 1
            while j < n:
                if code[j] == '\\':
                    j += 2; continue
                if code[j] == c:
                    j += 1; break
                j += 1
            out.append(code[i:j]); i = j; continue
        if c.isalpha() or c == '_':
            j = i
            while j < n and (code[j].isalnum() or code[j] == '_'):
                j += 1
            out.append(mapping.get(code[i:j], code[i:j])); i = j; continue
        out.append(c); i += 1
    return ''.join(out)


def rename_closure(code):
    """Rename single-letter locals + params to readable names (broadened)."""
    taken = {'string', 'table', 'math', 'os', 'task', 'game', 'buffer',
             'bit32', 'coroutine', 'unpack', 'pcall', 'type', 'tostring',
             'select', 'next', 'rawget', 'workspace', 'Instance'}
    order, seen = [], set()
    for m in re.finditer(r'(?:local\s+|for\s+)([A-Za-z][A-Za-z0-9_]*)(?=[\s,;=)\]])',
                         code):
        w = m.group(1)
        if w in ('function', 'end', 'then', 'do', 'else', 'if', 'while',
                 'repeat', 'until', 'for', 'return', 'local', 'and', 'or',
                 'not', 'nil', 'true', 'false', 'in', 'break', 'continue'):
            continue
        if len(w) <= 2 and w not in seen:
            seen.add(w); order.append(w)
    for m in re.finditer(r'function\s*\(([^)]*)\)', code):
        for pm in re.finditer(r'(?<![\w.])([A-Za-z][A-Za-z0-9_]*)(?=[\s,)]|$)',
                              m.group(1)):
            w = pm.group(1)
            if len(w) <= 2 and w not in seen:
                seen.add(w); order.append(w)
    names = ['ctx', 'state', 'args', 'res', 'out', 'item', 'obj', 'part',
             'val', 'key', 'fn', 'acc', 'buf', 'idx', 'pos', 'tmp', 'cnt',
             'flag', 'tbl', 'spec', 'next', 'cur', 'prev', 'tmp2', 'cell',
             'tab', 'ent', 'dst', 'src', 'lim', 'gap', 'win', 'pin']
    mapping = {}
    ni = 0
    for w in order:
        if w in mapping:
            continue
        while ni < len(names) and names[ni] in taken:
            ni += 1
        if ni < len(names):
            mapping[w] = names[ni]; taken.add(names[ni]); ni += 1
        else:
            mapping[w] = f'var{len(mapping)+1}'
    return rename_token(code, mapping)



def dedup_params(code):
    """Collapse repeated short params in one header: obfuscators emit
    function(S,S,S,S,S,S,S) shadow-padding. Rename occurrences 1..n-1 to
    p2..pN positionally and KEEP the last occurrence's name, so body
    references (which bind to the last param) still resolve."""
    from collections import Counter as _C

    def fix_header(m):
        header, params = m.group(0), m.group(1)
        if not params.strip():
            return header
        names = [p.strip() for p in params.split(',')]
        cnt = _C(names)
        if not any(v > 1 and len(k) <= 2 for k, v in cnt.items()):
            return header
        seen = {}
        out_names = []
        for i, nm in enumerate(names):
            if len(nm) <= 2 and cnt[nm] > 1 and i < len(names) - 1:
                seen[nm] = seen.get(nm, 0) + 1
                out_names.append('p%d_%s' % (i + 1, nm))
            else:
                out_names.append(nm)
        return header.replace('(' + params + ')', '(' + ', '.join(out_names) + ')')

    return re.sub(r'function[\w.\s]*?\(([^()]{1,200})\)', fix_header, code)

def indent_body(code, pad='    '):
    """Minimal structural indentation (beautify.py refines whitespace)."""
    lines, buf = [], ''
    depth = 0
    for ch in code:
        buf += ch
    return pad + code if code else code


def devirt_chunk(chunk_path, outdir, stem=None):
    b = open(chunk_path, 'rb').read()
    stem = stem or os.path.basename(chunk_path).rsplit('.', 2)[0]
    os.makedirs(outdir, exist_ok=True)
    entries = split_outer_table(b)

    census = {'total': len(entries), 'numfun': 0, 'namefun': 0, 'vals': 0}
    classes = {}
    prog_entries = []
    for e in entries:
        vk = value_kind(e['val'])
        if vk == 'function':
            if e['kind'] == 'num':
                census['numfun'] += 1
            else:
                census['namefun'] += 1
            cls, feats = classify_fun(e['val'])
            e['class'] = cls
            e['features'] = feats
            classes[cls] = classes.get(cls, 0) + 1
            if cls == 'PROG':
                prog_entries.append(e)
        else:
            census['vals'] += 1
            e['class'] = 'VALUE_' + vk
            classes[e['class']] = classes.get(e['class'], 0) + 1

    manifest = {
        'sample': stem, 'chunk': chunk_path, 'chunk_bytes': len(b),
        'census': census, 'classes': classes,
        'entries': [{k: e.get(k) for k in ('kind', 'key', 'class',
                                           'features')}
                    for e in entries if e.get('class', '').startswith((
                        'PROG', 'NESTED_VM', 'DECOY', 'AMBIG'))],
        'value_entries': [{'kind': e['kind'], 'key': e['key'],
                           'value_kind': value_kind(e['val'])}
                          for e in entries if e['class'].startswith('VALUE')],
    }

    # ---- rewrite program closures
    parts = []
    parts.append('-- DEVIRTUALIZED PROGRAM (extracted from the Luraph v15.x VM chunk)')
    parts.append(f'-- sample: {stem}')
    dropped = census['namefun'] + (census['numfun'] - len(prog_entries))
    parts.append(f'-- source: chunk {len(b)}B = VM machinery/dropped {dropped} fun entries')
    parts.append(f'--         + {len(prog_entries)} program closures (kept below)')
    parts.append('-- VM slot tables (ctx[N]) resolve to the obfuscator runtime cells;')
    parts.append('-- identities documented in the sibling _manifest.json')
    parts.append('')
    for i, e in enumerate(prog_entries, 1):
        val = e['val'].decode('latin-1')
        m0 = re.match(r'^function\(([^)]*)\)', val)
        params = m0.group(1) if m0 else ''
        # dedup the header params too (obfuscator shadow-padding S,S,S,...)
        params = dedup_params('function(' + params + ')')[len('function('):-1]
        body = val[m0.end():-len('end')].strip() if (m0 and val.endswith('end')) else val
        cleaned = decode_strings_raw(body)
        cleaned = rename_closure(cleaned)
        cleaned = dedup_params(cleaned)
        role = ', '.join(e['features']['apis'][:4]) if e['features']['apis'] else 'program function'
        parts.append(f'-- program function {i}: slot [{e["key"]}] ({role})')
        parts.append(f'local function prog{i}({params})')
        parts.append('    ' + cleaned)
        parts.append('end')
        parts.append('')
    parts.append('return {' + ', '.join(f'prog{i}' for i in range(1, len(prog_entries) + 1)) + '}')
    text = '\n'.join(parts) + '\n'

    raw_path = os.path.join(outdir, f'{stem}_devirt_raw.lua')
    with open(raw_path, 'w', encoding='latin-1') as f:
        f.write(text)
    out_path = os.path.join(outdir, f'{stem}_devirt.lua')
    r = subprocess.run([sys.executable, os.path.join(REPO, 'scripts', 'beautify.py'),
                        raw_path, out_path], capture_output=True, timeout=600)
    if r.returncode != 0:
        sys.stderr.write('BEAUTIFY FAIL: ' + r.stderr.decode('latin-1')[:300])
        with open(out_path, 'w', encoding='latin-1') as f:
            f.write(text)

    # program-evidence strings: natural-text strings pooled across the whole
    # chunk (VM data pools carry the program's string constants)
    import collections
    pool = collections.Counter()
    for e in entries:
        for s in real_text_strings(e['val']):
            pool[s] += 1
    strpath = os.path.join(outdir, f'{stem}_strings.txt')
    with open(strpath, 'w', encoding='latin-1') as f:
        f.write(f'# program string pool extracted from {chunk_path}\n')
        f.write(f'# {len(pool)} unique natural-text strings\n')
        for s, cnt in pool.most_common():
            f.write(f'{cnt}\t{s.decode("latin-1", "replace")}\n')
    manifest['string_pool'] = strpath
    manifest['string_pool_unique'] = len(pool)

    with open(os.path.join(outdir, f'{stem}_manifest.json'), 'w') as f:
        json.dump(manifest, f, indent=1, default=str)
    return out_path, manifest


def analyze_chunk(chunk_path):
    b = open(chunk_path, 'rb').read()
    entries = split_outer_table(b)
    census = {'total': len(entries), 'numfun': 0, 'namefun': 0, 'vals': 0}
    classes = {}
    progs = []
    for e in entries:
        vk = value_kind(e['val'])
        if vk == 'function':
            if e['kind'] == 'num':
                census['numfun'] += 1
            else:
                census['namefun'] += 1
            cls, feats = classify_fun(e['val'])
            classes[cls] = classes.get(cls, 0) + 1
            if cls == 'PROG':
                progs.append((e['kind'], e['key'], feats['len'],
                              feats['apis'][:3], feats['sample_strings'][:2]))
        else:
            census['vals'] += 1
            classes['VALUE_' + vk] = classes.get('VALUE_' + vk, 0) + 1
    print(f"{chunk_path}: {len(b)}B")
    print(f"  census={census}")
    print(f"  classes={classes}")
    for p in progs:
        print(f"  PROG {p[0]}[{p[1]}] {p[2]}B apis={p[3]} str={p[4]}")


def main():
    cmd = sys.argv[1]
    if cmd == 'analyze':
        analyze_chunk(sys.argv[2])
    elif cmd == 'devirt':
        chunk, outdir = sys.argv[2], sys.argv[3]
        stem = sys.argv[4] if len(sys.argv) > 4 else None
        out_path, manifest = devirt_chunk(chunk, outdir, stem)
        # validation: syntax + strict rules
        ast = subprocess.run([os.path.join(REPO, 'bin', 'luau-ast'), out_path],
                             capture_output=True, timeout=120)
        syn = 'SYNTAX-OK' if ast.returncode == 0 else 'SYNTAX-FAIL: ' + \
            ast.stderr.decode('latin-1')[:200]
        aud = audit_file(out_path)
        print(f"DEVIRT {out_path}")
        print(f"  {syn}")
        print(f"  strict verdict: {aud.get('verdict')}")
        if not manifest['entries']:
            print("  WARNING: no program closures extracted (VM_PAYLOAD class)")
    else:
        raise SystemExit('usage: analyze|devirt')


if __name__ == '__main__':
    main()
