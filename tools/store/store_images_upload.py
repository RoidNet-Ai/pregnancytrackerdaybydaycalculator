#!/usr/bin/env python3
"""Store IMAGES only for pregnancytrackerdaybydaycalculator 2.0.1.
Modes: verify | apple-assets | play-images. Never submits either store.
Play edit commits with changesNotSentForReview=true (coordinator submits).
"""
import os, sys, time, json, base64, hashlib, struct
import requests

MODE = os.environ.get("MODE", "verify")
BUNDLE = PACKAGE = "com.roidnet.pregnancytrackerdaybydaycalculator"
APPLE_ID = "6853724542"
VERSION = "2.0.1"
APPLE_LOC = {"en-US": "en-US", "ar-SA": "ar-SA"}
PLAY_LOC = {"en-US": "en", "ar": "ar"}  # live lang -> repo dir; ar-EG etc mapped below
ROOT = "store/frames/v2.0.1"

def png_size(path):
    with open(path, "rb") as f:
        head = f.read(24)
    assert head[:8] == b"\x89PNG\r\n\x1a\n", path
    return struct.unpack(">II", head[16:24])

class ASC:
    def __init__(self):
        import jwt
        key = os.environ.get("ASC_KEY_P8", "").strip()
        assert key, "ASC_KEY_P8 missing"
        if "BEGIN PRIVATE KEY" not in key:
            try:
                key = base64.b64decode(key).decode()
            except Exception:
                key = key.replace("\\n", "\n")
        self.key, self.jwt = key, jwt

    def tok(self):
        now = int(time.time())
        return self.jwt.encode(
            {"iss": os.environ["ASC_ISSUER_ID"], "iat": now, "exp": now + 900,
             "aud": "appstoreconnect-v1"}, self.key, algorithm="ES256",
            headers={"kid": os.environ["ASC_KEY_ID"], "typ": "JWT"})

    def call(self, m, path, body=None, quiet=False, **params):
        r = requests.request(
            m, "https://api.appstoreconnect.apple.com" + path,
            headers={"Authorization": "Bearer " + self.tok(),
                     "Content-Type": "application/json"},
            params=params or None,
            data=None if body is None else json.dumps(body), timeout=120)
        if not quiet:
            print("ASC", m, path, "->", r.status_code, flush=True)
        if r.status_code == 429:
            print("RATE_LIMIT_STOP"); sys.exit(3)
        if r.status_code >= 300:
            print(r.text[:1500], flush=True)
        try:
            return r.status_code, (r.json() if r.content else {})
        except Exception:
            return r.status_code, {}

    def getall(self, path, **params):
        out, url, first = [], path, True
        while url:
            if first:
                _, d = self.call("GET", url, quiet=True, **params); first = False
            else:
                r = requests.get(url, headers={"Authorization": "Bearer " + self.tok()},
                                 timeout=120)
                d = r.json() if r.content else {}
            if isinstance(d.get("data"), list):
                out += d["data"]
            url = (d.get("links") or {}).get("next")
        return out

def apple_version(asc):
    st, d = asc.call("GET", "/v1/apps", **{"filter[bundleId]": BUNDLE})
    assert d.get("data") and d["data"][0]["id"] == APPLE_ID, "app guard failed"
    for v in asc.getall(f"/v1/apps/{APPLE_ID}/appStoreVersions", **{"limit": 20}):
        a = v["attributes"]
        print("VERSION", v["id"], a.get("versionString"), a.get("appStoreState"),
              a.get("releaseType"))
        if a.get("versionString") == VERSION:
            assert a.get("appStoreState") in ("PREPARE_FOR_SUBMISSION",
                                              "DEVELOPER_REJECTED", "REJECTED"), a
            return v["id"]
    raise AssertionError("version 2.0.1 not found")

def apple_summary(asc, vid, label):
    locs = asc.getall(f"/v1/appStoreVersions/{vid}/appStoreVersionLocalizations",
                      **{"limit": 50})
    for loc in locs:
        locale = loc["attributes"].get("locale")
        counts = {}
        for s in asc.getall(f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets",
                            **{"limit": 20}):
            shots = asc.getall(f"/v1/appScreenshotSets/{s['id']}/appScreenshots",
                               **{"limit": 20})
            comp = [x for x in shots if ((x["attributes"].get("assetDeliveryState") or {})
                                         .get("state") == "COMPLETE")]
            dims = sorted({f"{x['attributes']['imageAsset']['width']}x"
                           f"{x['attributes']['imageAsset']['height']}"
                           for x in comp if x["attributes"].get("imageAsset")})
            counts[s["attributes"].get("screenshotDisplayType")] = \
                f"{len(comp)}/{len(shots)} {dims}"
        placements = asc.getall(f"/v1/appStoreVersionLocalizations/{loc['id']}/placements",
                                **{"limit": 100})
        ptypes = {}
        for p in placements:
            t = p["attributes"].get("placementType")
            ptypes[t] = ptypes.get(t, 0) + 1
        print(label, "LOC", locale, "shots=", json.dumps(counts),
              "placements=", json.dumps(ptypes), flush=True)
    return {l["attributes"]["locale"]: l for l in locs}

def upload_ops(ops, data):
    for op in ops or []:
        hdrs = {h["name"]: h["value"] for h in op.get("requestHeaders") or []}
        chunk = data[op["offset"]:op["offset"] + op["length"]]
        r = requests.request(op["method"], op["url"], headers=hdrs, data=chunk, timeout=300)
        assert r.status_code < 300, f"upload part {r.status_code} {r.text[:300]}"

def apple_assets(asc):
    vid = apple_version(asc)
    locs = apple_summary(asc, vid, "APPLE_BEFORE")
    missing = set(APPLE_LOC) - set(locs)
    assert not missing, f"missing locales {missing}; live={sorted(locs)}"
    pending = []
    for locale, repo_dir in APPLE_LOC.items():
        loc = locs[locale]
        sets = {s["attributes"]["screenshotDisplayType"]: s for s in asc.getall(
            f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets",
            **{"limit": 20})}
        for display, kind, size in (("APP_IPHONE_67", "iphone", (1290, 2796)),
                                    ("APP_IPAD_PRO_129", "ipad", (2048, 2732))):
            files = [f"{ROOT}/apple/{repo_dir}/{kind}/{n:02d}.png" for n in range(1, 11)]
            for f in files:
                assert png_size(f) == size, (f, png_size(f))
            sset = sets.get(display)
            if not sset:
                st, d = asc.call("POST", "/v1/appScreenshotSets", {"data": {
                    "type": "appScreenshotSets",
                    "attributes": {"screenshotDisplayType": display},
                    "relationships": {"appStoreVersionLocalization": {"data": {
                        "type": "appStoreVersionLocalizations", "id": loc["id"]}}}}})
                assert st < 300, f"create set {locale} {display}"
                sset = d["data"]
            existing = asc.getall(f"/v1/appScreenshotSets/{sset['id']}/appScreenshots",
                                  **{"limit": 20})
            want = [f"preg210-{locale}-{kind}-{n:02d}.png" for n in range(1, 11)]
            if [x["attributes"].get("fileName") for x in existing] == want and all(
                    ((x["attributes"].get("assetDeliveryState") or {}).get("state")
                     == "COMPLETE") for x in existing):
                print("SHOTS_SKIP_COMPLETE", locale, display, 10)
                continue
            for x in existing:
                st, _ = asc.call("DELETE", f"/v1/appScreenshots/{x['id']}", quiet=True)
                print("SHOT_DELETE_OLD", locale, display,
                      x["attributes"].get("fileName"), st)
            new_ids = []
            for f, name in zip(files, want):
                data = open(f, "rb").read()
                st, d = asc.call("POST", "/v1/appScreenshots", {"data": {
                    "type": "appScreenshots",
                    "attributes": {"fileName": name, "fileSize": len(data)},
                    "relationships": {"appScreenshotSet": {"data": {
                        "type": "appScreenshotSets", "id": sset["id"]}}}}}, quiet=True)
                assert st < 300, f"reserve shot {name} {st}"
                sid = d["data"]["id"]
                upload_ops(d["data"]["attributes"].get("uploadOperations"), data)
                st, d = asc.call("PATCH", f"/v1/appScreenshots/{sid}", {"data": {
                    "type": "appScreenshots", "id": sid,
                    "attributes": {"uploaded": True,
                                   "sourceFileChecksum": hashlib.md5(data).hexdigest()}}},
                    quiet=True)
                assert st < 300, f"commit shot {name} {st}"
                new_ids.append(sid)
                print("SHOT_UPLOADED", name, len(data), flush=True)
            st, _ = asc.call("PATCH",
                             f"/v1/appScreenshotSets/{sset['id']}/relationships/appScreenshots",
                             {"data": [{"type": "appScreenshots", "id": i} for i in new_ids]})
            print("SHOTS_ORDER", locale, display, st)
            pending += new_ids
    # header + search
    st, d = asc.call("GET", f"/v1/apps/{APPLE_ID}/assetLibrary")
    lib_id = (d.get("data") or {}).get("id") or APPLE_ID
    print("ASSET_LIBRARY", lib_id)
    for locale, repo_dir in APPLE_LOC.items():
        loc = locs[locale]
        for ptype, fname, size in (
                ("PRODUCT_PAGE_HEADER_ASSET", "header.png", (3840, 1646)),
                ("APP_STORE_SEARCH_RESULTS_ASSET", "search.png", (3840, 2560))):
            path = f"{ROOT}/apple/{repo_dir}/{fname}"
            assert png_size(path) == size, (path, png_size(path))
            data = open(path, "rb").read()
            ref = f"preg210-{locale}-{fname}-{hashlib.md5(data).hexdigest()[:12]}"
            placements = asc.getall(
                f"/v1/appStoreVersionLocalizations/{loc['id']}/placements", **{"limit": 100})
            mine = [p for p in placements if p["attributes"].get("placementType") == ptype]
            imgs = asc.getall(f"/v1/appAssetLibraries/{lib_id}/images",
                              **{"limit": 200, "filter[referenceName]": ref})
            img = imgs[0] if imgs else None
            if img and mine and img["attributes"].get("state") in (
                    "PREPARE_FOR_SUBMISSION", "APPROVED", "READY_FOR_REVIEW"):
                placed = asc.getall(f"/v1/appAssetLibraryImages/{img['id']}/placements",
                                    **{"limit": 50})
                if any(p["id"] in {m["id"] for m in mine} for p in placed):
                    print("CREATIVE_SKIP_PLACED", locale, ptype, img["id"])
                    continue
            if not img or img["attributes"].get("state") == "FAILED":
                if img:
                    for p in mine:
                        asc.call("DELETE", f"/v1/appAssetLibraryPlacements/{p['id']}")
                    asc.call("DELETE", f"/v1/appAssetLibraryImages/{img['id']}")
                    mine = []
                st, d = asc.call("POST", "/v1/appAssetLibraryImages", {"data": {
                    "type": "appAssetLibraryImages",
                    "attributes": {"fileName": f"{locale}-{fname}", "fileSize": len(data),
                                   "category": "CREATIVE_ASSETS", "referenceName": ref},
                    "relationships": {"assetLibrary": {"data": {
                        "type": "appAssetLibraries", "id": lib_id}}}}})
                assert st < 300, f"reserve creative {ref}"
                img = d["data"]
                upload_ops(img["attributes"].get("uploadOperations"), data)
                st, d = asc.call("PATCH", f"/v1/appAssetLibraryImages/{img['id']}",
                                 {"data": {"type": "appAssetLibraryImages", "id": img["id"],
                                           "attributes": {"uploaded": True}}})
                print("CREATIVE_COMMIT", ref, st)
            state = None
            for i in range(40):
                st, d = asc.call("GET", f"/v1/appAssetLibraryImages/{img['id']}", quiet=True)
                state = (d.get("data") or {}).get("attributes", {}).get("state")
                if state in ("PREPARE_FOR_SUBMISSION", "APPROVED", "READY_FOR_REVIEW", "FAILED"):
                    break
                time.sleep(10)
            print("CREATIVE_STATE", ref, img["id"], state)
            assert state != "FAILED", ref
            for p in mine:
                st, _ = asc.call("DELETE", f"/v1/appAssetLibraryPlacements/{p['id']}")
                print("PLACEMENT_DELETE_OLD", locale, ptype, p["id"], st)
            body = {"data": {"type": "appAssetLibraryPlacements",
                             "attributes": {"placementType": ptype,
                                            "placementGroup": "DEFAULT_PROFILE"},
                             "relationships": {
                                 "image": {"data": {"type": "appAssetLibraryImages",
                                                    "id": img["id"]}},
                                 "appStoreVersionLocalization": {"data": {
                                     "type": "appStoreVersionLocalizations",
                                     "id": loc["id"]}}}}}
            st, d = asc.call("POST", "/v1/appAssetLibraryPlacements", body)
            if st >= 300:
                body["data"]["attributes"].pop("placementGroup")
                st, d = asc.call("POST", "/v1/appAssetLibraryPlacements", body)
            print("PLACEMENT_CREATE", locale, ptype, st, (d.get("data") or {}).get("id"))
            assert st < 300, f"placement {locale} {ptype}"
    deadline = time.time() + 900
    remaining = set(pending)
    while remaining and time.time() < deadline:
        time.sleep(15)
        for sid in list(remaining):
            st, d = asc.call("GET", f"/v1/appScreenshots/{sid}", quiet=True)
            state = ((d.get("data") or {}).get("attributes", {})
                     .get("assetDeliveryState") or {}).get("state")
            if state in ("COMPLETE", "FAILED"):
                if state == "FAILED":
                    print("SHOT_FAILED", sid, json.dumps(d)[:800])
                remaining.discard(sid)
        print("SHOTS_POLL remaining=", len(remaining), flush=True)
    apple_summary(asc, vid, "APPLE_ASSETS_RB")

# ---------------- Play ----------------
PB = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PACKAGE}"
PU = f"https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{PACKAGE}"

def play_client():
    sa = os.environ.get("PLAY_SA_JSON") or os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON", "")
    assert sa, "PLAY SA missing"
    from google.oauth2 import service_account
    from google.auth.transport.requests import Request as GReq
    creds = service_account.Credentials.from_service_account_info(
        json.loads(sa), scopes=["https://www.googleapis.com/auth/androidpublisher"])
    creds.refresh(GReq())
    return {"Authorization": "Bearer " + creds.token}

def play_images_readback(H, E, label):
    r = requests.get(f"{PB}/edits/{E}/listings", headers=H, timeout=60)
    for l in r.json().get("listings", []):
        counts = {}
        for t in ("icon", "featureGraphic", "phoneScreenshots",
                  "sevenInchScreenshots", "tenInchScreenshots"):
            ri = requests.get(f"{PB}/edits/{E}/listings/{l['language']}/{t}",
                              headers=H, timeout=60)
            counts[t] = len(ri.json().get("images", [])) if ri.status_code < 300 else ri.status_code
        print(label, "LISTING", l["language"], repr(l.get("title")),
              "images=", json.dumps(counts), flush=True)

def play_readback(H, label):
    r = requests.post(PB + "/edits", headers=H, timeout=60)
    assert r.status_code < 300, r.text[:500]
    E = r.json()["id"]
    try:
        play_images_readback(H, E, label)
    finally:
        r = requests.delete(f"{PB}/edits/{E}", headers=H, timeout=60)
        print(label, "edit discard ->", r.status_code)

def play_images():
    H = play_client()
    play_readback(H, "PLAY_BEFORE")
    r = requests.post(PB + "/edits", headers=H, timeout=60)
    assert r.status_code < 300, r.text[:800]
    E = r.json()["id"]
    print("PLAY_EDIT", E)
    r = requests.get(f"{PB}/edits/{E}/listings", headers=H, timeout=60)
    live = [l["language"] for l in r.json().get("listings", [])]
    print("PLAY_LIVE_LOCALES", live)
    targets = {}
    for lang in live:
        if lang.startswith("ar"):
            targets[lang] = "ar"
        elif lang.startswith("en"):
            targets[lang] = "en"
    assert targets, "no en/ar Play listings"
    for lang, repo_dir in targets.items():
        # icon: only if missing (never replace a real listing icon with an upscale)
        ri = requests.get(f"{PB}/edits/{E}/listings/{lang}/icon", headers=H, timeout=60)
        have_icon = len(ri.json().get("images", [])) if ri.status_code < 300 else 0
        print("ICON_CHECK", lang, have_icon)
        img_sets = [("featureGraphic",
                     [f"{ROOT}/play/{repo_dir}/featureGraphic.png"], (1024, 500)),
                    ("phoneScreenshots",
                     [f"{ROOT}/play/{repo_dir}/phone/{n:02d}.png" for n in range(1, 9)],
                     (1080, 1920))]
        if not have_icon:
            img_sets.insert(0, ("icon", [f"{ROOT}/play/icon-512.png"], (512, 512)))
        for itype, files, size in img_sets:
            for f in files:
                assert png_size(f) == size, (f, png_size(f))
            r = requests.delete(f"{PB}/edits/{E}/listings/{lang}/{itype}",
                                headers=H, timeout=60)
            print("IMAGES_DELETEALL", lang, itype, r.status_code)
            for f in files:
                with open(f, "rb") as fh:
                    r = requests.post(
                        f"{PU}/edits/{E}/listings/{lang}/{itype}?uploadType=media",
                        headers={**H, "Content-Type": "image/png"}, data=fh, timeout=300)
                print("IMAGE_UPLOAD", lang, itype, f, r.status_code,
                      r.text[:300] if r.status_code >= 300 else "", flush=True)
                if r.status_code == 429:
                    print("RATE_LIMIT_STOP"); sys.exit(3)
                assert r.status_code < 300
    play_images_readback(H, E, "PLAY_EDIT_RB")
    r = requests.post(f"{PB}/edits/{E}:validate", headers=H, timeout=120)
    print("EDIT_VALIDATE ->", r.status_code, r.text[:1000])
    # This app auto-sends changes for review on commit (400 if
    # changesNotSentForReview is set, run 52593079111), so committing IS
    # submitting. Default: discard the edit; coordinator commits via
    # MODE=play-images-commit as part of the final submit.
    if MODE == "play-images-commit":
        r = requests.post(f"{PB}/edits/{E}:commit", headers=H, timeout=180)
        print("EDIT_COMMIT_SEND ->", r.status_code, r.text[:1000])
        assert r.status_code < 300, "Play commit failed"
        play_readback(H, "PLAY_RB")
    else:
        r = requests.delete(f"{PB}/edits/{E}", headers=H, timeout=60)
        print("EDIT_DISCARDED_NO_SUBMIT ->", r.status_code,
              "coordinator: run MODE=play-images-commit at final submit")

if __name__ == "__main__":
    print("MODE", MODE, BUNDLE, flush=True)
    if MODE == "verify":
        asc = ASC(); vid = apple_version(asc); apple_summary(asc, vid, "APPLE_VERIFY")
        play_readback(play_client(), "PLAY_VERIFY")
    elif MODE == "apple-assets":
        apple_assets(ASC())
    elif MODE in ("play-images", "play-images-commit"):
        play_images()
    else:
        raise SystemExit(f"unknown MODE {MODE}")
