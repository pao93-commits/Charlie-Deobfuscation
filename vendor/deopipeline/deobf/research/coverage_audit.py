"""G0.1 proto-coverage audit for a delivered sample directory.

    python research/coverage_audit.py <results_dir> [--devirt FILE] [--protos FILE]
                                      [--engine-reeval] [--source SRC --chunk F ...]

For a results/<sample>/ directory this tool produces, from the ENGINE'S OWN
capture (never a hand count):

  coverage_manifest.json  machine-checked per-proto manifest + output gates
  coverage_table.md       the same, human-readable

Fast path (default): capture enumeration (protos, makers/VM families,
root_callee, overrides) + output-side gates on the devirt deliverable
(lexer-aware comment count, stub/barrier census with messages, function
count, luau-ast RC, loadstring-compile RC).

--engine-reeval additionally re-runs the engine's own offline closure walk
(collect_requests todo-loop) on the saved dump to re-derive the payload
proto closure and per-proto lift status. Expensive on big samples: run it
detached.

Exit code: 0 if all G0 checks that can be machine-decided pass, 1 if any
fails (documented-limitation compile failures do not fail -- recorded as
"documented" when --doc-limit "substring" is given).
"""
import argparse
import glob
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DEOBF = os.path.dirname(HERE)
BIN = os.path.join(DEOBF, "bin")
sys.path.insert(0, DEOBF)

import lexer  # noqa: E402  (deobf/lexer.py, minimal Luau lexer)

LUAU = os.path.join(BIN, "luau")
LUAU_AST = os.path.join(BIN, "luau-ast")


# ---------------------------------------------------------------- artifacts

def find_artifacts(d, devirt_arg=None, protos_arg=None):
    files = sorted(os.listdir(d))
    devirt = devirt_arg
    if not devirt:
        cands = [f for f in files if f.endswith(".devirt.luau")]
        if not cands:
            cands = [f for f in files if f.endswith(".deobf.luau")]
        if len(cands) == 1:
            devirt = os.path.join(d, cands[0])
        elif cands:
            # several devirt outputs (e.g. parts): use the plain one
            plain = [c for c in cands if ".part" not in c]
            if len(plain) == 1:
                devirt = os.path.join(d, plain[0])
    protos = protos_arg
    if not protos:
        cands = sorted(glob.glob(os.path.join(d, "*.protos.json")))
        cands = [c for c in cands if not c.endswith(".gz")]
        if len(cands) == 1:
            protos = cands[0]
    return devirt, protos


# ------------------------------------------------------------------- gates

def output_gates(devirt, doc_limit=None):
    with open(devirt, encoding="utf-8", errors="replace") as f:
        src = f.read()
    toks = list(lexer.tokenize(src))
    comments = [t[1] for t in toks if t[0] == "comment"]
    functions = sum(1 for k, _ in toks if k == "kw" and _ == "function")
    stubs = src.count('error("Luraph runtime function')
    barriers = re.findall(r'error\("(devirt:[^"]*)"', src)
    # gates that shell out
    ast_rc, ast_out = run_tool([LUAU_AST, devirt])
    comp_rc, comp_out = compile_gate(devirt)
    comp_verdict = "RC 0"
    if comp_rc != 0:
        comp_verdict = "documented-limitation" if (doc_limit and doc_limit in comp_out) \
            else "RC %d (%s)" % (comp_rc, first_line(comp_out))
    return {
        "devirt_file": os.path.basename(devirt),
        "bytes": os.path.getsize(devirt),
        "lines": src.count("\n") + (0 if src.endswith("\n") or not src else 1),
        "functions": functions,
        "comment_tokens": len(comments),
        "runtime_stub_lines": stubs,
        "barrier_lines": len(barriers),
        "barrier_messages": sorted(set(barriers)),
        "luau_ast": "RC 0" if ast_rc == 0 else "RC %d (%s)" % (ast_rc, first_line(ast_out)),
        "compile": comp_verdict,
    }


def compile_gate(path):
    """The real compiler via loadstring (compile_check.py's trick, Linux binary)."""
    src = open(path, encoding="utf-8", errors="replace").read()
    eq = "=" * 8
    while ("]" + eq + "]") in src:
        eq += "="
    prog = ("local f, e = loadstring([%s[%s]%s])\n"
            "print(f and 'COMPILE OK' or ('COMPILE ERROR: ' .. tostring(e)))\n") % (eq, src, eq)
    tmp = path + ".audit_check.luau"
    with open(tmp, "w", encoding="utf-8", newline="\n") as f:
        f.write(prog)
    try:
        r = subprocess.run([LUAU, tmp], capture_output=True, timeout=600)
        out = (r.stdout + r.stderr).decode("utf-8", "replace").strip()
        ok = out.startswith("COMPILE OK")
        return (0 if ok else 1), out
    finally:
        os.remove(tmp)


def run_tool(cmd, timeout=600):
    try:
        r = subprocess.run(cmd, capture_output=True, timeout=timeout)
        return r.returncode, (r.stdout + r.stderr).decode("utf-8", "replace")
    except subprocess.TimeoutExpired:
        return 124, "TIMEOUT"


def first_line(s, n=140):
    return (s or "").strip().splitlines()[0][:n] if s and s.strip() else ""


# ------------------------------------------------------------------ capture

def capture_side(protos_path):
    with open(protos_path, encoding="utf-8", errors="replace") as f:
        d = json.load(f)
    protos = d["protos"]
    root = d.get("root_callee")
    vms = {}
    rows = []
    for pid, p in protos.items():
        mk = json.dumps(p.get("__maker"), sort_keys=True)
        vms.setdefault(mk, {"pids": [], "count": 0})
        vms[mk]["pids"].append(str(pid))
        vms[mk]["count"] += 1
        rows.append({
            "pid": str(pid),
            "maker": mk,
            "seq": p.get("__seq"),
            "captured_fields": len([k for k in p if not k.startswith("__")]),
            "is_root_callee": str(pid) == str(root),
        })
    rows.sort(key=lambda r: (r["pid"].startswith("t"), int(r["pid"][1:]) if r["pid"].startswith("t")
                             else int(r["pid"])))
    root_mk = None
    if root is not None and str(root) in protos:
        root_mk = json.dumps(protos[str(root)].get("__maker"), sort_keys=True)
    for r in rows:
        r["class"] = "payload-vm" if (root_mk and r["maker"] == root_mk) else "vm-machinery"
    return {
        "protos_json": os.path.basename(protos_path),
        "captured_protos": len(protos),
        "root_callee": root,
        "vms": {mk: {"count": v["count"]} for mk, v in vms.items()},
        "overrides": len(d.get("overrides") or []),
        "tables": len(d.get("tables") or {}),
        "protos": rows,
    }


# ------------------------------------------------------- engine re-eval

def engine_reeval(source, protos_path, chunk_paths=()):
    """Re-run the engine's own offline closure walk on the saved dump.

    Replicates collect_requests' todo loop but records per-proto identity
    and status, so the manifest's per-proto rows come from the walk itself.
    """
    from obfuscators.luraph_v15 import devirt as D

    prog = D.Program(source, protos_path, chunk_paths)
    dump = prog.dump
    pkey = {tid: ",".join(str(x) for x in p) for tid, p in dump.paths().items()}
    res = D.PathResolver(dump)
    todo = []
    for tag, pid, cap in reversed(D.program_roots(prog)):
        try:
            vm = prog.vm_of(cap)
        except D.Unsupported:
            continue
        todo.append((vm, vm.vmobj_of(cap), vm.proto_of(cap)))
    seen = {}
    order = []
    n_walked = n_err = 0
    reqs = set()
    while todo:
        vm, vmobj, proto = todo.pop()
        key = (proto.tid, id(vm))
        if key in seen:
            continue
        try:
            ent = D._walk_one(prog, vm, vmobj, proto, pkey)
        except Exception as e:  # noqa: BLE001 - record, keep walking siblings
            seen[key] = {"status": "walk-crash", "error": "%s" % e}
            continue
        seen[key] = {"status": "lifted" if ent["clean"] else "unlifted",
                     "errors": ent["errors"], "requests": len(ent["requests"] or ())}
        n_walked += 1
        n_err += ent["errors"]
        reqs |= (ent["requests"] or set())
        kids = [res.get(c) if isinstance(c, str) else c for c in ent["children"]]
        kvms = [prog.vms.get(t) or D._JIT_TAGGED.get(t) or vm
                for t in (ent.get("child_vms") or [None] * len(kids))]
        todo += [(kvm, vmobj, c) for c, kvm in reversed(list(zip(kids, kvms))) if c is not None]
    return {
        "walked_protos": n_walked,
        "unlifted": sum(1 for v in seen.values() if v["status"] != "lifted"),
        "per_proto_status": {"%s|%d" % (tid, vmid): v for (tid, vmid), v in seen.items()},
        "requests": len(reqs),
    }


# ------------------------------------------------------------------ render

def render_table(manifest):
    cap = manifest["capture"]
    L = ["| pid | class | seq | captured fields |", "|---|---|---|---|"]
    for r in cap["protos"]:
        L.append("| %s | %s | %s | %s |" % (r["pid"], r["class"], r["seq"], r["captured_fields"]))
    return "\n".join(L)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("results_dir")
    ap.add_argument("--devirt")
    ap.add_argument("--protos")
    ap.add_argument("--doc-limit", help="substring of a DOCUMENTED compile limitation")
    ap.add_argument("--engine-reeval", action="store_true")
    ap.add_argument("--source", help="obfuscated input (needed by --engine-reeval)")
    ap.add_argument("--chunk", action="append", default=[])
    a = ap.parse_args()

    d = a.results_dir
    devirt, protos = find_artifacts(d, a.devirt, a.protos)
    if not devirt or not protos:
        sys.exit("[!] need a devirt deliverable (%s) and a protos.json (%s) in %s"
                 % (devirt, protos, d))

    manifest = {"sample": os.path.basename(os.path.normpath(d))}
    cap = capture_side(protos)
    manifest["capture"] = cap
    gates = output_gates(devirt, a.doc_limit)
    manifest["output_gates"] = gates
    if a.engine_reeval:
        if not a.source:
            sys.exit("[!] --engine-reeval needs --source")
        manifest["engine_reeval"] = engine_reeval(a.source, protos, a.chunk)

    # G0 machine-decidable checks
    checks = {
        "zero_comment_tokens": gates["comment_tokens"] == 0,
        "zero_runtime_stubs": gates["runtime_stub_lines"] == 0,
        "luau_ast_clean": gates["luau_ast"] == "RC 0",
        "compile_clean_or_documented": gates["compile"] in ("RC 0", "documented-limitation"),
        # Goshawk 2026-09-28: SUFFICIENCY (Rule 8 direction — the gate got
        # STRONGER). The artifact checks above are all internal to the
        # deliverable; a 0-function, <10-line devirt artifact (the
        # scaffold/decoy-tail fallback emission) against a real capture used to
        # pass ALL GREEN (0b25d7d4: 2 lines / 79 B, 119 captured protos) — the
        # GUI-STUB-ONLY class wearing a green badge. A sample whose capture is
        # trivial (or absent — tiny in-file payloads) is exempt: those deliver
        # 1-statement semantics legitimately.
        "non_scaffold_deliverable": not (
            gates.get("functions", 0) == 0
            and gates.get("lines", 0) < 10
            and cap.get("captured_protos", 0) > 10
        ),
    }
    manifest["g0_checks"] = checks
    ok = all(checks.values())

    out_json = os.path.join(d, "coverage_manifest.json")
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(manifest, f, indent=1, sort_keys=True)
    out_md = os.path.join(d, "coverage_table.md")
    with open(out_md, "w", encoding="utf-8") as f:
        f.write("# coverage audit: %s\n\n" % manifest["sample"])
        f.write("captured protos: %d (root_callee %s, %d VMs, %d overrides, %d tables)\n\n"
                % (cap["captured_protos"], cap["root_callee"], len(cap["vms"]),
                   cap["overrides"], cap["tables"]))
        f.write(render_table(manifest) + "\n\n")
        f.write("output gates: %s\n" % json.dumps(gates, sort_keys=True)[:2000] + "\n")
        f.write("g0 checks: %s\n" % json.dumps(checks, sort_keys=True))
    print("[+] wrote %s and %s" % (out_json, out_md))
    print("[*] g0 machine checks: %s" % ("ALL GREEN" if ok else "RED: " + json.dumps(checks)))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
