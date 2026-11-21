"""Luraph v15 plugin: devirtualizer + behaviour trace (notes: LURAPH.md)."""
import re
import sys

from obfuscators.base import Obfuscator

HEADER = re.compile(r"This file was protected using Luraph Obfuscator v(\d+)(?:\.(\d+))?")
HEADER_LINE = re.compile(r"\s*--[ \t]*This file was protected using Luraph Obfuscator v[\d.]+[ \t]*"
                         r"\[https?://lura\.ph/?\]")


def _offset_is_code(source, pos):
    """Lexer-aware: is the byte offset `pos` at CODE level (not inside a
    string literal or comment)? Scans lexically from the start of `source`
    up to `pos`. Used by detect() so headers/VM objects belonging to
    EMBEDDED protected chunks (inside `[[...]]`/quoted strings) do not make
    the embedding file itself detect as Luraph."""
    i, n = 0, min(pos, len(source))
    while i < n:
        c = source[i]
        if source.startswith("--", i):
            m = re.match(r"--\[(=*)\[", source[i:])
            if m:
                close = "]" + m.group(1) + "]"
                j = source.find(close, i + m.end())
                end = len(source) if j < 0 else j + len(close)
                if end > pos:
                    return False            # pos inside a long comment
                i = end
            else:
                j = source.find("\n", i)
                i = n if j < 0 else j + 1
        elif c == "[":
            m = re.match(r"\[(=*)\[", source[i:])
            if m:
                close = "]" + m.group(1) + "]"
                j = source.find(close, i + m.end())
                end = len(source) if j < 0 else j + len(close)
                if end > pos:
                    return False            # pos inside a long string
                i = end
            else:
                i += 1
        elif c in "\"'`":
            j = i + 1
            while j < n:
                if source[j] == "\\":
                    j += 2
                    continue
                if source[j] == c:
                    break
                j += 1
            if j >= n:
                return False                # still open at pos: pos inside
            i = j + 1
        else:
            i += 1
    return True


class LuraphV15(Obfuscator):
    name = "luraph_v15"
    label = "Luraph v15"
    doc = "LURAPH.md"

    def detect(self, source):
        m = HEADER.search(source[:500])
        if m:
            return 1.0 if m.group(1) == "15" else 0.3     # other versions: probably close, not verified
        # the header may sit after a loader prelude or banner (loader config
        # tables, ASCII-art comments): search wider, but LEXER-AWARE. A header
        # inside a string literal belongs to an EMBEDDED protected chunk (e.g.
        # a plain loader's `local TAIL = [==[...]]==]`), not to this file.
        for hm in HEADER.finditer(source[:500000]):
            if _offset_is_code(source, hm.start()):
                return 1.0 if hm.group(1) == "15" else 0.3
        # header stripped: v15's shape is `return setmetatable({...VM object...}, ...)`
        # with numeric-keyed library slots (`[75]=bit32.rrotate`) and `LPH` markers;
        # the VM object itself may also start after a prelude, so locate it anywhere
        # (same lexer-aware guard: an embedded copy inside a string is not this file)
        vm = source.find("return setmetatable({")
        if vm >= 0 and _offset_is_code(source, vm) and (
                re.search(r"\[\d+\]=(bit32|buffer|string|table|math)\.\w+", source[vm:vm + 2000])
                or "LPH" in source[vm:vm + 200000]):
            return 0.8
        return 0.0

    def add_arguments(self, ap):
        g = ap.add_argument_group("Luraph v15")
        g.add_argument("--no-hooks", action="store_true",
                       help="do not instrument VM functions (no anti-tamper trap attribution, no lifting)")
        g.add_argument("--max-runs", type=int, default=12, help="maximum number of trace runs (trap reruns)")
        g.add_argument("--devirt-rounds", type=int, default=200,
                       help="max lift + constant-request rounds (default 200; stops early when no new "
                            "constants turn up)")

    def deobfuscate(self, job):
        from obfuscators.luraph_v15 import driver
        fixed = restore_header_newline(job.source)
        if fixed != job.source:
            # the copy keeps the input's name (Path2D cache, messages use job.input)
            print("[*] header comment ran into the code (lost newline): split it", file=sys.stderr)
            job.source = fixed
            job.source_path = job.write(job.path(".src.lua"), fixed, encoding="latin-1")
        return driver.run(job)


def restore_header_newline(source):
    """Pasted copies (e.g. Discord's message.txt) can lose the newline after
    the `-- This file was protected ... [https://lura.ph/]` line, which turns
    the whole script into that comment. Put it back."""
    m = HEADER_LINE.match(source)
    if m and source[m.end():m.end() + 1] not in ("", "\n", "\r"):
        return source[:m.end()] + "\n" + source[m.end():].lstrip(" \t")
    return source
