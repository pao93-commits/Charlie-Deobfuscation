#!/usr/bin/env python3
"""Shared long-bracket helpers (single source of truth for the bracket-level
computation -- fixes the overlapping-match bug: re.findall(r"\\](=*)\\]")
skips a `]=]` that starts inside a previously consumed `]]` pair, which made
the bracket level TOO LOW for chunks containing `]]=]`-style byte runs (the
literal then closed early -> syntax errors, e.g. v14.5 e414cc58)."""

import re

# close-sequence scan: every `]`, then k equals, then `]` -- overlapping-safe


def bracket_level(data: bytes) -> int:
    """Return the minimum eq-level N such that `[=*[` ... `]=*]` cannot close
    early, i.e. 1 + the maximum k of any `]=*]` sequence in the content."""
    maxk = 0
    i = data.find(b"]")
    while i >= 0:
        j = i + 1
        while j < len(data) and data[j:j + 1] == b"=":
            j += 1
        if j > i + 1 and data[j:j + 1] == b"]":
            k = j - i - 1
            if k > maxk:
                maxk = k
            i = j  # continue after the closing ]
        else:
            i = data.find(b"]", i + 1)
    return maxk + 1


def long_bracket_open(level: int) -> bytes:
    return b"[" + b"=" * level + b"["


def long_bracket_close(level: int) -> bytes:
    return b"]" + b"=" * level + b"]"


def embed(data: bytes) -> bytes:
    """Embed arbitrary bytes as a Lua long-bracket string body (no wrapping
    newlines added beyond one leading newline to protect the first char)."""
    lvl = bracket_level(data)
    return long_bracket_open(lvl) + b"\n" + data + b"\n" + long_bracket_close(lvl)


# legacy regex kept for reference; do not use:
#   re.findall(rb"\](=*)\]", data)  -- misses overlapping sequences
