"""Luraph v14.7 devirtualizer engine, adapted from the v15 engine."""
import re
import sys

from obfuscators.base import Obfuscator

HEADER = re.compile(r"This file was protected using Luraph Obfuscator v(\d+)(?:\.(\d+))?")
HEADER_LINE = re.compile(r"\s*--[ \t]*This file was protected using Luraph Obfuscator v[\d.]+[ \t]*"
                         r"\[https?://lura\.ph/?\]")


class LuraphV147(Obfuscator):
    name = "luraph_v14_7"
    label = "Luraph v14.7"
    doc = "LURAPH.md"

    def detect(self, source):
        m = HEADER.search(source[:500])
        if m:
            version = m.group(1) + (("." + m.group(2)) if m.group(2) else "")
            if version == "14.7":
                return 1.0
            if m.group(1) == "14":
                return 0.15
            return 0.0
        # Headerless v14.7 samples commonly start directly with the VM object table.
        head = source.lstrip()[:4000]
        if head.startswith("return({") and "bit32" in source[:100000]:
            return 0.80
        # leading data tables (e.g. a Luarmor wrapper assigning its bytecode
        # globals) may precede the VM object: scan a wider window for it
        if "return({" in source[:40000] and "bit32" in source[:100000]:
            return 0.78
        if head.startswith("local init = (function(...") and "return({" in source[:20000]:
            return 0.38
        return 0.0

    def add_arguments(self, ap):
        # deob.py loads every plugin: skip flags another engine already added
        import argparse as _argparse

        def _add(group, *args, **kwargs):
            try:
                group.add_argument(*args, **kwargs)
            except _argparse.ArgumentError:
                pass

        g = ap.add_argument_group("Luraph v14.7")
        _add(g, "--no-hooks", action="store_true",
                       help="do not instrument VM functions (no anti-tamper trap attribution, no lifting)")
        _add(g, "--max-runs", type=int, default=12, help="maximum number of trace runs (trap reruns)")
        _add(g, "--devirt-rounds", type=int, default=200,
                       help="max lift + constant-request rounds (stops early at the fixed point)")

    def deobfuscate(self, job):
        from obfuscators.luraph_v14_7 import driver
        fixed = restore_header_newline(job.source)
        if fixed != job.source:
            print("[*] header comment ran into the code (lost newline): split it", file=sys.stderr)
            job.source = fixed
            job.source_path = job.write(job.path(".src.lua"), fixed, encoding="latin-1")
        return driver.run(job)


def restore_header_newline(source):
    m = HEADER_LINE.match(source)
    if m and source[m.end():m.end() + 1] not in ("", "\n", "\r"):
        return source[:m.end()] + "\n" + source[m.end():].lstrip(" \t")
    return source
