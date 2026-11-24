#!/usr/bin/env python3
"""Mock of the Luaq v2.8.1 stream server (/v4/session/*).

Implements the protocol as mapped from the deobfuscated client, so the
replica client (luaq_stream_replica.py) can be exercised end-to-end
against http://localhost:8000.

  POST /v4/session/challenge -> {"nonce","issuedAt","expiresAt","revision",
                                  "challengeTag"}
  POST /v4/session/open      -> {"sessionId","salt","challengeNonce",
                                  "revision"}
  POST /v4/session/read      -> {"nonce","ciphertext","responseTag"}

The tags are produced with the same HMAC-SHA256 label construction the
client uses, keyed with the capability-derived session key (mock license
material). The region payloads assemble into a LUAQ_RAW_V1 envelope that
carries a marker payload (not the real streamed code).

Usage: python3 luaq_stream_server.py [--port 8000] [--seed hex]
"""
import argparse
import hashlib
import hmac
import json
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BUILD_ID = "9122f83d-7807-4dc8-961d-1730899feffe"
CAPABILITY = "QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4"

L_CHALLENGE = b"Luaq stream challenge"
L_AUTH = b"Luaq stream authentication"
L_SESSION = b"Luaq stream session"
T_CHALLENGE = b"CHALLENGE"
T_OPEN = b"OPEN"
T_RESPONSE = b"RESPONSE"
T_RESPONSE_BYTES = b"RESPONSE_BYTES"
T_KEY = b"KEY"
T_ENCRYPTION = b"ENCRYPTION"

REGION_COUNT = 44
RAW_ENVELOPE_MAGIC = b"LUAQ_RAW_V1\x00"

SEED = bytes.fromhex(
    "9122f83d78074dc8961d1730899feffe"
    "9122f83d78074dc8961d1730899feffe")


def hm(label, tag, key, *parts):
    return hmac.new(key, label + b"\x00" + tag + b"\x00" + b"".join(parts),
                    hashlib.sha256).digest()


def session_key(capability: str, nonce: str) -> bytes:
    return hm(L_SESSION, T_KEY, capability.encode(), nonce.encode())


class State:
    sessions = {}
    next_id = 1


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, fmt, *args):
        print(f"[server] {self.address_string()} {fmt % args}", flush=True)

    # ------------------------------------------------------------------ util
    def _json(self, code: int, obj: dict):
        body = json.dumps(obj).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _read_body(self):
        n = int(self.headers.get("Content-Length") or 0)
        raw = self.rfile.read(n) if n else b"{}"
        try:
            return json.loads(raw)
        except Exception:
            return {}

    # ------------------------------------------------------------- endpoints
    def do_POST(self):
        req = self._read_body()
        print(f"[server] POST {self.path} headers={dict(self.headers)} "
              f"body={json.dumps(req, separators=(',', ':'))}", flush=True)
        if self.path == "/v4/session/challenge":
            return self.challenge(req)
        if self.path == "/v4/session/open":
            return self.open(req)
        if self.path == "/v4/session/read":
            return self.read(req)
        return self._json(404, {"error": "no_scenario"})

    def challenge(self, req):
        if req.get("buildId") != BUILD_ID:
            return self._json(403, {"error": "context_rejected"})
        nonce = hashlib.sha256(
            SEED + str(time.time_ns()).encode()).hexdigest()[:32]
        now = int(time.time())
        rev = 1
        key = session_key(req.get("capability", CAPABILITY), nonce)
        tag = hm(L_CHALLENGE, T_CHALLENGE, key, nonce.encode(),
                 str(now).encode(), str(now + 25).encode(), str(rev).encode())
        return self._json(200, {
            "nonce": nonce,
            "issuedAt": now,
            "expiresAt": now + 25,
            "revision": rev,
            "challengeTag": tag.hex(),
        })

    def open(self, req):
        nonce = str(req.get("nonce", ""))
        key = session_key(req.get("capability", CAPABILITY), nonce)
        expect = hm(L_CHALLENGE, T_CHALLENGE, key, nonce.encode(),
                    str(req.get("issuedAt", "")).encode(),
                    str(req.get("expiresAt", "")).encode(),
                    str(req.get("revision", "")).encode())
        if req.get("proof") != expect.hex():
            return self._json(400, {"error": "challenge_expired"})
        sid = f"{State.next_id:08x}" + "00" * 12
        State.next_id += 1
        salt = hashlib.sha256(SEED + b"salt").hexdigest()[:16]
        chnonce = hashlib.sha256(SEED + sid.encode()).hexdigest()[:32]
        # the per-region tag key is re-derived from the session challengeNonce
        rkey = session_key(req.get("capability", CAPABILITY), chnonce)
        State.sessions[sid] = {
            "key": rkey, "revision": req.get("revision", 1),
            "capability": req.get("capability", CAPABILITY),
        }
        return self._json(200, {
            "sessionId": sid,
            "salt": salt,
            "challengeNonce": chnonce,
            "revision": req.get("revision", 1),
        })

    def read(self, req):
        sid = str(req.get("sessionId", ""))
        sess = State.sessions.get(sid)
        if sess is None:
            return self._json(403, {"error": "context_rejected"})
        region = int(req.get("region", 0))
        if region < 0 or region >= REGION_COUNT:
            return self._json(400, {"error": "bad_region"})
        # deterministic per-region marker ciphertext; the real server streams
        # encrypted code regions here. region 0 opens the LUAQ_RAW_V1
        # envelope the client validates before loading the streamed code.
        if region == 0:
            body = (RAW_ENVELOPE_MAGIC +
                    (REGION_COUNT * 42 + 16).to_bytes(4, "little") +
                    b"MOCK-STREAMED-CODE\n")
        else:
            body = (b"REGION" + region.to_bytes(4, "little") +
                    hashlib.sha256(SEED + bytes([region])).digest())
        chunk = body
        nonce = hashlib.sha256(SEED + sid.encode() +
                               bytes([region])).hexdigest()[:32]
        tag = hm(L_AUTH, T_RESPONSE, sess["key"], nonce.encode(),
                 chunk.hex().encode())
        return self._json(200, {
            "nonce": nonce,
            "ciphertext": chunk.hex(),
            "responseTag": tag.hex(),
        })


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=8000)
    args = ap.parse_args()
    srv = ThreadingHTTPServer(("0.0.0.0", args.port), Handler)
    print(f"[server] luaq stream mock on :{args.port}", flush=True)
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
