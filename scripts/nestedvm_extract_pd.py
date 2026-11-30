#!/usr/bin/env python3
"""nestedvm_extract_pd.py -- parse the runner log's PD/DQ/DF sections into JSON.

Usage: nestedvm_extract_pd.py <run_pd.log> <outdir> <stem>
Writes: <outdir>/<stem>_pd_protos.json  (per proto-dump: arrays u,o,x,_,a,F,O,
        Q pool, A entries, N, Z)
        <outdir>/<stem>_pd_dq.json     (decode events, as v1)
        <outdir>/<stem>_pd_df.json     (executed fetches, as v1)
"""
import json
import os
import sys


def parse(log, outdir, stem):
    mode = None
    dq, df, pd_entries, cv, sd, miss, osrows, dt = [], [], [], [], [], [], [], []
    dm, du, do_, dx, dz, oh = [], [], [], [], [], []
    n_pd = 0
    with open(log, "rb") as f:
        for raw in f:
            line = raw.decode("latin1").rstrip("\n")
            if line.startswith("\x01"):
                parts = line.split("\x01")
                marker, body = parts[1], parts[2] if len(parts) > 2 else ""
                if marker == "PD":
                    mode = "PD"
                    n_pd += 1
                    continue
                elif marker == "DQ":
                    mode = "DQ"; continue
                elif marker == "DF":
                    mode = "DF"; continue
                elif marker in ("CV", "SD", "MISS", "OS", "DT", "DM", "DU",
                                "DO", "DX", "DZ", "OH"):
                    mode = marker; continue
                elif marker.endswith("END") and marker not in ("PDEND",):
                    mode = None; continue
                elif marker == "PDEND":
                    mode = None; continue
                else:
                    continue
            if not line or mode is None:
                continue
            if mode == "PD":
                pd_entries.extend(line.split(","))
            elif mode == "DQ":
                dq.extend(int(v) for v in line.split(",") if v)
            elif mode == "DF":
                df.extend(int(v) for v in line.split(",") if v)
            elif mode == "CV":
                cv.extend(line.split(","))
            elif mode == "SD":
                sd.extend(line.split(","))
            elif mode == "MISS":
                miss.extend(line.split(","))
            elif mode == "OS":
                osrows.extend(line.split(","))
            elif mode == "DT":
                dt.extend(line.split(","))
            elif mode in ("DM", "DU", "DO", "DX", "DZ"):
                {"DM": dm, "DU": du, "DO": do_, "DX": dx, "DZ": dz}[mode].extend(line.split(","))
            elif mode == "OH":
                oh.extend(line.split(","))

    # ---- PD flat list -> per-proto records ----
    protos = []
    i = 0
    cur = None
    while i < len(pd_entries):
        e = pd_entries[i]
        if e == "PROTO":
            if cur is not None:
                protos.append(cur)
            cur = {"idx": int(pd_entries[i+1]), "Z": pd_entries[i+2],
                   "A_type": pd_entries[i+3]}
            i += 4
            continue
        if e == "ARGS":
            n = int(pd_entries[i+1])
            if cur is None:
                cur = {"idx": -1, "Z": "?"}
                protos.append(cur)
            cur["args"] = pd_entries[i+2:i+2+n]
            i += 2 + n
            continue
        if e == "ARGS":
            n = int(pd_entries[i+1])
            if cur is None:
                cur = {"idx": -1, "Z": "?"}
                protos.append(cur)
            cur["args"] = pd_entries[i+2:i+2+n]
            i += 2 + n
            continue
        if e.startswith("ARR."):
            name = e[4:]
            cnt = int(pd_entries[i+1])
            vals = pd_entries[i+2:i+2+cnt]
            cur[name] = vals
            i += 2 + cnt
            continue
        if e == "N5":
            cur["N5"] = pd_entries[i+1]; cur["N6"] = pd_entries[i+3]; i += 4
            continue
        if e == "QK":
            cur.setdefault("Q", {})[pd_entries[i+1]] = (
                pd_entries[i+2], pd_entries[i+3])
            i += 4
            continue
        if e == "AE":
            cur.setdefault("A", []).append(
                (pd_entries[i+1], pd_entries[i+2], pd_entries[i+3],
                 pd_entries[i+4]))
            i += 5
            continue
        i += 1
    if cur is not None:
        protos.append(cur)

    def num_list(vals):
        out = []
        for v in vals:
            try:
                fv = float(v)
                out.append(int(fv) if fv == int(fv) else fv)
            except ValueError:
                out.append(v)
        return out

    for p in protos:
        for k in ("u", "o", "x", "_", "a", "F", "O"):
            if k in p:
                p[k] = num_list(p[k])
        p["Z"] = int(p["Z"]) if p.get("Z", "").lstrip("-").isdigit() else p.get("Z")

    os.makedirs(outdir, exist_ok=True)
    json.dump(protos, open(os.path.join(outdir, stem + "_pd_protos.json"), "w"))
    json.dump(dq, open(os.path.join(outdir, stem + "_pd_dq.json"), "w"))
    dtv = []
    for v in dt:
        try:
            dtv.append(int(v))
        except ValueError:
            dtv.append(v)
    json.dump(dtv, open(os.path.join(outdir, stem + "_pd_dt.json"), "w"))
    def _ints(lst):
        out = []
        for v in lst:
            try: out.append(int(v))
            except ValueError: out.append(v)
        return out
    json.dump(_ints(dm), open(os.path.join(outdir, stem + "_pd_dm.json"), "w"))
    json.dump(_ints(du), open(os.path.join(outdir, stem + "_pd_du.json"), "w"))
    json.dump(_ints(do_), open(os.path.join(outdir, stem + "_pd_do.json"), "w"))
    json.dump(_ints(dx), open(os.path.join(outdir, stem + "_pd_dx.json"), "w"))
    json.dump(_ints(dz), open(os.path.join(outdir, stem + "_pd_dz.json"), "w"))
    ohv = []
    for v in oh:
        try:
            ohv.append(int(v))
        except ValueError:
            ohv.append(v)
    json.dump(ohv, open(os.path.join(outdir, stem + "_pd_oh.json"), "w"))
    sdpairs = []
    for i in range(0, len(sd) - 1, 2):
        try:
            sdpairs.append((int(sd[i]), bytes.fromhex(sd[i+1]).decode("latin-1")))
        except Exception:
            pass
    json.dump(sdpairs, open(os.path.join(outdir, stem + "_pd_sd.json"), "w"))
    json.dump(miss, open(os.path.join(outdir, stem + "_pd_miss.json"), "w"))
    osv = []
    for v in osrows:
        try:
            osv.append(int(v))
        except ValueError:
            osv.append(v)
    json.dump(osv, open(os.path.join(outdir, stem + "_pd_os.json"), "w"))
    json.dump(df, open(os.path.join(outdir, stem + "_pd_df.json"), "w"))
    print(f"protos: {len(protos)}  DQ events: {len(dq)//5}  DF fetches: {len(df)//5}  strings: {len(sdpairs)}  miss: {len(miss)}  outersteps: {len(osv)//15}  T-recs: {len(dtv)}  bulk-pre: {len(dm)}  handler-calls: {len(oh)}")
    for p in protos:
        lens = {k: len(p.get(k, [])) for k in ("u", "o", "x", "_", "a", "F", "O")}
        print(f"  proto#{p['idx']} Z={p.get('Z')} lens={lens} "
              f"Q={len(p.get('Q', {}))} A={len(p.get('A', []))}")


if __name__ == "__main__":
    parse(sys.argv[1], sys.argv[2], sys.argv[3])
