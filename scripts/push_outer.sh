#!/usr/bin/env bash
# Push the workspace snapshot (results + scripts) to GitHub as branch results-archive.
# Token is read from Charlie-Deobfuscation/luraph-deob/.env so it never appears in logs.
set -euo pipefail
cd /home/z/my-project
TOKEN=$(grep -E '^GITHUB_TOKEN=' Charlie-Deobfuscation/luraph-deob/.env | cut -d= -f2- | tr -d '"' | tr -d ' ')
if [ -z "${TOKEN}" ]; then echo "ERROR: no token" >&2; exit 1; fi
OWNER_REPO="pao93-commits/Charlie-Deobfuscation"
HTTP=$(curl -s -o /dev/null -w "%{http_code}" -H "Authorization: Bearer ${TOKEN}" https://api.github.com/repos/${OWNER_REPO})
if [ "$HTTP" != "200" ]; then echo "ERROR: token cannot access ${OWNER_REPO} (HTTP ${HTTP})" >&2; exit 1; fi
echo "token OK for ${OWNER_REPO}"
# fresh history so past .env blobs are never uploaded
git checkout --orphan results-archive --quiet 2>/dev/null || git checkout --orphan results-archive
git add -A
git commit -m "Workspace snapshot: results matrix (15-sample corpus), deob outputs, scripts" --quiet
git push "${OWNER_REPO}/results-archive" >/dev/null 2>&1 || true
git push "https://x-access-token:${TOKEN}@github.com/${OWNER_REPO}.git" results-archive 2>&1 | tail -2
echo "pushed results-archive"
