# Flutter review — rebuild 2.0.0+1036 (2026-12-28)

Scope: onboarding, home shell, paywall/discount, ads (5 formats),
AI assistant, baby names, settings/contact/rating, iOS scaffold.

## Findings fixed during review
- Quick-action tiles overflowed at 130%/200% text: tiles are now
  taller at large text scales and labels are Flexible.
- Hero chips overflowed horizontally at 200% text: chips scale down.
- Onboarding final button said "Start" while flow/tests expect
  "Start now": string fixed in EN and AR.
- Home asked-once test still described the old home question: the
  due date is asked once in onboarding; home prompts gently only
  when no date is set, otherwise week + countdown + due chip.
- Rating auto-ask existed but was not wired: now after a finished
  kick count and after a saved log entry only (90-day / 3-ever caps
  inside ReviewPrompt, never at launch, no incentives).
- Foods empty search was a lone line: icon, big simple text and a
  "Show all foods" button.
- iOS: generated project, bundle
  com.roidnet.pregnancytrackerdaybydaycalculator, display name
  Pregnancy Tracker, GADApplicationIdentifier from build setting,
  SKAdNetwork list, PrivacyInfo.xcprivacy (9 types, not linked,
  tracking No) in Resources, listTile native factory with real
  MediaView, CODE_SIGN_STYLE Manual (never automatic).
- Store captures + art manifest regenerated from the rebuilt UI so
  the manifest gate and the art test agree.

## Verified by CI
- Analyze baseline 0 infos; full test suite green (see ci run in
  the delivery report).
- Golden frames regenerated for onboarding/home/red-flags and
  reviewed as the new UI, not the old one.
- Owner-rules guard: Latin digits, contact-by-market, 5 ad
  formats, 5 products, discount offering.

## Known gaps (not code defects)
- Play lifetime one-time products cannot be created until a bundle
  with BILLING permission is uploaded (production 1034 predates
  it). Subscriptions are live and matched in RevenueCat.
- App Store Connect has no app record for the bundle yet, so
  Apple products cannot exist until the record is created.
- Turkish store listing exists; in-app Turkish is not shipped
  half-localized (AR+EN full).
