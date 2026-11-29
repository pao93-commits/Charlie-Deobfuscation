#!/usr/bin/env python3
"""List every version dir under terrorlua/obfuscator-samples Luraph/ with sample counts.

Token read from /home/z/my-project/luraph-deob/.env (TOKEN= key) - used in the
Authorization header only, never printed.
"""
import json
import sys
import urllib.request

ENV_PATH = "/home/z/my-project/luraph-deob/.env"
REPO = "terrorlua/obfuscator-samples"


def read_token():
    with open(ENV_PATH) as f:
        for line in f:
            if line.startswith("TOKEN="):
                return line.strip().split("=", 1)[1]
    raise SystemExit("no TOKEN in .env")


def api(url):
    req = urllib.request.Request(url, headers={
        "Authorization": "Bearer " + read_token(),
        "Accept": "application/vnd.github+json",
        "User-Agent": "deob-inventory",
    })
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())


def main():
    top = api(f"https://api.github.com/repos/{REPO}/contents/Luraph")
    versions = [e["name"] for e in top if e["type"] == "dir"]
    total = 0
    print(f"{'version':<12} {'samples':>7}")
    for v in sorted(versions):
        try:
            entries = api(f"https://api.github.com/repos/{REPO}/contents/Luraph/{v}")
            n = sum(1 for e in entries if e["type"] == "file" and e["name"].endswith(".lua"))
            total += n
            print(f"{v:<12} {n:>7}")
        except Exception as exc:  # noqa: BLE001
            print(f"{v:<12}   ERR {exc}")
    print(f"{'TOTAL':<12} {total:>7}")


if __name__ == "__main__":
    sys.exit(main())
