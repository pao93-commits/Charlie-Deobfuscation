#!/usr/bin/env python3
"""Probe: which OpaqueFn/SharedFn instances does the lift of input-0047 hit,
and can dump-based recovery (pf_tid -> t<id> proto) lift them?"""
import sys, os

ROOT = "/home/z/my-project/work/deo-pipeline/pipeline-source/Deobfuscator/deobf"
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)
sys.path.insert(0, os.path.join(ROOT, "obfuscators", "luraph_v14_7"))

import devirt  # noqa: E402

SRC = "/home/z/my-project/work/runs/input-0047/work/input-0047.lua"
PROTOS = "/home/z/my-project/work/runs/input-0047/protos.json"

orig_recover = devirt.ProtoLifter.recover_shared
seen = []

def patched(self, sh):
    fn = sh.fn
    rec = {
        "n": sh.name,
        "lfid": getattr(fn, "lfid", None),
        "pf_tid": getattr(fn, "pf_tid", None),
        "has_node": getattr(fn, "node", None) is not None,
        "is_luafunc": isinstance(fn, devirt.LuaFunc),
    }
    seen.append(rec)
    print("[shared] n=%(n)s lfid=%(lfid)s pf_tid=%(pf_tid)s luafunc=%(is_luafunc)s node=%(has_node)s" % rec)
    orig_recover(self, sh)

devirt.ProtoLifter.recover_shared = patched

orig_recover_lift = devirt.FunctionLifter._recover_lift if hasattr(devirt.FunctionLifter, "_recover_lift") else None

prog = devirt.Program(SRC, PROTOS)
prog.dump.fetcher = None
prog.requests = set()
fl = devirt.FunctionLifter(prog)
out = []
vms, payload = devirt._vm_roots(prog)
print("vms:", len(vms), "payload tag:", payload)
for tag, lst in vms:
    _, pid, cap = lst[0]
    print("lifting root pid", pid, "tag", tag[:40])
    vm = prog.vm_of(cap)
    proto = vm.proto_of(cap)
    vmobj = vm.vmobj_of(cap)
    lines = fl.lift(vm, vmobj, proto, devirt.UpList(), {}, 0)
    out.append("local function vm_root_%s(%s)" % (pid, ", ".join(fl.params)))
    out += ["\t" + l for l in lines]
    out.append("end")

print()
print("=== all SharedFns seen:", len(seen))
for r in seen:
    print("   ", r)
print("=== shared_recovered:", {n: (r["kind"] if r else None) for n, r in prog.dump.shared_recovered.items()})
print("stats:", fl.stats)
