# pregnancytrackerdaybydaycalculator

Pregnancy, week by week, and the twelve weeks after the birth in the same plan.

- Package: `com.roidnet.pregnancytrackerdaybydaycalculator`
- Name: Pregnancy Tracker & Bump Baby / متابعة الحمل يوم بيوم | حملي - the live listing's own title, carried verbatim, because this ships as an update to a listing 10,000+ people already have (see docs/store-copy.md)
- Content: 105 guide entries in English and Arabic, 21 sections, 33 programme weeks (21 pregnancy weeks from week 4 to week 40, and the twelve weeks after the birth), 7 log fields. The recovery half carries the postpartum app's 77 entries, ported on 21 December 2026 with their sources.
- Languages: English and Arabic, full RTL, Latin digits.
- Storage: on device only (shared_preferences). No account, no network calls, no analytics, no ads.

## Where the week number comes from

`lib/features/signature/gestation.dart` turns the due date into a week, using
the NHS convention: the due date is 280 days from the first day of the last
period. One function, one rule, so the home card, the week list and the report
cannot disagree. Past the due date the card says how many days over and tells
the person to call their midwife rather than waiting.

## Checks

```
flutter pub get
flutter analyze
flutter test
```

`test/layout_sweep_test.dart` renders every screen at 320 and 360 dp at text
scale 1.0 and 1.3 in both languages, and fails on English prose rendered on an
Arabic screen. `test/gestation_test.dart` pins the week arithmetic.
`test/owner_rules_guard_test.dart` is the fleet guard.

## Sources

- NHS: pregnancy - https://www.nhs.uk/pregnancy/
- NHS: pregnancy week by week - https://www.nhs.uk/pregnancy/week-by-week/
- NHS: your baby's movements - https://www.nhs.uk/pregnancy/your-baby-s-movements/
- NHS: antenatal appointments and tests - https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/
- NHS: foods to avoid in pregnancy - https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/
- NHS: vitamins, supplements and nutrition - https://www.nhs.uk/pregnancy/keeping-well/vitamins-supplements-and-nutrition/
- NHS: keeping well in pregnancy - https://www.nhs.uk/pregnancy/keeping-well/
- NHS: exercise in pregnancy - https://www.nhs.uk/pregnancy/keeping-well/exercise/
- NHS: signs that labour has begun - https://www.nhs.uk/pregnancy/labour-and-birth/signs-of-labour/signs-that-labour-has-begun/
- NHS: the stages of labour and birth - https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/the-stages-of-labour-and-birth/
- NHS: pre-eclampsia - https://www.nhs.uk/conditions/pre-eclampsia/
- NICE NG133: hypertension in pregnancy - https://www.nice.org.uk/guidance/ng133
- NHS: your body after the birth - https://www.nhs.uk/pregnancy/labour-and-birth/after-the-birth/your-body/
- NHS: breastfeeding and bottle feeding - https://www.nhs.uk/conditions/baby/breastfeeding-and-bottle-feeding/
- NICE NG123: pelvic floor muscle training - https://www.nice.org.uk/guidance/ng123
- NHS: postnatal depression - https://www.nhs.uk/mental-health/conditions/post-natal-depression/

## Where the plan switches phase

The plan has two halves and each reads its own date. While she is pregnant the
due date is the only date the app needs: `weeksPregnant` turns it into a week,
`pregnancyIndexFor` picks the plan week at or below it, and the home card shows
that week and the days left. When the baby arrives she enters the birth date,
`daysSinceBirth` and `recoveryWeekFor` count the twelve recovery weeks from it,
and the home card shows the recovery week instead. Both dates are stored as
flags (`due_date`, `birth_date`), both screens read them through the same
constants, and the week list marks the week she is in whichever half that is.

Past the due date and before a birth date is entered, the card keeps the NHS
line about calling the midwife and offers the birth date beside it, rather than
leaving her on a card that only says "past due".

## Where this app came from

Built from the health kit as it stands in `RoidNet-Ai/postpartumrecovery`
(public, head 1d86a4b), which carries the fleet's shared shape: `spec.dart`,
`core/`, `features/`, `data/app_spec.dart`. Its twelve postpartum weeks are
reused here as phase two, in the same plan and the same log, so the record does
not start again on the day the baby arrives. The kit fixes made tonight
(settings language switch, log dropdown, `Source.labelAr` with `sourceLabel()`)
are already in this tree.

## Status

Built, analysed and tested locally. Version `1.1.0+1035`, which is above the
live app's `1.0.0` (versionCode 1034) so it can be shipped as an update to
`com.roidnet.pregnancytrackerdaybydaycalculator` and inherit its installs.

Not uploaded to Google Play or the App Store, not signed with his keys, not
published. The upload needs his keystore secrets in this repo and the same
upload key the live app already uses; a new key means a Play upload-key reset.
The app's own workflows build and publish a GitHub Release only, they do not
upload to Play.

Still to do before it is a complete merge, in order: the recovery log fields and
recovery red flags from the postpartum app are not carried over (this app logs
weight, blood pressure, movements, sleep and mood, and its red-flag screen is
the pregnancy list; the recovery guidance lives in the guide's "after" section),
and the kit work done in `postpartumrecovery` after this tree was copied is not
pulled across.
