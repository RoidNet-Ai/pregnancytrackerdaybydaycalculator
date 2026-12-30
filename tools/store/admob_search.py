#!/usr/bin/env python3
"""Read-only AdMob search for this app under any display name.

The slug-named iOS app exists with 5 units; the Android app may be
registered under the store name instead of the repo slug. Lists every
app whose display name or linked store id mentions pregnancy/bump/
the package, with its units. Identifiers only, no secrets.
"""
import datetime
import json
import os
import urllib.error
import urllib.parse
import urllib.request


def http(method, url, data=None, headers=None, form=False):
    body = None
    if data is not None:
        body = urllib.parse.urlencode(data).encode() if form else json.dumps(data).encode()
    req = urllib.request.Request(url, data=body, method=method, headers=headers or {})
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.status, json.loads(resp.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode(errors="replace")
        try:
            return e.code, json.loads(raw or "{}")
        except Exception:
            return e.code, {"raw": raw[:300]}


def main():
    st, token = http(
        "POST",
        "https://oauth2.googleapis.com/token",
        data={
            "client_id": os.environ["ADMOB_CLIENT_ID"].strip(),
            "client_secret": os.environ["ADMOB_CLIENT_SECRET"].strip(),
            "refresh_token": os.environ["ADMOB_REFRESH_TOKEN"].strip(),
            "grant_type": "refresh_token",
        },
        form=True,
    )
    print("TOKEN_EXCHANGE", st)
    if st != 200:
        return 1
    auth = {"Authorization": f"Bearer {token['access_token']}"}
    st, accounts = http("GET", "https://admob.googleapis.com/v1/accounts", headers=auth)
    acct = accounts["account"][0]["name"]
    print("ACCOUNT", acct)
    base = f"https://admob.googleapis.com/v1/{acct}"

    def list_all(resource, key):
        items, page = [], None
        for _ in range(50):
            params = {"pageSize": "100"}
            if page:
                params["pageToken"] = page
            st, payload = http(
                "GET", f"{base}/{resource}?" + urllib.parse.urlencode(params),
                headers=auth)
            if st != 200:
                print(resource.upper(), st, json.dumps(payload)[:300])
                return []
            items.extend(payload.get(key, []))
            page = payload.get("nextPageToken")
            if not page:
                break
        return items

    apps = list_all("apps", "apps")
    units = list_all("adUnits", "adUnits")
    print("APPS_COUNT", len(apps), "ADUNITS_COUNT", len(units))
    needles = ["pregn", "bump", "حمل", "hamli", "gebelik"]
    for app in apps:
        manual = app.get("manualAppInfo", {}) or {}
        linked = app.get("linkedAppInfo", {}) or {}
        display = (
            app.get("displayName") or manual.get("displayName")
            or linked.get("displayName") or ""
        )
        store_id = linked.get("appStoreId") or manual.get("appStoreId") or ""
        hay = (display + " " + store_id).lower()
        if any(n in hay for n in needles):
            print("APP", app.get("platform"), app.get("appId"),
                  repr(display), "storeId", store_id)
            for u in units:
                if u.get("appId") == app.get("appId"):
                    print(" UNIT", u.get("adFormat"), u.get("adUnitId"),
                          repr(u.get("displayName")))
    # Network report, last 30 days, by format for each matched app:
    # requests vs matched vs impressions is the inflation evidence.
    # (These numbers are the OLD live build; the rebuilt code is
    # audited separately in lib/core/monetize.)
    today = datetime.date.today()
    start = today - datetime.timedelta(days=30)
    for app in apps:
        manual = app.get("manualAppInfo", {}) or {}
        linked = app.get("linkedAppInfo", {}) or {}
        display = (app.get("displayName") or manual.get("displayName")
                   or linked.get("displayName") or "")
        store_id = linked.get("appStoreId") or manual.get("appStoreId") or ""
        if not any(n in (display + " " + store_id).lower() for n in needles):
            continue
        body = {"reportSpec": {
            "dateRange": {
                "startDate": {"year": start.year, "month": start.month,
                              "day": start.day},
                "endDate": {"year": today.year, "month": today.month,
                            "day": today.day}},
            "dimensions": ["FORMAT"],
            "metrics": ["AD_REQUESTS", "MATCHED_REQUESTS", "IMPRESSIONS",
                        "CLICKS", "ESTIMATED_EARNINGS"],
            "dimensionFilters": [{"dimension": "APP", "matchesAny": {
                "values": [app.get("appId")]}}],
        }}
        st, rows = http("POST", f"{base}/networkReport:generate",
                        data=body,
                        headers={**auth, "Content-Type": "application/json"})
        print("REPORT", app.get("platform"), repr(display), st,
              f"{start}..{today}")
        if st != 200:
            print(" REPORT_ERROR", json.dumps(rows)[:500])
            continue
        if isinstance(rows, dict):
            rows = [rows]
        for row in rows:
            r = row.get("row", {}) if isinstance(row, dict) else {}
            if not r:
                continue
            dims = {k: v.get("value") for k, v in
                    r.get("dimensionValues", {}).items()}
            mets = {}
            for k, v in r.get("metricValues", {}).items():
                mets[k] = v.get("integerValue") or v.get("microsValue") \
                    or v.get("doubleValue")
            print(" FORMAT_ROW", dims, mets)
    print("DONE")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
