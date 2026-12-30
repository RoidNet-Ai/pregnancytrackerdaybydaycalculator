#!/usr/bin/env python3
"""Probe upload-key reset: upload AAB into a draft edit, then DELETE edit.
Nothing is committed or sent for review."""
import json, os, sys
PKG="com.roidnet.pregnancytrackerdaybydaycalculator"
AAB=sys.argv[1]
def session():
    from google.auth.transport.requests import AuthorizedSession
    from google.oauth2 import service_account
    sa=os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get("FIREBASE_SA_JSON","")
    creds=service_account.Credentials.from_service_account_info(json.loads(sa), scopes=["https://www.googleapis.com/auth/androidpublisher"])
    return AuthorizedSession(creds)
S=session(); B=f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}"
r=S.post(f"{B}/edits", json={}, timeout=120); print("EDIT_CREATE",r.status_code,r.text[:500])
assert r.status_code==200, r.text[:500]
eid=r.json()["id"]
try:
    # verify identity: listings/details in this edit
    for p in (f"/edits/{eid}/details", f"/edits/{eid}/listings", f"/edits/{eid}/tracks/production", f"/edits/{eid}/bundles"):
        rr=S.get(f"{B}{p}", timeout=120); print("GET",p.split("/")[-1],rr.status_code,rr.text[:1500])
    size=os.path.getsize(AAB); print("AAB_UPLOAD_START",AAB,size)
    with open(AAB,"rb") as fh:
        r=S.post(f"https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{PKG}/edits/{eid}/bundles?uploadType=media", data=fh, headers={"Content-Type":"application/octet-stream"}, timeout=900)
    print("AAB_UPLOAD",r.status_code,r.text[:2000])
    print("PROBE_RESULT", "APPROVED" if r.status_code==200 else "NOT_APPROVED")
finally:
    r=S.delete(f"{B}/edits/{eid}", timeout=120); print("EDIT_DELETE",r.status_code,r.text[:500])
print("DONE_PROBE_NOTHING_SENT")
