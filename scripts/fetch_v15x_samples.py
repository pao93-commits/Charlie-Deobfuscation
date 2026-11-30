#!/usr/bin/env python3
"""Fetch ALL samples from terrorlua/obfuscator-samples Luraph/<version>.

Generalized fetch (replaces fetch_v151_samples.py). Env vars:
  V15XDIR   = remote directory under Luraph/  (default v15.2)
  V15XOUT   = local samples dir name          (default v15_2)

Token is read from /home/z/my-project/luraph-deob/.env (TOKEN= key).
The token never appears in argv, URLs, or terminal output.
"""
import base64
import hashlib
import json
import os
import sys
import urllib.request

ENV_PATH = "/home/z/my-project/luraph-deob/.env"
REPO = "terrorlua/obfuscator-samples"
DIR = "Luraph/" + os.environ.get("V15XDIR", "v15.2")
OUT = os.path.join("/home/z/my-project/Charlie-Deobfuscation/samples",
                   os.environ.get("V15XOUT", "v15_2"))


def read_token():
    with open(ENV_PATH) as f:
        for line in f:
            if line.startswith("TOKEN="):
                return line.strip().split("=", 1)[1]
    raise SystemExit("no TOKEN in .env")


def api(url, raw=False):
    tok = read_token()
    req = urllib.request.Request(url)
    req.add_header("Authorization", "Bearer " + tok)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", "deob-pipeline")
    with urllib.request.urlopen(req, timeout=60) as r:
        b = r.read()
    if raw:
        return b
    return json.loads(b.decode())


def main():
    os.makedirs(OUT, exist_ok=True)
    listing = api(f"https://api.github.com/repos/{REPO}/contents/{DIR}")
    files = [e for e in listing if e["type"] == "file"]
    print(f"remote listing {DIR}: {len(files)} files")
    inventory = []
    for e in files:
        name = e["name"]
        size = e["size"]
        dest = os.path.join(OUT, name)
        if os.path.exists(dest) and os.path.getsize(dest) == size:
            status = "have"
        else:
            try:
                data = api(e["download_url"], raw=True)
                with open(dest, "wb") as f:
                    f.write(data)
                status = f"downloaded {len(data)}B"
            except Exception as ex:
                status = f"FAILED {type(ex).__name__}"
        got = os.path.getsize(dest) if os.path.exists(dest) else -1
        h = ""
        if got >= 0:
            with open(dest, "rb") as f:
                h = hashlib.sha256(f.read()).hexdigest()[:16]
        inventory.append({"name": name, "size": size, "local": got,
                          "sha16": h, "status": status})
        print(f"  {name:60s} remote={size:8d} local={got:8d} {status} sha={h}")
    inv_path = os.path.join(OUT, "_inventory.json")
    with open(inv_path, "w") as f:
        json.dump(inventory, f, indent=2)
    ok = sum(1 for i in inventory if i["local"] == i["size"])
    print(f"complete: {ok}/{len(inventory)} -> {inv_path}")
    return 0 if ok == len(inventory) else 1


if __name__ == "__main__":
    sys.exit(main())
