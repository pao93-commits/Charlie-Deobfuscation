#!/usr/bin/env bash
# luaq_fetch_commit.sh -- regular stream fetch + git commit automation.
#
# Runs the full replicated luaq stream exchange against the local server
# (http://localhost:8000, ALL six captured session headers on every request),
# decodes the LUAQ_RAW_V1 envelope body (the code that runs on the client),
# takes a one-shot status probe of the real backend
# (https://lol.sillyfa.de:5959), and commits + pushes any changes to
# pao93-commits/Charlie-Deobfuscation using the token stored in
# /home/z/my-project/.github_token (chmod 600).
#
# Intended to be run by the scheduled job (cron) or manually.
set -uo pipefail

REPO=/home/z/my-project/work/Charlie-Deobfuscation
TRACK="$REPO/stream_tracking"
TOKEN_FILE=/home/z/my-project/.github_token
SERVER_SCRIPT="$REPO/scripts/luaq_stream_server.py"
REPLICA="$REPO/scripts/luaq_stream_replica.py"
DECODER="$REPO/scripts/luaq_envelope_decode.py"
PROBE="$REPO/scripts/luaq_real_probe.py"
OWNER_REPO="pao93-commits/Charlie-Deobfuscation"
SRV_PID=""

log() { echo "[fetch-commit $(date -u +%FT%TZ)] $*"; }

cleanup() { [ -n "$SRV_PID" ] && kill "$SRV_PID" 2>/dev/null; }
trap cleanup EXIT

cd "$REPO" || exit 1
mkdir -p "$TRACK"

# --- 1. local server up? (start it if not; it dies with the sandbox anyway) --
if ! (exec 3<>/dev/tcp/127.0.0.1/8000) 2>/dev/null; then
  log "starting local stream server on :8000"
  python3 "$SERVER_SCRIPT" --port 8000 >/tmp/luaq_server.log 2>&1 &
  SRV_PID=$!
  sleep 1.5
fi

# --- 2. full replicated exchange (challenge -> open -> 44 reads) ------------
log "running replica (all 6 session headers on every request)"
python3 "$REPLICA" --full --out "$TRACK/latest_envelope.bin" \
  > "$TRACK/fetch_log.txt" 2>&1
REP=$?
log "replica exit=$REP ($(tail -1 "$TRACK/fetch_log.txt" | cut -c1-120))"

# --- 3. decode the envelope body --------------------------------------------
if [ -s "$TRACK/latest_envelope.bin" ]; then
  python3 "$DECODER" "$TRACK/latest_envelope.bin" \
    --out "$TRACK/latest_body.bin" > "$TRACK/decode_log.txt" 2>&1
  log "decoded envelope: $(head -1 "$TRACK/decode_log.txt" | cut -c1-160)"
fi

# --- 4. one-shot real-backend status probe ----------------------------------
if [ -x "$PROBE" ] || [ -f "$PROBE" ]; then
  python3 "$PROBE" "$TRACK/real_backend_probe.json" \
    > "$TRACK/real_backend_probe.log" 2>&1
  log "real backend probe: $(tail -1 "$TRACK/real_backend_probe.log")"
fi

# --- 5. commit + push if anything changed -----------------------------------
# skills/ is narrowed in .gitignore: only the maintained skills/deobf/ fork of
# memcpython/deobf is tracked, so future edits to it are swept by this job too
git add -A "$TRACK" "$REPO/scripts" "$REPO/work" "$REPO/LUAQ.md" \
  "$REPO/README.md" "$REPO/skills" "$REPO/.gitignore" 2>/dev/null
if git diff --cached --quiet; then
  log "no changes to commit"
  exit 0
fi
TS=$(date -u +%FT%TZ)
git -c user.name="pao93-commits" -c user.email="pao93-commits@users.noreply.github.com" \
  commit -q -m "luaq stream tracking $TS: refetched envelope + body, real-backend probe" \
  || { log "commit failed"; exit 1; }
log "committed"

if [ ! -r "$TOKEN_FILE" ]; then
  log "no token file; commit stays local"
  exit 0
fi
TOKEN=$(head -n 1 "$TOKEN_FILE" | tr -d '[:space:]')
PUSH_URL="https://x-access-token:${TOKEN}@github.com/${OWNER_REPO}.git"
HTTP=$(curl -s -o /dev/null -w "%{http_code}" \
  -H "Authorization: Bearer ${TOKEN}" "https://api.github.com/repos/${OWNER_REPO}")
if [ "$HTTP" != "200" ]; then
  log "token not OK (HTTP $HTTP); commit stays local"
  exit 1
fi

# our track's branch: always fast-forwardable
git push "$PUSH_URL" HEAD:luaq >/dev/null 2>&1 \
  && log "pushed to ${OWNER_REPO}:luaq" || log "push to luaq failed"

# main is shared with the actively-developed parallel track: fetch, merge
# their new commits (modify/delete conflicts resolved by keeping the file,
# i.e. main's version), then push; retry the cycle once if main moves again
for attempt in 1 2; do
  git fetch origin main >/dev/null 2>&1
  if git merge-base --is-ancestor origin/main HEAD; then
    git push "$PUSH_URL" HEAD:main >/dev/null 2>&1 \
      && { log "pushed to ${OWNER_REPO}:main"; exit 0; } || log "push to main failed"
    continue
  fi
  if ! git merge origin/main --no-edit >/dev/null 2>&1; then
    # resolve modify/delete (DU/UD) by keeping the file left in the tree;
    # any both-modified (UU) conflict aborts the merge and keeps main clean
    if git status --porcelain | grep -q '^UU '; then
      git merge --abort 2>/dev/null
      log "main merge has real conflicts; luaq branch pushed, main left alone"
      exit 0
    fi
    git status --porcelain | grep -E '^(DU|UD|AA|DD) ' | cut -c4- | \
      while IFS= read -r f; do [ -e "$f" ] && git add -- "$f"; done
    git -c user.name="pao93-commits" \
        -c user.email="pao93-commits@users.noreply.github.com" \
        commit -q -m "merge origin/main (parallel track) into luaq tracking" \
      || { log "merge commit failed"; exit 0; }
  fi
done
git push "$PUSH_URL" HEAD:main >/dev/null 2>&1 \
  && log "pushed to ${OWNER_REPO}:main" || log "push to main failed"
exit 0
