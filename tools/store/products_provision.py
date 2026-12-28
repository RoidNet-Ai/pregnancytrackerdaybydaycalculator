#!/usr/bin/env python3
"""Create/match Pro products on Google Play + RevenueCat (idempotent).

Prices from docs/competitor-study.md: monthly 4.99, yearly 24.99,
lifetime 49.99; discount yearly 14.99, lifetime 34.99 (USD base,
Play converts regional prices). Same ids everywhere, entitlement
pro, offerings default + discount. Apple: ASC app record does not
exist yet (checked 2026-12-28), so Apple products are created when
the ASC record + iOS scaffold land; this script reports that gap
instead of pretending.
Mode: state (default, read-only) or apply.
"""
import json
import os
import sys
import urllib.error
import urllib.request

PKG = "com.roidnet.pregnancytrackerdaybydaycalculator"
MODE = sys.argv[1] if len(sys.argv) > 1 else "state"
SUBS = [
    ("pro_monthly", "P1M", "4.99", "Pro Monthly", "برو شهري"),
    ("pro_yearly", "P1Y", "24.99", "Pro Yearly", "برو سنوي"),
    ("pro_yearly_discount", "P1Y", "14.99", "Pro Yearly (Special Offer)", "برو سنوي (عرض خاص)"),
]
OTPS = [
    ("pro_lifetime", "49.99", "Pro Lifetime", "برو مدى الحياة"),
    ("pro_lifetime_discount", "34.99", "Pro Lifetime (Special Offer)", "برو مدى الحياة (عرض خاص)"),
]
REGIONS_VERSION = "2026/01"


def money(usd):
    units, _, cents = usd.partition(".")
    return {
        "currencyCode": "USD",
        "units": units,
        "nanos": int((cents + "00")[:2]) * 10000000,
    }


def play_session():
    from google.auth.transport.requests import AuthorizedSession
    from google.oauth2 import service_account

    sa = os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get(
        "FIREBASE_SA_JSON", ""
    )
    creds = service_account.Credentials.from_service_account_info(
        json.loads(sa), scopes=["https://www.googleapis.com/auth/androidpublisher"]
    )
    return AuthorizedSession(creds)


def regional(s, base, usd):
    """Convert a USD price to Play regional prices."""
    r = s.post(
        f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}/pricing:convertRegionPrices",
        json={"price": money(usd), "productTaxCategoryCode": ""},
        timeout=60,
    )
    print("CONVERT", usd, r.status_code)
    if not r.ok:
        print(r.text[:400])
        return [], money(usd), money(usd)
    d = r.json()
    configs = []
    for region, info in (d.get("convertedRegionPrices") or {}).items():
        configs.append(
            {"regionCode": region, "price": info["price"], "newSubscriberAvailability": True}
        )
    other = d.get("convertedOtherRegionsPrice") or {}
    return configs, other.get("usdPrice", money(usd)), other.get("eurPrice", money(usd))


def play_apply():
    s = play_session()
    base = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}"
    for pid, period, usd, title_en, title_ar in SUBS:
        r = s.get(f"{base}/subscriptions/{pid}", timeout=60)
        print("PLAY_SUB_EXISTS" if r.ok else "PLAY_SUB_MISSING", pid, r.status_code)
        if r.ok or MODE != "apply":
            continue
        configs, usd_p, eur_p = regional(s, base, usd)
        body = {
            "packageName": PKG,
            "productId": pid,
            "listings": [
                {"languageCode": "en-US", "title": title_en,
                 "description": "No ads, AI assistant any time, everything open."},
                {"languageCode": "ar", "title": title_ar,
                 "description": "بلا إعلانات، مساعد ذكي في أي وقت، كل شيء مفتوح."},
            ],
            "basePlans": [
                {
                    "basePlanId": "monthly" if period == "P1M" else "yearly",
                    "autoRenewingBasePlanType": {
                        "billingPeriodDuration": period,
                        "gracePeriodDuration": "P3D",
                        "accountHoldDuration": "P30D",
                        "resubscribeState": "RESUBSCRIBE_STATE_ACTIVE",
                        "prorationMode": "SUBSCRIPTION_PRORATION_MODE_CHARGE_ON_NEXT_BILLING_DATE",
                    },
                    "regionalConfigs": configs,
                    "otherRegionsConfig": {
                        "usdPrice": usd_p,
                        "eurPrice": eur_p,
                        "newSubscriberAvailability": True,
                    },
                }
            ],
        }
        r = s.post(
            f"{base}/subscriptions?productId={pid}&regionsVersion.version={REGIONS_VERSION}",
            json=body, timeout=60,
        )
        print("PLAY_SUB_CREATE", pid, r.status_code, r.text[:400] if not r.ok else "ok")
        if r.ok:
            bp = "monthly" if period == "P1M" else "yearly"
            r = s.post(f"{base}/subscriptions/{pid}/basePlans/{bp}:activate", json={}, timeout=60)
            print("PLAY_SUB_ACTIVATE", pid, r.status_code, r.text[:200] if not r.ok else "ok")
    for pid, usd, title_en, title_ar in OTPS:
        r = s.get(f"{base}/oneTimeProducts/{pid}", timeout=60)
        print("PLAY_OTP_EXISTS" if r.ok else "PLAY_OTP_MISSING", pid, r.status_code)
        if r.ok or MODE != "apply":
            continue
        configs, usd_p, eur_p = regional(s, base, usd)
        otp_configs = [
            {"regionCode": c["regionCode"], "price": c["price"], "availability": "AVAILABLE"}
            for c in configs
        ]
        product = {
            "packageName": PKG,
            "productId": pid,
            "listings": [
                {"languageCode": "en-US", "title": title_en,
                 "description": "No ads, AI assistant any time, everything open. One payment."},
                {"languageCode": "ar", "title": title_ar,
                 "description": "بلا إعلانات، مساعد ذكي في أي وقت، كل شيء مفتوح. دفعة واحدة."},
            ],
            "purchaseOptions": [
                {
                    "purchaseOptionId": "lifetime",
                    "buyOption": {"multiQuantityEnabled": False},
                    "regionalPricingAndAvailabilityConfigs": otp_configs,
                    "newRegionsConfig": {
                        "usdPrice": usd_p,
                        "eurPrice": eur_p,
                        "availability": "AVAILABLE",
                    },
                }
            ],
        }
        r = s.post(
            f"{base}/oneTimeProducts:batchUpdate",
            json={"requests": [{
                "oneTimeProduct": product,
                "updateMask": "listings,purchaseOptions",
                "regionsVersion": {"version": REGIONS_VERSION},
                "allowMissing": True,
                "latencyTolerance": "PRODUCT_UPDATE_LATENCY_TOLERANCE_LATENCY_TOLERANT",
            }]},
            timeout=60,
        )
        print("PLAY_OTP_CREATE", pid, r.status_code, r.text[:400] if not r.ok else "ok")
        if r.ok:
            r = s.post(
                f"{base}/oneTimeProducts/{pid}/purchaseOptions:batchUpdateStates",
                json={"requests": [{"activatePurchaseOptionRequest": {
                    "packageName": PKG, "productId": pid,
                    "purchaseOptionId": "lifetime"}}]},
                timeout=60,
            )
            print("PLAY_OTP_ACTIVATE", pid, r.status_code, r.text[:200] if not r.ok else "ok")


# ---------------- RevenueCat ----------------
RC_KEY = os.environ.get("REVENUECAT_DEV_KEY", "").strip()
RC_BASE = "https://api.revenuecat.com/v2"


def rc(method, path, body=None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(
        RC_BASE + path, data=data, method=method,
        headers={"Authorization": f"Bearer {RC_KEY}",
                 "Accept": "application/json",
                 "Content-Type": "application/json"},
    )
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.status, json.loads(resp.read() or b"{}")
    except urllib.error.HTTPError as e:
        if e.code == 429:
            raise SystemExit("429 STOP")
        try:
            return e.code, json.loads(e.read() or b"{}")
        except Exception:
            return e.code, {}


def rc_all(path):
    out, url = [], path
    while url:
        st, data = rc("GET", url)
        if st >= 400:
            print("RC_GET_FAILED", st, url.split("?")[0], json.dumps(data)[:300])
            return out
        out += data.get("items", [])
        nxt = data.get("next_page")
        url = nxt.replace(RC_BASE, "") if nxt else None
    return out


def rc_apply():
    if not RC_KEY:
        print("RC_KEY_MISSING")
        return
    projects = rc_all("/projects?limit=100")
    project = next(
        (p for p in projects if p["id"] == "proj3ea277f0"), None
    )
    if project is None:
        print("RC_PROJECT_NOT_FOUND proj3ea277f0")
        return
    pid = project["id"]
    apps = rc_all(f"/projects/{pid}/apps?limit=100")
    play = next(
        (a for a in apps
         if a.get("type") == "play_store"
         and (a.get("play_store") or {}).get("package_name") == PKG),
        None,
    )
    if not play:
        print("RC_PLAY_APP_MISSING identity check failed")
        return
    print("RC_IDENTITY_OK", pid, project.get("name"), play["id"])
    # Push Play credentials if not configured (org CI secret route).
    flags = play.get("play_store") or {}
    print("RC_PLAY_CREDS_CONFIGURED",
          flags.get("play_service_account_credentials_configured"))
    if MODE == "apply" and not flags.get(
        "play_service_account_credentials_configured"
    ):
        sa = os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get(
            "FIREBASE_SA_JSON", ""
        )
        if sa:
            st, d = rc("POST", f"/projects/{pid}/apps/{play['id']}",
                       {"play_store": {
                           "package_name": PKG,
                           "play_service_account_credentials_json": sa}})
            print("RC_PLAY_CREDS_PUSH", st, "ok" if st < 400 else json.dumps(d)[:300])
    products = rc_all(f"/projects/{pid}/products?limit=100")
    by_id = {(p.get("app_id"), p.get("store_identifier")): p for p in products}
    # Play subscriptions in RC use store_identifier subscriptionId:basePlanId.
    wanted = [
        ("pro_monthly:monthly", "subscription", "P1M", "Pro Monthly"),
        ("pro_yearly:yearly", "subscription", "P1Y", "Pro Yearly"),
        ("pro_yearly_discount:yearly", "subscription", "P1Y", "Pro Yearly Discount"),
        ("pro_lifetime", "non_consumable", None, "Pro Lifetime"),
        ("pro_lifetime_discount", "non_consumable", None, "Pro Lifetime Discount"),
    ]
    created = {}
    for sid, typ, duration, name in wanted:
        existing = by_id.get((play["id"], sid))
        print("RC_PRODUCT_EXISTS" if existing else "RC_PRODUCT_MISSING", sid)
        if existing:
            created[sid.split(":")[0]] = existing
            continue
        if MODE != "apply":
            continue
        body = {
            "store_identifier": sid,
            "app_id": play["id"],
            "type": typ,
            "display_name": name,
        }
        # RC v2: subscription params only for simulated products;
        # real store products carry duration from the store.
        st, d = rc("POST", f"/projects/{pid}/products", body)
        print("RC_PRODUCT_CREATE", sid, st, "ok" if st < 400 else json.dumps(d)[:400])
        if st < 400:
            created[sid.split(":")[0]] = d
    if MODE != "apply":
        return
    ents = rc_all(f"/projects/{pid}/entitlements?limit=100")
    ent = next((e for e in ents if e.get("lookup_key") == "pro"), None)
    if ent is None:
        st, ent = rc("POST", f"/projects/{pid}/entitlements",
                     {"lookup_key": "pro", "display_name": "Pro"})
        print("RC_ENTITLEMENT_CREATE", st)
    attached = rc_all(f"/projects/{pid}/entitlements/{ent['id']}/products?limit=100")
    attached_ids = {p["id"] for p in attached}
    to_attach = [p["id"] for p in created.values() if p["id"] not in attached_ids]
    if to_attach:
        st, d = rc(
            "POST",
            f"/projects/{pid}/entitlements/{ent['id']}/actions/attach_products",
            {"product_ids": to_attach},
        )
        print("RC_ENTITLEMENT_ATTACH", st, len(to_attach),
              "ok" if st < 400 else json.dumps(d)[:300])
    offerings = rc_all(f"/projects/{pid}/offerings?limit=100")
    plan = {
        "default": [("$rc_monthly", "pro_monthly"), ("$rc_annual", "pro_yearly"),
                    ("$rc_lifetime", "pro_lifetime")],
        "discount": [("$rc_annual", "pro_yearly_discount"),
                     ("$rc_lifetime", "pro_lifetime_discount")],
    }
    for lookup, packages in plan.items():
        offering = next((o for o in offerings if o.get("lookup_key") == lookup), None)
        if offering is None:
            st, offering = rc("POST", f"/projects/{pid}/offerings",
                              {"lookup_key": lookup,
                               "display_name": lookup.capitalize()})
            print("RC_OFFERING_CREATE", lookup, st)
            if st >= 400:
                continue
        existing_pkgs = rc_all(
            f"/projects/{pid}/offerings/{offering['id']}/packages?limit=100")
        for pkg_lookup, sid in packages:
            pkg = next((p for p in existing_pkgs
                        if p.get("lookup_key") == pkg_lookup), None)
            if pkg is None:
                st, pkg = rc(
                    "POST",
                    f"/projects/{pid}/offerings/{offering['id']}/packages",
                    {"lookup_key": pkg_lookup, "display_name": pkg_lookup})
                print("RC_PACKAGE_CREATE", lookup, pkg_lookup, st,
                      "ok" if st < 400 else json.dumps(pkg)[:300])
                if st >= 400:
                    continue
            product = created.get(sid)
            if not product:
                print("RC_PACKAGE_SKIP_NO_PRODUCT", lookup, sid)
                continue
            attached = rc_all(f"/projects/{pid}/packages/{pkg['id']}/products?limit=100")
            refs = {(p.get("product") or p).get("id") or p.get("product_id")
                    for p in attached}
            if product["id"] in refs:
                print("RC_PACKAGE_ALREADY", lookup, pkg_lookup, sid)
                continue
            st, d = rc(
                "POST",
                f"/projects/{pid}/packages/{pkg['id']}/actions/attach_products",
                {"products": [{"product_id": product["id"],
                               "eligibility_criteria": "all"}]},
            )
            print("RC_PACKAGE_ATTACH", lookup, pkg_lookup, sid, st,
                  "ok" if st < 400 else json.dumps(d)[:400])


if __name__ == "__main__":
    print("MODE", MODE, "package", PKG)
    play_apply()
    rc_apply()
    print("APPLE_GAP ASC app record missing; Apple products pending ASC record + iOS scaffold")
    print("DONE")
