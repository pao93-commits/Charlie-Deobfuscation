#!/usr/bin/env bash
set -euo pipefail
cd /home/z/my-project/Charlie-Deobfuscation
TOKEN=$(grep -E '^GITHUB_TOKEN=' luraph-deob/.env | cut -d= -f2- | tr -d '"' | tr -d ' ')
OWNER_REPO="pao93-commits/Charlie-Deobfuscation"
HTTP=$(curl -s -o /dev/null -w "%{http_code}" -H "Authorization: Bearer ${TOKEN}" https://api.github.com/repos/${OWNER_REPO})
if [ "$HTTP" != "200" ]; then echo "token not OK (HTTP $HTTP)" >&2; exit 1; fi
git remote remove origin 2>/dev/null || true
git remote add origin "https://x-access-token:${TOKEN}@github.com/${OWNER_REPO}.git"
git push -u origin main --force
git remote set-url origin "https://github.com/${OWNER_REPO}.git"
echo "pushed outer repo main"
