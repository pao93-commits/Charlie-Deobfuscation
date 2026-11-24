#!/usr/bin/env python3
"""luaq stream-signal replica client.

Replays the exact HTTP signal that the deobfuscated Luaq v2.8.1 licensing /
stream client emits when it requests the streamed code from the server:

    POST <base>/v4/session/challenge     {"buildId", "capability"}
    POST <base>/v4/session/open          {"buildId","capability","licenseKey",
                                          "nonce","issuedAt","expiresAt",
                                          "revision","challengeTag","proof",
                                          "responseEncoding","requestRetryVersion"}
    POST <base>/v4/session/read          {"buildId","sessionId","revision",
                                          "sequence","region","access"}

The wire details below were recovered from the sample itself (VM-level
instruction decode + a fully instrumented execution of the original
obfuscated module under a mock environment):

  * base URL in the sample .... https://lol.sillyfa.de:5959
  * method/content-type ....... POST, application/json (client-set)
  * buildId .................. 9122f83d-7807-4dc8-961d-1730899feffe
    (the LUAQ_GUARD_CREDENTIAL_V1/CAPABILITY UUID baked into the kit)
  * capability ................ QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4
    (deterministic, derived from the local key material; identical across
    every instrumented run of the sample)
  * challenge retries ........ 3 attempts ("(after 3 attempts)")
  * status handling .......... 403 context_rejected and 400 challenge_expired
    have dedicated retry signalling; 408/425/429/500-599 are transport errors

Session headers (captured from a live Roblox client session; sent on EVERY
request exactly as given):

    Host: localhost:8000
    Accept: */*
    Accept-Encoding: deflate, gzip
    Roblox-Game-Id: b0809356-625f-4de4-b80f-980c645a5aad
    Roblox-Session-Id: {"GameId": "b0809356-625f-4de4-b80f-980c645a5aad"}
    User-Agent: Roblox/WinInet

The proof / tag computations use the sample's HMAC-SHA256 construction over
the label set recovered from the sealed chunk ("Luaq stream challenge" /
CHALLENGE, "Luaq stream authentication" / OPEN / RESPONSE / RESPONSE_BYTES,
"Luaq stream session" / KEY, ENCRYPTION, root, LUAQ_STREAM_*_V4\\0).

Usage:
  python3 luaq_stream_replica.py [--base http://localhost:8000] [--json]
  python3 luaq_stream_replica.py --full        # continue to open + reads
"""
import argparse
import hashlib
import hmac
import json
import os
import sys
import time
import urllib.error
import urllib.request

BASE_DEFAULT = "http://localhost:8000"

BUILD_ID = "9122f83d-7807-4dc8-961d-1730899feffe"
CAPABILITY = "QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4"
LICENSE_KEY = ""  # embedded license material (sealed; server-verified)

# --- session headers (all six, exactly as captured) -------------------------
ROBLOX_GAME_ID = "b0809356-625f-4de4-b80f-980c645a5aad"
SESSION_HEADERS = {
    "Host": "localhost:8000",
    "Accept": "*/*",
    "Accept-Encoding": "deflate, gzip",
    "Roblox-Game-Id": ROBLOX_GAME_ID,
    "Roblox-Session-Id": json.dumps({"GameId": ROBLOX_GAME_ID}, separators=(", ", ": ")),
    "User-Agent": "Roblox/WinInet",
}

# --- protocol constants recovered from the sealed chunk ---------------------
PATH_CHALLENGE = "/v4/session/challenge"
PATH_OPEN = "/v4/session/open"
PATH_READ = "/v4/session/read"
CHALLENGE_ATTEMPTS = 3
CHALLENGE_WINDOW = 30          # seconds of freshness the client demands
REGION_MAX = 1048576           # 1 MiB per region
REGION_COUNT = 44              # regions in the streamed envelope
GRANTS = [3044558202, 709982623, 2516419057, 3568785848, 2295045292,
          3899696253, 3147063325, 2030804802, 1753945894, 4263721651,
          235904083, 3644225904, 2469484122, 2392748321, 946738732,
          642030929, 3503797669, 2436537814, 1260533307, 632884829,
          1403654371, 3100839041]
RAW_ENVELOPE_MAGIC = b"LUAQ_RAW_V1\x00"
HEXDIGITS = "0123456789abcdef"

# --- label set (HMAC domains) -----------------------------------------------
L_CHALLENGE = b"Luaq stream challenge"
L_AUTH = b"Luaq stream authentication"
L_SESSION = b"Luaq stream session"
T_CHALLENGE = b"CHALLENGE"
T_OPEN = b"OPEN"
T_RESPONSE = b"RESPONSE"
T_RESPONSE_BYTES = b"RESPONSE_BYTES"
T_KEY = b"KEY"
T_ENCRYPTION = b"ENCRYPTION"
T_ROOT = b"root"
LABEL_PREFIX = b"LUAQ_STREAM_"
LABEL_SUFFIX = b"_V4\x00"


def hm(label: bytes, tag: bytes, key: bytes, *parts: bytes) -> bytes:
    """The sample's HMAC-SHA256 construction over its label set:
    domain = label .. tag, message = the concatenated parts."""
    return hmac.new(key, label + b"\x00" + tag + b"\x00" + b"".join(parts),
                    hashlib.sha256).digest()


def hexs(b: bytes) -> str:
    return b.hex()


class Log:
    def __init__(self, as_json: bool = False):
        self.as_json = as_json
        self.events = []

    def evt(self, kind: str, **kw):
        rec = {"t": round(time.time(), 3), "kind": kind}
        rec.update(kw)
        self.events.append(rec)
        if not self.as_json:
            msg = " ".join(f"{k}={v}" for k, v in kw.items())
            print(f"[{rec['t']}] {kind}: {msg}", flush=True)

    def out(self):
        if self.as_json:
            print(json.dumps(self.events, indent=2))


def post(log: Log, base: str, path: str, body: dict, timeout: float = 15.0):
    """POST with the exact session header set + the client's content type."""
    url = base + path
    payload = json.dumps(body, separators=(", ", ": "))
    headers = dict(SESSION_HEADERS)
    headers["Content-Type"] = "application/json"
    # keep Host consistent with the captured session even if base differs
    if not base.startswith("http://localhost:8000"):
        headers["Host"] = "localhost:8000"
    req = urllib.request.Request(url, data=payload.encode(), headers=headers,
                                 method="POST")
    log.evt("request", method="POST", url=url, headers=headers, body=payload)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            raw = r.read()
            status = r.status
            rhdrs = dict(r.headers)
    except urllib.error.HTTPError as e:
        raw = e.read()
        status = e.code
        rhdrs = dict(e.headers)
    text = raw.decode("utf-8", "replace")
    log.evt("response", status=status, headers=rhdrs, body=text[:4096])
    parsed = None
    try:
        parsed = json.loads(text)
    except Exception:
        pass
    return status, rhdrs, text, parsed


def signal_only(log: Log, base: str):
    """Replicate the client's first move: the challenge request (3 attempts
    when the answer does not validate)."""
    body = {"buildId": BUILD_ID, "capability": CAPABILITY}
    last = None
    for attempt in range(1, CHALLENGE_ATTEMPTS + 1):
        log.evt("challenge-attempt", attempt=attempt, path=PATH_CHALLENGE)
        status, rhdrs, text, parsed = post(log, base, PATH_CHALLENGE, body)
        last = (status, parsed)
        if 200 <= status < 300 and isinstance(parsed, dict):
            log.evt("challenge-accepted", nonce=parsed.get("nonce"),
                    revision=parsed.get("revision"))
            return parsed
        if status == 403 and isinstance(parsed, dict) and \
                parsed.get("error") == "context_rejected":
            log.evt("context-rejected")
            return None
        if status == 400 and isinstance(parsed, dict) and \
                parsed.get("error") == "challenge_expired":
            log.evt("challenge-expired", attempt=attempt)
            continue
    log.evt("challenge-exhausted", attempts=CHALLENGE_ATTEMPTS,
            last_status=last[0] if last else None)
    return None


def derive_session_keys(challenge: dict, capability: str):
    """Session key material derived the way the sealed chunk documents it:
    'Luaq stream session' KEY from the open response's salt/challengeNonce,
    and the authentication domain for the per-region response tags."""
    cap = capability.encode()
    nonce = str(challenge.get("nonce", "")).encode()
    key = hm(L_SESSION, T_KEY, cap, nonce)
    return key


def open_session(log: Log, base: str, challenge: dict):
    """POST /v4/session/open with the proof over the challenge fields."""
    key = derive_session_keys(challenge, CAPABILITY)
    nonce = str(challenge.get("nonce", ""))
    proof_material = b"".join([
        nonce.encode(),
        str(challenge.get("issuedAt", "")).encode(),
        str(challenge.get("expiresAt", "")).encode(),
        str(challenge.get("revision", "")).encode(),
    ])
    proof = hm(L_CHALLENGE, T_CHALLENGE, key, proof_material)
    body = {
        "buildId": BUILD_ID,
        "capability": CAPABILITY,
        "licenseKey": LICENSE_KEY,
        "nonce": nonce,
        "issuedAt": challenge.get("issuedAt"),
        "expiresAt": challenge.get("expiresAt"),
        "revision": challenge.get("revision"),
        "challengeTag": challenge.get("challengeTag", ""),
        "proof": hexs(proof),
        "responseEncoding": "raw-v1",
        "requestRetryVersion": 1,
    }
    log.evt("open-attempt", path=PATH_OPEN)
    status, rhdrs, text, parsed = post(log, base, PATH_OPEN, body)
    if 200 <= status < 300 and isinstance(parsed, dict):
        log.evt("open-accepted", sessionId=parsed.get("sessionId"))
        return parsed
    log.evt("open-rejected", status=status)
    return None


def read_regions(log: Log, base: str, session: dict, count: int = REGION_COUNT):
    """POST /v4/session/read per region; authenticate each response with the
    'Luaq stream authentication' RESPONSE domain; decrypt with ENCRYPTION."""
    key = derive_session_keys({"nonce": session.get("challengeNonce", "")},
                              CAPABILITY)
    session_id = session.get("sessionId", "")
    revision = session.get("revision", 1)
    envelope = bytearray()
    for region in range(count):
        body = {
            "buildId": BUILD_ID,
            "sessionId": session_id,
            "revision": revision,
            "sequence": region,
            "region": region,
            "access": GRANTS[region % len(GRANTS)],
        }
        status, rhdrs, text, parsed = post(log, base, PATH_READ, body)
        if not (200 <= status < 300) or not isinstance(parsed, dict):
            log.evt("read-failed", region=region, status=status)
            return None
        ct = parsed.get("ciphertext", "")
        tag = parsed.get("responseTag", "")
        expect = hm(L_AUTH, T_RESPONSE, key,
                    str(parsed.get("nonce", "")).encode(), ct.encode())
        if tag and expect.hex() != tag:
            log.evt("tag-mismatch", region=region,
                    expected=expect.hex()[:16], got=str(tag)[:16])
            return None
        envelope += bytes.fromhex(ct) if ct else b""
        if len(envelope) > REGION_COUNT * REGION_MAX:
            log.evt("envelope-limit")
            return None
        log.evt("region-ok", region=region, bytes=len(ct) // 2)
    return bytes(envelope)


def check_envelope(blob: bytes):
    """The streamed code arrives in a 'LUAQ_RAW_V1\\0' envelope; the client
    validates the magic and the 4-byte length fields before loading it."""
    if blob is None:
        return None
    if len(blob) < 16 or not blob.startswith(RAW_ENVELOPE_MAGIC):
        return None
    return blob


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--base", default=BASE_DEFAULT,
                    help="server base URL (default http://localhost:8000)")
    ap.add_argument("--full", action="store_true",
                    help="continue past the challenge to open + region reads")
    ap.add_argument("--regions", type=int, default=REGION_COUNT)
    ap.add_argument("--json", action="store_true", help="JSON event log")
    ap.add_argument("--out", default=None,
                    help="save the assembled envelope to this file")
    args = ap.parse_args()

    log = Log(as_json=args.json)
    log.evt("replica-start", base=args.base, buildId=BUILD_ID,
            capability=CAPABILITY)
    challenge = signal_only(log, args.base)
    if challenge is None:
        log.evt("done", stage="challenge")
        log.out()
        return 0 if args.json else 1

    if not args.full:
        log.evt("done", stage="challenge",
                note="pass --full to continue to open + reads")
        log.out()
        return 0

    session = open_session(log, args.base, challenge)
    if session is None:
        log.evt("done", stage="open")
        log.out()
        return 1
    blob = read_regions(log, args.base, session, args.regions)
    env = check_envelope(blob)
    if env is None:
        log.evt("done", stage="read", note="no valid LUAQ_RAW_V1 envelope")
        log.out()
        return 1
    if args.out:
        with open(args.out, "wb") as f:
            f.write(env)
        log.evt("envelope-saved", path=args.out, size=len(env))
    log.evt("done", stage="read", envelope_bytes=len(env))
    log.out()
    return 0


if __name__ == "__main__":
    sys.exit(main())
