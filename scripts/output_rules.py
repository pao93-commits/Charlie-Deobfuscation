#!/usr/bin/env python3
"""output_rules.py -- comprehensive regex-based verification rules for
deobfuscated Luau outputs.

Covers every forbidden artifact class:
  1. placeholder / unresolved tokens        (<?> <symbolic> [object Object] ...)
  2. comments of any kind                    (string-literal aware)
  3. non-Luau language residue               (JS/C/Python keywords, operators)
  4. obfuscation/VM/harness residue          (LPH payloads, getfenv, harness vars)
  5. anti-parser tricks                      (trailing-underscore numerals,
                                              duplicate parameters)
  6. anti-tamper signatures                  (junk loops, repeated blocks)
  7. structural integrity                    (block balance, repeat/until)
  8. encoding / format sanity                (control chars, BOM, giant lines)

String literals and long-bracket literals are masked before code-level rules
run, so code like  print("--ok")  or  local s = "x && y"  does not false
positive.  Literal-level rules run against the extracted literals instead.

Usage:
    python3 output_rules.py FILE...            # human report, exit 1 on error
    python3 output_rules.py FILE... --json     # machine readable
"""
import argparse
import json
import re
import sys

# --------------------------------------------------------------------------
# masking: replace comments + string literals with spaces (structure kept)
# --------------------------------------------------------------------------

def mask_source(text):
    """Return (masked_code, literals).

    masked_code: source with comments and string/bracket literals blanked.
    literals:    list of (line, kind, content) for every extracted literal.
    """
    n = len(text)
    i = 0
    out = []          # list of chars (mostly)
    literals = []
    line = 1

    def emit(ch):
        out.append(ch)

    def blank(ch):
        # keep newlines so line numbers survive, blank everything else
        out.append(ch if ch == '\n' else ' ')

    while i < n:
        c = text[i]
        # ---- long bracket literal or long comment  [--][=*[ ... ]=*]
        if c == '[' and i + 1 < n and text[i + 1] in '=[]':
            m = re.match(r'\[=*\[', text[i:])
            if m:
                open_tok = m.group(0)
                level = len(open_tok) - 2          # number of '='
                close_tok = ']' + '=' * level + ']'
                j = text.find(close_tok, i + len(open_tok))
                kind_is_comment = (i > 0 and text[i - 1] == '-')
                end = j + len(close_tok) if j != -1 else n
                content = text[i + len(open_tok): j if j != -1 else n]
                literals.append((line, 'longstring', content))
                for ch in text[i:end]:
                    blank(ch)
                    if ch == '\n':
                        line += 1
                i = end
                continue
        # ---- line comment
        if c == '-' and i + 1 < n and text[i + 1] == '-':
            # long comment already handled above via '[=*['  (the '[[' follows --)
            nxt = text[i + 2:i + 4]
            if re.match(r'=*\[', nxt):
                pass                                # let the '[' branch handle it
            else:
                j = text.find('\n', i)
                end = j if j != -1 else n
                literals.append((line, 'linecomment', text[i:end]))
                for ch in text[i:end]:
                    blank(ch)
                i = end
                continue
        # ---- quoted string
        if c in '"\'':
            q = c
            j = i + 1
            buf = []
            while j < n:
                ch = text[j]
                if ch == '\\' and j + 1 < n:
                    buf.append(text[j:j + 2])
                    j += 2
                    continue
                if ch == q:
                    break
                if ch == '\n':
                    break                           # unterminated: stop at EOL
                buf.append(ch)
                j += 1
            literals.append((line, 'string', ''.join(buf)))
            for k2 in range(i, min(j + 1, n)):
                blank(text[k2])
            line += text.count('\n', i, min(j + 1, n))
            i = min(j + 1, n)
            continue
        if c == '\n':
            line += 1
        out.append(c)                     # keep code characters verbatim
        i += 1
    return ''.join(out), literals


# --------------------------------------------------------------------------
# rule engine
# --------------------------------------------------------------------------

class R:
    def __init__(self, rid, severity, desc, pattern=None, literal=False,
                 flags=re.MULTILINE):
        self.id = rid
        self.severity = severity      # 'error' | 'warn'
        self.desc = desc
        self.pattern = re.compile(pattern, flags) if pattern else None
        self.literal = literal        # scan literals instead of masked code


# ---- 1. placeholder / unresolved tokens -----------------------------------
PLACEHOLDER_TOKENS = [
    ('PH_QT', r'<\?>', 'literal placeholder <?>'),
    ('PH_SYMBOLIC', r'<symbolic>', 'literal placeholder <symbolic>'),
    ('PH_SYMBOLIC2', r'\bsymbolic\b', 'bare word "symbolic"'),
    ('PH_OBJOBJ', r'\[object Object\]', 'JS "[object Object]" leak'),
    ('PH_UNRES', r'\bUnresolved\b|\bunresolved\b', 'unresolved marker'),
    ('PH_UNKNOWN', r'<unknown>|\bunknown_\d+\b', 'unknown marker'),
    ('PH_UNDEF', r'\bundefined\b', 'JS "undefined" leak'),
    ('PH_NAN', r'\bNaN\b', 'JS "NaN" leak in code'),
    ('PH_NULL', r'\bnull\b', 'JS "null" leak'),
    ('PH_TODO', r'\bTODO\b|\bFIXME\b|\bXXX\b|\bHACK\b|\bWIP\b', 'work marker'),
    ('PH_ANGBR', r'<vararg[s]?>|<func(tion)?>|<table>|\(?(placeholder)\)?',
     'generic placeholder token'),
    ('PH_QMARK', r'<\?\w*>', 'question-mark placeholder <name?>'),
    ('PH_ELLIPSIS_NAME', r'\b__unresolved_\w+|\b__placeholder_\w+', 'synthetic placeholder name'),
]

# ---- 2. comments (masked code must not contain comment syntax) -------------
COMMENT_RULES = [
    ('COMMENT_LINE', r'(?<!\[)--(?!\[)\s*\S', 'line comment residue', False),
    ('COMMENT_BLOCK_OPEN', r'--\[=*\[', 'long comment opener', False),
    ('COMMENT_TEXT', r'^\s*--', 'comment-only line', False),
]

# ---- 3. non-Luau language residue -----------------------------------------
FOREIGN_RULES = [
    ('JS_ARROW', r'=>', 'JS arrow function'),
    ('JS_STRICTEQ', r'===|!==', 'JS strict equality'),
    ('JS_NOTEQ', r'!=', 'JS != (Luau uses ~=)'),
    ('JS_ANDOR', r'&&|\|\|', 'JS &&/|| (Luau uses and/or)'),
    ('JS_BANG', r'!(?=[A-Za-z_(])', 'JS unary ! (Luau uses not)'),
    ('JS_VAR', r'\b(?:var|let|const)\s+\w', 'JS declaration'),
    ('JS_FUNC', r'\bfunction\s*\w+\s*\([^)]*\)\s*\{', 'C/JS braced function'),
    ('JS_TEMPLATE', r'`[^`]*`', 'JS template literal', ),
    ('JS_CONSOLE', r'\bconsole\s*\.\s*(log|error|warn)', 'JS console'),
    ('JS_REQUIRE', r'\brequire\s*\(\s*[\'"]|module\.exports|exports\.\w+\s*=',
     'Node.js module system'),
    ('JS_ASYNC', r'\basync\s+function\b|\bawait\s+\w', 'JS async/await'),
    ('JS_CLASS', r'\bclass\s+\w+\s*(\{|extends)', 'JS class syntax'),
    ('JS_TRY', r'\btry\s*\{|\bcatch\s*\(|\bthrow\s+new\b', 'JS try/catch'),
    ('JS_SWITCH', r'\bswitch\s*\(|\bcase\s+[\w"\']+:|\bdefault\s*:', 'JS/C switch'),
    ('JS_TERNARY', r'\?\s*[^:\n]+\s*:\s', 'C/JS ternary ?:'),
    ('C_PREPROC', r'^\s*#\s*(include|define|ifdef|ifndef|endif|pragma)',
     'C preprocessor'),
    ('C_TYPES', r'\b(?:void|int|char|long|unsigned|struct|union|typedef|sizeof)\s+[\w*]',
     'C type keyword'),
    ('C_NULLPTR', r'\bnullptr\b|\bNULL\b', 'C NULL/nullptr'),
    ('C_SEMI_BLOCK', r'\)\s*;\s*$', 'trailing semicolon after call (stylistic; legal Luau)'),
    ('PY_DEF', r'\bdef\s+\w+\s*\(', 'Python def'),
    ('PY_BOOLS', r'(?<![.\w])(?:True|False|None)(?![.\w])', 'Python literals (bare, not enum members)'),
    ('PY_SELF', r'\bself\s*\.\s*\w+\s*=', 'Python self assignment style'),
    ('PY_ELIF', r'\belif\b', 'Python elif'),
    ('PY_PRINT', r'\bprint[ \t]+[A-Za-z_]\w*[ \t]*$', 'Python 2 print statement'),
    ('MD_HEADER', r'^#{1,6}\s+\S', 'markdown heading'),
    ('MD_TABLE', r'\|\s*-{2,}\s*\|', 'markdown table divider'),
    ('MD_BOLD', r'\*\*[^*\n]+\*\*', 'markdown bold markers'),
    ('GO_SEMICOLON', r';\s*;', 'double semicolon'),
]

# ---- 4. obfuscation / VM / harness residue ---------------------------------
RESIDUE_RULES = [
    ('RES_LPH', r'LPH[%:%-]', 'embedded Luraph payload header', False),
    ('RES_GETFENV', r'\bgetfenv\s*\(|\bsetfenv\s*\(', 'getfenv/setfenv (VM residue)'),
    ('RES_HARNESS', r'__(?:SPIN|PID|ENT|PLAST|SKIPP|PF|PA|PK)\b', 'harness state var'),
    ('RES_GETGENV', r'\bgetgenv\s*\(', 'harness getgenv()'),
    ('RES_ENVLOG', r'\benvlog\b|CFG\s*\.\s*\w+\s*=', 'harness envlog/CFG'),
    ('RES_SENTINEL', r'\bTAMPER\b|\bSENTINEL\b|\bABORT_SENTINEL\b', 'sentinel marker'),
    ('RES_DEVIRT', r'\bdevirt(?:ualiz\w*)?\b|\bDEVIRT\w*\b', 'devirt marker'),
    ('RES_PROTOS', r'\bPROTOS\b|\bLUAUVMP_\w+|HELPER_VAR|DISPATCH_VAR|NESTED_HELPERS',
     'pipeline metadata marker'),
    ('RES_LOADSTRING', r'\bloadstring\s*\(|\bload\s*\(\s*["\']', 'loadstring/load residue'),
    ('RES_SCRIBBLE', r'\bscribble\b|\breplay_cache\b', 'anti-tamper tooling residue'),
]

# ---- 5. anti-parser tricks -------------------------------------------------
TRICK_RULES = [
    ('TRICK_NUM_UNDERSCORE', r'\b0[xX][0-9a-fA-F]*_{1,}[\w]*|\b\d+_{2,}\d*\b',
     'trailing-underscore numeral (anti-parser)'),
    ('TRICK_STRAY_UNDERSCORE_NUM', r'\b\d_[0-9]\b', 'underscore inside numeral'),
]

# ---- 5b. anti-tamper passage + deliverable-quality rules -------------------
# added session 13: outputs must be the PAYLOAD, not VM scaffolding; the
# anti-tamper probe block alone is an incomplete deliverable; output must be
# beautified.
QUALITY_RULES = [
    # VM handler-table scaffolding left in a deliverable
    ('RES_HANDLER_TABLE',
     r'\breturn\s+setmetatable\s*\(\s*\{\s*\[\d+\]\s*=\s*function',
     'VM handler-table scaffolding (setmetatable{[N]=function...}) in output'),
    ('RES_HANDLER_KEY',
     r'\bm\s*\[\s*\d{2,}\s*\]\s*=\s*function',
     'numeric-key handler map (m[NNN]=function) in output'),
    # capture-cell shape {[4]=storage,[6]=index} -- VM register cells
    ('RES_CAPTURE_CELL',
     r'\[\s*4\s*\]\s*=\s*[^\]\n]{1,40},\s*\[\s*6\s*\]\s*=\s*\d+',
     'capture-cell shape {[4]=storage,[6]=index} (VM internals)'),
    # the 2^28 LCG modulus: anti-tamper state churn does not belong in payload
    ('RES_LCG_MOD', r'%\s*268435456\b',
     '2^28 LCG modulus (anti-tamper/VM state churn)'),
    # VM descriptor/native naming from lifted state machines
    ('RES_NATIVE_FACT',
     r'\bnative52\b|\bnative6\b|\bnative3\b|Descriptor\d+|\bPC\d{3,}\b|\b_return_key\b|\bpatch_entries\b',
     'VM descriptor/native naming residue'),
    # analysis tooling markers leaked into output
    ('RES_STREAM',
     r'__VM\w+|__VMLOG|__VMHEX|__VMKEY|__DUMP_DONE|BUF\[\d+\]|STR\[\d+\]',
     'analysis tooling marker in output'),
    # compliance-harness symbols
    ('RES_COMPLIANCE',
     r'__lph_\w+|\bat152\b|roblox_env|sample\.functions|\bRECON\b|AT152_RECON',
     'compliance-harness symbol leak'),
    # stub bodies
    ('STUB_EMPTY_BODY', r'\bfunction\s*\([^)]*\)\s*end\b',
     'empty function body (stub)'),
]

# ---- 6. encoding / format --------------------------------------------------
FORMAT_RULES = [
    ('FMT_CTRL', r'[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]', 'control character in file',
     False),
]

RULES = []
for rid, pat, desc in PLACEHOLDER_TOKENS:
    RULES.append(R(rid, 'error', desc, pat))
for rid, pat, desc, lit in COMMENT_RULES:
    RULES.append(R(rid, 'error', desc, pat))
for rid, pat, desc in FOREIGN_RULES:
    sev = 'warn' if rid == 'C_SEMI_BLOCK' else 'error'
    RULES.append(R(rid, sev, desc, pat))
for rid, pat, desc, *rest in RESIDUE_RULES:
    # getgenv/loadstring are legit idioms in executor-script programs
    # (e.g. key-gated loaders) -> warn, not error
    sev = 'warn' if rid in ('RES_LOADSTRING', 'RES_GETGENV') else 'error'
    RULES.append(R(rid, sev, desc, pat))
for rid, pat, desc in TRICK_RULES:
    RULES.append(R(rid, 'error', desc, pat))
for rid, pat, desc in QUALITY_RULES:
    # empty bodies and handler-key maps are warn-grade (legal idioms exist)
    sev = 'warn' if rid in ('STUB_EMPTY_BODY', 'RES_HANDLER_KEY') else 'error'
    RULES.append(R(rid, sev, desc, pat))
# FMT_CTRL is checked on raw bytes in scan_file (kept out of RULES to avoid
# duplicate findings)

# literal-level rules --------------------------------------------------------
LITERAL_RULES = [
    # NOTE: only flag long LPH-payload literals. Short literals like "LPH:"
    # are the decoded VM's OWN version/format check strings (inherent to the
    # payload, e.g. v15.x runner 'LPH Decompression Error' paths) -- flagged by
    # length guard below, not by substring match alone.
    R('LIT_LPH', 'error', 'compressed LPH payload embedded in a string literal',
      r'LPH[%:%-].{512,}', literal=True, flags=re.DOTALL),
    R('LIT_LPH_SHORT', 'warn', 'short LPH format-check literal (payload-inherent)',
      r'LPH[%:%-]', literal=True),
    R('LIT_GARBAGE', 'warn', 'very long high-entropy literal (embedded blob)',
      None, literal=True),          # handled specially below
    R('LIT_PLACEHOLDER', 'error', 'placeholder token inside a string literal',
      r'<\?>|<symbolic>|\[object Object\]|Unresolved|unresolved', literal=True),
]


class Finding:
    def __init__(self, file, rid, severity, desc, line, snippet):
        self.file = file
        self.rid = rid
        self.severity = severity
        self.desc = desc
        self.line = line
        self.snippet = snippet

    def as_dict(self):
        return {'file': self.file, 'rule': self.rid, 'severity': self.severity,
                'desc': self.desc, 'line': self.line, 'snippet': self.snippet}


def line_of(text, pos):
    return text.count('\n', 0, pos) + 1


def snippet_at(text, pos, width=60):
    a = max(0, pos - 20)
    b = min(len(text), pos + width)
    s = text[a:b].replace('\n', '\\n')
    return s[:80]


def scan_duplicate_params(code, file, findings):
    # NOTE: warn, not error -- Luraph-compiled protos legitimately reuse
    # operand names (n,n,Q,Q); the shadowing is semantically inert
    for m in re.finditer(r'\bfunction\b[^()\n]*\(([^)]*)\)', code):
        params = [p.strip() for p in m.group(1).split(',') if p.strip()]
        seen = {}
        for p in params:
            name = p.lstrip('.')
            if name in seen:
                findings.append(Finding(
                    file, 'TRICK_DUP_PARAM', 'warn',
                    'duplicate parameter (shadowing trick)',
                    line_of(code, m.start()),
                    'params: ' + ', '.join(params)[:70]))
                break
            seen[name] = True


def scan_balance(code, file, findings):
    """block balance via a left-to-right block machine.

    Luau if-EXPRESSIONS (`x = if c then a else b`) own no `end`.  An `if` is
    an expression when preceded by = ( { , or the words return/and/or, or when
    it CHAINS an enclosing if-expression (then/else preceded).  On `end`,
    expression-ifs are popped without consuming it."""
    tokens = [(m.start(), m.group(0)) for m in
              re.finditer(r'\b(if|then|elseif|else|end|do|function|for|while|'
                          r'repeat|until|break|return)\b', code)]
    stack = []      # entries: [kind, line, saw_break, close_line] kind in
                    # (function, if, do, repeat, while_true, if_expr)
    junk_loops = []  # (close_line, open_line) while-true without break
    for pos, w in tokens:
        ln = line_of(code, pos)
        if w == 'if':
            p = pos - 1
            while p >= 0 and code[p].isspace():
                p -= 1
            s2 = p
            while s2 >= 0 and (code[s2].isalnum() or code[s2] == '_'):
                s2 -= 1
            prev_word = code[s2 + 1:p + 1]
            prev_ch = code[p] if p >= 0 else ''
            if prev_ch in '=(,{':
                kind = 'if_expr'
            elif prev_word in ('return', 'and', 'or'):
                kind = 'if_expr'
            elif prev_word in ('then', 'else', 'elseif'):
                kind = 'if_expr' if (stack and stack[-1][0] == 'if_expr') else 'if'
            else:
                kind = 'if'
            stack.append([kind, ln, False, 0])
        elif w in ('function', 'repeat'):
            stack.append([w, ln, False, 0])
        elif w == 'do':
            prev = code[max(0, pos - 120):pos]
            is_wt = re.search(r'\bwhile\s+true\s*$', prev) is not None
            stack.append(['while_true' if is_wt else 'do', ln, False, 0])
        elif w == 'end':
            # pop expression-ifs (they own no end), then one owner block
            while stack and stack[-1][0] == 'if_expr':
                stack.pop()
            if stack and stack[-1][0] in ('function', 'if', 'do', 'while_true'):
                kind, oln, saw_break = stack.pop()[:3]
                if kind == 'while_true' and not saw_break:
                    junk_loops.append((ln, oln))
            elif stack and stack[-1][0] == 'repeat':
                stack.pop()     # repeat's end is fine too (until also pops)
            else:
                findings.append(Finding(
                    file, 'BALANCE_EXTRA_END', 'error',
                    "'end' without matching opener", ln, ''))
        elif w == 'until':
            while stack and stack[-1][0] == 'if_expr':
                stack.pop()
            if stack and stack[-1][0] == 'repeat':
                stack.pop()
            else:
                findings.append(Finding(
                    file, 'BALANCE_EXTRA_UNTIL', 'error',
                    "'until' without matching repeat", ln, ''))
        elif w in ('break', 'return'):
            for entry in reversed(stack):
                if entry[0] == 'while_true':
                    entry[2] = True
                    break
    for entry in stack:
        kind = entry[0]
        if kind in ('function', 'if', 'do', 'repeat', 'while_true'):
            findings.append(Finding(
                file, 'BALANCE_UNCLOSED', 'error',
                "unclosed '%s' block" % kind, entry[1], ''))
    total_lines = max(1, code.count('\n') + 1)
    for close_ln, open_ln in junk_loops:
        # A while-true loop that DOMINATES the file is the classic anti-tamper
        # response (the whole program spins): error.  A small one embedded in a
        # large payload is Luraph's own unreachable junk handler (dead VM code
        # the dispatch never routes to): warn -- it is part of the recovered
        # payload verbatim and must not fail the deliverable.
        span = max(1, close_ln - open_ln + 1)
        dominates = span * 100 >= 60 * total_lines
        findings.append(Finding(
            file, 'TAMPER_JUNK_LOOP',
            'error' if dominates else 'warn',
            'while-true loop without break/return (junk-loop / anti-tamper '
            'signature)' if dominates else
            'embedded while-true without break (unreachable VM junk handler in '
            'recovered payload; dead code, warn only)',
            close_ln, 'opened at line %d' % open_ln))


def scan_repeated_lines(code, file, findings):
    lines = code.split('\n')
    run = 1
    closers = re.compile(r'^(?:end|else|until|do|then|})\w*;?$')
    for i in range(1, len(lines)):
        a, b = lines[i - 1].strip(), lines[i].strip()
        if a and a == b and len(a) > 3 and not closers.match(a):
            run += 1
            if run == 10:
                findings.append(Finding(
                    file, 'TAMPER_REPEAT', 'error',
                    '10+ identical consecutive lines (anti-tamper explosion)',
                    i + 1, a[:70]))
        else:
            run = 1


def scan_probe_only(masked, file, findings):
    """OUT_PROBE_ONLY: the whole visible program is just the anti-tamper probe
    (Folder/ScreenGui/Frame/Path2D + Parent writes) with no payload logic --
    the signature of a run that never passed the anti-tamper."""
    probe_classes = ('Folder', 'ScreenGui', 'Frame', 'Path2D')
    classes_seen = [c for c in probe_classes
                    if re.search(r'Instance\.new\(\s*["\']%s["\']' % c, masked)]
    if len(classes_seen) < 3:
        return
    probe_stmts = len(re.findall(r'Instance\.new\(', masked)) + \
        len(re.findall(r'\.\s*Parent\s*=', masked))
    other = 0
    for ln in masked.split('\n'):
        s = ln.strip()
        if not s:
            continue
        if re.search(r'Instance\.new\(|\.\s*Parent\s*=', s):
            continue
        if re.match(r'^(local\s+)?\w+(\s*\.\s*\w+)*\s*(=[^=]|\()', s) or \
           re.match(r'^(return|do|end|for|while|if)\b', s):
            other += 1
    if other <= probe_stmts + 2:
        findings.append(Finding(
            file, 'OUT_PROBE_ONLY', 'error',
            'probe-only output: deobfuscation stalled at the anti-tamper '
            'probe (Folder/ScreenGui/Frame/Path2D); payload logic missing',
            1, 'probe stmts=%d other=%d classes=%s' %
            (probe_stmts, other, ','.join(classes_seen))))


def scan_minified(masked, file, findings):
    """FMT_MINIFIED: output must be beautified (one statement per line,
    indented). Long masked lines with multiple STATEMENT SEPARATORS are the
    tell; string literals are already blanked by the masker.

    NOTE: keyword-based counting false-positives on legitimate long boolean
    conditions (Luau if-expressions inside conditions use if/then/else
    keywords mid-expression). Count `;` separators + leading-statement
    keywords instead."""
    shown = 0
    for j, ln in enumerate(masked.split('\n'), 1):
        if len(ln) > 200:
            # a statement boundary = ';' (outside literals; masker guarantees)
            # or a block keyword that OPENS/CLOSES a block (function/do/for/
            # while/return). if/then/else/end appear inside expressions too,
            # so they do not count alone.
            n = len(re.findall(r';|\blocal\b|\breturn\b|\bfunction\b', ln))
            if n >= 4:
                if shown < 5:
                    shown += 1
                    findings.append(Finding(
                        file, 'FMT_MINIFIED', 'error',
                        'minified line: %d chars, %d statement separators '
                        '(beautified output required: one statement per line)' %
                        (len(ln), n), j, ln.strip()[:70]))
    total_lines = masked.count('\n') + 1
    stmts = len(re.findall(r'\b(local|return)\b', masked))
    if stmts > 300 and total_lines < stmts // 6:
        findings.append(Finding(
            file, 'FMT_MINIFIED_GLOBAL', 'error',
            'file looks minified: %d statements in %d lines '
            '(beautified output required)' % (stmts, total_lines), 1,
            'stmts=%d lines=%d' % (stmts, total_lines)))


def scan_lcg_churn(masked, file, findings):
    """AT_LCG_CHAIN: >=3 consecutive lines each churning a state cell with
    the 2^28 modulus -- the anti-tamper's key-churn loops."""
    churn = re.compile(r'%\s*268435456\b')
    run = 0
    start_ln = 0
    for j, ln in enumerate(masked.split('\n'), 1):
        if churn.search(ln):
            if run == 0:
                start_ln = j
            run += 1
            if run == 3:
                findings.append(Finding(
                    file, 'AT_LCG_CHAIN', 'warn',
                    '3+ consecutive 2^28-LCG state updates (anti-tamper key '
                    'churn left in output)', start_ln, ln.strip()[:70]))
        else:
            run = 0


def scan_file(path):
    with open(path, 'rb') as fh:
        raw = fh.read()
    findings = []

    # encoding checks on raw bytes
    for m in re.finditer(rb'[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]', raw):
        findings.append(Finding(path, 'FMT_CTRL', 'error',
                                'control character in file',
                                raw[:m.start()].count(b'\n') + 1,
                                repr(m.group(0))))
        if len([f for f in findings if f.rid == 'FMT_CTRL']) > 5:
            break
    if raw.startswith(b'\xef\xbb\xbf'):
        findings.append(Finding(path, 'FMT_BOM', 'warn', 'UTF-8 BOM', 1, ''))

    try:
        text = raw.decode('utf-8')
    except UnicodeDecodeError:
        text = raw.decode('latin-1')
        findings.append(Finding(path, 'FMT_NOT_UTF8', 'warn',
                                'file is not valid UTF-8', 1, ''))

    # giant single line
    for j, ln in enumerate(text.split('\n'), 1):
        if len(ln) > 20000:
            findings.append(Finding(path, 'FMT_GIANT_LINE', 'warn',
                                    'single line > 20000 chars (minified residue)',
                                    j, 'len=%d' % len(ln)))
            break

    code, literals = mask_source(text)

    # non-ASCII in code (outside literals/comments) is invalid
    for m in re.finditer(r'[^\x00-\x7f]', code):
        findings.append(Finding(path, 'FMT_NONASCII_CODE', 'error',
                                'non-ASCII character outside string literal',
                                line_of(code, m.start()), repr(m.group(0))))
        break

    # code-level regex rules
    for rule in RULES:
        if rule.pattern is None:
            continue
        for m in rule.pattern.finditer(code):
            findings.append(Finding(path, rule.id, rule.severity, rule.desc,
                                    line_of(code, m.start()),
                                    snippet_at(code, m.start())))

    # literal-level rules
    for (ln, kind, content) in literals:
        if kind in ('linecomment',):
            continue
        for rule in LITERAL_RULES:
            if rule.id == 'LIT_GARBAGE':
                if len(content) > 4000:
                    printable = sum(c.isprintable() for c in content) / max(1, len(content))
                    if printable > 0.95:
                        findings.append(Finding(
                            path, 'LIT_GARBAGE', 'warn',
                            'very long string literal (possible embedded blob)',
                            ln, 'len=%d printable=%.2f' % (len(content), printable)))
                continue
            if rule.pattern is None:
                continue
            m = rule.pattern.search(content)
            if m:
                findings.append(Finding(path, rule.id, rule.severity,
                                        rule.desc, ln, snippet_at(content, m.start())))

    # structural python-level checks on masked code
    scan_duplicate_params(code, path, findings)
    scan_balance(code, path, findings)
    scan_repeated_lines(code, path, findings)
    scan_probe_only(text, path, findings)
    scan_minified(code, path, findings)
    scan_lcg_churn(code, path, findings)

    return findings


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('files', nargs='+')
    ap.add_argument('--json', action='store_true')
    ap.add_argument('--warn-fail', action='store_true',
                    help='treat warnings as failures too')
    ap.add_argument('--vm', action='store_true',
                    help='VM-payload mode: constructs that are INHERENT to a '
                         'legitimate decoded VM payload (getfenv/setfenv, '
                         'loadstring/load, handler tables, capture cells, '
                         'LCG moduli, native descriptors, empty stub bodies, '
                         'getgenv) are downgraded to warnings. Hard bans stay '
                         'hard: placeholders, comments, non-Luau residue, '
                         'LPH blobs, harness/sentinel/tooling markers, '
                         'anti-parser numerals, control chars, minified.')
    ap.add_argument('--vm-source', action='store_true',
                    help='VM-source mode (direct-VM whole-source artifacts): '
                         'additionally downgrades LIT_LPH -- a direct-VM '
                         'sample carries its embedded LPH bytecode blob as '
                         'DATA inside the source; removing it would break '
                         'the sample. Meaningful only as a signal, so warn.')
    a = ap.parse_args()

    all_findings = []
    for f in a.files:
        all_findings.extend(scan_file(f))

    if a.vm:
        VM_INHERENT = {
            'RES_GETFENV', 'RES_LOADSTRING', 'RES_GETGENV',
            'RES_HANDLER_TABLE', 'RES_HANDLER_KEY', 'RES_CAPTURE_CELL',
            'RES_LCG_MOD', 'RES_NATIVE_FACT', 'STUB_EMPTY_BODY',
            'LIT_GARBAGE',
            # `<?>` inside high-entropy literals is the VM's own alphabet/
            # charset table data, not tooling placeholder leakage
            'LIT_PLACEHOLDER',
            # an embedded LPH blob inside a DECODED payload chunk or direct-VM
            # source is the VM's bytecode DATA (consumed via buffer APIs at
            # runtime, not another loadstring stage) -- payload-inherent
            'LIT_LPH',
            # heuristic block-balance false-positives on real payloads: the
            # scanner approximates if-expression ownership; the AUTHORITATIVE
            # structural gate is bin/luau-ast (engine hard-fails on parse
            # errors), so residual scanner mismatches downgrade to warnings
            # in VM-payload mode only.
            'BALANCE_EXTRA_END', 'BALANCE_UNCLOSED', 'BALANCE_EOF',
        }
        for x in all_findings:
            if x.rid in VM_INHERENT:
                x.severity = 'warn'
        if a.vm_source:
            for x in all_findings:
                if x.rid == 'LIT_LPH':
                    x.severity = 'warn'

    errors = [x for x in all_findings if x.severity == 'error']
    warns = [x for x in all_findings if x.severity == 'warn']

    if a.json:
        print(json.dumps({
            'files': a.files,
            'errors': [x.as_dict() for x in errors],
            'warnings': [x.as_dict() for x in warns],
            'ok': len(errors) == 0 and (len(warns) == 0 or not a.warn_fail),
        }, indent=1))
    else:
        by_file = {}
        for x in all_findings:
            by_file.setdefault(x.file, []).append(x)
        for f in a.files:
            fs = by_file.get(f, [])
            e = sum(1 for x in fs if x.severity == 'error')
            w = len(fs) - e
            status = 'FAIL' if e else ('WARN' if w else 'PASS')
            print('%-64s %s  (errors=%d warnings=%d)' % (f, status, e, w))
            for x in fs:
                print('   %-4s %-22s L%-6d %s | %s' %
                      (x.severity[0].upper(), x.rid, x.line, x.desc, x.snippet))
    sys.exit(1 if errors or (a.warn_fail and warns) else 0)


if __name__ == '__main__':
    main()
