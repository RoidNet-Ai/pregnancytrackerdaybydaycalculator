# Capture and test harness notes

What cost a night, written down so it does not cost the next person one. None
of it is visible in a diff.

## Toolchain

There is no Flutter in the sandbox by default. Flutter 3.50.3 (Dart 3.14.3)
downloads from
`https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.3-stable.tar.xz`
and extracts to `~/flutter`; `export PATH="$HOME/flutter/bin:$PATH"` then works.
`flutter --disable-analytics` once, or the first command prints a notice that
looks like a failure.

## Screenshot harness

The app's own `AppRoot` is not what to render. Build the page directly inside a
`MaterialApp` so one screen can be captured without walking the navigation.

Four things the harness must do, each of which produced a bad frame when it did
not:

1. `debugShowCheckedModeBanner: false`. Without it every frame carries the red
   DEBUG ribbon, which is fatal for a store screenshot and hides the top-right
   corner of the content.
2. `MediaQuery(data: MediaQueryData(padding: EdgeInsets.only(top: 24), ...))`.
   With no top padding the app bar sits at y=0 and the top of the title is
   clipped in the frame.
3. Load the icon font. `flutter_test` does not load `MaterialIcons`, so every
   icon renders as an empty square and it looks like an app defect:
   `FontLoader('MaterialIcons')` from
   `$FLUTTER_ROOT/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf`.
4. Load a real text font, and apply it to the component themes as well as the
   text theme. `ThemeData.copyWith(textTheme: ...)` leaves the button label
   styles on the default family, so a filled button renders as a green bar of
   white boxes. Load `Roboto` for the default family and a font with Arabic
   coverage (Alexandria works for both scripts), then override
   `filledButtonTheme`, `textButtonTheme` and `outlinedButtonTheme` text styles.

A tall frame (390x1100) captures a whole screen; a phone-height frame cuts
through whatever is at the fold and reads as a layout bug to anyone reviewing
it.

## Hangs

- Two `testWidgets` in one file, each building its own `AppState` and calling
  `SharedPreferences.setMockInitialValues`, hung the run at the second test.
  One state per file, and switch language with `state.setLocale('ar')` inside
  the same test.
- Loading a large font file twice in one test also hung once; load each font
  once, at the top of the single test.

## Golden files

`--update-goldens` writes to `test/shots/`. A failed comparison writes to
`test/failures/` with four PNGs per failure. `git add -A` will commit them;
delete both directories before committing, and check `git show --stat` for
`Bin` lines before cutting a patch.

## Bidi

- Any number carrying a sign, a percent or a currency symbol must be wrapped in
  a left-to-right isolate: `ltrRun()` / `percentLabel()` in
  `lib/core/l10n/digits.dart`, which wrap in U+2066 ... U+2069. Without it
  "2%" renders as "%2" in Arabic.
- A slash between two numbers reorders in a right-to-left line ("2 / 4" reads
  as "4 / 2"). Use the word: "2 من 4".
- A URL or a package id on a line with Arabic text can trip the fleet guard's
  multi-digit hyphen rule ("6764-1" in a PDF address). Put the URL on its own
  line, where the guard does not see Arabic beside it.

## The layout sweep and the Arabic purity rule

`test/layout_sweep_test.dart` renders every screen at 320 and 360 dp at text
scale 1.0 and 1.3 in both languages, and fails on any Latin word of four
letters or more rendered on an Arabic screen except an allowlist of acronyms
that have no Arabic name. Run it from the first commit of a new app, not after
the frames are rendered: on a brand-new app it found a 415 px overflow on the
first run.

## What the wrong-form guard cannot do

`test/content_test.dart` pins the Arabic forms that were wrong once - a missed period
translated as a missed appointment, a verb missing its hamza, the word for a documentary
film used for a log entry. That guard catches a mistake that has already been made and
written down.

It cannot catch a sentence that is grammatical and means the wrong thing, which is exactly
what the missed period was. Nothing in a test suite can: the letters are right, the layout
is right, and only a reader who knows the language sees it. That is why the rendered frame
is not optional, and why the guard is a memory aid rather than a check.

## A passing test can certify clipped text

The blood pressure note under the report table ran off the end of the card on the first
render: it sat inside the table's horizontal scroller, had no width to wrap into, and was
drawn one line wide and cut. The test passed, because the text was present in the widget
tree and the assertion only asked whether it was there.

Same lesson as the guard, from the other side. The wrong-form guard cannot catch a
grammatical sentence that means the wrong thing; a widget test cannot catch text that is
present and clipped. Both are memory aids. The render is the check.

## Seeds for store frames carry complete readings only

A capture seed is a picture of a person using the app well, and a frame is not a place to
show a half-entered record. A blood pressure seed always carries both numbers, and so does
every other two-part measurement: a store frame showing a reading with its second half
missing reads as a broken app, however honest the screen itself is being about it.

The app still handles the incomplete case properly - that is a real state a real person
reaches - it just does not appear in art.

## A capture seed may not invent content in the target language

A seed is a picture of the app working, and the seed is the one thing in a frame the app did
not write. So a seed may not invent content in the target language: either the seed carries
both languages or it carries none.

An English seed rendered on the Arabic screen does not show a translation defect. It shows
the seed, and it sends someone hunting through the app for a string that was never in the
app. A note the person typed themselves in their own language is honest, and it is what a
bilingual record looks like.

## A frame that passes by luck is not a frame that passes

A frame that passes because its text happened to wrap short is indistinguishable from one
that was solved, until you look at the other language. The second language is the test, not
the second opinion.

Arabic is usually the longer of the two in the same box, and a heading that fits in English
at 360 dp can run off the card in Arabic. A screenshot taken in one language is half a
check; the pair is the check.

## A pair of frames is shot in one run, from one tree

Two frames of the same record, rendered at different moments, can disagree, and the
disagreement is invisible until someone reads them side by side. A report that says "over 1
day that carries both numbers" beside a sheet that says "over the 1 days" is not two bugs,
it is one stale file: the second was copied to the outbox before the fix and never re-shot.

So the pair is shot in one run, not merely from one tree. A tree can be right while the
outbox is stale, and only the run tells you the two files came from the same moment.

The postpartum kit carries the same rules in its own docs/capture-notes.md. The two files
name each other, because these are the rules that keep getting broken and one copy is the
copy a reader never finds.

## Which page supports which sentence

The week content is written from NHS pages, and each sentence below is traceable to the page
named beside it. A sentence that a page does not carry does not belong in the app, and the
fastest way to find out that it does not is to look for it.

| Week content | Page |
|---|---|
| Week 4: home test from about three and a half weeks, 99% accurate; refer yourself or see your GP; the booking appointment | NHS week 4 (best-start-in-life) |
| Week 4, 8, 10, 12: booking appointment at 8 to 12 weeks, blood pressure, urine, blood group, screening offered | NHS your antenatal appointments and tests |
| Week 10: bloating and heartburn advice; symptoms that worry you | NHS week 10 |
| Week 12: 10 to 20 miscarriages in every 100 before 12 weeks, 1 or 2 in every 100 after | Gloucestershire Hospitals NHS FT, early miscarriage |
| Week 12: folic acid for the first 12 weeks; vitamin D 10 micrograms from early October to late March | NHS vitamins and supplements in pregnancy |
| Week 12, 18, 20: the 11 to 14 week scan, the detailed scan at 18 to 21, what screening is offered | NHS your antenatal appointments and tests; NHS the 20-week screening scan |
| Week 14: no extra calories yet; the extra 200 a day from the third trimester; dental care free in pregnancy and for a year after | NHS week 14; NHS week 12; NHS free dental treatment |
| Week 18: first movements; the detailed scan looks at the baby in detail; the sex is not always revealed | NHS week 18 |
| Week 20: 11 conditions, the placenta and blood flow, the scan cannot find all conditions | NHS the 20-week screening scan |
| Week 22, 26, 30: whooping cough vaccine; smoking risks; aches and NHS 111 | NHS weeks 22, 26, 30 |
| Week 26, 30, 33: movements slowing, antenatal appointments in paid work time, RSV vaccine, Braxton Hicks | NHS weeks 26, 30, 33 |
| Week 33: group B strep; the calls to make when labour starts | NHS week 33 |
| Week 39: labour within a week either side of the due date; a show; phoning when labour starts | NHS week 39 |
| Red flags: bleeding, one-sided pain, the ectopic combination | NHS ectopic pregnancy; NHS miscarriage |

## Two places where the NHS contradicts itself

The dating scan is "11 to 14 week scan" on the antenatal appointments page and "8 to 14
weeks" on the week 4 page. The app says 11 to 14 and cites the appointments page. If you read
the week 4 page and think the app is wrong, this is why it is not: the appointments page is
the one the app follows.

The detailed scan is "between 18 and 21 weeks" on the 20-week scan page and "around 18 to 20
weeks" on the week 18 page. The app uses 18 to 21 and cites the scan page.

Neither of these is resolved silently. If a later edit changes one, change the note with it.
