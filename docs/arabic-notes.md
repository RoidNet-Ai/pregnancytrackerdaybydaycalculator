# Arabic notes - Pregnancy Tracker & Bump Baby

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

356 pairs were extracted into the review set, out of 485 Arabic strings
in this repo - about 73%. The pair set was checked by rule - garbled words,
Latin letters inside Arabic, the same thing called two names - and every string
that failed a check was read against its English before it changed; those are
the ones in the sections above. The rest of the pair set, and every string
outside it, was not read by a reader.
