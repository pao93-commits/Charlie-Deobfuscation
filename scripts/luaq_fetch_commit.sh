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
git add -A "$TRACK" "$REPO/scripts" "$REPO/work" "$REPO/LUAQ.md" \
  "$REPO/README.md" 2>/dev/null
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
HTTP=$(curl -s -o /dev/null -w "%{http_code}" \
  -H "Authorization: Bearer ${TOKEN}" "https://api.github.com/repos/${OWNER_REPO}")
if [ "$HTTP" != "200" ]; then
  log "token not OK (HTTP $HTTP); commit stays local"
  exit 1
fi
git push "https://x-access-token:${TOKEN}@github.com/${OWNER_REPO}.git" \
  HEAD:main >/dev/null 2>&1 && log "pushed to ${OWNER_REPO}:main" \
  || log "push failed"
exit 0
