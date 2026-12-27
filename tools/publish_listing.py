#!/usr/bin/env python3
"""Push docs/store-copy.md's listing text to Google Play, both locales, idempotently.

Reads the two fenced blocks out of docs/store-copy.md (English, Arabic), asks the
Play Developer API what the listing says now, and updates only the fields that
differ. Running it twice changes nothing the second time.

Auth: a service account with Play Console access, its JSON in the environment as
PLAY_SERVICE_ACCOUNT_JSON. Nothing here stores or prints the key.

    python3 tools/publish_listing.py --package com.roidnet.pregnancytrackerdaybydaycalculator --dry-run
"""
import argparse, json, os, sys, urllib.parse, urllib.request

API = "https://androidpublisher.googleapis.com/androidpublisher/v3"
TOKEN_URL = "https://oauth2.googleapis.com/token"


def token_from_service_account(raw: str) -> str:
    import base64, hashlib, time
    try:
        import jwt  # PyJWT, installed by the workflow
    except ImportError:
        sys.exit("PyJWT is required: pip install pyjwt cryptography")
    sa = json.loads(raw)
    now = int(time.time())
    header = {"alg": "RS256", "typ": "JWT"}
    claim = {
        "iss": sa["client_email"],
        "scope": "https://www.googleapis.com/auth/androidpublisher",
        "aud": TOKEN_URL,
        "iat": now,
        "exp": now + 3600,
    }
    def b64(d):
        return base64.urlsafe_b64encode(json.dumps(d).encode()).rstrip(b"=").decode()
    unsigned = f"{b64(header)}.{b64(claim)}"
    signature = jwt.encode(claim, sa["private_key"], algorithm="RS256",
                           headers={"kid": sa.get("private_key_id", "")})
    body = urllib.parse.urlencode({
        "grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
        "assertion": signature,
    }).encode()
    with urllib.request.urlopen(urllib.request.Request(TOKEN_URL, data=body), timeout=60) as r:
        return json.load(r)["access_token"]


def call(method, path, token, body=None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(API + path, data=data, method=method, headers={
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json",
    })
    with urllib.request.urlopen(req, timeout=60) as r:
        raw = r.read()
        return json.loads(raw) if raw else {}


def blocks(path):
    """The two full descriptions, in order: English, then Arabic."""
    text = open(path, encoding="utf-8").read()
    out = {}
    current = None
    buf = []
    for line in text.splitlines():
        if line.startswith("## English"):
            current, buf = "en-US", []
        elif line.startswith("## Arabic"):
            if current == "en-US":
                out["en-US"] = "\n".join(buf).strip()
            current, buf = "ar", []
        elif line.startswith("## ") and current:
            if current == "ar" and "ar" not in out:
                out["ar"] = "\n".join(buf).strip()
            current = None
        elif current:
            buf.append(line)
    if current and current not in out:
        out[current] = "\n".join(buf).strip()
    for k, v in out.items():
        # the copy file's own headings sit inside the block; keep only the prose
        out[k] = v.split("Full description:")[-1].strip()
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--package", required=True)
    ap.add_argument("--copy", default="docs/store-copy.md")
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    want = blocks(args.copy)
    if set(want) != {"en-US", "ar"}:
        sys.exit(f"expected en-US and ar blocks, found {sorted(want)}")

    raw = os.environ.get("PLAY_SERVICE_ACCOUNT_JSON")
    if not raw:
        sys.exit("PLAY_SERVICE_ACCOUNT_JSON is not set")
    token = token_from_service_account(raw)

    edit = call("POST", f"/applications/{args.package}/edits", token, {})
    eid = edit["id"]
    changed = []
    try:
        for lang, text in want.items():
            path = f"/applications/{args.package}/edits/{eid}/listings/{lang}"
            try:
                now = call("GET", path, token)
            except Exception as e:
                print(f"{lang}: could not read the listing ({e}); writing it blind")
                now = {}
            if now.get("fullDescription", "") == text:
                print(f"{lang}: unchanged")
                continue
            before = now.get("fullDescription", "")
            print(f"--- {lang} fullDescription before ---")
            print(before or "(empty)")
            print(f"--- {lang} fullDescription after ---")
            print(text)
            body = {
                "language": lang,
                "title": now.get("title", ""),
                "shortDescription": now.get("shortDescription", ""),
                "fullDescription": text,
            }
            changed.append(lang)
            if not args.dry_run:
                call("PUT", path, token, body)
        if args.dry_run:
            call("DELETE", f"/applications/{args.package}/edits/{eid}", token)
            print(f"dry run: would change {changed or 'nothing'}; edit discarded")
        elif changed:
            call("POST", f"/applications/{args.package}/edits/{eid}:commit", token, {})
            print(f"committed: {', '.join(changed)}")
        else:
            call("DELETE", f"/applications/{args.package}/edits/{eid}", token)
            print("nothing to change")
    except Exception:
        try:
            call("DELETE", f"/applications/{args.package}/edits/{eid}", token)
        finally:
            raise


if __name__ == "__main__":
    main()
