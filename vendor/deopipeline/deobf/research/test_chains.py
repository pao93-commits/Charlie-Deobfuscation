"""RED->GREEN tests for chains.py (join wrapped method/index/concat chains).

Gates: every join case parses with luau-ast AND produces an AST identical to
the broken input's AST (modulo locations) - the join is semantics-preserving
by construction, and the test proves it.
"""
import json
import os
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, "deobf"))
import chains  # noqa: E402

AST = os.path.join(ROOT, "deobf", "bin", "luau-ast")

CASES = [
    # (name, broken_source)
    ("colon", 'local p = game:GetService("Players").LocalPlayer\n\t\t\t\t\t\t:Kick("[Luarmor]: Use the loadstring, do not run this directly")\n'),
    ("colon_chain2", "local t = f()\n\t:g()\n\t:h(1)\n"),
    ("dot", "local v = x\n\t.y\n"),
    ("dot_after_call", "local v = f(a)\n\t.y\n"),
    ("concat", 'm.Text = Y("#ffd21f")\n\t\t.. X[8][4][X[8][7]]("All Features")\n\t\t.. "\\10"\n\t\t.. Y("#ffd21f")\n'),
    ("concat_tight", "local s = a\n\t\t.. b\n"),
    ("indexexpr_colon", 'game:GetService(sv)[v[fn(\n\t"9I",\n\t24828889913939\n)]]\n\t:Kick(\n\t\tv[fn(\n\t\t\t"xx",\n\t\t\t34151400930365\n\t\t)]\n\t)\n'),
    ("vararg_not_joined", "local f = g\nlocal a = {f,\n\t..., f}\n"),
    ("string_colon_not_joined", 'local s = "abc\\n:Jump()" \nlocal t = 1\n'),
    ("longstring_not_joined", "local s = [[\n:Jump()\n.. test\n]]\nlocal t = 1\n"),
    ("linecomment_guard", "local x = y -- note\nlocal z = 1\n"),
    ("blockcomment_guard", "--[[\n:Jump()\n]]\nlocal t = 1\n"),
    ("number_dot_not_joined", "local x = y\nlocal w = 0.5\n"),
]


def ast_json(text):
    with tempfile.NamedTemporaryFile("w", suffix=".luau", delete=False, encoding="utf-8", newline="\n") as f:
        f.write(text)
        path = f.name
    try:
        out = subprocess.run([AST, path], capture_output=True)
        if out.returncode != 0:
            return None
        return strip(json.loads(out.stdout.decode("latin-1")))
    finally:
        os.remove(path)


def strip(node):
    """AST without position info (join moves text; meaning must not change)."""
    if isinstance(node, dict):
        return {k: strip(v) for k, v in node.items() if "location" not in k.lower()}
    if isinstance(node, list):
        return [strip(x) for x in node]
    return node


def main():
    bad = 0
    for name, src in CASES:
        joined = chains.join_chains(src)
        a0, a1 = ast_json(src), ast_json(joined)
        ok_ast = a0 is not None and a1 is not None and a0 == a1
        print("%-24s joined=%-3s ast=%s" % (name, joined != src, "OK" if ok_ast else "FAIL"))
        if not ok_ast:
            bad += 1
            print("  joined:\n" + "\n".join("    " + l for l in joined.split("\n")))
    # idempotence
    for name, src in CASES:
        once = chains.join_chains(src)
        twice = chains.join_chains(once)
        if once != twice:
            bad += 1
            print("IDEMPOTENCE FAIL: " + name)
    print("RESULT:", "GREEN" if bad == 0 else "RED (%d)" % bad)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
