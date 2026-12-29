#!/usr/bin/env python3
"""Read-only store state for pregnancytrackerdaybydaycalculator.

Play (tracks, bundles, subscriptions, one-time products), App Store
Connect (app, versions, IAPs, subscription groups), RevenueCat
(project matched by app package/bundle, products, entitlements,
offerings). Prints identifiers and prices only; never secret values.
"""
import base64
import json
import os
import time
import urllib.error
import urllib.parse
import urllib.request

PKG = "com.roidnet.pregnancytrackerdaybydaycalculator"
ASC_KEY_ID = "XNCL6YSP92"
ASC_ISSUER = "b2ce6a35-e81a-49bf-8d70-71266b8ae739"


def http(method, url, token=None, body=None):
    data = json.dumps(body).encode() if body is not None else None
    headers = {"Accept": "application/json", "Content-Type": "application/json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, data=data, method=method, headers=headers)
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            raw = resp.read()
            return resp.status, json.loads(raw or b"{}")
    except urllib.error.HTTPError as e:
        if e.code == 429:
            raise SystemExit("429 STOP")
        try:
            return e.code, json.loads(e.read() or b"{}")
        except Exception:
            return e.code, {}


# ---------------- Google Play ----------------
def play():
    print("== PLAY ==")
    try:
        from google.auth.transport.requests import AuthorizedSession
        from google.oauth2 import service_account

        sa = os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get(
            "FIREBASE_SA_JSON", ""
        )
        info = json.loads(sa)
        creds = service_account.Credentials.from_service_account_info(
            info, scopes=["https://www.googleapis.com/auth/androidpublisher"]
        )
        s = AuthorizedSession(creds)
    except Exception as e:  # noqa: BLE001
        print("PLAY_AUTH_FAIL", type(e).__name__, str(e)[:200])
        return
    b = "https://androidpublisher.googleapis.com/androidpublisher/v3/applications"

    def call(method, path, body=None):
        r = s.request(method, f"{b}/{PKG}{path}", json=body, timeout=60)
        try:
            return r.status_code, r.json()
        except Exception:
            return r.status_code, {}

    st, edit = call("POST", "/edits", {})
    print("edit", st)
    if st != 200:
        print("PLAY_EDIT_FAIL", json.dumps(edit)[:300])
        return
    eid = edit["id"]
    st, tracks = call("GET", f"/edits/{eid}/tracks")
    for tr in tracks.get("tracks", []):
        for rel in tr.get("releases", []):
            print(
                "TRACK",
                tr.get("track"),
                rel.get("status"),
                rel.get("name"),
                "codes",
                rel.get("versionCodes"),
            )
    st, bundles = call("GET", f"/edits/{eid}/bundles")
    codes = [x.get("versionCode") for x in bundles.get("bundles", [])]
    print("BUNDLES", st, "max", max(codes) if codes else None, "count", len(codes))
    st, details = call("GET", f"/edits/{eid}/details")
    print("DETAILS", st, json.dumps(details)[:300])
    call("DELETE", f"/edits/{eid}")
    st, subs = call("GET", "/subscriptions")
    print("SUBS", st)
    for sub in subs.get("subscriptions", []):
        for bp in sub.get("basePlans", []):
            prices = []
            for rc in bp.get("regionalConfigs", []):
                p = rc.get("price") or {}
                if rc.get("regionCode") in ("US", "TR", "SA", "AE", "EG"):
                    prices.append(
                        f"{rc.get('regionCode')}={p.get('units')}.{int(p.get('nanos',0))//10000000:02d}{p.get('currencyCode')}"
                    )
            print(
                " SUB",
                sub.get("productId"),
                bp.get("basePlanId"),
                bp.get("state"),
                " ".join(prices),
            )
    st, otps = call("GET", "/oneTimeProducts")
    print("ONE_TIME", st)
    for otp in otps.get("oneTimeProducts", []):
        for po in otp.get("purchaseOptions", []):
            prices = []
            for rc in po.get("regionalPricingAndAvailabilityConfigs", []):
                p = rc.get("price") or {}
                if rc.get("regionCode") in ("US", "TR", "SA", "AE", "EG"):
                    prices.append(
                        f"{rc.get('regionCode')}={p.get('units')}.{int(p.get('nanos',0))//10000000:02d}{p.get('currencyCode')}"
                    )
            print(
                " OTP",
                otp.get("productId"),
                po.get("purchaseOptionId"),
                po.get("state"),
                " ".join(prices),
            )


# ---------------- App Store Connect ----------------
def b64u(b):
    return base64.urlsafe_b64encode(b).rstrip(b"=").decode()


def asc_token():
    key = os.environ["ASC_KEY_P8"]
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import ec, utils

    pem = (
        key
        if "BEGIN" in key
        else "-----BEGIN PRIVATE KEY-----\n" + key + "\n-----END PRIVATE KEY-----"
    )
    priv = serialization.load_pem_private_key(pem.encode(), None)
    now = int(time.time())
    head = b64u(json.dumps({"alg": "ES256", "kid": ASC_KEY_ID, "typ": "JWT"}).encode())
    pay = b64u(
        json.dumps(
            {"iss": ASC_ISSUER, "iat": now, "exp": now + 900, "aud": "appstoreconnect-v1"}
        ).encode()
    )
    der = priv.sign(f"{head}.{pay}".encode(), ec.ECDSA(hashes.SHA256()))
    r, s = utils.decode_dss_signature(der)
    return f"{head}.{pay}.{b64u(r.to_bytes(32,'big')+s.to_bytes(32,'big'))}"


def asc():
    print("== ASC ==")
    try:
        tok = asc_token()
    except Exception as e:  # noqa: BLE001
        print("ASC_AUTH_FAIL", type(e).__name__, str(e)[:200])
        return
    base = "https://api.appstoreconnect.apple.com"
    q = urllib.parse.urlencode({"filter[bundleId]": PKG, "limit": 5})
    st, d = http("GET", f"{base}/v1/apps?{q}", tok)
    apps = d.get("data", [])
    print("APPS", st, len(apps))
    if not apps:
        print("ASC_APP_MISSING")
        return
    app = apps[0]
    aid = app["id"]
    at = app.get("attributes", {})
    print("APP", aid, at.get("name"), at.get("bundleId"), "sku", at.get("sku"))
    st, d = http(
        "GET",
        f"{base}/v1/apps/{aid}/appStoreVersions?limit=10&fields[appStoreVersions]=versionString,appStoreState,releaseType,platform",
        tok,
    )
    for v in d.get("data", []):
        a = v.get("attributes", {})
        print(
            " VERSION",
            v["id"],
            a.get("platform"),
            a.get("versionString"),
            a.get("appStoreState"),
            a.get("releaseType"),
        )
    st, d = http("GET", f"{base}/v1/apps/{aid}/inAppPurchasesV2?limit=50", tok)
    print("IAPS", st)
    for i in d.get("data", []):
        a = i.get("attributes", {})
        print(" IAP", i["id"], a.get("productId"), a.get("name"), a.get("state"))
        st3, d3 = http(
            "GET",
            f"{base}/v2/inAppPurchases/{i['id']}/iapPriceSchedule"
            "?include=manualPrices,automaticPrices",
            tok,
        )
        print("  IAP_PRICE_SCHEDULE", st3)
        rels = (d3.get("data") or {}).get("relationships", {})
        for kind in ("manualPrices", "automaticPrices"):
            for ref in (rels.get(kind) or {}).get("data", []):
                st4, d4 = http(
                    "GET",
                    f"{base}/v1/inAppPurchasePrices/{ref['id']}"
                    "?include=inAppPurchasePricePoint,territory",
                    tok,
                )
                for inc in d4.get("included", []):
                    ia = inc.get("attributes", {})
                    if ia.get("customerPrice"):
                        print("   IAP_PRICE", kind, ia.get("customerPrice"))
                if st4 >= 400:
                    print("   IAP_PRICE_FETCH", st4, json.dumps(d4)[:200])
    st, d = http("GET", f"{base}/v1/apps/{aid}/subscriptionGroups?limit=20", tok)
    print("SUB_GROUPS", st)
    for g in d.get("data", []):
        gid = g["id"]
        print(" GROUP", gid, (g.get("attributes") or {}).get("referenceName"))
        st2, d2 = http(
            "GET", f"{base}/v1/subscriptionGroups/{gid}/subscriptions?limit=50", tok
        )
        for sub in d2.get("data", []):
            a = sub.get("attributes", {})
            print(
                "  SUB",
                sub["id"],
                a.get("productId"),
                a.get("name"),
                a.get("state"),
                a.get("subscriptionPeriod"),
            )
            q2 = urllib.parse.urlencode(
                {"include": "subscriptionPricePoint",
                 "filter[territory]": "USA", "limit": 50})
            st3, d3 = http(
                "GET", f"{base}/v1/subscriptions/{sub['id']}/prices?{q2}", tok)
            print("   SUB_PRICES_USA", st3, len(d3.get("data", [])))
            for inc in d3.get("included", []):
                ia = inc.get("attributes", {})
                print("    PRICE_POINT", ia.get("customerPrice"),
                      ia.get("proceeds"))


# ---------------- RevenueCat ----------------
def revenuecat():
    print("== REVENUECAT ==")
    key = os.environ.get("REVENUECAT_DEV_KEY", "").strip()
    if not key:
        print("RC_KEY_MISSING")
        return
    base = "https://api.revenuecat.com/v2"
    st, d = http("GET", f"{base}/projects?limit=100", key)
    projects = d.get("items", [])
    print("PROJECTS", st, len(projects))
    match = None
    for p in projects:
        if "pregnancy" in (p.get("name") or "").lower():
            match = p
            print(" PROJECT_NAME_MATCH", p["id"], p.get("name"))
    if match is None:
        print("RC_PROJECT_NOT_FOUND_BY_NAME")
        for p in projects:
            print("  ", p["id"], p.get("name"))
        return
    pid = match["id"]
    st, d = http("GET", f"{base}/projects/{pid}/apps?limit=20", key)
    for a in d.get("items", []):
        extra = a.get("play_store") or a.get("app_store") or {}
        print(
            " APP",
            a["id"],
            a.get("name"),
            a.get("type"),
            extra.get("package_name") or extra.get("bundle_id"),
        )
    st, d = http("GET", f"{base}/projects/{pid}/products?limit=100", key)
    print("PRODUCTS", st)
    for p in d.get("items", []):
        print(
            " PRODUCT",
            p["id"],
            p.get("store_identifier"),
            p.get("type"),
            (p.get("subscription") or {}).get("duration"),
            "app",
            p.get("app_id"),
        )
    st, d = http("GET", f"{base}/projects/{pid}/entitlements?limit=20", key)
    for e in d.get("items", []):
        print(" ENTITLEMENT", e["id"], e.get("lookup_key"), e.get("display_name"))
        st2, d2 = http(
            "GET", f"{base}/projects/{pid}/entitlements/{e['id']}/products?limit=50", key
        )
        print("  products", [x.get("store_identifier") for x in d2.get("items", [])])
    st, d = http("GET", f"{base}/projects/{pid}/offerings?limit=20", key)
    for o in d.get("items", []):
        print(" OFFERING", o["id"], o.get("lookup_key"), "current", o.get("is_current"))
        st2, d2 = http(
            "GET", f"{base}/projects/{pid}/offerings/{o['id']}/packages?limit=50", key
        )
        for pk in d2.get("items", []):
            print("  PACKAGE", pk["id"], pk.get("lookup_key"), pk.get("display_name"))
            st3, d3 = http(
                "GET",
                f"{base}/projects/{pid}/packages/{pk['id']}/products?limit=50",
                key,
            )
            print("   PACKAGE_PRODUCTS", st3,
                  [x.get("store_identifier") or
                   (x.get("product") or {}).get("store_identifier")
                   for x in d3.get("items", [])])


if __name__ == "__main__":
    play()
    asc()
    revenuecat()
    print("DONE")
