# pregnancytrackerdaybydaycalculator

Pregnancy, week by week, and the twelve weeks after the birth in the same plan.

- Package: `com.roidnet.pregnancytrackerdaybydaycalculator`
- Name: Pregnancy Tracker Day by Day / متابعة الحمل يوماً بيوم
- Content: 28 guide entries in English and Arabic, 7 sections, 28 programme weeks (16 pregnancy weeks from week 4 to week 40, and the twelve weeks after the birth), 7 log fields.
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

## Where this app came from

Built from the health kit as it stands in `RoidNet-Ai/postpartumrecovery`
(public, head 1d86a4b), which carries the fleet's shared shape: `spec.dart`,
`core/`, `features/`, `data/app_spec.dart`. Its twelve postpartum weeks are
reused here as phase two, in the same plan and the same log, so the record does
not start again on the day the baby arrives. The kit fixes made tonight
(settings language switch, log dropdown, `Source.labelAr` with `sourceLabel()`)
are already in this tree.

## Status

Built, analysed and tested locally. No repo existed for it when this was
written; not uploaded to Google Play or the App Store, not signed with his keys,
not published.
