#!/usr/bin/env python3
"""Upload signed AAB to Play production as DRAFT release (not sent).

Also sets contact details in the same edit, commits with
changesNotSentForReview=true, then read-backs details, tracks,
listings and image counts in a fresh edit. Coordinator explicit-sends
after listing images are final.
"""
import json
import os
import sys

PKG = "com.roidnet.pregnancytrackerdaybydaycalculator"
CODE = "1039"
NAME = "2.0.2 (1039)"
AAB = sys.argv[1] if len(sys.argv) > 1 else "app-release.aab"
NOTES = [
    {"language": "ar", "text": (
        "🚀 ما الجديد\n\n"
        "✅ حملك أسبوعاً بأسبوع، بخطوات واضحة لكل أسبوع\n"
        "⚡ سجل يومي للوزن والحركة والنوم والمزاج\n"
        "✨ إجابات بسيطة وتنبيهات واضحة بكلمات سهلة\n"
        "🛠️ تحسينات في الأداء وإصلاح أخطاء\n"
        "⭐ إذا أعجبك التطبيق، تقييمك يدعمنا!"
    )},
    {"language": "en-GB", "text": (
        "🚀 What's New\n\n"
        "✅ Your pregnancy week by week, with clear steps for each week\n"
        "⚡ Daily log for weight, movements, sleep and mood\n"
        "✨ Simple answers and clear warning signs in plain words\n"
        "🛠️ Performance improvements and bug fixes\n"
        "⭐ Enjoying the app? Your rating helps us grow!"
    )},
]
for n in NOTES:
    assert len(n["text"]) <= 500, (n["language"], len(n["text"]))
    print("RELEASE_NOTES", n["language"], len(n["text"]), "/500")


def session():
    from google.auth.transport.requests import AuthorizedSession
    from google.oauth2 import service_account

    sa = os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get(
        "FIREBASE_SA_JSON", "")
    creds = service_account.Credentials.from_service_account_info(
        json.loads(sa),
        scopes=["https://www.googleapis.com/auth/androidpublisher"])
    return AuthorizedSession(creds)


S = session()
B = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}"


def call(method, path, body=None, base=B):
    r = S.request(method, f"{base}{path}", json=body, timeout=120)
    try:
        data = r.json()
    except Exception:
        data = {"raw": r.text[:500]}
    print(method, path.split("?")[0], r.status_code)
    return r.status_code, data


def read_state(eid, label):
    st, details = call("GET", f"/edits/{eid}/details")
    print(label, "DETAILS", json.dumps(details, ensure_ascii=False))
    st, tracks = call("GET", f"/edits/{eid}/tracks/production")
    for rel in tracks.get("releases", []):
        print(label, "TRACK production", rel.get("status"), rel.get("name"),
              "codes", rel.get("versionCodes"),
              "notes", [(n.get("language"), len(n.get("text", "")))
                        for n in rel.get("releaseNotes", [])])
    st, listings = call("GET", f"/edits/{eid}/listings")
    for li in listings.get("listings", []):
        lang = li.get("language")
        print(label, "LISTING", lang, "title=", li.get("title"),
              "short_len", len(li.get("shortDescription", "")),
              "full_len", len(li.get("fullDescription", "")))
        for img_type in ("icon", "featureGraphic", "phoneScreenshots",
                         "sevenInchScreenshots", "tenInchScreenshots",
                         "tvBanner", "tvScreenshots", "wearScreenshots"):
            st2, imgs = call(
                "GET", f"/edits/{eid}/listings/{lang}/{img_type}")
            count = len(imgs.get("images", [])) if st2 == 200 else -1
            if count:
                print(label, "IMAGES", lang, img_type, count)
    st, bundles = call("GET", f"/edits/{eid}/bundles")
    codes = sorted(x.get("versionCode") for x in bundles.get("bundles", []))
    print(label, "BUNDLES", codes)
    return details, tracks, codes


def main():
    st, edit = call("POST", "/edits", {})
    assert st == 200, edit
    eid = edit["id"]
    details, tracks, codes = read_state(eid, "BEFORE")
    contact_only = AAB == "contact-only"
    if contact_only:
        print("CONTACT_ONLY_MODE bundle/track untouched")
    elif int(CODE) not in codes:
        size = os.path.getsize(AAB)
        print("AAB_UPLOAD_START", AAB, size)
        with open(AAB, "rb") as fh:
            r = S.post(
                "https://androidpublisher.googleapis.com/upload"
                f"/androidpublisher/v3/applications/{PKG}/edits/{eid}"
                "/bundles?uploadType=media",
                data=fh,
                headers={"Content-Type": "application/octet-stream"},
                timeout=900)
        print("AAB_UPLOAD", r.status_code, r.text[:500])
        assert r.status_code == 200, r.text[:500]
        uploaded = r.json()
        print("AAB_UPLOADED_CODE", uploaded.get("versionCode"),
              "sha1_present", bool(uploaded.get("sha1")))
        assert str(uploaded.get("versionCode")) == CODE
    else:
        print("AAB_ALREADY_UPLOADED", CODE)

    # Contact details (store-contact fields only).
    new_details = {
        "defaultLanguage": details.get("defaultLanguage", "ar"),
        "contactEmail": "info@roidnet.com",
        "contactWebsite": "https://roidnet.com",
        "contactPhone": "+905510185488",
    }
    st, out = call("PUT", f"/edits/{eid}/details", new_details)
    assert st == 200, out
    print("DETAILS_SET", json.dumps(out, ensure_ascii=False))

    if contact_only:
        st, out = call("POST",
                       f"/edits/{eid}:commit?changesNotSentForReview=true", {})
        print("COMMIT_NOT_SENT", st, json.dumps(out)[:500])
        if st != 200:
            # No draft release yet: Play would send contact change for
            # review automatically. Do not explicit-send here; discard
            # the staged edit. Contact is already correct live.
            call("DELETE", f"/edits/{eid}")
            print("CONTACT_STAGED_NOT_SENT live contact already correct")
        st, edit2 = call("POST", "/edits", {})
        assert st == 200, edit2
        read_state(edit2["id"], "AFTER")
        call("DELETE", f"/edits/{edit2['id']}")
        print("DONE_CONTACT_ONLY")
        return
    # Production track: keep existing releases, add/replace our draft.
    releases = []
    for rel in tracks.get("releases", []):
        if CODE in [str(c) for c in rel.get("versionCodes", [])]:
            continue
        releases.append(rel)
    send = os.environ.get("PLAY_SEND") == "1"
    releases.append({
        "name": NAME,
        "versionCodes": [CODE],
        "status": "completed" if send else "draft",
        "releaseNotes": NOTES,
    })
    st, out = call("PUT", f"/edits/{eid}/tracks/production",
                   {"track": "production", "releases": releases})
    assert st == 200, out
    print("TRACK_DRAFT_SET", json.dumps(
        [{"status": r.get("status"), "name": r.get("name"),
          "codes": r.get("versionCodes")} for r in out.get("releases", [])]))

    st, out = call("POST", f"/edits/{eid}:validate", {})
    print("VALIDATE", st, json.dumps(out)[:500])
    if send:
        # Explicit send for review (Muhammad order), then read back.
        st, out = call("POST", f"/edits/{eid}:commit", {})
        print("COMMIT_SENT_FOR_REVIEW", st, json.dumps(out)[:500])
        assert st == 200, out
    else:
        st, out = call("POST",
                       f"/edits/{eid}:commit?changesNotSentForReview=true", {})
        print("COMMIT_NOT_SENT", st, json.dumps(out)[:500])
        assert st == 200, out

    # Independent read-back in a fresh edit (deleted after).
    st, edit2 = call("POST", "/edits", {})
    assert st == 200, edit2
    read_state(edit2["id"], "AFTER")
    call("DELETE", f"/edits/{edit2['id']}")
    print("FAMILIES_API none: target audience is not exposed by Play API; "
          "repo docs/health-declarations.md says adults only, ads stay")
    print("DONE_SENT" if send else "DONE_DRAFT_NOT_SENT")


if __name__ == "__main__":
    main()
