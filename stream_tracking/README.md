# Stream tracking

Regularly re-fetched state of the luaq v2.8.1 stream subsystem
(the part of the deobfuscated sample that pulls more code from the
server and loads it).

## Files

| file | what |
| --- | --- |
| `latest_envelope.bin` | the assembled `LUAQ_RAW_V1` envelope from the last full exchange (challenge → open → 44 region reads) against `http://localhost:8000`, every request carrying the full 6-header captured session set |
| `latest_body.bin` | the decoded envelope body — **the code that runs on the client** (fed to the sealed loadstring path of the already-deobfuscated runtime) |
| `fetch_log.txt` | the complete exchange log (all requests with headers + responses) |
| `decode_log.txt` | envelope decode report (magic, length fields, body) |
| `real_backend_probe.json` | one-shot status probe of the live backend `https://lol.sillyfa.de:5959`: challenge accepted with the replicated signal (all 6 headers); `/open` answered `403 proof_rejected` — the sealed license material (`LUAQ_SEAL_RESOLVE` + `licenseKey`, held by the embedding script, not the sample) is required for the proof HMAC |

## Automation

`scripts/luaq_fetch_commit.sh` (in this repo) performs the fetch, decode,
probe and commits + pushes any change to
`pao93-commits/Charlie-Deobfuscation` using the token in
`/home/z/my-project/.github_token`. It is run on a schedule; each commit
message carries the UTC timestamp, so history shows when the streamed
content changed.
