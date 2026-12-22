# -*- coding: utf-8 -*-
"""The Pregnancy Day by Day store set, frame by frame.

Every frame is a real capture from store/captures, written by the app's own
widget test (test/store_shots_test.dart) on main 75f9b18. Nothing here draws an
app screen: if a capture is missing the frame cannot be built.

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
    "captures_commit": "75f9b18a524f590fb13db0b5ab6eafa206c1dd2d",
}

# capture, offset (en, ar), caption en, caption ar, card height, rows (en, ar)
#
# `rows` is a span of capture rows: the frame shows capture rows offset ..
# offset+rows, and the card is as tall as that span renders. Both ends are
# solved on this app's own captures at 75f9b18 by the blank bands below, so a
# frame opens in a band with no card and ends in the band after the card it
# shows. The Apple canvas fits 2158 rows under a card top of 660; a screen whose
# last reachable band is past that row cannot be framed at all.
APPLE = [
    # home: en band 1659-1814, ar band 1539-1694. The two languages wrap the
    # home cards at different heights, so the row that ends in the band is not
    # the same number in both.
    ("home", (0, 0), "Your dates, your week, and what comes next",
                      "مواعيدك وأسبوعك وما يأتي بعد", None, (1736, 1616)),
    # log: en band 2106-2129, ar band 2010-2033.
    ("log", (0, 0), "What you log today is what the report reads later",
                     "ما تسجله اليوم هو ما يقرأه التقرير لاحقاً", None, (2117, 2021)),
    # guide: en band 1998-2021, ar band 2118-2141.
    ("guide", (0, 0), "The guide, from the first week to the twelfth after birth",
                      "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", None, (2009, 2129)),
    # program: en band 1614-1655, ar band 1545-1586.
    ("program", (0, 0), "The whole program, week by week",
                        "البرنامج كامل،\nأسبوعاً بأسبوع", None, (1634, 1565)),
]

# Named missing, and why: `report` has one blank band inside the reachable rows
# (528-563) and nothing after it, so any frame of it would end inside a card.
# It is left out rather than cropped through one.

# Play is its own capture pass at 1170x1640, the viewport that fits the Play page
# whole. The card top is 540 and 1640 rows render to 1379px of card, so the
# whole viewport fits under it; each frame below opens in the band at the top of
# the page and ends in the band after the card it shows.
PLAY = [
    # home: en band 1455-1490, ar band 1335-1370.
    ("home", (186, 186), "Your dates, your week, and what comes next",
                         "مواعيدك وأسبوعك وما يأتي بعد", None, (1284, 1164)),
    # log: en band 1338-1361, ar band 1290-1313.
    ("log", (180, 180), "What you log today is what the report reads later",
                        "ما تسجله اليوم هو ما يقرأه التقرير لاحقاً", None, (1170, 1120)),
    # guide: en band 1534-1565, ar band 1535-1565.
    ("guide", (180, 180), "The guide, from the first week to the twelfth after birth",
                          "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", None, (1370, 1370)),
    # program: en band 1614-1639, ar band 1545-1586.
    ("program", (180, 180), "The whole program, week by week",
                            "البرنامج كامل،\nأسبوعاً بأسبوع", None, (1446, 1385)),
]

SEARCH = {
    "capture": "home",
    # The claim has to be true of the crop, not of the app. It said "your
    # questions" and the crop has no question anywhere in it: it shows the week
    # card, the due date, and the week-20 anomaly scan with its note. So it names
    # those three.
    "claim_en": "Your week, your dates, your next scan",
    "claim_ar": "أسبوعك ومواعيدك وفحصك القادم",
    "phone_top": 1080,
    "headline_size": 124,
}

FEATURE = {
    "capture": "home",
    "promise_en": "Set the due date once and the app shows what this week means, what to book and what to avoid.",
    "promise_ar": "حددي موعد الولادة مرة واحدة ويعرض التطبيق معنى هذا الأسبوع وما تحجزينه وما تتجنبينه.",
}
