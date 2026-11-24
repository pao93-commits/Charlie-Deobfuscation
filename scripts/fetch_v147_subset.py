#!/usr/bin/env python3
"""Fetch a subset of samples from terrorlua/obfuscator-samples Luraph/v14.7.

Token is read from /home/z/my-project/luraph-deob/.env (TOKEN= key).
The token never appears in argv, URLs, or terminal output.

Usage: python3 scripts/fetch_v147_subset.py [N] [min_kb] [max_kb]
Picks up to N samples we do not already have, preferring sizes in the band,
downloading via the contents API (base64).
"""
import base64
import json
import os
import random
import sys
import urllib.request

ENV_PATH = "/home/z/my-project/luraph-deob/.env"
REPO = "terrorlua/obfuscator-samples"
DIR = "Luraph/v14.7"
OUT = "/home/z/my-project/Charlie-Deobfuscation/samples/v14_7"


def read_token():
    with open(ENV_PATH) as f:
        for line in f:
            if line.startswith("TOKEN="):
                return line.strip().split("=", 1)[1]
    raise SystemExit("no TOKEN in .env")


def api(url):
    tok = read_token()
    req = urllib.request.Request(url)
    req.add_header("Authorization", "Bearer " + tok)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", "deob-pipeline")
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())


def main():
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    min_kb = float(sys.argv[2]) if len(sys.argv) > 2 else 8.0
    max_kb = float(sys.argv[3]) if len(sys.argv) > 3 else 200.0
    os.makedirs(OUT, exist_ok=True)
    listing = api(f"https://api.github.com/repos/{REPO}/contents/{DIR}")
    files = [e for e in listing if e["type"] == "file" and e["name"].endswith(".lua")]
    have = set(os.listdir(OUT))
    band = [
        e for e in files
        if e["name"] not in have and min_kb * 1000 <= e["size"] <= max_kb * 1000
    ]
    rest = [e for e in files if e["name"] not in have and e not in band]
    print(f"remote: {len(files)} files, have {len(have)}, band({min_kb}-{max_kb}KB): {len(band)}, other: {len(rest)}")
    random.shuffle(band)
    random.shuffle(rest)
    picks = (band + rest)[:n]
    got = []
    for e in picks:
        dest = os.path.join(OUT, e["name"])
        try:
            data = api(e["url"])
            content = base64.b64decode(data["content"])
            with open(dest, "wb") as f:
                f.write(content)
            got.append((e["name"], len(content)))
            print(f"  fetched {e['name']} {len(content)}B")
        except Exception as ex:
            print(f"  FAIL {e['name']}: {ex}")
    print(f"downloaded {len(got)}/{len(picks)}")


if __name__ == "__main__":
    main()
