# How these frames were measured

Captures come from the app's own widget test, `test/store_shots_test.dart`, into
`store/captures`. This set was shot from
**3159cbdc26ac3de1446e0db988b7674a019d2847**, on 77bd10f.

Apple 6.7in: canvas 1290x2796, card top 660, scale 0.98974.
`bottom = 660 + capture_row * 0.98974`, placed inside a gap: a row where every
sampled pixel is the page background.

| # | capture | bottom en | bottom ar |
|---|---|---|---|
| 01 | home | 2565 | 2556 |
| 02 | log | 2222 | 2670 |
| 03 | guide | 2369 | 2171 |

Every frame rendered and looked at in both languages; each ends in a gap.

## What is missing, and why

`program` and `report` have no full-width gap inside the rows an Apple canvas can
show at this head: their last reachable gaps leave a card under 30 percent of the
canvas tall, with the next gap past the bottom of the canvas. They are named
missing rather than cropped short.

Play is missing for a different reason: this repo's harness shoots one size, the
Apple one, and has no 9:16 pass, so there is no Play capture at this head. The
two Play frames committed earlier were removed rather than left looking current.

A frame is evidence, a layout test is a shape check, and neither substitutes for
the other.

## Fonts: the theme's own family must be registered under its own name

Solved on head 77bd10f, in the capture harness (`test/store_shots_test.dart`).

`lib/core/theme/app_theme.dart` sets `fontFamily: 'Almarai'` and registers
`Noto Sans Arabic` / `Noto Naskh Arabic` only as `fontFamilyFallback`. A harness
that registers the Almarai files under the *fallback* names alone leaves the
primary family unresolved, and Flutter's test environment then draws every glyph
as a solid box (Ahem).

Those boxes pass every check the harness makes: right size, right count, nothing
sliced, nothing off the edge, colours and layout untouched. The frames render,
the tests go green, and the picture is unreadable. Only looking at the pixels
catches it.

So: for every app, read the theme's `fontFamily` and register the font files
under that exact name, then the fallbacks as well. Do not assume `Roboto` is the
Latin family - this app has none, it uses Almarai for Latin too.

## Re-shot at 75f9b18

All ten frames are from 75f9b18a524f590fb13db0b5ab6eafa206c1dd2d, the head that
carries the Arabic ruling and the matching English on the birth-date button. The
strings the frames were checked against, on the home screen: «تغيير موعد
الولادة», «إن وصل المولود فأدخلي تاريخ الولادة», and «وليس من سياسة كل مستشفى
الإفصاح عنه» closing the week-20 paragraph; English reads "Change the due date"
and "If the baby has arrived, set the birth date".

## The DEBUG banner, and why the harness has to set the flag

The first pass of these frames carried Flutter's debug banner: a red-bordered
white ribbon across the card's top corner with the word DEBUG on it, half covered
by the ribbon, painted at 45 degrees. It only showed on the home frame, because
the banner sits in the app bar's top corner and every other frame is cropped
below it.

The app was never at fault: lib/app.dart sets `debugShowCheckedModeBanner: false`.
The harness was: test/store_shots_test.dart builds its own MaterialApp in _wrap,
and the flag defaults to true in a debug build. It now sets the flag, the same way
test/phase_shots_test.dart already did. All ten frames were re-shot at 75f9b18
with it.
