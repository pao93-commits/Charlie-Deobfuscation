#!/usr/bin/env python3
"""v15_parse_capture.py -- parse boot2 oracle capture into structured JSON.

Usage: v15_parse_capture.py <boot2_capture.log> <out.json>
Extracts: buffer dumps (final contents), RD/WR sequences (ordered),
CALL sequence (name + serialized args/rets), CALLX, metadata.
"""
import json
import sys


def main():
    log, out = sys.argv[1], sys.argv[2]
    bufs = {}          # id -> {"size":N,"tag":...,"hex":...}
    reads = []         # (bufid, pos, value) in order
    writes = []        # (bufid, pos, value, width)
    calls = []         # {"name":..., "args":[...], "rets":[...]}
    callx = []
    meta = {}
    with open(log, "rb") as f:
        for raw in f:
            line = raw.decode("latin1").rstrip("\n")
            if not line.startswith("\x00"):
                continue
            parts = line.split("\x00")
            marker, body = parts[1], parts[2] if len(parts) > 2 else ""
            if marker == "RD":
                bid, rest = body.split("@", 1)
                pos, val = rest.split("=", 1)
                reads.append((bid, int(pos), val))
            elif marker == "WR":
                bid, rest = body.split("@", 1)
                valw = rest.split("=", 1)[1]
                val, w = valw.rsplit(" w", 1)
                writes.append((bid, int(pos), val, w))
            elif marker == "CALL":
                name, args, rets = body.split("|", 2)
                calls.append({"name": name, "args": args.split(",") if args else [], "rets": rets.split(",") if rets else []})
            elif marker == "BUF92":
                bid = int(body.split("id=")[1].split(" ")[0])
                ln = int(body.split("len=")[1])
                bufs.setdefault(bid, {"tag": "fromstring"})
                bufs[bid]["size"] = ln
                meta["last_fromstring"] = bid
            elif marker == "BUF92HEX":
                bid = meta.get("last_fromstring")
                if bid is not None:
                    bufs[bid]["hex"] = body
            elif marker == "BUFCREATE":
                bid = int(body.split("id=")[1].split(" ")[0])
                size = int(body.split("size=")[1])
                bufs.setdefault(bid, {"tag": "create"})
                bufs[bid]["size"] = size
            elif marker == "BUFCOPY":
                meta.setdefault("copies", []).append(body)
            elif marker == "BUFFILL":
                d = {}
                for p in body.split(" "):
                    k, _, v = p.partition("=")
                    d[k] = v
                meta.setdefault("fills", []).append(d)
            elif marker == "BUFDUMP":
                bid = int(body.split("id=")[1].split(" ")[0])
                meta["last_dump"] = bid
            elif marker == "BUFDUMPHEX":
                bid = meta.get("last_dump")
                if bid is not None:
                    bufs.setdefault(bid, {})["final_hex"] = body
            elif marker == "CALLX":
                callx.append(body)
            elif marker == "VMSTATE":
                meta["vmstate"] = body
                meta["vmphase"] = body.split("-")[0] if body.startswith("end-") else body
            elif marker == "VMT":
                spec = body
                key = int(spec.split("key=")[1].split(" ")[0])
                phase = meta.setdefault("vmphase", "pre")
                vmtables = meta.setdefault("vmtables", {}).setdefault(phase, {})
                meta["last_vmtkey"] = key
                if " n=" in spec:
                    vmtables[key] = {"n": int(spec.split(" n=")[1])}
                else:
                    vmtables[key] = {"scalar": spec.split(" ", 1)[1]}
            elif marker == "VMTROW":
                phase = meta.setdefault("vmphase", "pre")
                vmtables = meta.setdefault("vmtables", {}).setdefault(phase, {})
                if meta.get("last_vmtkey") is not None:
                    key = meta["last_vmtkey"]
                    vt = vmtables.setdefault(key, {"n": None})
                    vt.setdefault("rows", [])
                    vt["rows"].append(body)
            elif marker == "C done":
                meta["cdone"] = body
            elif marker == "BOOT-DONE":
                meta["done"] = True
    with open(out, "w") as f:
        json.dump({"bufs": {str(k): v for k, v in bufs.items()}, "reads": reads[:300000], "writes": writes[:300000],
                   "calls": calls, "callx": callx, "meta": meta}, f)
    print(f"bufs={len(bufs)} reads={len(reads)} writes={len(writes)} calls={len(calls)} callx={len(callx)}")
    for k, v in sorted(bufs.items()):
        print(f"  B{k}: size={v.get('size')} tag={v.get('tag')} hex={len(v.get('hex') or '')//2}B final={len(v.get('final_hex') or '')//2}B")


if __name__ == "__main__":
    main()
