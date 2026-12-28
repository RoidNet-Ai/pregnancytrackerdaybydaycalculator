# Health declarations (prepared answers, verified vs code 2026-12-28)

App: com.roidnet.pregnancytrackerdaybydaycalculator
Tracking and general information only. No diagnosis, no treatment,
no medical device function. Clear disclaimer in onboarding, AI page
and About; red-flag page tells her to call her doctor / urgent care.

## Google Play
- App type: App. Category: Health & Fitness (verify vs listing).
- Health apps declaration: health and fitness tracking / pregnancy
  tracking; no medical device, no diagnosis or treatment claims.
- Target audience: adults only. NOT children. Families policy does
  not apply; ads stay, AD_ID declared.
- Ads: yes, contains ads. Advertising ID: yes, used for ads only,
  non-personalized requests.
- Data safety: posted via Play API by Muse (204 evidence), matching
  shipped SDKs (AdMob, RevenueCat). Log data stays on device; AI
  questions are sent to our Cloudflare Worker to answer and are not
  stored by the app.

## Apple
- App Privacy: Tracking No. No ATT. Non-personalized ads.
  PrivacyInfo.xcprivacy 9 types Not Linked / Tracking No (to verify
  when iOS scaffold lands; ASC app record does not exist yet,
  checked 2026-12-28 via store_state run 52371092814).
- Medical: no regulated medical device claim. Age rating answers
  prepared in dashboard when the ASC record is created.

## Prices (competitor study docs/competitor-study.md)
Pro monthly 4.99, yearly 24.99, lifetime 49.99.
Discount offer: yearly 14.99, lifetime 34.99.
Same product ids on Play, Apple (bundle prefix) and RevenueCat,
entitlement pro, offerings default + discount.
