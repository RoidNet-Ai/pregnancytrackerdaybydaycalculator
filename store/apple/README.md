# Apple preparation: pregnancytrackerdaybydaycalculator

Live state checked 2026-12-29 (store_state run 52557741057): Google Play
production is 1.0.0 code 1034; there is NO App Store Connect app record for
bundle `com.roidnet.pregnancytrackerdaybydaycalculator` yet, so there is no
Apple version, product, screenshot set or build. Creating an app record has
no official App Store Connect API, so that one step is the account owner's.
Everything after it is prepared here and filled by API/CI. Nothing in this
folder submits for review.

## The one manual step (account owner, App Store Connect)

Apps -> + -> New App, with exactly:
- Platforms: iOS
- Name: Pregnancy Tracker & Bump Baby
- Primary Language: English (U.S.)
- Bundle ID: com.roidnet.pregnancytrackerdaybydaycalculator
  (registered by the `apple_prepare` workflow, mode `bundle`)
- SKU: pregnancytrackerdaybydaycalculator
- User Access: Full Access

Then publish App Privacy with these answers (no API exists for publishing):
Tracking: No. Data Not Linked to You, 10 types: Device ID, Advertising Data,
Product Interaction, Coarse Location, Performance Data, Crash Data, Other
Diagnostic Data, User ID, Purchase History, Other User Content (the AI
assistant question). Nothing Linked, nothing used for Tracking.
Medical device declaration, if asked: No (general information and a personal
record, not a medical device). Mainland China is excluded from availability
by the prepare script because the AI assistant generates text, so no China
AIGC form is needed unless China is added back later.

## After the record exists (Muse, API/CI only, no submission)

1. `apple_prepare.yml` mode `prepare`: creates/fills draft version 2.0.1,
   release type AFTER_APPROVAL (never manual), copyright, content rights,
   categories Health & Fitness / Lifestyle, age rating (advertising Yes,
   health topics Yes), en-US + ar-SA name/subtitle/keywords/promo/description
   with Terms + Privacy links, review notes, free app price, availability
   (all territories except mainland China), subscription group + 3
   subscriptions + 2 lifetime products at USD 4.99 / 24.99 / 14.99 / 49.99 /
   34.99 with en-US + ar-SA localizations, then reads everything back.
2. `apple_prepare.yml` mode `rc_ios`: creates the RevenueCat iOS app in
   project proj3ea277f0, its 5 products, attaches them to entitlement `pro`
   and the `default`/`discount` offerings, pushes App Store credentials from
   org CI secrets.
3. `ios-build.yml`: manual signing pinned to the existing distribution
   certificate (never creates/revokes a certificate, never automatic
   signing), injects the iOS AdMob app id and units and fetches the
   RevenueCat iOS public SDK key via API at build time (masked), verifies the IPA (bundle, 2.0.1/1037, PrivacyInfo 10 types Not
   Linked, tracking No, no ATT text). Upload to App Store Connect only when
   dispatched with upload_asc=true; it never submits for review.

## Images (Omar personal, images only)

The framed set in `store/screenshots/app-store/{ar,en}` is 5 per locale,
phone only, and stale (old plum palette, pre-2.0.1 design; see
`store/screenshots/tools/STALE-SET.md`). Needed before submission, per
locale (en-US, ar-SA): 10 iPhone 6.9, 10 iPhone 6.5, 10 iPad 13 screenshots
of the current 2.0.1 design, one product-page header 3840x1646 and one
search-results asset 3840x2560. No unreviewed image is uploaded by the
prepare script; it only reports the counts it finds.
