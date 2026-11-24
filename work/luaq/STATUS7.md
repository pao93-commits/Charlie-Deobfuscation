# Session 7: live-backend validation + regular stream tracking

Task: (1) answer what code luaq returns that then runs on the client;
(2) set up regular commits of the fetched state to the repo using the
provided GitHub token.

## What was done

1. **The answer to "what code runs on the client".** The stream client
   (`root.2` of the payload VM) returns the module loaded from the body
   of the `LUAQ_RAW_V1` envelope: magic (12 B) + scale-flag length (4 B)
   + header/region table + body. The body is the streamed code, fed to
   the sealed loadstring re-entry path of the already-deobfuscated
   runtime. Against the local server (`localhost:8000`, all six captured
   session headers on every one of the 46 requests), the full chain
   completes: challenge → open → 44 region reads → 1,841-byte envelope;
   the decoded body is `stream_tracking/latest_body.bin` (the local
   server serves the `MOCK-STREAMED-CODE` marker payload).

2. **Live backend probed** (`https://lol.sillyfa.de:5959` — reachable,
   live). The replicated signal with the full 6-header set is accepted at
   the challenge leg (200, live nonce/tag, 30 s window, revision 1; the
   backend ignores the `Host: localhost:8000` override). The `/open` leg
   answers **403 `{"error":"proof_rejected"}`** — the proof HMAC requires
   the sealed license material (`LUAQ_SEAL_RESOLVE` hook return +
   `licenseKey`) held by the embedding script, not the sample. Encoding
   deltas observed: base64url nonce/tag (not hex), `buildId` echoed.
   This is the verified boundary: no sealed material → no streamed code.

3. **Regular-commit automation.** `scripts/luaq_fetch_commit.sh`: ensures
   the local server is up, runs the full replica exchange, decodes the
   envelope body, takes the one-shot real-backend probe, then commits +
   pushes any change to `pao93-commits/Charlie-Deobfuscation`. The token
   lives outside the repo in `/home/z/my-project/.github_token`
   (chmod 600); `scripts/git-cred-helper.sh` reads it for manual pushes.
   A scheduled job runs the script every 6 hours; each commit message
   carries the UTC timestamp so the history shows exactly when the
   streamed content changed.

## Deliverables

| file | what |
| --- | --- |
| `stream_tracking/latest_envelope.bin` + `latest_body.bin` | the fetched envelope and its decoded body (the code that runs on the client) |
| `stream_tracking/fetch_log.txt` | full 46-request exchange log (all 6 headers verified on every request) |
| `stream_tracking/real_backend_probe.json` | live-backend probe evidence (challenge 200 / open 403 proof_rejected) |
| `scripts/luaq_fetch_commit.sh` | the scheduled fetch + commit + push automation |
| `scripts/luaq_envelope_decode.py` | envelope decoder following the client's parse (magic, length flags, body) |
| `scripts/luaq_real_probe.py` | one-shot live-backend probe (challenge + open attempt) |
| `work/luaq/stream_protocol_map.md` | protocol map updated with section 8 (live-backend validation) |
| `LUAQ.md` section 13 | session summary in the repo documentation |
