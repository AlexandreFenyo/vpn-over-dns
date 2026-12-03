#!/usr/bin/env python3
"""Minimal App Store Connect API client (stdlib + openssl): asc.py METHOD PATH [JSON body | @file]
Key: ~/.appstoreconnect/private_keys/AuthKey_<key_id>.p8 (never leaves this Mac), ids in ~/.appstoreconnect/config.json."""
import base64, json, os, subprocess, sys, time, urllib.request, urllib.error

# ~/.appstoreconnect/config.json: {"key_id": "...", "issuer": "..."} (kept out of the public repository)
_CONF = json.load(open(os.path.expanduser("~/.appstoreconnect/config.json")))
KEY_ID = os.environ.get("ASC_KEY_ID", _CONF["key_id"])
ISSUER = os.environ.get("ASC_ISSUER", _CONF["issuer"])
KEY = os.path.expanduser(f"~/.appstoreconnect/private_keys/AuthKey_{KEY_ID}.p8")

def b64(b): return base64.urlsafe_b64encode(b).rstrip(b"=")

def der_to_raw(der):
    # ECDSA-Sig-Value ::= SEQUENCE { r INTEGER, s INTEGER } -> r||s, 32 bytes each
    i = 2 if der[1] < 0x80 else 2 + (der[1] & 0x7f)
    out = b""
    for _ in range(2):
        assert der[i] == 2
        n = der[i + 1]; v = der[i + 2:i + 2 + n]; i += 2 + n
        out += v.lstrip(b"\0").rjust(32, b"\0")
    return out

def token():
    h = b64(json.dumps({"alg": "ES256", "kid": KEY_ID, "typ": "JWT"}).encode())
    now = int(time.time())
    p = b64(json.dumps({"iss": ISSUER, "iat": now, "exp": now + 1200, "aud": "appstoreconnect-v1"}).encode())
    msg = h + b"." + p
    der = subprocess.run(["openssl", "dgst", "-sha256", "-sign", KEY], input=msg, capture_output=True, check=True).stdout
    return (msg + b"." + b64(der_to_raw(der))).decode()

def call(method, path, body=None):
    url = path if path.startswith("http") else "https://api.appstoreconnect.apple.com" + path
    data = None if body is None else json.dumps(body).encode()
    req = urllib.request.Request(url, data=data, method=method,
                                 headers={"Authorization": "Bearer " + token(), "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            txt = r.read().decode()
            return r.status, (json.loads(txt) if txt else None)
    except urllib.error.HTTPError as e:
        txt = e.read().decode()
        return e.code, (json.loads(txt) if txt.startswith("{") else txt)

if __name__ == "__main__":
    body = None
    if len(sys.argv) > 3:
        a = sys.argv[3]
        body = json.load(open(a[1:])) if a.startswith("@") else json.loads(a)
    st, js = call(sys.argv[1], sys.argv[2], body)
    print(st)
    print(json.dumps(js, indent=1, ensure_ascii=False))
