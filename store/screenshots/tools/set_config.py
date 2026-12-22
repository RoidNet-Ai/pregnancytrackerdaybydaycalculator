# -*- coding: utf-8 -*-
"""The Pregnancy Day by Day store set, frame by frame.

Every frame is a real capture from store/captures, written by the app's own
widget test (test/store_shots_test.dart) at a6e1823, which is main 92e6ea5 (the
Arabic score fix) merged with this branch's percent fix, the report's card per
week, and the label and gap fix that names the body score and keeps the report
table inside the card. Nothing here draws an app screen: if a capture is missing the frame cannot
be built.

`offset` moves the capture up inside the card, in capture pixels (the captures
are 1170 wide, three device pixels to the point). Each number below was measured
on this app's own captures: the card bands come from the rows that are pure
white across the width (#FFFFFF cards on a #F7F8FA scaffold), so a frame ends in
a real blank band and not on the top of the next card.
"""

APP = {
    "name_en": "Pregnancy Day by Day",
    "name_ar": "الحمل يوماً بيوم",
    # spec.seedColor is 0xFF8A4F6D; the paper is the app's own scaffold.
    "palette": dict(primary="#8A4F6D", paper="#F7F8FA", accent="#5E3550", ink="#1F1B19"),
    "motif": "calendar",
    "captures_dir": "store/captures",
    "captures_dir_play": "store/captures_play",
    # The card bottom is a profile number, so every frame in the set ends on the
    # same line; the offset under each screen floats and is only valid where the
    # first and last row of the crop both land in a band.
    "phone_bottom": True,
    "captures_commit": "a6e182383d5a84bd08b30502fbb5acabc33fd074",
}

# capture, offset (en, ar), caption en, caption ar, card height, rows (en, ar)
#
# `rows` is a span of capture rows: the frame shows capture rows offset ..
# offset+rows, and the card is as tall as that span renders. Both ends are
# solved on this app's own captures at a6e1823 by the blank bands below, so a
# frame opens in a band with no card and ends in the band after the card it
# shows. The Apple canvas fits 2158 rows under a card top of 660; a screen whose
# last reachable band is past that row cannot be framed at all.
APPLE = [
    # home: en band 1604-1817, ar band 1485-1697. The two languages wrap the
    # home cards at different heights, so the row that ends in the band is not
    # the same number in both.
    ("home", (0, 0), "Your dates, your week, and what comes next",
                      "مواعيدك وأسبوعك وما يأتي بعد", None, (1736, 1616)),
    # log: en band 2103-2132, ar band 2007-2036.
    ("log", (0, 0), "Every reading you keep, in one list",
                     "كل قراءة تحفظينها في قائمة واحدة", None, (2117, 2021)),
    # guide: en band 1995-2024, ar band 1923-1952. The guide carries the same
    # four entries in both languages; the old spans ended one entry apart (en
    # after two, ar after three) because each language wraps the entries at its
    # own height. Both now end after the second entry, so the two frames show
    # the same thing.
    ("guide", (0, 0), "The guide, from week one to twelve after birth",
                      "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", None, (2021, 1949)),
    # program: en band 1611-1658, ar band 1542-1589.
    ("program", (0, 0), "The whole program, week by week",
                        "البرنامج كامل،\nأسبوعاً بأسبوع", None, (1634, 1565)),
    # report: band 1503-1544 in both languages, which is the gap between the
    # first week card and the second. The page is a card per week now, so the
    # frame ends in a real gap instead of running off the device edge through
    # one continuous table. It keeps the promise: what was logged is what the
    # report reads back, and the summary card above the week card says what the
    # page covers.
    ("report", (0, 0), "What you log is what the report reads later",
                       "ما تحفظينه اليوم هو ما يقرأه التقرير لاحقاً", None, (1523, 1523)),
]

# The report used to be named missing here: two cards, a summary and one long
# table, with a single blank band 528-563 between them, so a frame either ended
# on a card a fifth of the canvas tall or ran off the device edge through the
# table. It ships now because the screen changed, not because the rule did: a
# card per week puts a real gap between two cards at row 1503, and the frame
# ends there.

# Play is its own capture pass at 1170x1640, the viewport that fits the Play page
# whole. The card top is 540 and 1640 rows render to 1379px of card, so the
# whole viewport fits under it; each frame below opens in the band at the top of
# the page and ends in the band after the card it shows.
PLAY = [
    # home: en band 1452-1545, ar band 1332-1424.
    ("home", (186, 186), "Your dates, your week, and what comes next",
                         "مواعيدك وأسبوعك وما يأتي بعد", None, (1284, 1164)),
    # log: en band 1335-1364, ar band 1287-1316.
    ("log", (180, 180), "Every reading you keep, in one list",
                        "كل قراءة تحفظينها في قائمة واحدة", None, (1170, 1120)),
    # guide: en band 1398-1489, ar band 1406-1490. The Play viewport cannot reach
    # the entries under "Your baby's movements", so the frame ends before the
    # heading rather than on it: a heading with nothing under it reads as an
    # empty section.
    ("guide", (180, 180), "The guide, from week one to twelve after birth",
                          "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", None, (1303, 1302)),
    # program: en band 1611-1639, ar band 1542-1589.
    ("program", (180, 180), "The whole program, week by week",
                            "البرنامج كامل،\nأسبوعاً بأسبوع", None, (1446, 1385)),
    # report: band 1503-1544 in both languages, the gap under the first week
    # card. The crop opens in the band under the app bar like every Play frame
    # here and ends in that gap.
    ("report", (180, 180), "What you log is what the report reads later",
                           "ما تحفظينه اليوم هو ما يقرأه التقرير لاحقاً", None, (1343, 1343)),
]

FEATURE = {
    "capture": "home",
    # "what to book" claimed a booking the app does not do. The appointments
    # section of the guide lists what to arrange; the app books nothing.
    "promise_en": "Set the due date once and the app shows what this week means, the appointments to arrange and what to avoid.",
    "promise_ar": "حددي موعد الولادة مرة واحدة ويعرض التطبيق معنى هذا الأسبوع والمواعيد التي ترتبينها وما تتجنبينه.",
}
