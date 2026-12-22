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

## The Play set: its own capture pass

Play frames come from a second capture pass at 1170x1640, the viewport that fits
the Play page whole: 1640 rows render to 1379px of card, inside the 1405px the
page has under the card top, so no frame is cropped by the page edge. The pass
runs through the same widget test with --dart-define=SHOT_SIZE=1170x1640
--dart-define=CAPTURE_SUBDIR=captures_play, and set_config points Play at
store/captures_play through captures_dir_play.

Both frames start in a band with no card and end in the band after the card they
show. The span is cut in capture rows, and the card height is that span x 0.84103:

| frame | en rows / card | ar rows / card |
| --- | --- | --- |
| home | 186-1455 / 1067px | 186-1395 / 1017px |
| guide | 360-1534 / 987px | 360-1535 / 988px |

`program` and `report` stay out of both sets for the reason already recorded
above: no full-width gap inside the rows a canvas can show.
