# Arabic notes - Pregnancy Day by Day

Read this before adding or changing an Arabic string in this app.

## What an audit found (19-20 December 2026)

Strings changed: 24 - 11 wrong word, 2 wrong name, 11 polish. A wrong word says something the English
does not. A wrong name is the same thing under two different words in one app.
Polish is grammar, agreement or case; it is not a defect and is counted apart.

## The words this app turns on

Use these, and only these, for the thing named. A second name for the same
thing teaches the reader the app does not know what it is talking about.

- record = السجل
- entry (a logged record) = تسجيلة (plural تسجيلات)
- item (an entry in a guide section: vitamin D, the foods off the list) = عنصر
  (plural عناصر). Never تسجيلات - those are log entries, and counting a
  reference list as recordings is how the section footer read 4 تسجيلات.
- log (verb, addressed to her) = سجّلي
- appointment = الموعد
- period = الدورة
- step = الخطوة
- week = الأسبوع

## How the audit was done, and what it did not do

Every UI string, screen title, button, label and short body was read against
its English source. For long body text the pass was structural - numbers
present in the English and missing in the Arabic, sentence counts differing by
two or more, English negation with no Arabic negation - which catches dropped
content and inverted negatives but CANNOT catch a wrong word inside an
otherwise well-formed sentence. Do not read that pass as "the bodies were
read".

## Open items
None left open. The reported bug (Week 4 "first missed period" rendered as
"أول موعد فائت", the first missed appointment) is fixed in 9ffe4d2.

## Later fixes
- The section footer counted guide items as تسجيلات (recordings); it now uses a
  separate `items` key with عناصر, so the two languages count the same thing.
- "Reduced movements mean call the same day" was a nominal phrase joined to an
  imperative; now "إذا قلّت الحركة، اتصلي في اليوم نفسه".
- The section heading حركة الجنين became حركة جنينك, to match the body text that
  addresses her as جنينك.

## Verification
The changes were compiled and tested on a machine with Flutter, not only
dispatched: `flutter analyze` clean and 47 of 47 tests pass at a79fb2b.

## How much was looked at

356 pairs were extracted and compared against their English, out of
485 Arabic strings in this repo - about 73%. Everything outside the
pair set was not read at all. Inside it, the strings in the sections above are
the ones that failed a check; the rest passed a comparison against their
English, which is not the same as a full review by a reader.
