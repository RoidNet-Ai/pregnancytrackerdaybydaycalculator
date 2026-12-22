# Band measurements

## Head a6e1823, the head this set ships from

Re-shot on a6e1823: main 92e6ea5 (the Arabic score fix) merged with this branch's
percent fix, the report's card per week, and the label and gap fix (the log says
"How your body felt" where it used to say "How you felt today", and the report
table solves one gap from the card's width so no column is cut).

The bands below were re-measured on these captures and did not move: the fix
changed a label's words and the table's column widths, not the height of any
card.

Rows in the captures (`store/captures`, 1170x2900; `store/captures_play`,
1170x1640). A band is a run of rows with no pure-white card pixel and no ink
across the width, so a frame can end in it without slicing a card or a heading.

| screen | apple en | apple ar | play en | play ar |
|---|---|---|---|---|
| home | 1604-1817 | 1485-1697 | 1452-1545 | 1332-1424 |
| log | 2103-2132 | 2007-2036 | 1335-1364 | 1287-1316 |
| guide | 1995-2024 | 1923-1952 | 1398-1489 | 1406-1490 |
| program | 1611-1658 | 1542-1589 | 1611-1639 | 1542-1589 |
| report | 1503-1544 | 1503-1544 | 1503-1544 | 1503-1544 |

The report has a band to end in now. It used to be two cards, a summary and one
long table, with a single gap at 528-563, so it was named missing: a frame that
ended there was a card a fifth of the canvas tall with the rest of the canvas
empty, and a frame that ran past it ended inside the table. The page is a card
per week, and the gap between the first and second week card is at 1503. The
screen changed; the rule did not.

Every frame opens on the app bar in Apple (offset 0) and below it in Play
(offset 180, home 186). The end row of each crop is the `rows` field in
set_config.py, solved on these bands; `check_containers.py` re-tests the top and
bottom edge of every Apple crop against the cards themselves.

## History: head fc3edf2


Rows in the captures (`store/captures`, 1170x2900). A band is a run of rows with
no pure-white card pixel and no ink across the width, so a frame can end in it
without slicing a card or a heading.

Apple card: 1290x2796, card top 660, max card height 2136, frame px per capture
row 0.98974. For an offset `o` and a band midpoint `m`, the card height is
`(m - o) / 1.0053`.

| screen | en bands | ar bands |
|---|---|---|
| home | 2073-2235 | 2016-2181 |
| log | 1209-1239, 1851-1881, 2493-2523 | 1161-1191, 1755-1785, 2349-2379 |
| program | 1308-1356, 2232-2280 | 1197-1245, 2013-2061 |
| guide | 1329-1569, 2451-2691 | 1347-1590, 2340-2583 |
| report | none below 567 | none below 573 |

`report` is one continuous band from 207 to the bottom in both languages with
only a 42-row gap under its header, so the table still cannot hold a frame.

Apple takes four on this head: home, log, program, guide. Play needs two and has
not been fitted.

## The capture host

`test/support/capture_host.dart`, from the health agent's harness (sha1
7a2f512cff8e713d9ee28f05c9fef82c823597a0), carries the rule every capture in
this app goes through:

> A harness that declares its own localizations, its own direction or its own
> theme is testing the harness.

Two defects were invented that way: a `Directionality` wrapper that the
`MaterialApp` overrides, and a text theme overridden with one family so button
labels drew boxes in Arabic. Set the locale on the `MaterialApp`, load the fonts
under the names the theme asks for, render the real page. This app keeps its own
capture size (1170x2900 at pixel ratio 3); only the locale-and-fonts half is
taken.

## The bottom edge is fixed, the top is solved

A set is read as one design, and the eye reads the bottom line. So the card's
bottom edge is a profile number (`bottom` in `canvas2.PROFILES`) and every frame
in a set ends there.

The two numbers are different on purpose: **2580 on the Apple canvas, 1760 on
Play.** The canvases are different sizes - Apple is 1290x2796 and Play is
1080x1920 - so the same margin under the card lands at a different y. They are
not two attempts at one number, and neither is a bug to be "fixed" to match the
other. Change one and you have changed that store's margin, not corrected a
mistake. The crop offset
is what floats: for each screen, solve `offset = band_row - span`, where `span`
is the card height in capture rows, and pick the band that keeps the app bar out
of the frame and the top clear of a heading.

`canvas2.canvas_html(..., phone_bottom=...)` implements it; `render.py` passes
`APP["phone_bottom"]` when set_config declares one. It is deliberately not
switched on for fc3edf2: the app patch moves the bands, so the solve runs once on
the new captures, and a screen with no band at the anchored height does not ship.


## Anchored fit on 06b929c

Card bottom is a profile number (Apple 2580, Play 1760), so the crop is a fixed
1940 capture rows on Apple and 1451 on Play and only the offset floats. Solving
the offset so that the first and the last row of the crop both fall in a band
(a row with no pure-white card pixel and no ink), in BOTH languages at the same
offset:

| screen | Apple | Play |
| --- | --- | --- |
| home | 134-158, 208 | none |
| log | none | none |
| program | none | none |
| report | none | none |
| guide | 511-518 | none |

`guide` at 514 passes the row test but is still wrong: the last row of the crop
lands in an 8-row gap, and the row above it is the second line of "Reduced
movements mean call the same day", so the crop ends through a text line. The
row test is too weak. A crop is only clean when it starts at the START of a band
and ends at the END of one, so no text line has ink on both sides of the edge.

Only `home` survives that test on this app at the anchored height, in both
languages. The other four screens need either a different card rhythm in the
app (a gap where the crop needs one) or a set whose frames are not all the same
height.

## The two conditions a crop must satisfy (both stores, every app)

A frame is only valid when both of these hold, and the interior row test is the
second gate, not the first:

1. The top edge of the crop lands on a container edge or on a card's own top
   edge, never inside a card. A crop that starts inside a card hides content
   behind the rounded corner, and what is left reads as the tail of something
   the reader cannot see - a "Change the date" link with nothing to change, a
   "10 weeks" label with no week under it.
2. The bottom edge of the crop lands in the gap between two cards, with the next
   card entirely outside the frame. A crop that ends on the next card's top edge
   shows an empty sliver of card at the bottom.

The reason the row test alone was not enough: this app draws headings, muted
labels and card borders in pale grey, and a test that only counts dark ink reads
those rows as blank. It certified frames with a clipped sliver under the rounded
top edge and a card's top edge at the bottom. The container edges are what a
shopper sees first, so they are tested explicitly.

## The pregnancy offsets, solved on c4a8686 (captures re-shot on that head)

One height for the set: card bottom 2718, crop 2080 capture rows, same offset in
both languages. Solved under the two container conditions above.

home 440, log 702, program 485, guide 394, report 416.

These are the answer for this app as its content stands on c4a8686. If its copy
or its cards change, re-solve: the offsets are tied to the row where each card's
top edge falls, not to the screen.

The crop is cut at both ends in PIL (render.py, the `rows` field), so the
rendered bottom is the solved row rather than whatever the card's css height
clips to. Before that change the rendered bottom landed a card lower than the
solve on every screen.

## The container gate: cards, not ink (2026-12-20)

The gate that shipped with this set asked one question: is there ink on the last
row of the frame? That question has a wrong answer. A crop can end in the blank
lower half of a card, under a row that has already finished, and show no ink at
the edge while still cutting the card in two. It looks finished. It is not.

So `check_containers.py` measures the cards themselves. A card interior is pure
white across the card band; the paper between cards is the scaffold #F7F8FA; a
row counts as inside a card when that row and the two rows either side of it are
mostly white. The crop starts and ends outside a card or the frame does not ship.

Run at the height this set shipped at (span 2080, offset per screen):

| screen  | top (en/ar)        | bottom (en/ar)      |
|---------|--------------------|---------------------|
| home    | 441 clear          | 2520 inside a card  |
| log     | 702 inside a card  | 2781 inside a card  |
| program | 485 clear          | 2564 inside a card  |
| guide   | 395 clear          | 2474 clear          |
| report  | 481 inside a card  | 2560 inside a card  |

Home and program passed the old gate by ending in white space inside a card.
Log opens on a value row with its date header cut off above it. Report opens
inside its summary card with the title cut off.

There is no single height for this app that puts all five screens outside a card
at both ends in both languages. A sweep of spans 1200-2400 with the offset
limited to the top of the screen (<= 800, so the frame still shows the hero and
the first cards) finds no span that solves even home, log, program and guide
together. The cards are 700-800 rows tall and the two languages wrap them
differently, so the gaps never line up at one height.

Per screen, starting in the gap above the first card and ending in the last gap
before the bottom, the spans are:

| screen  | start (en/ar) | ends in gap (en/ar) | span (en/ar) |
|---------|---------------|---------------------|--------------|
| home    | 441 / 441     | 2076 / 2019         | 1636 / 1578  |
| log     | 528 / 528     | 2106 / 2010         | 1578 / 1482  |
| program | 495 / 495     | 2235 / 2016         | 1740 / 1521  |
| guide   | 395 / 395     | 2454 / 2343         | 2059 / 1948  |
| report  | 481 / 481     | none                | none         |

Program at 495 with span 1740 (en) and 1521 (ar) ends in the gap above the Week 8
card in both languages, which is what the frame needed. Report cannot satisfy the
rule at any offset: its table is one continuous card from row 567 to the bottom
in both languages, with no blank band to end a frame in.

## The second language is the test, not the second opinion

A frame that passes because its text happened to wrap short is indistinguishable
from a frame that passes because it was solved, until you look at the other
language. The Arabic program frame ended after a complete item and looked
finished; the English ended mid-clause. Both were inside the Week 8 card. The
English showed the defect and the Arabic hid it. Every frame is read in both
languages, and a frame that only one language passes is not a frame that passed.

## One canvas, a span per screen (2026-12-20)

The one-height rule was wrong for this app. Apple requires every screenshot for
a display size to be the same pixel size, and that does not require the same
crop span. So each screen takes the span its own cards allow - per language,
because the two languages wrap the same cards at different heights - and the
frame pads the bottom with the app's own paper to the canvas height.

The pad is invisible: the phone card's background is the scaffold #F7F8FA, so a
crop that ends in a gap is followed by the same flat paper it would have ended in
anyway, just further down. Nothing is drawn, nothing is invented, and the
capture is never stretched.

| screen  | offset (en/ar) | span (en/ar) | ends           |
|---------|----------------|--------------|----------------|
| home    | 441 / 441      | 1638 / 1581  | in a gap       |
| log     | 528 / 528      | 1581 / 1485  | in a gap       |
| program | 495 / 495      | 1743 / 1524  | in a gap above the Week 8 card |
| guide   | 395 / 395      | 2062 / 1951  | in a gap       |
| report  | 567 / 573      | 2333 / 2327  | at the device edge |

Report is the documented exception. Its table is one continuous card from row
567 (en) / 573 (ar) to the bottom of the screen, so there is no gap to end in and
no span that satisfies the container rule. It starts on the table card's own top
edge and runs off the device edge, which is what a screenshot of a scrolling list
looks like; a table stopped above the edge reads as a mistake.

check_containers.py passes all ten frames with report marked as the screen-edge
case. solve_and_assert.py is superseded: it rewrote set_config.APPLE with a
single span and silently re-rendered the frames on it, so it now refuses to run
without --rewrite-config. render.py clears a target png before it renders, so a
failed chrome run is a failure instead of last night's frame still sitting there.
