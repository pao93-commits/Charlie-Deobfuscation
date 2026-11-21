#!/usr/bin/env python3
"""verify_rules.py -- regex rule engine for deobfuscated Luau output.

Every delivered .luau must pass all FAIL-level rules. WARN-level rules are
reported but do not fail the gate (tuned so real decompilations stay clean).

Scanning model:
  1. The source is split into code vs string/comment spans by a bracket/quote
     state machine (Luau: '...' "..." [[...]] [=[...]=] plus -- comments).
  2. Rules in CODE_RULES run on the code-only text (strings removed).
     Rules in STRING_RULES run on the collected string bodies only.
     Rules in RAW_RULES run on the full raw text (encoding, BOM, CRLF).
  3. Structural invariants (function/if/do/end balance, repeat/until,
     bracket balance, duplicate params, trailing-underscore numerals) are
     computed on the code-only text.

A file PASSES iff: no FAIL rule trips, no comments outside strings, no
control/non-ASCII junk, structure balances, and it compiles (checked by the
caller, verify_final.py).
"""
import re

# ---------------------------------------------------------------------------
# rule tables: (rule_id, compiled_regex, severity, human message)
# flags: 0 = no flags, re.M for multiline, re.I for ignorecase
# ---------------------------------------------------------------------------

def _r(pat, flags=0):
    return re.compile(pat, flags)

FAIL = 'FAIL'
WARN = 'WARN'

# --- placeholders / unresolved markers (fail: never allowed in output) -----
PLACEHOLDER_RULES = [
    # tight lowercase angle placeholder <name>; lookarounds reject shift ops
    # (a<<b>>c) and comparison chains (x<y>z)
    ('PH_ANGLE',     _r(r'(?<![<\w])<[a-z_]\w*>(?![>\w])'),  FAIL, 'angle-bracket placeholder like <symbolic>/<function>'),
    ('PH_QMARKS',    _r(r'<\?>|<\?\?\?>|\?\?\?+'),           FAIL, 'literal ??? / <?> placeholder'),
    ('PH_OBJECT',    _r(r'\[object Object\]'),               FAIL, 'JS-style [object Object] leaked'),
    ('PH_UNRES',     _r(r'\bUnresolved\b|\bUNRESOLVED\b'),   FAIL, 'Unresolved marker'),
    ('PH_UNKNOWN',   _r(r'\bUNKNOWN_\w*'),                   FAIL, 'UNKNOWN_* marker (e.g. UNKNOWN_OP)'),
    ('PH_TODO',      _r(r'\bTODO\w*|\bFIXME\w*|\bHACK\b|\bXXX\w*|\bTBD\w*'), FAIL, 'TODO/FIXME/XXX/TBD marker'),
    ('PH_USCORES',   _r(r'_{4,}'),                           FAIL, '4+ underscore fill-in blank'),
    ('PH_IMPL',      _r(r'\bPLACE_?HOLDER\w*|\bNOT_IMPLEMENTED\w*|\bIMPLEMENT_?ME\w*|\bFILL_ME\w*|\bSTUB_ONLY\w*', re.I), FAIL, 'placeholder/stub wording'),
    ('PH_ELLIPSIS',  _r(r'\.\.\.\s*[;}]'),                   WARN, 'statement ends in ... (elided code)'),
    ('PH_NAME0',     _r(r'\b(?:name0|var0|slot0|temp0|local0)\b'), WARN, 'generic numbered temp name'),
]

# --- VM / obfuscator infrastructure leftovers (fail: not user code) --------
VM_ARTIFACT_RULES = [
    ('VM_LPH',       _r(r'\bLPH_(?:NO_LEAK|JIT|CRASH|ENC_STR|ANTI_TAMPER|RELISH|SKIP)\b'), FAIL, 'Luraph LPH_* macro leftover'),
    ('VM_LURAPH',    _r(r'\bluraph\b|\blura\b', re.I),       FAIL, 'obfuscator name in output'),
    ('VM_GLUE',      _r(r'\b(?:getfenv|setfenv)\s*\('),      FAIL, 'getfenv/setfenv (not in Luau; VM glue)'),
    ('VM_GOTO',      _r(r'\bgoto\b'),                        FAIL, 'goto (not in Luau)'),
    ('VM_DESUG',     _r(r'\b__(?:LURAPH|VM|DEO|OBF)[A-Z_]*\b'), FAIL, 'dunder VM marker'),
    ('VM_DISPATCH',  _r(r'\b(?:VM_INSTR|VM_OP|VM_HANDLER|VM_STATE|VM_PC|DEVIRT)\b'), FAIL, 'internal dispatcher naming leaked'),
    ('VM_OPCODE',    _r(r'\bopcode\w*\b', re.I),             WARN, 'opcode-typed identifier (VM smell)'),
    ('VM_INFRALIB',  _r(r'\b(?:bit32\.bxor|bit32\.band|bit32\.bor)\s*\(\s*0x[0-9a-fA-F]{8,}\s*,', re.I), WARN, 'wide bit32 mask op (crypto leftover)'),
    ('VM_HEXNUM',    _r(r'(?<![\w."\x27])0x[0-9a-fA-F]{9,}\b'), FAIL, 'very large bare hex number (machine word leftover)'),
    ('VM_HEXRUN',    _r(r'\b[0-9a-fA-F]{64,}\b'),            FAIL, '64+ hex char run outside string (payload blob)'),
    ('VM_CALLCC',    _r(r'\bcoroutine\.wrap\s*\(\s*function\s*\(\s*\)\s*while\s+true\s+do\s*end\s*\)'), WARN, 'spin-loop coroutine wrapper'),
]

# --- parser-trick leftovers (fail: standard parsers must not choke) --------
PARSER_TRICK_RULES = [
    ('PT_NUMUS',     _r(r'(?<![\w.])\d[\dxXbB_]*__\b'),      FAIL, 'numeral with trailing __ (anti-parser)'),
    ('PT_DUPPARAM',  'DUPPARAM',                             FAIL, 'duplicate parameter name in function header'),
    ('PT_SEMI',      _r(r';\s*;+'),                          WARN, 'doubled semicolons'),
    ('PT_LABEL',     _r(r'::\s*\w+\s*::'),                   FAIL, 'goto label (not Luau)'),
]

# --- structure invariants (computed specially, see check_structure) --------
# --- comment / encoding (raw text) ----------------------------------------
RAW_RULES = [
    ('RAW_BOM',      _r(r'\A\xef\xbb\xbf'),                  FAIL, 'UTF-8 BOM present'),
    ('RAW_CTRL',     _r(r'[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]'), FAIL, 'control character in file'),
    ('RAW_NONASCII', _r(r'[^\x00-\x7f]'),                    WARN, 'non-ASCII byte (should be \\x-escaped)'),
    ('RAW_CR',       _r(r'\r'),                              WARN, 'CR present (CRLF line endings)'),
    ('RAW_TABTAIL',  _r(r'[ \t]+\n'),                        WARN, 'trailing whitespace'),
    ('RAW_TRAILNL',  _r(r'\n{4,}'),                          WARN, '3+ consecutive blank lines'),
]

# --- string-content rules (run only inside string bodies) ------------------
STRING_RULES = [
    ('STR_ESCJUNK',  _r(r'\\x(?:00|01|02|03|04|05|06|07)(?:\\x[0-9a-fA-F]{2}){15,}'), WARN, 'long zero-byte escape run (packed data smell)'),
    ('STR_LONGHEX',  _r(r'(?<![\w.])[0-9a-fA-F]{64,}(?![\w.])'), WARN, '64+ hex chars inside a string (embedded blob)'),
]

# ---------------------------------------------------------------------------
# code/string splitter
# ---------------------------------------------------------------------------

class SplitResult:
    __slots__ = ('code', 'strings', 'comments')

    def __init__(self, code, strings, comments):
        self.code = code          # code-only text (strings -> blank, comments -> removed)
        self.strings = strings    # list of (line_no, string_body)
        self.comments = comments  # list of (line_no, comment_text)


def split_code(src):
    """Split Luau source into code / string / comment spans.

    Handles '...' and "..." with \\ escapes, [[...]] [=[...]=] long strings,
    -- line comments and --[[...]] / --[=[...]=] block comments. Quote state
    is tracked so a '--' inside a string is NOT a comment and vice versa.
    """
    n = len(src)
    i = 0
    line = 1
    code_parts = []
    strings = []
    comments = []
    # map from original index -> char for code rebuild
    out = []          # list of chars or '\n' placeholders for masked regions
    while i < n:
        c = src[i]
        if c == '\n':
            line += 1
            out.append('\n')
            i += 1
            continue
        # long bracket comment or string?
        m = re.match(r'--\[(=*)\[', src[i:i + 64])
        if m:
            eq = m.group(1)
            close = ']' + eq + ']'
            j = src.find(close, i + len(m.group(0)))
            if j == -1:
                comments.append((line, src[i:]))
                i = n
                break
            body = src[i:j + len(close)]
            comments.append((line, body))
            out.append(' ' * len(body))  # blank but keep column alignment
            line += body.count('\n')
            i = j + len(close)
            continue
        if src.startswith('--', i):
            j = src.find('\n', i)
            if j == -1:
                j = n
            body = src[i:j]
            comments.append((line, body))
            out.append(' ' * len(body))
            i = j
            continue
        # long bracket string [[...]] or [=[...]=]
        m = re.match(r'\[(=*)\[', src[i:i + 64])
        if m:
            eq = m.group(1)
            close = ']' + eq + ']'
            j = src.find(close, i + len(m.group(0)))
            if j == -1:
                # unterminated: treat rest as string
                body = src[i:]
                strings.append((line, body))
                out.append('\n' * body.count('\n'))
                break
            body = src[i:j + len(close)]
            inner = body[len(m.group(0)):-(len(close))]
            strings.append((line, inner))
            out.append('\n' * body.count('\n') if '\n' in body else ' ' * len(body))
            line += body.count('\n')
            i = j + len(close)
            continue
        # quoted string
        if c == '"' or c == "'":
            q = c
            j = i + 1
            slen = 1
            body_chars = []
            while j < n:
                d = src[j]
                if d == '\\' and j + 1 < n:
                    body_chars.append(src[j:j + 2])
                    j += 2
                    slen += 2
                    continue
                if d == '\n':
                    break
                slen += 1
                body_chars.append(d)
                j += 1
                if d == q:
                    break
            body = ''.join(body_chars)
            strings.append((line, body))
            out.append(' ' * slen)
            i = j
            continue
        out.append(c)
        i += 1
    code = ''.join(out)
    # comments were blanked with spaces; rebuild code without them is not
    # needed since they are already blanked -- but we keep them listed so the
    # caller can fail on comment presence.
    return SplitResult(code, strings, comments)


# ---------------------------------------------------------------------------
# special structural checks
# ---------------------------------------------------------------------------

WORD_RE = _r(r'[A-Za-z_][A-Za-z0-9_]*')


def strip_ws(code):
    # collapse whitespace runs to single space so word regexes see tokens
    return re.sub(r'\s+', ' ', code)


def check_structure(code):
    """Return list of (rule_id, detail) structural violations on code-only text."""
    issues = []
    txt = code
    # mask identifiers adjacent to keywords? no: use word boundaries directly.
    counts = {}
    for kw in ('function', 'if', 'do', 'end', 'repeat', 'until', 'then', 'while', 'for', 'elseif'):
        counts[kw] = len(_r(r'\b' + kw + r'\b').findall(txt))
    # invariant: end == function + if + do   (elseif adds then but no end;
    # for/while consume one do each which is counted in `do`)
    lhs = counts['end']
    rhs = counts['function'] + counts['if'] + counts['do']
    if lhs != rhs:
        issues.append(('ST_BALANCE', f"end={lhs} vs function+if+do={rhs} (function={counts['function']} if={counts['if']} do={counts['do']} then={counts['then']} elseif={counts['elseif']})"))
    if counts['repeat'] != counts['until']:
        issues.append(('ST_REPEAT', f"repeat={counts['repeat']} vs until={counts['until']}"))
    # bracket balance outside strings
    for open_c, close_c, rid in (('(', ')', 'ST_PAREN'), ('{', '}', 'ST_BRACE'), ('[', ']', 'ST_BRACKET')):
        o = txt.count(open_c)
        c = txt.count(close_c)
        if o != c:
            issues.append((rid, f"'{open_c}'={o} vs '{close_c}'={c}"))
    # duplicate params: find function headers and check
    for m in _r(r'\bfunction\b[^(\n]*\(([^)]*)\)').finditer(code):
        params = m.group(1)
        names = []
        depth = 0
        cur = []
        # split top-level commas (handles nested parens in default-less lists, rare)
        for ch in params:
            if ch == '(':
                depth += 1
            elif ch == ')':
                depth -= 1
            if ch == ',' and depth == 0:
                names.append(''.join(cur).strip())
                cur = []
            else:
                cur.append(ch)
        names.append(''.join(cur).strip())
        seen = {}
        for nm in names:
            nm = nm.split('<')[0].strip()
            if WORD_RE.fullmatch(nm):
                seen[nm] = seen.get(nm, 0) + 1
        dups = [k for k, v in seen.items() if v > 1]
        if dups:
            issues.append(('PT_DUPPARAM', f"duplicate parameter(s) {dups} in 'function({params})'"))
    return issues


# ---------------------------------------------------------------------------
# main entry
# ---------------------------------------------------------------------------

def verify_text(src):
    """Run all rules over one source text.

    Returns (failed, warns) where each is a list of (rule_id, detail).
    """
    failed = []
    warns = []
    split = split_code(src)

    if split.comments:
        sample = split.comments[0][1][:60]
        failed.append(('COMMENT', f"{len(split.comments)} comment span(s), first at line {split.comments[0][0]}: {sample!r}"))

    code = split.code

    for rid, rx, sev, msg in PLACEHOLDER_RULES:
        hits = rx.findall(code)
        if hits:
            (failed if sev == FAIL else warns).append((rid, f"{len(hits)} hit(s): {[str(h)[:40] for h in hits[:3]]} -- {msg}"))

    for rid, rx, sev, msg in VM_ARTIFACT_RULES:
        hits = rx.findall(code)
        if hits:
            (failed if sev == FAIL else warns).append((rid, f"{len(hits)} hit(s): {[str(h)[:40] for h in hits[:3]]} -- {msg}"))

    for rid, rx, sev, msg in PARSER_TRICK_RULES:
        if rid == 'PT_DUPPARAM':
            continue  # handled in check_structure
        hits = rx.findall(code)
        if hits:
            (failed if sev == FAIL else warns).append((rid, f"{len(hits)} hit(s): {[str(h)[:40] for h in hits[:3]]} -- {msg}"))

    for rid, rx, sev, msg in RAW_RULES:
        hits = rx.findall(src)
        if hits:
            (failed if sev == FAIL else warns).append((rid, f"{len(hits)} hit(s) -- {msg}"))

    for ln, body in split.strings:
        for rid, rx, sev, msg in STRING_RULES:
            hits = rx.findall(body)
            if hits:
                (failed if sev == FAIL else warns).append((rid, f"line {ln}: {len(hits)} hit(s) -- {msg}"))

    issues = check_structure(code)
    for rid, detail in issues:
        if rid == 'PT_DUPPARAM':
            failed.append((rid, detail))
        else:
            failed.append((rid, detail))

    # patterned-output smell: >60% identical lines => anti-tamper pattern
    lines = [l.strip() for l in code.split('\n') if l.strip()]
    if len(lines) >= 20:
        from collections import Counter
        cnt = Counter(lines)
        top, topn = cnt.most_common(1)[0]
        if topn / len(lines) > 0.6:
            warns.append(('PAT_REPEAT', f"line pattern: {topn}/{len(lines)} lines identical ({top[:40]!r})"))

    return failed, warns


def verify_file(path):
    src = open(path, encoding='latin1').read()
    failed, warns = verify_text(src)
    return failed, warns


if __name__ == '__main__':
    import sys
    bad = 0
    for p in sys.argv[1:]:
        f, w = verify_file(p)
        tag = 'PASS' if not f else 'FAIL'
        if f:
            bad += 1
        print(f'{p}: {tag} ({len(f)} fail, {len(w)} warn)')
        for rid, d in f:
            print(f'   FAIL {rid}: {d[:160]}')
        for rid, d in w:
            print(f'   warn {rid}: {d[:160]}')
    sys.exit(1 if bad else 0)
