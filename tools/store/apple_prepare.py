#!/usr/bin/env python3
"""Apple preparation for pregnancytrackerdaybydaycalculator (API/CI only).

Modes (env MODE): inspect | bundle | prepare | rc_ios | attach | final
- inspect: read-only. App record, bundle id, pinned certificate, profiles,
  versions/builds, products, screenshot counts, RevenueCat apps/products,
  and which CI secrets are present (booleans only, never values).
- bundle: register the bundle id via the official ASC API if missing.
  Creating the app record itself has no official API (account owner step,
  exact fields in store/apple/README.md).
- prepare: requires the app record. Fills draft version 2.0.1
  (AFTER_APPROVAL, never manual), copyright, content rights, categories,
  age rating, en-US/ar-SA metadata, review notes, free price, availability
  excluding mainland China (AI-generated text), subscription group,
  3 subscriptions + 2 lifetime products at plan USD, then reads back.
  NEVER submits for review, never withdraws, never uploads store images
  (the current framed set is stale; Omar personal owns images).
- rc_ios: create the RevenueCat iOS app + products in proj3ea277f0, attach
  to entitlement pro and default/discount offerings, push ASC credentials
  from org CI secrets when present.
429 is a hard stop. No secret value is ever printed.
"""
import hashlib
import json
import os
import re
import sys
import time

import jwt
import requests

MODE = os.environ.get("MODE", "inspect")
BUNDLE = "com.roidnet.pregnancytrackerdaybydaycalculator"
VERSION = "2.0.1"
BUILD = "1038"
API = "https://api.appstoreconnect.apple.com"
PINNED_CERT = "ZJCMV85R8V"
RC_PROJECT = "proj3ea277f0"
PRIVACY = "https://roidnet.com/links/app-privacy.html"
SUPPORT = "https://roidnet.com"
EMAIL = "info@roidnet.com"
PHONE = "+905510185488"
EDITABLE = {"PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED",
            "METADATA_REJECTED", "INVALID_BINARY", "WAITING_FOR_EXPORT_COMPLIANCE"}
META = json.load(open("store/apple/metadata.json"))
PRODUCTS = META["products"]
DESC = {"en-US": "No ads, assistant any time, all names open.",
        "ar-SA": "بلا إعلانات، المساعد في أي وقت، كل الأسماء مفتوحة."}
FAIL = []


def apple_pid(pid):
    return BUNDLE + "." + pid


def token():
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["ASC_ISSUER_ID"], "iat": now, "exp": now + 900,
         "aud": "appstoreconnect-v1"},
        os.environ["ASC_KEY_P8"].strip(), algorithm="ES256",
        headers={"kid": os.environ["ASC_KEY_ID"], "typ": "JWT"})


def call(method, path, body=None, quiet=False, **params):
    h = {"Authorization": "Bearer " + token()}
    if body is not None:
        h["Content-Type"] = "application/json"
    r = requests.request(method, API + path, headers=h, params=params,
                         json=body, timeout=180)
    try:
        d = r.json() if r.content else {}
    except Exception:
        d = {"raw": r.text[:500]}
    if not quiet or r.status_code >= 300:
        print(method, path, "->", r.status_code, flush=True)
    if r.status_code >= 300:
        print(json.dumps(d)[:2000], flush=True)
    if r.status_code == 429:
        print("429 HARD STOP")
        sys.exit(3)
    return r.status_code, d


def getall(path, **params):
    out, url, first = [], path, True
    while url:
        if first:
            _, d = call("GET", url, quiet=True, **params)
            first = False
        else:
            r = requests.get(url, headers={"Authorization": "Bearer " + token()},
                             timeout=180)
            if r.status_code == 429:
                print("429 HARD STOP")
                sys.exit(3)
            d = r.json() if r.content else {}
        out += d.get("data", []) if isinstance(d.get("data"), list) else []
        url = (d.get("links") or {}).get("next")
    return out


def secret_presence():
    names = ["ASC_KEY_P8", "REVENUECAT_DEV_KEY", "ASC_SUBSCRIPTION_KEY_P8",
             "ASC_SUBSCRIPTION_KEY_ID", "ASC_SUBSCRIPTION_ISSUER_ID",
             "IOS_KEY_A", "IOS_KEY_B", "CERT_PEM_B64", "PROFILE_B64",
             "RC_IOS_KEY", "ADMOB_APP_ID_IOS"]
    for n in names:
        print("SECRET_PRESENT", n, bool(os.environ.get(n, "").strip()))


def find_app():
    apps = getall("/v1/apps", **{"filter[bundleId]": BUNDLE, "limit": 5})
    print("ASC_APPS", len(apps))
    for a in apps:
        at = a["attributes"]
        print("APP", a["id"], at.get("name"), at.get("bundleId"),
              "sku", at.get("sku"), "primaryLocale", at.get("primaryLocale"))
    if not apps:
        # Owner says record created: search wider (name/bundle variants).
        seen = set()
        for params in ({"filter[name]": "Pregnancy", "limit": 50},
                       {"limit": 200}):
            for a in getall("/v1/apps", **params):
                at = a["attributes"]
                key = (at.get("name") or "") + " " + (at.get("bundleId") or "")
                if "pregn" in key.lower() and a["id"] not in seen:
                    seen.add(a["id"])
                    print("APP_SEARCH", a["id"], at.get("name"),
                          at.get("bundleId"), "sku", at.get("sku"))
        print("APP_SEARCH_TOTAL", len(seen))
        # Owner created record with suffix-only bundleId; accept by SKU and
        # fix bundleId in prepare mode before touching anything else.
        for a in getall("/v1/apps", **{"limit": 200}):
            at = a["attributes"]
            if at.get("sku") == "pregnancytrackerdaybydaycalculator":
                print("APP_BY_SKU", a["id"], at.get("name"), at.get("bundleId"))
                return a["id"]
    return apps[0]["id"] if apps else None


def find_bundle_id():
    rows = getall("/v1/bundleIds", **{"filter[identifier]": BUNDLE, "limit": 5})
    for b in rows:
        print("BUNDLE_ID", b["id"], b["attributes"].get("identifier"),
              b["attributes"].get("name"), b["attributes"].get("platform"))
    if not rows:
        print("BUNDLE_ID_MISSING")
    return rows[0] if rows else None


def inspect_signing():
    st, d = call("GET", f"/v1/certificates/{PINNED_CERT}", quiet=True)
    a = (d.get("data") or {}).get("attributes") or {}
    print("PINNED_CERT", st, PINNED_CERT, a.get("certificateType"),
          "expires", a.get("expirationDate"), "name", a.get("name"))
    profs = getall("/v1/profiles", **{"filter[profileType]": "IOS_APP_STORE",
                                      "limit": 200})
    mine = [p for p in profs
            if BUNDLE in (p["attributes"].get("name") or "")]
    print("PROFILES total", len(profs), "for_bundle", len(mine))
    for p in mine:
        print(" PROFILE", p["id"], p["attributes"].get("name"),
              p["attributes"].get("profileState"),
              "expires", p["attributes"].get("expirationDate"))


def rc(method, path, body=None):
    key = os.environ.get("REVENUECAT_DEV_KEY", "").strip()
    if not key:
        print("RC_KEY_MISSING")
        return 0, {}
    r = requests.request(method, "https://api.revenuecat.com/v2" + path,
                         headers={"Authorization": "Bearer " + key,
                                  "Content-Type": "application/json"},
                         json=body, timeout=120)
    if r.status_code == 429:
        print("429 HARD STOP")
        sys.exit(3)
    try:
        d = r.json() if r.content else {}
    except Exception:
        d = {"raw": r.text[:400]}
    if r.status_code >= 300:
        print("RC", method, path, r.status_code, json.dumps(d)[:600])
    return r.status_code, d


def rc_all(path):
    out, url = [], path
    while url:
        st, d = rc("GET", url)
        if st >= 300:
            return out
        out += d.get("items", [])
        nxt = d.get("next_page")
        url = nxt.replace("https://api.revenuecat.com/v2", "") if nxt else None
    return out


def inspect_rc():
    apps = rc_all(f"/projects/{RC_PROJECT}/apps?limit=100")
    for a in apps:
        extra = a.get("play_store") or a.get("app_store") or {}
        print("RC_APP", a["id"], a.get("name"), a.get("type"),
              extra.get("package_name") or extra.get("bundle_id"),
              "fields", sorted(a.keys()),
              "store_fields", sorted(extra.keys()))
    for a in apps:
        for suffix in ("", "/public_api_keys", "/api_keys"):
            st, dd = rc("GET", f"/projects/{RC_PROJECT}/apps/{a['id']}{suffix}")
            print("RC_APP_PROBE", a["id"], suffix or "(self)", st,
                  sorted(dd.keys()) if isinstance(dd, dict) else type(dd))
    for p in rc_all(f"/projects/{RC_PROJECT}/products?limit=100"):
        print("RC_PRODUCT", p["id"], p.get("store_identifier"),
              p.get("type"), "app", p.get("app_id"))


def inspect_app(app):
    for v in getall(f"/v1/apps/{app}/appStoreVersions", **{"limit": 20}):
        a = v["attributes"]
        print("VERSION", v["id"], a.get("platform"), a.get("versionString"),
              a.get("appStoreState"), "releaseType", a.get("releaseType"),
              "copyright", a.get("copyright"))
        st, bd = call("GET", f"/v1/appStoreVersions/{v['id']}/build", quiet=True)
        ba = (bd.get("data") or {}).get("attributes") or {}
        print(" BUILD attached", (bd.get("data") or {}).get("id"),
              ba.get("version"), ba.get("processingState"))
        st, rd = call("GET", f"/v1/appStoreVersions/{v['id']}/appStoreReviewDetail",
                      quiet=True)
        rda = (rd.get("data") or {}).get("attributes") or {}
        print(" REVIEW notes_len", len(rda.get("notes") or ""))
        for loc in getall(f"/v1/appStoreVersions/{v['id']}/appStoreVersionLocalizations",
                          **{"limit": 50}):
            la = loc["attributes"]
            shots = []
            for sset in getall(
                    f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets",
                    **{"limit": 50}):
                rows = getall(f"/v1/appScreenshotSets/{sset['id']}/appScreenshots",
                              **{"limit": 50})
                complete = sum(1 for s in rows if (s["attributes"].get(
                    "assetDeliveryState") or {}).get("state") == "COMPLETE")
                shots.append(f"{sset['attributes'].get('screenshotDisplayType')}"
                             f":{complete}/{len(rows)}")
            pls = getall(f"/v1/appStoreVersionLocalizations/{loc['id']}/placements",
                         **{"limit": 50})
            print(" LOC", la.get("locale"), "desc_len",
                  len(la.get("description") or ""), "keywords",
                  repr(la.get("keywords")), "promo_len",
                  len(la.get("promotionalText") or ""), "shots", shots,
                  "placements", sorted(p["attributes"].get("placementType")
                                        for p in pls))
    st, av = call("GET", f"/v1/apps/{app}/appAvailabilityV2", quiet=True)
    if av.get("data"):
        tas = getall(f"/v2/appAvailabilities/{av['data']['id']}/territoryAvailabilities",
                     **{"limit": 200})
        avail = [t for t in tas if (t.get("attributes") or {}).get("available")]
        print("TERRITORIES total", len(tas), "available", len(avail),
              "newTerritories",
              av["data"]["attributes"].get("availableInNewTerritories"))
    else:
        print("TERRITORIES none", st)
    for i in getall(f"/v1/apps/{app}/inAppPurchasesV2", **{"limit": 50}):
        print("IAP", i["id"], i["attributes"].get("productId"),
              i["attributes"].get("state"))
    for g in getall(f"/v1/apps/{app}/subscriptionGroups", **{"limit": 20}):
        print("GROUP", g["id"], g["attributes"].get("referenceName"))
        for s in getall(f"/v1/subscriptionGroups/{g['id']}/subscriptions",
                        **{"limit": 50}):
            print(" SUB", s["id"], s["attributes"].get("productId"),
                  s["attributes"].get("state"),
                  s["attributes"].get("subscriptionPeriod"))
    builds = getall("/v1/builds", **{"filter[app]": app, "limit": 10,
                                     "sort": "-uploadedDate"})
    for b in builds:
        print("BUILD", b["id"], b["attributes"].get("version"),
              b["attributes"].get("processingState"),
              b["attributes"].get("uploadedDate"))


def do_bundle():
    if find_bundle_id():
        print("RESULT bundle id already registered")
        return
    st, d = call("POST", "/v1/bundleIds", {"data": {
        "type": "bundleIds",
        "attributes": {"name": "Pregnancy Tracker Bump Baby",
                       "identifier": BUNDLE, "platform": "IOS"}}})
    print("BUNDLE_CREATE", st, (d.get("data") or {}).get("id"))
    if st >= 300:
        FAIL.append("bundle create")
    find_bundle_id()


def territories_excl_chn():
    terr = [t["id"] for t in getall("/v1/territories", **{"limit": 200})]
    return [t for t in terr if t != "CHN"], len(terr)


def prepare_version(app):
    versions = getall(f"/v1/apps/{app}/appStoreVersions",
                      **{"filter[platform]": "IOS", "limit": 20})
    ver = None
    for v in versions:
        a = v["attributes"]
        print("VERSION", a.get("versionString"), a.get("appStoreState"),
              a.get("releaseType"), v["id"])
        if a.get("appStoreState") in EDITABLE and ver is None:
            ver = v
    if ver is None:
        if versions:
            print("RESULT no editable version; not touching anything")
            FAIL.append("no editable version")
            return None
        st, d = call("POST", "/v1/appStoreVersions", {"data": {
            "type": "appStoreVersions",
            "attributes": {"platform": "IOS", "versionString": VERSION,
                           "releaseType": "AFTER_APPROVAL",
                           "copyright": META["copyright"]},
            "relationships": {"app": {"data": {"type": "apps", "id": app}}}}})
        print("VERSION_CREATE", st, (d.get("data") or {}).get("id"))
        if st >= 300:
            FAIL.append("version create")
            return None
        ver = d["data"]
    attrs = {}
    va = ver["attributes"]
    if va.get("versionString") != VERSION:
        attrs["versionString"] = VERSION
    if va.get("releaseType") != "AFTER_APPROVAL":
        attrs["releaseType"] = "AFTER_APPROVAL"
    if va.get("copyright") != META["copyright"]:
        attrs["copyright"] = META["copyright"]
    if attrs:
        st, _ = call("PATCH", f"/v1/appStoreVersions/{ver['id']}", {"data": {
            "type": "appStoreVersions", "id": ver["id"], "attributes": attrs}})
        print("VERSION_PATCHED", attrs, st)
        if st >= 300:
            FAIL.append("version patch")
    st, d = call("GET", f"/v1/apps/{app}", quiet=True)
    cr = (d.get("data") or {}).get("attributes", {}).get("contentRightsDeclaration")
    print("CONTENT_RIGHTS", cr)
    if cr != "DOES_NOT_USE_THIRD_PARTY_CONTENT":
        st, _ = call("PATCH", f"/v1/apps/{app}", {"data": {
            "type": "apps", "id": app,
            "attributes": {"contentRightsDeclaration":
                           "DOES_NOT_USE_THIRD_PARTY_CONTENT"}}})
        print("CONTENT_RIGHTS patch", st)
        if st >= 300:
            FAIL.append("content rights")
    return ver


def prepare_app_info(app):
    for ai in getall(f"/v1/apps/{app}/appInfos", **{"limit": 10}):
        _, cat = call("GET", f"/v1/appInfos/{ai['id']}/primaryCategory", quiet=True)
        _, cat2 = call("GET", f"/v1/appInfos/{ai['id']}/secondaryCategory", quiet=True)
        prim = (cat.get("data") or {}).get("id")
        sec = (cat2.get("data") or {}).get("id")
        print("CATEGORIES", prim, sec)
        if prim != META["primaryCategory"] or sec != META["secondaryCategory"]:
            st, _ = call("PATCH", f"/v1/appInfos/{ai['id']}", {"data": {
                "type": "appInfos", "id": ai["id"], "relationships": {
                    "primaryCategory": {"data": {"type": "appCategories",
                                                 "id": META["primaryCategory"]}},
                    "secondaryCategory": {"data": {"type": "appCategories",
                                                   "id": META["secondaryCategory"]}}}}})
            print("CATEGORIES patch", st)
            if st >= 300:
                FAIL.append("categories")
        st, ard = call("GET", f"/v1/appInfos/{ai['id']}/ageRatingDeclaration",
                       quiet=True)
        decl = ard.get("data")
        if decl:
            print("AGE_RATING before", json.dumps(decl["attributes"])[:700])
            want = {"advertising": True, "ageAssurance": False, "gambling": False,
                    "lootBox": False, "messagingAndChat": False,
                    "parentalControls": False, "sharedLocation": False,
                    "socialMedia": False, "socialMediaAgeRestricted": False,
                    "unrestrictedWebAccess": False, "userGeneratedContent": False,
                    "healthOrWellnessTopics": True}
            for k in ("alcoholTobaccoOrDrugUseOrReferences", "contests",
                      "datingAndRelationships", "gamblingSimulated",
                      "gunsOrOtherWeapons", "horrorOrFearThemes",
                      "matureOrSuggestiveThemes", "profanityOrCrudeHumor",
                      "sexualContentGraphicAndNudity", "sexualContentOrNudity",
                      "violenceCartoonOrFantasy", "violenceRealistic",
                      "violenceRealisticProlongedGraphicOrSadistic"):
                want[k] = "NONE"
            want["medicalOrTreatmentInformation"] = "INFREQUENT_OR_MILD"
            attrs = {k: v for k, v in want.items() if k in decl["attributes"]}
            for _ in range(12):
                st, d = call("PATCH", f"/v1/ageRatingDeclarations/{decl['id']}",
                             {"data": {"type": "ageRatingDeclarations",
                                       "id": decl["id"], "attributes": attrs}})
                if st < 400:
                    break
                err = (d.get("errors") or [{}])[0]
                m = re.search(r"attribute '([^']+)'\. Expected a (BOOLEAN|STRING)",
                              err.get("detail") or "")
                if not m:
                    FAIL.append("age rating")
                    break
                attrs[m.group(1)] = False if m.group(2) == "BOOLEAN" else "NONE"
            st, ard = call("GET", f"/v1/appInfos/{ai['id']}/ageRatingDeclaration",
                           quiet=True)
            print("AGE_RATING after",
                  json.dumps((ard.get("data") or {}).get("attributes"))[:700])
        locs = {l["attributes"]["locale"]: l for l in getall(
            f"/v1/appInfos/{ai['id']}/appInfoLocalizations", **{"limit": 50})}
        for loc, t in META["locales"].items():
            attrs = {"name": t["name"], "subtitle": t["subtitle"],
                     "privacyPolicyUrl": PRIVACY}
            if loc in locs:
                st, _ = call("PATCH", f"/v1/appInfoLocalizations/{locs[loc]['id']}",
                             {"data": {"type": "appInfoLocalizations",
                                       "id": locs[loc]["id"], "attributes": attrs}})
                if st >= 400:
                    attrs.pop("name")
                    st, _ = call("PATCH",
                                 f"/v1/appInfoLocalizations/{locs[loc]['id']}",
                                 {"data": {"type": "appInfoLocalizations",
                                           "id": locs[loc]["id"],
                                           "attributes": attrs}})
                    print(" APPINFO_LOC name kept existing", loc)
            else:
                st, _ = call("POST", "/v1/appInfoLocalizations", {"data": {
                    "type": "appInfoLocalizations",
                    "attributes": dict(attrs, locale=loc),
                    "relationships": {"appInfo": {"data": {
                        "type": "appInfos", "id": ai["id"]}}}}})
            print(" APPINFO_LOC", loc, st)
            if st >= 400:
                FAIL.append(f"appInfo loc {loc}")


def prepare_version_locs(ver):
    locs = {l["attributes"]["locale"]: l for l in getall(
        f"/v1/appStoreVersions/{ver['id']}/appStoreVersionLocalizations",
        **{"limit": 50})}
    for loc, t in META["locales"].items():
        attrs = {"description": t["description"], "keywords": t["keywords"],
                 "promotionalText": t["promotionalText"],
                 "supportUrl": SUPPORT, "marketingUrl": SUPPORT}
        if loc in locs:
            st, _ = call("PATCH",
                         f"/v1/appStoreVersionLocalizations/{locs[loc]['id']}",
                         {"data": {"type": "appStoreVersionLocalizations",
                                   "id": locs[loc]["id"],
                                   "attributes": dict(attrs, whatsNew=t["whatsNew"])}})
            if st >= 400:
                st, _ = call("PATCH",
                             f"/v1/appStoreVersionLocalizations/{locs[loc]['id']}",
                             {"data": {"type": "appStoreVersionLocalizations",
                                       "id": locs[loc]["id"], "attributes": attrs}})
                print(" VLOC whatsNew rejected, set without", loc, st)
        else:
            st, _ = call("POST", "/v1/appStoreVersionLocalizations", {"data": {
                "type": "appStoreVersionLocalizations",
                "attributes": dict(attrs, locale=loc, whatsNew=t["whatsNew"]),
                "relationships": {"appStoreVersion": {"data": {
                    "type": "appStoreVersions", "id": ver["id"]}}}}})
            if st >= 400:
                st, _ = call("POST", "/v1/appStoreVersionLocalizations", {"data": {
                    "type": "appStoreVersionLocalizations",
                    "attributes": dict(attrs, locale=loc),
                    "relationships": {"appStoreVersion": {"data": {
                        "type": "appStoreVersions", "id": ver["id"]}}}}})
                print(" VLOC whatsNew rejected, created without", loc, st)
        print(" VLOC", loc, st)
        if st >= 400:
            FAIL.append(f"version loc {loc}")


def prepare_review_detail(ver):
    notes = open("store/apple/app-review-notes.txt").read().strip()
    st, rd = call("GET", f"/v1/appStoreVersions/{ver['id']}/appStoreReviewDetail",
                  quiet=True)
    data = rd.get("data")
    attrs = {"notes": notes, "contactFirstName": "Muhammad",
             "contactLastName": "RoidNet", "contactEmail": EMAIL,
             "contactPhone": PHONE, "demoAccountRequired": False}
    if data:
        for k in ("contactFirstName", "contactLastName"):
            if data["attributes"].get(k):
                attrs[k] = data["attributes"][k]
        st, _ = call("PATCH", f"/v1/appStoreReviewDetails/{data['id']}",
                     {"data": {"type": "appStoreReviewDetails", "id": data["id"],
                               "attributes": attrs}})
    else:
        st, _ = call("POST", "/v1/appStoreReviewDetails", {"data": {
            "type": "appStoreReviewDetails", "attributes": attrs,
            "relationships": {"appStoreVersion": {"data": {
                "type": "appStoreVersions", "id": ver["id"]}}}}})
    print("REVIEW_DETAIL", st, "notes_len", len(notes))
    if st >= 400:
        FAIL.append("review detail")


def upload_parts(ops, data):
    for op in ops or []:
        headers = {h["name"]: h["value"] for h in op.get("requestHeaders", [])}
        r = requests.request(op["method"], op["url"],
                             data=data[op["offset"]:op["offset"] + op["length"]],
                             headers=headers, timeout=300)
        if r.status_code >= 300:
            raise RuntimeError(f"upload part {r.status_code}")


def review_shot(kind, rel, rel_type, rid, get_path):
    """Product review screenshot; replaces a FAILED one (the first upload
    used a 1170x2900 capture and Apple rejected the dimensions)."""
    path = "store/captures/review.png"
    if not os.path.exists(path):
        path = "store/captures/home.png"
    if not os.path.exists(path):
        print(" REVIEW_SHOT missing capture")
        return
    st, cur = call("GET", get_path, quiet=True)
    cur_data = cur.get("data")
    if cur_data:
        state = ((cur_data.get("attributes") or {}).get(
            "assetDeliveryState") or {}).get("state")
        if state == "COMPLETE":
            print(" REVIEW_SHOT exists COMPLETE", rid)
            return
        print(" REVIEW_SHOT existing state", state, "deleting", cur_data["id"])
        st, _ = call("DELETE", f"/v1/{kind}/{cur_data['id']}", quiet=True)
        print(" REVIEW_SHOT delete", st)
    data = open(path, "rb").read()
    st, d = call("POST", f"/v1/{kind}", {"data": {
        "type": kind,
        "attributes": {"fileName": "review-home.png", "fileSize": len(data)},
        "relationships": {rel: {"data": {"type": rel_type, "id": rid}}}}},
        quiet=True)
    if st >= 300:
        print(" REVIEW_SHOT create failed", st)
        return
    sid = d["data"]["id"]
    upload_parts(d["data"]["attributes"].get("uploadOperations"), data)
    st, _ = call("PATCH", f"/v1/{kind}/{sid}", {"data": {
        "type": kind, "id": sid,
        "attributes": {"uploaded": True,
                       "sourceFileChecksum": hashlib.md5(data).hexdigest()}}},
        quiet=True)
    print(" REVIEW_SHOT uploaded", rid, st)
    for _ in range(12):
        time.sleep(10)
        st, cur = call("GET", get_path, quiet=True)
        state = (((cur.get("data") or {}).get("attributes") or {}).get(
            "assetDeliveryState") or {}).get("state")
        print(" REVIEW_SHOT state", rid, state)
        if state in ("COMPLETE", "FAILED"):
            break

def sub_usa_price(sid, plan=None):
    points = getall(f"/v1/subscriptions/{sid}/pricePoints",
                    **{"filter[territory]": "USA", "limit": 200})
    want = {x["id"]: x["attributes"].get("customerPrice") for x in points
            if plan is None or x["attributes"].get("customerPrice") == plan}
    for row in getall(f"/v1/subscriptions/{sid}/prices",
                      **{"limit": 200, "include": "subscriptionPricePoint"}):
        pp = (((row.get("relationships") or {}).get("subscriptionPricePoint")
               or {}).get("data") or {}).get("id")
        if pp in want:
            return want[pp]
    return None


def iap_usa_price(iid):
    st, d = call("GET", f"/v2/inAppPurchases/{iid}/iapPriceSchedule", quiet=True)
    sched = d.get("data")
    if not sched:
        return None
    st, d = call("GET",
                 f"/v1/inAppPurchasePriceSchedules/{sched['id']}/manualPrices",
                 quiet=True, **{"limit": 50, "include": "inAppPurchasePricePoint"})
    inc = {i["id"]: i for i in d.get("included") or []}
    for row in d.get("data") or []:
        pp = (((row.get("relationships") or {}).get("inAppPurchasePricePoint")
               or {}).get("data") or {}).get("id")
        if pp in inc:
            return inc[pp]["attributes"].get("customerPrice")
    return None


def prepare_products(app):
    terr, total = territories_excl_chn()
    print("TERRITORIES plan", len(terr), "of", total, "(CHN excluded: AI text)")
    groups = getall(f"/v1/apps/{app}/subscriptionGroups", **{"limit": 50})
    if groups:
        group = groups[0]
        print("GROUP existing", group["id"])
    else:
        st, d = call("POST", "/v1/subscriptionGroups", {"data": {
            "type": "subscriptionGroups", "attributes": {"referenceName": "Pro"},
            "relationships": {"app": {"data": {"type": "apps", "id": app}}}}})
        if st >= 300:
            FAIL.append("group create")
            return
        group = d["data"]
        print("GROUP created", group["id"])
    gid = group["id"]
    glocs = {l["attributes"]["locale"] for l in getall(
        f"/v1/subscriptionGroups/{gid}/subscriptionGroupLocalizations",
        **{"limit": 50})}
    for loc, name in (("en-US", "Pro"), ("ar-SA", "برو")):
        if loc not in glocs:
            st, _ = call("POST", "/v1/subscriptionGroupLocalizations", {"data": {
                "type": "subscriptionGroupLocalizations",
                "attributes": {"locale": loc, "name": name},
                "relationships": {"subscriptionGroup": {"data": {
                    "type": "subscriptionGroups", "id": gid}}}}})
            print(" GROUP_LOC", loc, st)
    subs = {s["attributes"]["productId"]: s for s in getall(
        f"/v1/subscriptionGroups/{gid}/subscriptions", **{"limit": 50})}
    for pid, p in PRODUCTS.items():
        if p["kind"] != "sub":
            continue
        sub = subs.get(apple_pid(pid))
        if not sub:
            st, d = call("POST", "/v1/subscriptions", {"data": {
                "type": "subscriptions",
                "attributes": {"name": p["en"], "productId": apple_pid(pid),
                               "subscriptionPeriod": p["period"],
                               "groupLevel": 1, "familySharable": False},
                "relationships": {"group": {"data": {
                    "type": "subscriptionGroups", "id": gid}}}}})
            if st >= 300:
                FAIL.append(f"sub create {pid}")
                continue
            sub = d["data"]
        sid = sub["id"]
        print("SUB", pid, sid, sub["attributes"].get("state"))
        locs = {l["attributes"]["locale"] for l in getall(
            f"/v1/subscriptions/{sid}/subscriptionLocalizations", **{"limit": 50})}
        for loc, name in (("en-US", p["en"]), ("ar-SA", p["ar"])):
            if loc not in locs:
                st, _ = call("POST", "/v1/subscriptionLocalizations", {"data": {
                    "type": "subscriptionLocalizations",
                    "attributes": {"locale": loc, "name": name,
                                   "description": DESC[loc]},
                    "relationships": {"subscription": {"data": {
                        "type": "subscriptions", "id": sid}}}}})
                print(" SUB_LOC", pid, loc, st)
        st, av = call("GET", f"/v1/subscriptions/{sid}/subscriptionAvailability",
                      quiet=True)
        need = True
        if av.get("data"):
            cur = getall(f"/v1/subscriptionAvailabilities/{av['data']['id']}"
                         "/availableTerritories", **{"limit": 200})
            print(" SUB_AVAIL", pid, len(cur))
            need = len(cur) < len(terr)
        if need:
            st, _ = call("POST", "/v1/subscriptionAvailabilities", {"data": {
                "type": "subscriptionAvailabilities",
                "attributes": {"availableInNewTerritories": True},
                "relationships": {
                    "subscription": {"data": {"type": "subscriptions", "id": sid}},
                    "availableTerritories": {"data": [
                        {"type": "territories", "id": t} for t in terr]}}}})
            print(" SUB_AVAIL_POST", pid, st)
        usa = sub_usa_price(sid, p["usd"])
        print(" SUB_USA_PRICE", pid, usa, "plan", p["usd"])
        points = getall(f"/v1/subscriptions/{sid}/pricePoints",
                        **{"filter[territory]": "USA", "limit": 200})
        point = next((x for x in points
                      if x["attributes"].get("customerPrice") == p["usd"]), None)
        if usa != p["usd"]:
            if point:
                st, _ = call("POST", "/v1/subscriptionPrices", {"data": {
                    "type": "subscriptionPrices",
                    "attributes": {"preserveCurrentPrice": False},
                    "relationships": {
                        "subscription": {"data": {"type": "subscriptions",
                                                  "id": sid}},
                        "subscriptionPricePoint": {"data": {
                            "type": "subscriptionPricePoints",
                            "id": point["id"]}}}}})
                print(" SUB_PRICE_POST", pid, st)
                if st >= 300:
                    FAIL.append(f"sub price {pid}")
            else:
                FAIL.append(f"sub price point {pid}")
        rows = getall(f"/v1/subscriptions/{sid}/prices", **{"limit": 200})
        print(" SUB_PRICE_ROWS", pid, len(rows))
        if point and len(rows) < len(terr):
            eq = getall(f"/v1/subscriptionPricePoints/{point['id']}/equalizations",
                        **{"limit": 200})
            have = set()
            for row in rows:
                ppid = (((row.get("relationships") or {})
                         .get("subscriptionPricePoint") or {}).get("data")
                        or {}).get("id")
                if ppid:
                    have.add(ppid)
            done = 0
            for e in eq:
                if e["id"] in have:
                    continue
                st2, _ = call("POST", "/v1/subscriptionPrices", {"data": {
                    "type": "subscriptionPrices",
                    "attributes": {"preserveCurrentPrice": False},
                    "relationships": {
                        "subscription": {"data": {"type": "subscriptions",
                                                  "id": sid}},
                        "subscriptionPricePoint": {"data": {
                            "type": "subscriptionPricePoints", "id": e["id"]}}}}},
                    quiet=True)
                if st2 < 300:
                    done += 1
                else:
                    print("  equalize fail", pid, st2)
                    break
                time.sleep(0.2)
            print(" SUB_EQUALIZED", pid, done)
        review_shot("subscriptionAppStoreReviewScreenshots", "subscription",
                    "subscriptions", sid,
                    f"/v1/subscriptions/{sid}/appStoreReviewScreenshot")
    iaps = {i["attributes"]["productId"]: i for i in getall(
        f"/v1/apps/{app}/inAppPurchasesV2", **{"limit": 50})}
    for pid, p in PRODUCTS.items():
        if p["kind"] != "iap":
            continue
        iap = iaps.get(apple_pid(pid))
        if not iap:
            st, d = call("POST", "/v2/inAppPurchases", {"data": {
                "type": "inAppPurchases",
                "attributes": {"name": p["en"], "productId": apple_pid(pid),
                               "inAppPurchaseType": "NON_CONSUMABLE",
                               "familySharable": False},
                "relationships": {"app": {"data": {"type": "apps", "id": app}}}}})
            if st >= 300:
                FAIL.append(f"iap create {pid}")
                continue
            iap = d["data"]
        iid = iap["id"]
        print("IAP", pid, iid, iap["attributes"].get("state"))
        locs = {l["attributes"]["locale"] for l in getall(
            f"/v2/inAppPurchases/{iid}/inAppPurchaseLocalizations", **{"limit": 50})}
        for loc, name in (("en-US", p["en"]), ("ar-SA", p["ar"])):
            if loc not in locs:
                st, _ = call("POST", "/v1/inAppPurchaseLocalizations", {"data": {
                    "type": "inAppPurchaseLocalizations",
                    "attributes": {"locale": loc, "name": name,
                                   "description": DESC[loc]},
                    "relationships": {"inAppPurchaseV2": {"data": {
                        "type": "inAppPurchases", "id": iid}}}}})
                print(" IAP_LOC", pid, loc, st)
        st, av = call("GET", f"/v2/inAppPurchases/{iid}/inAppPurchaseAvailability",
                      quiet=True)
        need = True
        if av.get("data"):
            cur = getall(f"/v1/inAppPurchaseAvailabilities/{av['data']['id']}"
                         "/availableTerritories", **{"limit": 200})
            print(" IAP_AVAIL", pid, len(cur))
            need = len(cur) < len(terr)
        if need:
            st, _ = call("POST", "/v1/inAppPurchaseAvailabilities", {"data": {
                "type": "inAppPurchaseAvailabilities",
                "attributes": {"availableInNewTerritories": True},
                "relationships": {
                    "inAppPurchase": {"data": {"type": "inAppPurchases",
                                               "id": iid}},
                    "availableTerritories": {"data": [
                        {"type": "territories", "id": t} for t in terr]}}}})
            print(" IAP_AVAIL_POST", pid, st)
        usa = iap_usa_price(iid)
        print(" IAP_USA_PRICE", pid, usa, "plan", p["usd"])
        if usa != p["usd"]:
            points = getall(f"/v2/inAppPurchases/{iid}/pricePoints",
                            **{"filter[territory]": "USA", "limit": 200})
            point = next((x for x in points
                          if x["attributes"].get("customerPrice") == p["usd"]), None)
            if point:
                st, _ = call("POST", "/v1/inAppPurchasePriceSchedules",
                             {"data": {"type": "inAppPurchasePriceSchedules",
                                       "relationships": {
                                           "inAppPurchase": {"data": {
                                               "type": "inAppPurchases",
                                               "id": iid}},
                                           "baseTerritory": {"data": {
                                               "type": "territories",
                                               "id": "USA"}},
                                           "manualPrices": {"data": [{
                                               "type": "inAppPurchasePrices",
                                               "id": "${newprice}"}]}}},
                              "included": [{
                                  "type": "inAppPurchasePrices",
                                  "id": "${newprice}",
                                  "attributes": {"startDate": None},
                                  "relationships": {
                                      "inAppPurchasePricePoint": {"data": {
                                          "type": "inAppPurchasePricePoints",
                                          "id": point["id"]}}}}]})
                print(" IAP_PRICE_POST", pid, st)
                if st >= 300:
                    FAIL.append(f"iap price {pid}")
            else:
                FAIL.append(f"iap price point {pid}")
        print(" IAP_USA_PRICE after", pid, iap_usa_price(iid))
        review_shot("inAppPurchaseAppStoreReviewScreenshots", "inAppPurchaseV2",
                    "inAppPurchases", iid,
                    f"/v2/inAppPurchases/{iid}/appStoreReviewScreenshot")


def app_price_free(app):
    st, d = call("GET", f"/v1/apps/{app}/appPriceSchedule", quiet=True)
    sched = (d.get("data") or {}).get("id")
    manual = getall(f"/v1/appPriceSchedules/{sched}/manualPrices",
                    **{"limit": 50}) if sched else []
    print("APP_PRICE_SCHEDULE", st, sched, "manual", len(manual))
    if sched and manual:
        return
    pts = getall(f"/v1/apps/{app}/appPricePoints",
                 **{"filter[territory]": "USA", "limit": 200})
    free = [p for p in pts
            if str(p["attributes"].get("customerPrice")) in ("0", "0.0", "0.00")]
    if not free:
        FAIL.append("no free price point")
        return
    st, _ = call("POST", "/v1/appPriceSchedules", {
        "data": {"type": "appPriceSchedules", "relationships": {
            "app": {"data": {"type": "apps", "id": app}},
            "baseTerritory": {"data": {"type": "territories", "id": "USA"}},
            "manualPrices": {"data": [{"type": "appPrices", "id": "${price1}"}]}}},
        "included": [{"type": "appPrices", "id": "${price1}",
                      "attributes": {"startDate": None},
                      "relationships": {
                          "appPricePoint": {"data": {
                              "type": "appPricePoints", "id": free[0]["id"]}},
                          "territory": {"data": {"type": "territories",
                                                 "id": "USA"}}}}]})
    print("APP_PRICE_SCHEDULE_CREATED", st)
    if st >= 300:
        FAIL.append("app price schedule")


def app_availability(app):
    terr, _total = territories_excl_chn()
    st, av = call("GET", f"/v1/apps/{app}/appAvailabilityV2", quiet=True)
    if av.get("data"):
        tas = getall(f"/v2/appAvailabilities/{av['data']['id']}"
                     "/territoryAvailabilities", **{"limit": 200})
        avail = [t for t in tas if (t.get("attributes") or {}).get("available")]
        print("APP_AVAILABILITY exists", len(avail), "of", len(tas))
        if len(avail) == len(terr):
            return
        if avail:
            disable_chn(app)
            return
    all_terr = terr + ["CHN"]
    included = [{"type": "territoryAvailabilities", "id": "${ta-" + t + "}",
                 "attributes": {"available": True},
                 "relationships": {"territory": {"data": {
                     "type": "territories", "id": t}}}} for t in all_terr]
    st, d = call("POST", "/v2/appAvailabilities", {
        "data": {"type": "appAvailabilities",
                 "attributes": {"availableInNewTerritories": True},
                 "relationships": {
                     "app": {"data": {"type": "apps", "id": app}},
                     "territoryAvailabilities": {"data": [
                         {"type": "territoryAvailabilities",
                          "id": "${ta-" + t + "}"} for t in all_terr]}}},
        "included": included})
    print("APP_AVAILABILITY_POST", st, json.dumps(d)[:400])
    if st >= 300:
        FAIL.append("app availability")
        return
    disable_chn(app)


def disable_chn(app):
    st, av = call("GET", f"/v1/apps/{app}/appAvailabilityV2", quiet=True)
    if not av.get("data"):
        return
    tas = getall(f"/v2/appAvailabilities/{av['data']['id']}"
                 "/territoryAvailabilities",
                 **{"limit": 200, "include": "territory"})
    for t in tas:
        terr_id = (((t.get("relationships") or {}).get("territory")
                    or {}).get("data") or {}).get("id")
        if terr_id == "CHN" and (t.get("attributes") or {}).get("available"):
            print("CHN_ROW", t["id"], json.dumps(t)[:300])
            for ver in ("v1", "v2"):
                st2, d2 = call("PATCH", f"/{ver}/territoryAvailabilities/{t['id']}",
                               {"data": {"type": "territoryAvailabilities",
                                         "id": t["id"],
                                         "attributes": {"available": False}}})
                print("APP_AVAILABILITY_CHN_OFF", ver, st2,
                      json.dumps(d2)[:300])
                if st2 < 300:
                    return
            FAIL.append("app availability CHN off")


def do_prepare(app):
    st, d = call("GET", f"/v1/apps/{app}")
    cur = d["data"]["attributes"].get("bundleId")
    print("APP_BUNDLE_CURRENT", cur)
    if cur != BUNDLE:
        st, d = call("PATCH", f"/v1/apps/{app}", {"data": {
            "type": "apps", "id": app, "attributes": {"bundleId": BUNDLE}}})
        print("APP_BUNDLE_PATCH", st, json.dumps(d)[:600])
        if st >= 300:
            FAIL.append("bundleId fix")
            return
        st, d = call("GET", f"/v1/apps/{app}")
        print("APP_BUNDLE_READBACK", d["data"]["attributes"].get("bundleId"),
              d["data"]["attributes"].get("name"))
        if d["data"]["attributes"].get("bundleId") != BUNDLE:
            FAIL.append("bundleId readback")
            return
    ver = prepare_version(app)
    if ver is None:
        return
    prepare_app_info(app)
    prepare_version_locs(ver)
    prepare_review_detail(ver)
    app_price_free(app)
    app_availability(app)
    prepare_products(app)
    print("== READBACK (no submission made) ==")
    inspect_app(app)


def do_rc_ios():
    apps = rc_all(f"/projects/{RC_PROJECT}/apps?limit=100")
    ios = next((a for a in apps if a.get("type") == "app_store" and
                (a.get("app_store") or {}).get("bundle_id") == BUNDLE), None)
    if ios:
        print("RC_IOS_APP exists", ios["id"])
    else:
        st, d = rc("POST", f"/projects/{RC_PROJECT}/apps", {
            "name": "Pregnancy Day by Day (iOS)", "type": "app_store",
            "app_store": {"bundle_id": BUNDLE}})
        print("RC_IOS_APP create", st, d.get("id"))
        if st >= 300:
            FAIL.append("rc ios app create")
            return
        ios = d
    # Push ASC credentials from org CI secrets when present (never printed).
    sub_p8 = os.environ.get("ASC_SUBSCRIPTION_KEY_P8", "").strip()
    if sub_p8 and os.environ.get("ASC_KEY_P8", "").strip():
        def pem(v):
            return v if "BEGIN" in v else ("-----BEGIN PRIVATE KEY-----\n"
                                            + v + "\n-----END PRIVATE KEY-----")
        st, _ = rc("POST", f"/projects/{RC_PROJECT}/apps/{ios['id']}", {
            "app_store": {
                "bundle_id": BUNDLE,
                "app_store_connect_api_key": pem(os.environ["ASC_KEY_P8"].strip()),
                "app_store_connect_api_key_id": os.environ["ASC_KEY_ID"],
                "app_store_connect_api_key_issuer": os.environ["ASC_ISSUER_ID"],
                "subscription_private_key": pem(sub_p8),
                "subscription_key_id": os.environ.get("ASC_SUBSCRIPTION_KEY_ID", ""),
                "subscription_key_issuer": os.environ.get(
                    "ASC_SUBSCRIPTION_ISSUER_ID", ""),
                "app_store_connect_vendor_number": "91129713"}})
        print("RC_IOS_CREDS push", st)
        if st >= 300:
            FAIL.append("rc ios creds")
    else:
        print("RC_IOS_CREDS skipped: subscription key secret absent")
    products = rc_all(f"/projects/{RC_PROJECT}/products?limit=100")
    by_id = {(p.get("app_id"), p.get("store_identifier")): p for p in products}
    created = {}
    for pid, p in PRODUCTS.items():
        sid = apple_pid(pid)
        existing = by_id.get((ios["id"], sid))
        print("RC_PRODUCT", "exists" if existing else "missing", sid)
        if existing:
            created[pid] = existing
            continue
        st, d = rc("POST", f"/projects/{RC_PROJECT}/products", {
            "store_identifier": sid, "app_id": ios["id"],
            "type": "subscription" if p["kind"] == "sub" else "non_consumable",
            "display_name": p["en"]})
        print("RC_PRODUCT create", sid, st)
        if st < 300:
            created[pid] = d
        else:
            FAIL.append(f"rc product {pid}")
    ents = rc_all(f"/projects/{RC_PROJECT}/entitlements?limit=100")
    ent = next((e for e in ents if e.get("lookup_key") == "pro"), None)
    if ent and created:
        attached = {p["id"] for p in rc_all(
            f"/projects/{RC_PROJECT}/entitlements/{ent['id']}/products?limit=100")}
        todo = [p["id"] for p in created.values() if p["id"] not in attached]
        if todo:
            st, _ = rc("POST",
                       f"/projects/{RC_PROJECT}/entitlements/{ent['id']}"
                       "/actions/attach_products", {"product_ids": todo})
            print("RC_ENTITLEMENT attach", st, len(todo))
    offerings = rc_all(f"/projects/{RC_PROJECT}/offerings?limit=100")
    plan = {"default": [("$rc_monthly", "pro_monthly"),
                        ("$rc_annual", "pro_yearly"),
                        ("$rc_lifetime", "pro_lifetime")],
            "discount": [("$rc_annual", "pro_yearly_discount"),
                         ("$rc_lifetime", "pro_lifetime_discount")]}
    for lookup, packages in plan.items():
        offering = next((o for o in offerings
                         if o.get("lookup_key") == lookup), None)
        if not offering:
            print("RC_OFFERING missing", lookup)
            FAIL.append(f"rc offering {lookup}")
            continue
        pkgs = {p.get("lookup_key"): p for p in rc_all(
            f"/projects/{RC_PROJECT}/offerings/{offering['id']}/packages?limit=100")}
        for pkg_lookup, pid in packages:
            pkg = pkgs.get(pkg_lookup)
            product = created.get(pid)
            if not pkg or not product:
                print("RC_PACKAGE skip", lookup, pkg_lookup)
                continue
            rows = rc_all(
                f"/projects/{RC_PROJECT}/packages/{pkg['id']}/products?limit=100")
            attached = {(p.get("id") or p.get("product_id")) for p in rows}
            print("RC_PACKAGE rows", lookup, pkg_lookup,
                  [sorted(p.keys()) for p in rows[:1]], len(rows))
            if product["id"] not in attached:
                st, _ = rc("POST",
                           f"/projects/{RC_PROJECT}/packages/{pkg['id']}"
                           "/actions/attach_products",
                           {"products": [{"product_id": product["id"],
                                          "eligibility_criteria": "all"}]})
                print("RC_PACKAGE attach", lookup, pkg_lookup, st)
                if st >= 300:
                    FAIL.append(f"rc package {lookup} {pkg_lookup}")
    inspect_rc()



def do_attach(app):
    """Wait for build BUILD to finish processing, attach it to version
    VERSION, and read everything back. Never submits for review.
    App Privacy publishing / medical declarations are submit-time items;
    they do not block attaching a build via the API."""
    deadline = time.time() + 25 * 60
    build = None
    while True:
        builds = getall("/v1/builds", **{"filter[app]": app, "limit": 20,
                                         "sort": "-uploadedDate"})
        for b in builds:
            ba = b["attributes"]
            print("BUILD_SEEN", b["id"], ba.get("version"),
                  ba.get("processingState"), ba.get("uploadedDate"),
                  "expired", ba.get("expired"), flush=True)
            if str(ba.get("version")) == BUILD:
                build = b
        if build and build["attributes"].get("processingState") == "VALID":
            break
        if build and build["attributes"].get("processingState") == "INVALID":
            print("RESULT build INVALID")
            FAIL.append("build invalid")
            return
        if time.time() >= deadline:
            print("RESULT build not VALID within wait window")
            FAIL.append("build not valid in time")
            return
        print("WAIT build processing...", flush=True)
        time.sleep(60)
    print("BUILD_VALID", build["id"], build["attributes"].get("version"))
    vers = getall(f"/v1/apps/{app}/appStoreVersions", **{"limit": 20})
    ver = next((v for v in vers
                if v["attributes"].get("versionString") == VERSION
                and v["attributes"].get("platform") == "IOS"), None)
    assert ver, "version not found"
    va = ver["attributes"]
    print("VERSION_BEFORE", ver["id"], va.get("appStoreState"),
          "releaseType", va.get("releaseType"))
    if va.get("appStoreState") not in EDITABLE:
        print("RESULT version not editable, not attaching")
        FAIL.append("version not editable")
        return
    st, bd = call("GET", f"/v1/appStoreVersions/{ver['id']}/build",
                  quiet=True)
    cur = (bd.get("data") or {}).get("id")
    if cur == build["id"]:
        print("BUILD already attached", cur)
    else:
        st, d = call("PATCH",
                     f"/v1/appStoreVersions/{ver['id']}/relationships/build",
                     {"data": {"type": "builds", "id": build["id"]}})
        print("ATTACH", st)
        if st >= 300:
            FAIL.append("attach build")
            return
    # Independent read-back.
    st, vd = call("GET", f"/v1/appStoreVersions/{ver['id']}", quiet=True)
    va = (vd.get("data") or {}).get("attributes") or {}
    print("VERSION_AFTER", va.get("versionString"), va.get("appStoreState"),
          "releaseType", va.get("releaseType"))
    st, bd = call("GET", f"/v1/appStoreVersions/{ver['id']}/build",
                  quiet=True)
    ba = (bd.get("data") or {}).get("attributes") or {}
    print("BUILD_ATTACHED", (bd.get("data") or {}).get("id"),
          ba.get("version"), ba.get("processingState"))
    if str(ba.get("version")) != BUILD or ba.get("processingState") != "VALID":
        FAIL.append("attached build readback mismatch")
    st, rd = call("GET",
                  f"/v1/appStoreVersions/{ver['id']}/appStoreReviewDetail",
                  quiet=True)
    rda = (rd.get("data") or {}).get("attributes") or {}
    print("REVIEW notes_len", len(rda.get("notes") or ""))
    st, av = call("GET", f"/v1/apps/{app}/appAvailabilityV2", quiet=True)
    if av.get("data"):
        tas = getall(f"/v2/appAvailabilities/{av['data']['id']}"
                     "/territoryAvailabilities", **{"limit": 200})
        avail = [t for t in tas if (t.get("attributes") or {}).get("available")]
        print("TERRITORIES total", len(tas), "available", len(avail),
              "newTerritories",
              av["data"]["attributes"].get("availableInNewTerritories"))
    print("RESULT attach done; NOT submitted (coordinator submits combined)")


def ensure_ipad13(ver):
    """Apple requires the 13-inch iPad profile set (APP_IPAD_PRO_3GEN_129,
    2048x2732) in addition to the older APP_IPAD_PRO_129 set; without it
    the version item fails with SCREENSHOT_REQUIRED.IPAD_13_PROFILE."""
    for loc in getall(f"/v1/appStoreVersions/{ver['id']}"
                      "/appStoreVersionLocalizations", **{"limit": 50}):
        locale = loc["attributes"]["locale"]
        sets = {s["attributes"].get("screenshotDisplayType"): s for s in
                getall(f"/v1/appStoreVersionLocalizations/{loc['id']}"
                       "/appScreenshotSets", **{"limit": 50})}
        print("SETS", locale, sorted(sets))
        sset = sets.get("APP_IPAD_PRO_3GEN_129")
        if sset:
            rows = getall(f"/v1/appScreenshotSets/{sset['id']}/appScreenshots",
                          **{"limit": 50})
            complete = sum(1 for s in rows if (s["attributes"].get(
                "assetDeliveryState") or {}).get("state") == "COMPLETE")
            print(" IPAD13 existing", locale, complete, "/", len(rows))
            if complete >= 10:
                continue
            for row in rows:
                call("DELETE", f"/v1/appScreenshots/{row['id']}", quiet=True)
        else:
            st, d = call("POST", "/v1/appScreenshotSets", {"data": {
                "type": "appScreenshotSets",
                "attributes": {"screenshotDisplayType":
                               "APP_IPAD_PRO_3GEN_129"},
                "relationships": {"appStoreVersionLocalization": {"data": {
                    "type": "appStoreVersionLocalizations",
                    "id": loc["id"]}}}}})
            print(" IPAD13 set create", locale, st)
            if st >= 300:
                FAIL.append(f"ipad13 set {locale}")
                continue
            sset = d["data"]
        ids = []
        for i in range(1, 11):
            path = f"store/apple/ipad13/{locale}/{i:02d}.png"
            data = open(path, "rb").read()
            st, d = call("POST", "/v1/appScreenshots", {"data": {
                "type": "appScreenshots",
                "attributes": {"fileName": f"{i:02d}.png",
                               "fileSize": len(data)},
                "relationships": {"appScreenshotSet": {"data": {
                    "type": "appScreenshotSets", "id": sset["id"]}}}}},
                quiet=True)
            assert st < 300, (locale, i, st)
            sid = d["data"]["id"]
            upload_parts(d["data"]["attributes"].get("uploadOperations"), data)
            st, _ = call("PATCH", f"/v1/appScreenshots/{sid}", {"data": {
                "type": "appScreenshots", "id": sid,
                "attributes": {"uploaded": True,
                               "sourceFileChecksum":
                                   hashlib.md5(data).hexdigest()}}},
                quiet=True)
            print(" IPAD13 shot", locale, i, st)
            ids.append(sid)
        st, _ = call("PATCH",
                     f"/v1/appScreenshotSets/{sset['id']}"
                     "/relationships/appScreenshots",
                     {"data": [{"type": "appScreenshots", "id": i}
                               for i in ids]}, quiet=True)
        print(" IPAD13 order", locale, st)
        for _ in range(18):
            time.sleep(10)
            rows = getall(f"/v1/appScreenshotSets/{sset['id']}/appScreenshots",
                          **{"limit": 50})
            states = [(s["attributes"].get("assetDeliveryState") or {})
                      .get("state") for s in rows]
            print(" IPAD13 states", locale, states)
            if states and all(s == "COMPLETE" for s in states):
                break


def product_states(app):
    """Return (group, subs, iaps) with fresh states printed."""
    groups = getall(f"/v1/apps/{app}/subscriptionGroups", **{"limit": 20})
    group = groups[0] if groups else None
    subs, iaps = [], []
    if group:
        print("GROUP", group["id"],
              group["attributes"].get("referenceName"))
        glocs = getall(f"/v1/subscriptionGroups/{group['id']}"
                       "/subscriptionGroupLocalizations", **{"limit": 50})
        print(" GROUP_LOCS", sorted(l["attributes"]["locale"]
                                    for l in glocs))
        subs = getall(f"/v1/subscriptionGroups/{group['id']}/subscriptions",
                      **{"limit": 50})
    iaps = getall(f"/v1/apps/{app}/inAppPurchasesV2", **{"limit": 50})
    for s in subs:
        a = s["attributes"]
        locs = getall(f"/v1/subscriptions/{s['id']}/subscriptionLocalizations",
                      **{"limit": 50})
        st, shot = call("GET", f"/v1/subscriptions/{s['id']}"
                        "/appStoreReviewScreenshot", quiet=True)
        shot_state = ((shot.get("data") or {}).get("attributes") or {}).get(
            "assetDeliveryState")
        print("SUB", a.get("productId"), s["id"], a.get("state"),
              "locs", sorted(l["attributes"]["locale"] for l in locs),
              "usa", sub_usa_price(s["id"]), "review_shot", shot_state)
    for i in iaps:
        a = i["attributes"]
        locs = getall(f"/v2/inAppPurchases/{i['id']}"
                      "/inAppPurchaseLocalizations", **{"limit": 50})
        st, shot = call("GET", f"/v2/inAppPurchases/{i['id']}"
                        "/appStoreReviewScreenshot", quiet=True)
        shot_state = ((shot.get("data") or {}).get("attributes") or {}).get(
            "assetDeliveryState")
        print("IAP", a.get("productId"), i["id"], a.get("state"),
              "locs", sorted(l["attributes"]["locale"] for l in locs),
              "usa", iap_usa_price(i["id"]), "review_shot", shot_state)
    return group, subs, iaps


def do_final(app):
    """Muhammad ordered upload (2026-12-29): complete product metadata,
    verify everything, then ONE combined review submission:
    version + 3 subscription versions + 2 IAP versions + group version.
    Captures exact API errors if App Privacy / medical declaration blocks."""
    prepare_products(app)
    vers0 = getall(f"/v1/apps/{app}/appStoreVersions", **{"limit": 20})
    ver0 = next((v for v in vers0
                 if v["attributes"].get("versionString") == VERSION
                 and v["attributes"].get("platform") == "IOS"), None)
    if ver0:
        ensure_ipad13(ver0)
    # Poll product states: metadata completion can lag.
    group = subs = iaps = None
    for attempt in range(6):
        group, subs, iaps = product_states(app)
        states = [x["attributes"].get("state") for x in subs + iaps]
        print("PRODUCT_STATES", states, "attempt", attempt)
        if states and all(s in ("READY_TO_SUBMIT", "APPROVED")
                          for s in states):
            break
        if attempt < 5:
            time.sleep(45)
    vers = getall(f"/v1/apps/{app}/appStoreVersions", **{"limit": 20})
    ver = next((v for v in vers
                if v["attributes"].get("versionString") == VERSION
                and v["attributes"].get("platform") == "IOS"), None)
    assert ver, "version not found"
    va = ver["attributes"]
    print("VERSION", ver["id"], va.get("versionString"),
          va.get("appStoreState"), "releaseType", va.get("releaseType"))
    if va.get("releaseType") != "AFTER_APPROVAL" and \
            va.get("appStoreState") in EDITABLE:
        st, _ = call("PATCH", f"/v1/appStoreVersions/{ver['id']}", {"data": {
            "type": "appStoreVersions", "id": ver["id"],
            "attributes": {"releaseType": "AFTER_APPROVAL"}}})
        print("RELEASE_TYPE_PATCH", st)
    st, bd = call("GET", f"/v1/appStoreVersions/{ver['id']}/build",
                  quiet=True)
    ba = (bd.get("data") or {}).get("attributes") or {}
    print("BUILD_ATTACHED", (bd.get("data") or {}).get("id"),
          ba.get("version"), ba.get("processingState"))
    if str(ba.get("version")) != BUILD or \
            ba.get("processingState") != "VALID":
        print("RESULT attached build is not", BUILD, "VALID; not submitting")
        FAIL.append("attached build mismatch")
        return
    st, rd = call("GET",
                  f"/v1/appStoreVersions/{ver['id']}/appStoreReviewDetail",
                  quiet=True)
    rda = (rd.get("data") or {}).get("attributes") or {}
    print("REVIEW notes_len", len(rda.get("notes") or ""))
    inspect_app(app)
    # Existing submissions: never duplicate a live one. An unsubmitted
    # READY_FOR_REVIEW submission from an earlier attempt may hold items
    # (the group version was stuck in the first attempt); reuse the one
    # holding the most items and free items held by the others.
    existing = getall(f"/v1/apps/{app}/reviewSubmissions",
                      **{"filter[platform]": "IOS", "limit": 20})
    for rs in existing:
        print("EXISTING_SUBMISSION", rs["id"],
              rs["attributes"].get("state"),
              rs["attributes"].get("submittedDate"))
    live = [rs for rs in existing if rs["attributes"].get("state") in
            ("WAITING_FOR_REVIEW", "IN_REVIEW")]
    if live:
        print("RESULT live submission already exists", live[0]["id"],
              live[0]["attributes"].get("state"))
        return
    items = [("appStoreVersion", "appStoreVersions", ver["id"], "version")]
    for i in iaps:
        for iv in getall(f"/v2/inAppPurchases/{i['id']}/versions",
                         **{"limit": 20}):
            print("IAPVERSION", i["attributes"].get("productId"), iv["id"],
                  iv["attributes"].get("state"))
            if iv["attributes"].get("state") != "APPROVED":
                items.append(("inAppPurchaseVersion",
                              "inAppPurchaseVersions", iv["id"],
                              i["attributes"].get("productId")))
    if group:
        for gv in getall(f"/v1/subscriptionGroups/{group['id']}/versions",
                         **{"limit": 20}):
            print("GROUPVERSION", gv["id"], gv["attributes"].get("state"))
            if gv["attributes"].get("state") != "APPROVED":
                items.append(("subscriptionGroupVersion",
                              "subscriptionGroupVersions", gv["id"], "group"))
    for s in subs:
        for sv in getall(f"/v1/subscriptions/{s['id']}/versions",
                         **{"limit": 20}):
            print("SUBVERSION", s["attributes"].get("productId"), sv["id"],
                  sv["attributes"].get("state"))
            if sv["attributes"].get("state") != "APPROVED":
                items.append(("subscriptionVersion", "subscriptionVersions",
                              sv["id"], s["attributes"].get("productId")))
    print("ITEMS", [(i[0], i[3]) for i in items], "count", len(items))
    ready = [rs for rs in existing
             if rs["attributes"].get("state") == "READY_FOR_REVIEW"]
    held = {}
    for rs in ready:
        rows = getall(f"/v1/reviewSubmissions/{rs['id']}/items",
                      **{"limit": 50})
        held[rs["id"]] = rows
        print("HELD_ITEMS", rs["id"], len(rows))
    if ready:
        target = max(ready, key=lambda rs: len(held[rs["id"]]))
        rs_id = target["id"]
        print("REUSE_SUBMISSION", rs_id, "items", len(held[rs_id]))
        for rs in ready:
            if rs["id"] == rs_id:
                continue
            for row in held[rs["id"]]:
                st, _ = call("DELETE",
                             f"/v1/reviewSubmissionItems/{row['id']}",
                             quiet=True)
                print("FREE_ITEM", rs["id"], row["id"], st)
            time.sleep(10)
    else:
        st, d = call("POST", "/v1/reviewSubmissions", {"data": {
            "type": "reviewSubmissions", "attributes": {"platform": "IOS"},
            "relationships": {"app": {"data": {"type": "apps",
                                               "id": app}}}}})
        if st >= 300:
            print("RESULT submission create blocked, exact error above")
            FAIL.append("submission create")
            return
        rs_id = d["data"]["id"]
        print("CREATED_SUBMISSION", rs_id,
              d["data"]["attributes"].get("state"))
    st, d = call("GET", f"/v1/reviewSubmissions/{rs_id}/items", quiet=True,
                 **{"limit": 50,
                    "include": "appStoreVersion,subscriptionVersion,"
                               "inAppPurchaseVersion,"
                               "subscriptionGroupVersion"})
    present = {x["id"] for x in d.get("included") or []}
    print("PRESENT_ITEM_TARGETS", sorted(present))
    failed = 0
    for rel, typ, rid, label in items:
        if rid in present:
            print("ADD_ITEM skip present", rel, label)
            continue
        st, d = call("POST", "/v1/reviewSubmissionItems", {"data": {
            "type": "reviewSubmissionItems",
            "relationships": {
                "reviewSubmission": {"data": {"type": "reviewSubmissions",
                                              "id": rs_id}},
                rel: {"data": {"type": typ, "id": rid}}}}})
        print("ADD_ITEM", rel, label, st)
        if st >= 300:
            failed += 1
    print("ADD_FAILED", failed)
    if failed:
        print("RESULT item add blocked, exact errors above; "
              "submission left unsubmitted", rs_id)
        FAIL.append("item add")
        return
    st, d = call("PATCH", f"/v1/reviewSubmissions/{rs_id}", {"data": {
        "type": "reviewSubmissions", "id": rs_id,
        "attributes": {"submitted": True}}})
    print("SUBMIT_PATCH", st,
          json.dumps((d.get("data") or {}).get("attributes", {})))
    if st >= 300:
        print("RESULT submit blocked, exact error above; "
              "submission left unsubmitted", rs_id)
        FAIL.append("submit patch")
        return
    time.sleep(20)
    st, d = call("GET", f"/v1/reviewSubmissions/{rs_id}",
                 quiet=True, **{"include": "items"})
    ra = (d.get("data") or {}).get("attributes") or {}
    print("SUBMISSION_READBACK", rs_id, ra.get("state"),
          "submittedDate", ra.get("submittedDate"),
          "items_included", len(d.get("included") or []))
    rows = getall(f"/v1/reviewSubmissions/{rs_id}/items", **{"limit": 50})
    for row in rows:
        print(" ITEM", row["id"], row["attributes"].get("state"))
    print("ITEMS_READBACK count", len(rows))
    st, vd = call("GET", f"/v1/appStoreVersions/{ver['id']}", quiet=True)
    va = (vd.get("data") or {}).get("attributes") or {}
    print("VERSION_READBACK", va.get("versionString"),
          va.get("appStoreState"), "releaseType", va.get("releaseType"))
    product_states(app)
    print("RESULT final done submission", rs_id, ra.get("state"))


def main():
    print("MODE", MODE, "bundle", BUNDLE, "version", VERSION, "build", BUILD)
    secret_presence()
    app = find_app()
    find_bundle_id()
    inspect_signing()
    if MODE == "inspect":
        if app:
            inspect_app(app)
        else:
            print("RESULT ASC_APP_MISSING: owner creates the record "
                  "(store/apple/README.md), then mode=prepare")
        inspect_rc()
    elif MODE == "bundle":
        do_bundle()
    elif MODE == "prepare":
        if not app:
            print("RESULT ASC_APP_MISSING: cannot prepare, owner step first")
            sys.exit(2)
        do_prepare(app)
    elif MODE == "rc_ios":
        do_rc_ios()
    elif MODE == "final":
        if not app:
            print("RESULT ASC_APP_MISSING: cannot submit")
            sys.exit(2)
        do_final(app)
    elif MODE == "attach":
        if not app:
            print("RESULT ASC_APP_MISSING: cannot attach")
            sys.exit(2)
        do_attach(app)
    else:
        print("unknown MODE", MODE)
        sys.exit(2)
    print("FAIL", FAIL)
    print("DONE")
    sys.exit(1 if FAIL else 0)


if __name__ == "__main__":
    main()
