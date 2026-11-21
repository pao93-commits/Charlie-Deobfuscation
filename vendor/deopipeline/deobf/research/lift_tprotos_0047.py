#!/usr/bin/env python3
"""Batch-lift every t-proto of input-0047's dump; classify each by shape."""
import sys, os, json, traceback, signal

class Timeout(Exception):
    pass

def _alarm(sig, frm):
    raise Timeout()

signal.signal(signal.SIGALRM, _alarm)

ROOT = "/home/z/my-project/work/deo-pipeline/pipeline-source/Deobfuscator/deobf"
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)
sys.path.insert(0, os.path.join(ROOT, "obfuscators", "luraph_v14_7"))

import devirt  # noqa: E402

SRC = "/home/z/my-project/work/runs/input-0047/work/input-0047.lua"
PROTOS = "/home/z/my-project/work/runs/input-0047/protos.json"
OUTDIR = "/home/z/my-project/work/runs/input-0047/tlift"
os.makedirs(OUTDIR, exist_ok=True)

prog = devirt.Program(SRC, PROTOS)
prog.dump.fetcher = None
prog.requests = set()

tkeys = sorted([k for k in prog.dump.protos if str(k).startswith("t")],
               key=lambda k: int(str(k)[1:]))
print("t-protos:", len(tkeys), file=sys.stderr)

manifest_path = os.path.join(OUTDIR, "manifest.json")
manifest = {}
if os.path.exists(manifest_path):
    manifest = json.load(open(manifest_path))

for key in tkeys:
    if os.path.exists(os.path.join(OUTDIR, "%s.luau" % key)) and str(key) in manifest and "error" not in manifest[str(key)]:
        continue
    cap = prog.dump.protos.get(key)
    if cap is None:
        continue
    entry = {"key": str(key), "u": cap.get("u"), "seq": cap.get("__seq")}
    try:
        signal.alarm(90)
        vm = prog.vm_of(cap)
        vmobj = vm.vmobj_of(cap)
        proto = vm.proto_of(cap)
        fl = devirt.FunctionLifter(prog)
        lines = fl.lift(vm, vmobj, proto, devirt.UpList(), {}, 0)
        text = "\n".join(lines)
        entry["functions"] = fl.stats["functions"]
        entry["errors"] = fl.stats["errors"]
        entry["lines"] = len(lines)
        entry["nparams"] = len(getattr(fl, "params", None) or [])
        entry["has_loop"] = ("while true" in text)
        entry["has_pairs"] = ("pairs(" in text)
        entry["has_loadstring"] = ("loadstring" in text)
        with open(os.path.join(OUTDIR, "%s.luau" % key), "w") as f:
            f.write(text + "\n")
    except Timeout:
        entry["error"] = "timeout(90s)"
    except devirt.WalkIncomplete as ex:
        entry["error"] = "WalkIncomplete: %s" % str(ex)[:120]
    except devirt.Unsupported as ex:
        entry["error"] = "Unsupported: %s" % str(ex)[:120]
    except Exception as ex:  # noqa: BLE001
        entry["error"] = "%s: %s" % (type(ex).__name__, str(ex)[:120])
    finally:
        signal.alarm(0)
    manifest[str(key)] = entry
    json.dump(manifest, open(manifest_path, "w"), indent=1)
    print(key, entry.get("lines", entry.get("error")), file=sys.stderr)

json.dump(manifest, open(os.path.join(OUTDIR, "manifest.json"), "w"), indent=1)
print("done", file=sys.stderr)
