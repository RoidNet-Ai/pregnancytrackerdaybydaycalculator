# -*- coding: utf-8 -*-
"""The Pregnancy Day by Day store set, frame by frame.

Every frame is a real capture from store/captures, written by the app's own
widget test (test/store_shots_test.dart) on main 291d0ab. Nothing here draws an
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

# capture, offset (en, ar), caption en, caption ar, card height (en, ar)
APPLE = [
    # The home screen, ending under the week card's closing border.
    ("home", (0, 0), "Your dates, your week, and what comes next",
                      "مواعيدك وأسبوعك وما يأتي بعد", None, (2565, 2556)),
    # The log, which is the app's record of the day.
    ("log", (0, 0), "What you log today is what the report reads later",
                     "ما تسجله اليوم هو ما يقرأه التقرير لاحقاً", None, (2222, 2670)),
    # The guide, now carrying the twelve postpartum weeks and their entries.
    ("guide", (0, 0), "The guide, from the first week to the twelfth after birth",
                      "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", None, (2369, 2171)),
]

# Two screens are named missing rather than cropped short: `program` and
# `report` have no full-width gap inside the rows an Apple canvas can show at
# this head (their last reachable gaps leave a card under 30 percent of the
# canvas).
#
# Play is its own capture pass at 1170x1640, the viewport that fits the Play page
# whole: 1640 rows render to 1379px of card inside the 1405px the page has under
# the card top, so no frame is cropped by the page edge. Each frame below starts
# in a band with no card and ends in the band after the card it shows; the span
# is cut in capture rows, and the card height is that span x 0.84103.
PLAY = [
    # home: en rows 186-1455 (card 1067px), ar rows 186-1395 (1017px).
    ("home", (186, 186), "Your dates, your week, and what comes next",
                         "مواعيدك وأسبوعك وما يأتي بعد", (1067, 1017), (1269, 1209)),
    # guide: en rows 360-1534 (987px), ar rows 360-1535 (988px).
    ("guide", (360, 360), "The guide, from the first week to the twelfth after birth",
                          "الدليل، من الأسبوع الأول إلى الثاني عشر بعد الولادة", (987, 988), (1174, 1175)),
]

SEARCH = {
    "capture": "home",
    "claim_en": "Your week, your dates, your questions",
    "claim_ar": "أسبوعك ومواعيدك وأسئلتك",
    "phone_top": 1080,
    "headline_size": 124,
}

FEATURE = {
    "capture": "home",
    "promise_en": "Set the due date once and the app shows what this week means, what to book and what to avoid.",
    "promise_ar": "حددي موعد الولادة مرة واحدة ويعرض التطبيق معنى هذا الأسبوع وما تحجزينه وما تتجنبينه.",
}
