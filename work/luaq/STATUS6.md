# Session 6: the stream subsystem — mapped + signal replicated

Task: map the part of luaq that streams more code from the server (or
resolves a sealed payload and loads it), then replicate its signal against
`localhost:8000` with the captured Roblox session headers.

## What was found

1. **The subsystem's location and shape.** The payload VM's second top-level
   proto `root.2` (1,050 instructions, 115 constants) is the stream client;
   its 16 children are the two HTTP transports (lune/executor + Roblox),
   the `LUAQ_RAW_V1\0` envelope parser, the response validators, the label
   builder (`LUAQ_STREAM_…_V4\0`), the 3-attempt retry wrapper and the
   sealed-dependency resolver. `root.1` is the anti-tamper battery whose
   32-char digest return unlocks `root.2` inside `H`'s boot chain; any
   failure exports a silent empty function (poison `error({},0)` → digest
   gate → `return function() end`).

2. **The wire protocol** (all from the sealed constants + decoded
   instructions): base `https://lol.sillyfa.de:5959`,
   `POST /v4/session/challenge` `{buildId, capability}` →
   `POST /v4/session/open` `{buildId, capability, licenseKey, nonce,
   issuedAt, expiresAt, revision, challengeTag, proof, responseEncoding,
   requestRetryVersion}` → `POST /v4/session/read` per region
   `{buildId, sessionId, revision, sequence, region, access}` with 22
   hardcoded grant u32s, 44 regions, 1 MiB/region, response tags
   `nonce/ciphertext/responseTag`. Transport cascade: `@lune/net` →
   `ReplicatedStorage.LuaqSeal` RemoteFunction → `http_request` →
   `http` → `syn` → `HttpService`+`request`. Status signalling: 403
   `context_rejected` (fatal), 400 `challenge_expired` (refresh), 408/425/
   429/5xx (transport error), 100 MiB response cap, 3 challenge attempts.

3. **The crypto.** HMAC-SHA256 (manual ipad/opad, verified in the hash
   trace) over the label domains `Luaq stream challenge`/`CHALLENGE`,
   `Luaq stream authentication`/`OPEN`/`RESPONSE`/`RESPONSE_BYTES`,
   `Luaq stream session`/`KEY`, `ENCRYPTION`, keyed from the open
   response's `salt`/`challengeNonce` under the capability token.

4. **Live capture from the original client.** Harness
   `scripts/luaq_stream_harness2.py` runs the original obfuscated sample
   (rebuilt from exact parts, kit functions call-logged) under a full mock
   environment: pure-Luau SHA-256 (fixed 3 corrupted K constants from the
   session-1 transcription), game/task/crypt/Enum stubs, the FloatCurve
   fingerprint fake (Instance.new("FloatCurve"), FloatCurveKey with
   `typeof` support, stable `Enum.KeyInterpolationMode.Linear`, sorted-key
   SetKeys, linear interpolation — passes the probe that gates the
   Roblox-class runtime), a JSON codec, a mock `http_request` transport and
   pcall/error/type/tostring spies. Two micro-patches were required to
   reach the network path: the digest gate (`p,V=K(o,q)`) is bypassed with
   a fake 32-char digest and the kit's poison is neutralized to a logged
   no-op. Result — the client's actual request, byte-exact and
   deterministic across runs:

   ```
   POST https://lol.sillyfa.de:5959/v4/session/challenge
   Content-Type: application/json
   {"buildId":"9122f83d-7807-4dc8-961d-1730899feffe",
    "capability":"QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4"}
   ```

   retried 3×. The embedder hook was captured live:
   `LUAQ_SEAL_RESOLVE(baseUrl, path, {buildId, capability})` — its return
   feeds the challenge-tag HMAC; without valid sealed material the client
   dies with `error("Luaq stream challenge", 0)`. That is the integration
   point the obfuscator leaves to the embedding script, and the reason the
   open/read legs cannot be completed against arbitrary responses without
   the real license material.

5. **Response-shape rules** (found by A/B tests against the live client):
   the transport result must be a pcall-style pair whose response is a
   table (lune mode) or userdata (Roblox mode — entered when the HttpService
   JSON codec is consulted); violations produce
   `"Luaq stream transport returned " .. type(rsp)`.

## Deliverables (download/)

| file | what |
| --- | --- |
| `luaq_stream_protocol_map.md` | the full protocol map (this session's core) |
| `luaq_stream_replica.py` | signal replica: challenge (+ open + reads with `--full`), all 6 session headers on every request, targets `http://localhost:8000` |
| `luaq_stream_server.py` | mock /v4/session server implementing the mapped schema |
| `luaq_stream_evidence/original_client_capture.txt` | the original client's captured signal (3 attempts, SEAL-RESOLVE hook, outcome) |
| `luaq_stream_evidence/replica_run.log` | full replica exchange (challenge → open → 44 reads) |
| `luaq_stream_evidence/mock_server.log` | server side of the same exchange |
| `luaq_stream_evidence/streamed_envelope.bin` | the assembled 1841-byte `LUAQ_RAW_V1` envelope |
| `luaq_stream_evidence/luaq_stream_harness*.py`, `luaq_decode_proto.py` | the instrumented-execution tooling |

## Validation

* replica ↔ mock end-to-end on :8000: challenge accepted → session opened →
  all 44 regions read and tag-verified → envelope magic checked and saved
  (exit 0).
* The replica's request bytes match the original client's capture exactly
  (same method, path, Content-Type, body fields and values).
* `luaq_decode_proto.py` (optable-driven instruction renderer) reproduces
  the transport/validation semantics that the dynamic A/B tests confirmed.

## Known limits

* The proof/tag computations in the replica follow the documented label
  construction but the exact byte layout of the HMAC messages is a
  best-effort reconstruction — the sealed material needed to observe a
  full happy path (license key + resolver return) is not present in the
  sample.
* `licenseKey` is carried in the /open request but its value is sealed in
  the kit (empty in the replica; the mock server accepts it).
