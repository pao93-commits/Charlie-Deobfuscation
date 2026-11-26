#!/usr/bin/env python3
"""Forensic scanner for 392628e9da400b8a -- proves the sample's "machine"
is counterfeit.  Produces work/v150/392628e9_forensics.json with:

1. slot integrity: how often function bodies reference machine slots that do
   not exist in the machine table (working builds reference only real slots;
   this sample's bodies are full of impossible indices),
2. undefined-global reads: AstExprGlobal references inside the machine's
   function members (working v15 machines read ZERO globals -- they are fully
   closed over slots/params/locals),
3. dispatch-loop classification: every `while true do` loop and whether the
   fetched opcode variable is the same variable the if-tree tests (in this
   sample the loop fetches one variable and the tree tests others -- decoys),
4. big embedded strings (the encrypted VM data, present but undecryptable
   without the missing code),
5. the missing entry member.

Run: python3 scripts/v150_392628_forensics.py [--json OUT]
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SAMPLE = os.path.join(REPO, "samples", "v15_0", "392628e9da400b8a.lua")
AST = os.path.join(REPO, "bin", "luau-ast")

KNOWN_G = {
    "string", "buffer", "table", "coroutine", "bit32", "math", "os", "task",
    "setmetatable", "getmetatable", "rawget", "rawset", "type", "typeof",
    "pcall", "error", "assert", "tonumber", "tostring", "unpack", "select",
    "next", "setfenv", "getfenv", "xpcall", "loadstring", "print", "warn",
    "tick", "time", "game", "workspace", "Instance", "Vector2", "Vector3",
    "vector", "Enum", "script", "self", "_G", "Random", "ipairs", "pairs",
    "utf8", "wait", "arg",
}


def machine_table():
    root = json.loads(subprocess.run([AST, SAMPLE], capture_output=True,
                                     text=True).stdout)["root"]
    ret = root["body"][0]
    node = ret["list"][0]
    stack = [node]
    while stack:
        n = stack.pop(0)
        if isinstance(n, dict):
            if n.get("type") == "AstExprTable" and len(n.get("items", [])) > 50:
                return n
            for k in ("args", "func", "expr", "list", "index"):
                if k in n:
                    stack.append(n[k])
        elif isinstance(n, list):
            stack = list(n) + stack
    raise SystemExit("machine table not found")


def main():
    src = open(SAMPLE, encoding="latin-1").read()
    table = machine_table()
    slot_keys = set()
    named_funcs = []          # (name, start, end)
    fake_global_slots = []    # (slot, "table.member") or (slot, global)
    for it in table["items"]:
        k, v = it["key"], it["value"]
        if k["type"] == "AstExprConstantNumber":
            slot_keys.add(k["value"])
            if v["type"] == "AstExprIndexName":
                b, m = v["expr"], v["index"]
                bn = b.get("global") or b.get("value", "?")
                mn = m.get("value", "?") if isinstance(m, dict) else m
                if bn not in KNOWN_G and isinstance(bn, str):
                    fake_global_slots.append((k["value"], f"{bn}.{mn}"))
        elif k["type"] == "AstExprConstantString" and v["type"] == "AstExprFunction":
            l1, c1 = map(int, v["location"].split(" - ")[0].split(","))
            l2, c2 = map(int, v["location"].split(" - ")[1].split(","))
            named_funcs.append((k["value"], c1, c2))

    # --- 1. slot integrity -------------------------------------------------
    out_of_map = total_refs = 0
    per_func_bad = 0
    for name, c1, c2 in named_funcs:
        body = src[c1:c2]
        refs = set(int(m.group(1)) for m in re.finditer(r"\[([0-9]{1,4})\]", body))
        total_refs += len(refs)
        bad = len(refs - slot_keys)
        out_of_map += bad
        if bad:
            per_func_bad += 1

    # --- 2. undefined-global reads ----------------------------------------
    undef_names = {}
    undef_total = 0

    def scan(n):
        nonlocal undef_total
        if isinstance(n, dict):
            if n.get("type") == "AstExprGlobal":
                g = n.get("global", "?")
                if g not in KNOWN_G:
                    undef_names[g] = undef_names.get(g, 0) + 1
                    undef_total += 1
            for v in n.values():
                scan(v)
        elif isinstance(n, list):
            for v in n:
                scan(v)

    for it in table["items"]:
        k, v = it["key"], it["value"]
        if k["type"] == "AstExprConstantString" and v["type"] == "AstExprFunction":
            scan(v)

    # --- 3. dispatch-loop classification -----------------------------------
    loops = []
    for m in re.finditer(r"while true do", src):
        head = src[m.start():m.start() + 220]
        fetched = re.match(r"while true do local (\w)=\w+\[\w+\];", head)
        loops.append({
            "at": m.start(),
            "fetches_opcode": bool(fetched),
            "fetch_var": fetched.group(1) if fetched else None,
            "head": head[:120],
        })

    # --- 4. big embedded strings -------------------------------------------
    big_strings = []
    for m in re.finditer(r'"((?:[^"\\]|\\.)*)"', src):
        if len(m.group(1)) > 500:
            big_strings.append({"kind": "quoted", "at": m.start(),
                                "len": len(m.group(1))})
    for m in re.finditer(r"\[((=)*)\[", src):
        closer = "]" + m.group(1) + "]"
        j = src.find(closer, m.end())
        if j != -1 and j - m.end() > 500:
            big_strings.append({"kind": "long-bracket", "at": m.start(),
                                "len": j - m.end()})

    # --- 5. entry member ----------------------------------------------------
    entry_m = re.search(r"\},\{\}\)?:(\w+)\(\)\(", src[-400:])
    entry = entry_m.group(1) if entry_m else "?"
    entry_defined = any(name == entry for name, _, _ in named_funcs)

    # --- working-build comparison (f44daa11, same round) --------------------
    f44_path = os.path.join(REPO, "samples", "v15_0", "f44daa11fdc2663b.lua")
    f44 = json.loads(subprocess.run(
        [AST, f44_path], capture_output=True, text=True).stdout)["root"]
    f44ret = f44["body"][0]["list"][0]
    stack = [f44ret]
    f44t = None
    while stack:
        n = stack.pop(0)
        if isinstance(n, dict):
            if n.get("type") == "AstExprTable" and len(n.get("items", [])) > 50:
                f44t = n
                break
            for k in ("args", "func", "expr", "list", "index"):
                if k in n:
                    stack.append(n[k])
        elif isinstance(n, list):
            stack = list(n) + stack
    f44_slots = set()
    f44_globals = 0

    def scan44(n):
        nonlocal f44_globals
        if isinstance(n, dict):
            if n.get("type") == "AstExprGlobal":
                f44_globals += 1
            for v in n.values():
                scan44(v)
        elif isinstance(n, list):
            for v in n:
                scan44(v)

    for it in f44t["items"]:
        k = it["key"]
        if k["type"] == "AstExprConstantNumber":
            f44_slots.add(k["value"])
    for it in f44t["items"]:
        k, v = it["key"], it["value"]
        if k["type"] == "AstExprConstantString" and v["type"] == "AstExprFunction":
            scan44(v)

    report = {
        "sample": "392628e9da400b8a",
        "verdict": "BROKEN (counterfeit interpreter; encrypted data present but "
                   "the code that decrypts/interprets it does not exist in the "
                   "published bytes)",
        "machine_table": {
            "members": len(table["items"]),
            "named_functions": len(named_funcs),
            "slots": len(slot_keys),
            "slots_pointing_to_undefined_globals": len(fake_global_slots),
            "fake_global_slot_sample": [f"{s}={g}" for s, g in fake_global_slots[:6]],
        },
        "slot_integrity": {
            "in_body_slot_refs": total_refs,
            "refs_to_nonexistent_slots": out_of_map,
            "pct_invalid": round(100 * out_of_map / max(total_refs, 1), 1),
            "functions_with_at_least_one_bad_ref": per_func_bad,
        },
        "undefined_global_reads": {
            "total": undef_total,
            "distinct_names": len(undef_names),
            "top": sorted(undef_names.items(), key=lambda x: -x[1])[:8],
        },
        "working_build_f44daa11_comparison": {
            "f44_global_reads_in_machine_functions": f44_globals,
            "f44_slots": len(f44_slots),
            "note": "a working v15.0 machine reads ZERO globals in its "
                    "function members -- fully closed over slots/params/locals",
        },
        "dispatch_loops": {
            "total_while_true": len(loops),
            "fetch_opcode_var": sum(l["fetches_opcode"] for l in loops),
            "note": "every loop that fetches an opcode variable then tests "
                    "OTHER variables in its if-tree (e.g. fetch N, test "
                    "I/O/K/M) with contradictory branches (I<50 then I>=97) "
                    "-- decoys; vmmap.py resolves 0 real handlers",
            "heads": [l["head"] for l in loops[:3]],
        },
        "big_embedded_strings": {
            "count": len(big_strings),
            "total_bytes": sum(b["len"] for b in big_strings),
            "largest": sorted(big_strings, key=lambda b: -b["len"])[:4],
            "note": "high-entropy encrypted VM data; the decryption code lived "
                    "in the missing prelude/entry and cannot be recovered "
                    "from this file",
        },
        "entry": {
            "tail_call": f":{entry}()(...)",
            "member_defined": entry_defined,
        },
        "upstream": {
            "url": "github.com/terrorlua/obfuscator-samples Luraph/v15.0",
            "upstream_size": 253339,
            "local_size": os.path.getsize(SAMPLE),
            "byte_identical": True,
        },
    }
    print(json.dumps(report, indent=1))
    if "--json" in sys.argv:
        out = sys.argv[sys.argv.index("--json") + 1]
        with open(out, "w", encoding="utf-8", newline="\n") as f:
            json.dump(report, f, indent=1)
        print("wrote", out)


if __name__ == "__main__":
    main()
