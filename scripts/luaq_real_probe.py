#!/usr/bin/env python3
"""One-shot probe of the REAL luaq stream backend (lol.sillyfa.de:5959).

Follows the mapped v4 session API exactly as the client does:
  1. POST /v4/session/challenge  {buildId, capability}   (exact client bytes)
  2. POST /v4/session/open       {full field set incl. proof}
Every request carries the FULL captured session header set (all six:
Host, Accept, Accept-Encoding, Roblox-Game-Id, Roblox-Session-Id,
User-Agent) plus the client's own Content-Type.

The proof uses the replica's HMAC-SHA256 label construction
("Luaq stream challenge"/CHALLENGE keyed from "Luaq stream session"/KEY
over the capability + challenge nonce). The sealed license material
(LUAQ_SEAL_RESOLVE hook return + licenseKey) is NOT in the sample, so a
rejection here marks the honest boundary of the replica.

Writes a JSON report to --out.
"""
import hashlib
import hmac
import json
import sys
import time
import urllib.error
import urllib.request

BASE = "https://lol.sillyfa.de:5959"
BUILD_ID = "9122f83d-7807-4dc8-961d-1730899feffe"
CAPABILITY = "QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4"
CHALLENGE_BODY = ('{"buildId":"%s","capability":"%s"}'
                  % (BUILD_ID, CAPABILITY)).encode()

SESSION_HEADERS = {
    "Host": "localhost:8000",
    "Accept": "*/*",
    "Accept-Encoding": "deflate, gzip",
    "Roblox-Game-Id": "b0809356-625f-4de4-b80f-980c645a5aad",
    "Roblox-Session-Id": '{"GameId": "b0809356-625f-4de4-b80f-980c645a5aad"}',
    "User-Agent": "Roblox/WinInet",
}

L_CHALLENGE = b"Luaq stream challenge"
L_SESSION = b"Luaq stream session"
T_CHALLENGE = b"CHALLENGE"
T_KEY = b"KEY"


def hm(label, tag, key, *parts):
    return hmac.new(key, label + b"\x00" + tag + b"\x00" + b"".join(parts),
                    hashlib.sha256).digest()


def post(path, body_bytes):
    headers = dict(SESSION_HEADERS)
    headers["Content-Type"] = "application/json"
    req = urllib.request.Request(BASE + path, data=body_bytes,
                                 headers=headers, method="POST")
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            return r.status, dict(r.headers), r.read()
    except urllib.error.HTTPError as e:
        return e.code, dict(e.headers), e.read()


def main():
    report = {"base": BASE, "ts": time.time(), "headers_used":
              list(SESSION_HEADERS.keys()) + ["Content-Type"]}
    # --- 1. challenge ------------------------------------------------------
    st, rh, raw = post("/v4/session/challenge", CHALLENGE_BODY)
    report["challenge"] = {"status": st, "body": raw.decode("utf-8", "replace")}
    print("challenge:", st, raw[:300].decode("utf-8", "replace"))
    try:
        ch = json.loads(raw)
    except Exception:
        ch = None
    if st != 200 or not isinstance(ch, dict) or "nonce" not in ch:
        report["outcome"] = "challenge failed"
        json.dump(report, open(sys.argv[1], "w"), indent=2)
        return 1

    # --- 2. open (proof per the replica construction) -----------------------
    key = hm(L_SESSION, T_KEY, CAPABILITY.encode(), ch["nonce"].encode())
    proof = hm(L_CHALLENGE, T_CHALLENGE, key,
               ch["nonce"].encode(), str(ch["issuedAt"]).encode(),
               str(ch["expiresAt"]).encode(), str(ch["revision"]).encode())
    body = {
        "buildId": BUILD_ID,
        "capability": CAPABILITY,
        "licenseKey": "",
        "nonce": ch["nonce"],
        "issuedAt": ch["issuedAt"],
        "expiresAt": ch["expiresAt"],
        "revision": ch["revision"],
        "challengeTag": ch.get("challengeTag", ""),
        "proof": proof.hex(),
        "responseEncoding": "raw-v1",
        "requestRetryVersion": 1,
    }
    st2, rh2, raw2 = post("/v4/session/open",
                          json.dumps(body, separators=(", ", ": ")).encode())
    report["open"] = {"status": st2, "body": raw2.decode("utf-8", "replace")}
    print("open:", st2, raw2[:300].decode("utf-8", "replace"))
    ok = st2 == 200
    report["outcome"] = ("open accepted" if ok else
                         "open rejected - sealed license material required")
    json.dump(report, open(sys.argv[1], "w"), indent=2)
    print("outcome:", report["outcome"])
    return 0


if __name__ == "__main__":
    sys.exit(main())
