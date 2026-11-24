# Luaq v2.8.1 stream subsystem — protocol map

Mapping of the part of the luaq-protected sample that streams code from the
server (or resolves a locally sealed payload) and loads it. Everything below
was recovered from the sample itself: VM-level instruction decode of the
sealed chunk (root.2 + children), plus a fully instrumented execution of the
ORIGINAL obfuscated module under a mock environment (SHA-256 backend,
FloatCurve fingerprint stubs, transport mock), during which the real client
emitted its actual wire signal.

Base artifacts: `upload/luaqsample.txt` (606,125 bytes, Luaq Obfuscator
v2.8.1), prior-session deobfuscation pipeline (`work/luaq/`).

## 1. Where the subsystem lives

The payload VM (59 protos) has this shape:

```
root (3 instrs)
├── root.1  "pin_12_globals"  (133 instrs)  anti-tamper battery; returns a
│   └── root.1.1 .. root.1.12               32-char digest on success
└── root.2  THE STREAM CLIENT  (1050 instrs, 115 constants)
    ├── root.2.6   transport A (363 instrs) - lune/executor style
    ├── root.2.10  transport B (351 instrs) - Roblox style
    ├── root.2.1   raw envelope parser ("LUAQ_RAW_V1\0")
    ├── root.2.2   response envelope validator (ciphertextBytes)
    ├── root.2.15  response validator/decryptor (307 instrs)
    ├── root.2.13  label builder ("LUAQ_STREAM_" .. X .. "_V4\0")
    ├── root.2.14  retry helper (" (after 3 attempts)")
    └── root.2.16  sealed dependency resolver ("Luaq stream dependency")
```

Boot chain in `H`: root runs → `root.1(env, abortContinuation)` must return
a 32-char digest (the local license/session key) → the digest unlocks
`root.2` (the second-stage builder) → root.2 fetches the streamed code from
the server, assembles the `LUAQ_RAW_V1` envelope, and returns the loaded
module. If any gate fails, the module exports a silent empty function
(`error({}, 0)` poison → digest gate → `return function() end`).

## 2. Transport selection

root.2 probes transports in this order (constant block k21–k43):

1. `require("@lune/net")` → `.request` (Lune runtime)
2. `game:GetService("ReplicatedStorage"):FindFirstChild("LuaqSeal")`
   `:IsA("RemoteFunction")` → `:InvokeServer` (in-game relay)
3. `http_request` global (executor)
4. `http.request`
5. `syn.request`
6. Roblox path: `game:GetService("HttpService")` (`JSONEncode`/`JSONDecode`)
   + the `request` global

If none is usable: `error("Your luau environment must have a HTTP library!")`.

Transport A (root.2.6, lune/executor): request table
`{url=.., method="POST", headers={["Content-Type"]="application/json"},
body=json(bodyTable)}`; response must be a table with `statusCode` + `body`
(lune shape) or, when the HttpService/Roblox path was consulted, a userdata
`Response` — a table response in Roblox mode is rejected with
`"Luaq stream transport returned " .. type(rsp)`.

Transport B (root.2.10, Roblox): capitalized keys `Url/Method/Headers/Body`,
response fields `StatusCode/Status/Body`.

Retry/signalling rules recovered from both transports:

* pcall-wrapped; failure → `"Luaq stream transport failed: " .. sub(err,1,160)`
* status 408/425/429/500–599 → `"Luaq stream transport " .. status`
* 403 + `{"error":"context_rejected"}` on /open or /read → dedicated abort
  (`"Luaq stream transport 403: context_rejected (startup network route
  changed repeatedly)"`)
* 400 + `{"error":"challenge_expired"}` on /open → challenge refresh signal
* response body capped at 100,663,296 bytes
  (`"Luaq stream transport response limit"`)

## 3. Wire protocol (v4 session API)

Base URL in the sample: `https://lol.sillyfa.de:5959`.
The client itself sets only `Content-Type: application/json` + `POST`.
The Roblox session headers used by the replica (from the captured live
session) are: `Host: localhost:8000`, `Accept: */*`,
`Accept-Encoding: deflate, gzip`,
`Roblox-Game-Id: b0809356-625f-4de4-b80f-980c645a5aad`,
`Roblox-Session-Id: {"GameId": "b0809356-625f-4de4-b80f-980c645a5aad"}`,
`User-Agent: Roblox/WinInet`.

### POST /v4/session/challenge

Request (exact bytes captured from the original client):

```json
{"buildId":"9122f83d-7807-4dc8-961d-1730899feffe","capability":"QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4"}
```

* `buildId` = the kit's `LUAQ_GUARD_CREDENTIAL_V1`/
  `LUAQ_GUARD_CAPABILITY_V1` UUID `9122f83d-7807-4dc8-961d-1730899feffe`
* `capability` = 43-char base64url token, deterministic for this sample
  (identical across every instrumented run; derived from the local key
  material, 32 bytes)
* retried up to 3 times — the `" (after 3 attempts)"` wrapper
  (`"Luaq stream challenge expired repeatedly; network too slow"`)

Response fields the client validates (k61–k68):
`nonce` (string, hex, 32), `issuedAt` (number), `expiresAt` (number,
freshness window 30 s), `revision`, `challengeTag`.
Before validating, the client calls the embedder hook
`LUAQ_SEAL_RESOLVE(baseUrl, path, {buildId, capability})` — captured live:

```
LUAQ_SEAL_RESOLVE("https://lol.sillyfa.de:5959",
                  "/v4/session/challenge",
                  {buildId="9122f83d-…ffe", capability="QPVnoEhb-…jb4"})
```

The hook's return provides the sealed key material for the challenge-tag
HMAC. Without a valid hook result the client fails with
`error("Luaq stream challenge", 0)` — this is the integration point the
obfuscator leaves to the embedding script.

### POST /v4/session/open

Request schema (constant block k58–k78, decoded instruction region
pc175–199): `buildId`, `capability`, `licenseKey` (sealed local license),
`nonce`, `issuedAt`, `expiresAt`, `revision`, `challengeTag`, `proof`
(HMAC-SHA256 over the challenge fields with the session key), 
`responseEncoding` (`raw-v1` | `raw-indexed-v1` | `binary-v1`),
`requestRetryVersion`.

Response: `sessionId`, `salt`, `challengeNonce`, `revision`.

### POST /v4/session/read

Request (root.2.15 constant block): `buildId`, `sessionId`, `revision`,
`sequence`, `region`, `access`. The `access` values are the 22 grant
u32s hardcoded in the orchestrator (k94–k115):

```
3044558202  709982623  2516419057 3568785848 2295045292 3899696253
3147063325 2030804802 1753945894 4263721651   235904083 3644225904
2469484122 2392748321  946738732  642030929 3503797669 2436537814
1260533307  632884829 1403654371 3100839041
```

Response per region: `nonce`, `ciphertext`, `responseTag` (+ optional
`responseEncoding`, `ciphertextBytes` for raw-indexed envelopes).
Limits: 44 regions (`"Luaq stream region count"`), 1 MiB per region
(1048576), envelope validation errors `"Luaq stream region"` /
`"Luaq stream grant"` / `"Luaq stream nonce"`.

## 4. Crypto

The kit's hash backend (probed via FIPS SHA-256 vectors, executor `crypt.hash`
or `EncodingService:ComputeStringHash`) implements HMAC-SHA256 manually
(ipad 0x36 / opad 0x5c visible in the captured hash trace). Label domains
recovered from the constant tables:

| label (k) | tag (k) | use |
| --- | --- | --- |
| `Luaq stream challenge` | `CHALLENGE` | challenge tag / proof |
| `Luaq stream authentication` | `OPEN` | open auth |
| `Luaq stream authentication` | `RESPONSE` / `RESPONSE_BYTES` | per-region response tags |
| `Luaq stream session` | `KEY` | session key derivation |
| (encryption domain) | `ENCRYPTION` | region ciphertext |
| root.2.13 | `LUAQ_STREAM_…_V4\0` | derived label prefix |

Session keys derive from the open response (`salt`, `challengeNonce`) under
the capability token. The 32-char digest returned by root.1 is itself an
input to the second-stage key derivation in `H`
(`j(V, "LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-…")`).

## 5. The streamed payload format

The decrypted regions assemble into a raw envelope (root.2.1):

* magic `LUAQ_RAW_V1\0` (12 bytes)
* 4-byte-aligned length fields (256 / 65536 / 16777216 scale flags,
  8192 minimum, validated by `"Luaq stream raw envelope length"`)
* header with region table; max envelope 1 MiB × 44 regions
* body = the streamed code, loaded by the already-deobfuscated runtime
  (the loadstring/VM re-entry path — the client logs show the payload
  preparing `loadstring` through its sealed loader)

Envelope errors: `"Luaq stream raw envelope"`,
`"Luaq stream raw envelope header"`,
`"Luaq stream raw envelope length"`.

## 6. The replica

`luaq_stream_replica.py` replays the captured signal with the exact session
header set (all six headers on every request) against
`http://localhost:8000`:

```
python3 luaq_stream_replica.py                 # challenge signal only
python3 luaq_stream_replica.py --full          # + open + 44 region reads
python3 luaq_stream_replica.py --json          # machine-readable events
```

`luaq_stream_server.py` is a mock of the /v4/session API implementing the
mapped schema (challenge/open/read with the label-set HMACs) for end-to-end
testing. A complete validated exchange (challenge → open → 44 reads →
1841-byte `LUAQ_RAW_V1` envelope) is in `luaq_stream_evidence/`.

## 7. Provenance summary

* transport cascade, endpoints, field names, grants, limits, labels:
  sealed-chunk constants (disasm k-tables) + decoded instructions
  (`program.json` + `optable.json`, `scripts/luaq_decode_proto.py`)
* exact challenge request bytes, deterministic capability, 3-attempt retry,
  `LUAQ_SEAL_RESOLVE` hook signature: live capture from the original sample
  executed under `scripts/luaq_stream_harness2.py` (rebuilt module + mock
  env; digest-gate bypass + poison neutralization to reach the network path)
* response-shape rules (userdata vs table, pcall-pair results): A/B tests
  against the live client ("returned table"/"returned boolean")

## 8. Live-backend validation (session 7)

The replica's signal was validated against the **live** production backend
(the base URL baked into the sample, `https://lol.sillyfa.de:5959`):

* `POST /v4/session/challenge`, exact client bytes + the full captured
  session header set (all six, `Host: localhost:8000` included — the
  backend accepts the override): **200** with a live challenge:
  `{"buildId":"9122f83d-…","nonce":"<32-char base64url>","issuedAt":…,
  "expiresAt":…+30,"revision":1,"challengeTag":"<43-char base64url>"}`.
  Encoding deltas vs the offline mock: the nonce is base64url (not hex),
  the challengeTag is 43-char base64url (not 64-char hex), and `buildId`
  is echoed. The 30 s freshness window matches the mapping.
* `POST /v4/session/open` with the replica proof construction:
  **403 `{"error":"proof_rejected"}`** — the proof HMAC needs the sealed
  license material (`LUAQ_SEAL_RESOLVE` hook return + `licenseKey`) that
  the embedding script supplies at runtime; it is not present in the
  sample. This is the exact, verified boundary of the replica: the
  challenge leg replicates cleanly, the streamed code itself cannot be
  pulled without the sealed material.

Evidence: `luaq_stream_evidence/real_backend_probe.json` +
`stream_tracking/real_backend_probe.json` (kept fresh by the scheduled
`scripts/luaq_fetch_commit.sh` run).
