#!/usr/bin/env bash
# Push the luraph-deob repo to GitHub (private repo Charlie-Deobfuscation).
# Usage:
#   ./push.sh              normal push
#   FORCE=1 ./push.sh      force-push (use when remote has unrelated commits)
#   TARGET=owner/name ./push.sh   override target repo
# Requires GITHUB_TOKEN in .env (fine-grained PAT with Contents: Read/Write).
set -euo pipefail
cd "$(dirname "$0")"

TOKEN=$(grep -E '^GITHUB_TOKEN=' .env 2>/dev/null | cut -d= -f2- | tr -d '"' | tr -d ' ')
if [ -z "${TOKEN}" ]; then
  echo "ERROR: GITHUB_TOKEN missing in .env (fine-grained PAT, Contents: Read/Write)" >&2
  exit 1
fi

OWNER_REPO="${TARGET:-pao93-commits/Charlie-Deobfuscation}"
REMOTE="https://x-access-token:${TOKEN}@github.com/${OWNER_REPO}.git"
BRANCH="${BRANCH:-master}"

# verify token works before pushing
HTTP=$(curl -s -o /dev/null -w "%{http_code}" -H "Authorization: Bearer ${TOKEN}" https://api.github.com/repos/${OWNER_REPO})
if [ "$HTTP" != "200" ]; then
  echo "ERROR: token cannot access ${OWNER_REPO} (HTTP ${HTTP})" >&2
  exit 1
fi
echo "token OK for ${OWNER_REPO}"

git remote remove origin 2>/dev/null || true
git remote add origin "${REMOTE}"

if [ "${FORCE:-0}" = "1" ]; then
  git push -u origin "${BRANCH}" --force
else
  git push -u origin "${BRANCH}"
fi

# never leave the token in .git/config
git remote set-url origin "https://github.com/${OWNER_REPO}.git"
echo "pushed ${OWNER_REPO}/${BRANCH}; remote URL scrubbed"
