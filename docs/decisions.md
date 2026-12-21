# Engineering decisions

| Date | Decision | Effect |
|---|---|---|
| 2026-12-18 | Twelve weeks, staged, with rest as the first stage rather than an exercise plan from day one. | Program weeks 1 to 12 with three steps each. |
| 2026-12-18 | Mood is a first-class section, not a footnote, because postnatal depression is common and treatable and the app is opened daily. | Mood section plus a mood log field and an emergency red flag. |
| 2026-12-18 | Running is gated on the pelvic floor, not on a date. | Week 8 and week 10 steps plus the disclaimer wording. |
| 2026-12-18 | Every clinical claim is NHS or NICE wording with the page linked. | Sources list, item sources. |
| 2026-12-18 | Nothing is uploaded or signed here. | Store copy in docs/store-copy.md only. |
| 2026-12-20 | The plan runs through the birth instead of stopping at it: a birth date sits beside the due date and each half counts its own weeks. | `WeekPhase` and `weekNumber` on `Week`; `recoveryWeekFor`, `pregnancyIndexFor` and `recoveryIndexFor` in gestation.dart; both dates read through `kDueDateKey` / `kBirthDateKey`. |
| 2026-12-20 | The week card shows the last plan week at or below the gestational week. | Week 21 shows week 20's content; the old title lookup fell back to week 4. |
| 2026-12-20 | The app carries its typeface. | Almarai ships in assets/fonts; the theme names it, so Arabic does not depend on the device font. |
| 2026-12-20 | Version 1.1.0+1035, above the live app's 1034. | An update to the existing package, not a new listing. |
| 2026-12-21 | The recovery half carries the postpartum app's 77 entries instead of the 28-entry overview alone, so one app holds the deep version of the twelve weeks after the birth. | Fourteen sections ported as `pp_*` with their NHS and NICE sources; 105 entries across 21 sections; `everyday` moved ahead of the birth so the recovery block reads in order. |
