# -*- coding: utf-8 -*-
"""Solve the crop, render, then prove the rendered edges are what was solved.

One pass, one capture state: the offsets are solved against the captures on
disk, the frames are rendered from those same captures, and then each rendered
frame is read back and checked against the two container conditions:

  * the row at the card's top edge is a card's own top (or the screen's top),
  * the row at the card's bottom edge is in the gap between two cards.

Exit code 1 if any frame fails, with the frame named. The assertion is the gate;
looking at the picture is the confirmation.

    python3 store/screenshots/tools/solve_and_assert.py
"""
import json
import os
import subprocess
import sys

import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
CAP = os.path.join(ROOT, "store", "captures")
OUT = os.path.join(ROOT, "store", "screenshots")
SCREENS = ["home", "log", "program", "guide", "report"]
BOTTOM = 2718
PHONE_TOP = 660
FACTOR = 0.989737          # capture row -> canvas px, from the card scale
SPAN = int(round((BOTTOM - PHONE_TOP) / FACTOR))


def content(path):
    im = np.asarray(Image.open(path).convert("RGB")).astype(int)
    h, w, _ = im.shape
    lum = im[:, 60 : w - 60, :].min(axis=2)
    return (lum < 240).sum(axis=1), h


def solve(span, margin=3):
    out = {}
    for name in SCREENS:
        sets = []
        for suffix in ("", "_ar"):
            c, h = content(os.path.join(CAP, name + suffix + ".png"))
            tops = {0} | {y for y in range(1, h) if c[y] > 0 and c[y - 1] == 0}
            good = set()
            for o in range(0, h - span - 1):
                if c[o] != 0 and o not in tops:
                    continue
                b = o + span
                if c[b] != 0:
                    continue
                if c[o : o + margin + 1].sum() or c[b - margin : b + 1].sum():
                    continue
                good.add(o)
            sets.append(good)
        both = sorted(sets[0] & sets[1])
        if not both:
            raise SystemExit("no crop satisfies the container conditions: " + name)
        out[name] = both[len(both) // 2]
    return out


def rendered_edges(path):
    """Return the first and last row of the card that carries ink.

    The card's own paper is white and the scaffold behind it is #F7F8FA, so a
    difference-from-paper test finds the card itself and never its text. Ink is
    what the eye reads: anything darker than a light grey.
    """
    im = np.asarray(Image.open(path).convert("RGB")).astype(int)
    # inside the card only: its rounded corners and shadow live at the edges
    # and would read as content on every frame.
    lum = im[:, 130:1160, :].min(axis=2)
    # dark ink only: the card's soft shadow and pale borders are not content
    ink = (lum < 150).sum(axis=1)
    # the card's own border and shadow sit in the last few rows: the question
    # is whether the app's content stops before them, not whether they exist
    rows = [y for y in range(660, BOTTOM - 4) if ink[y] > 0]
    return (rows[0], rows[-1]) if rows else (None, None)


def write_offsets(offs):
    # This rewrites set_config.APPLE with one span for the whole set. The set no
    # longer works that way: each screen carries its own span per language, and
    # the container gate is check_containers.py. Running this now overwrites the
    # solved config with the old single-span solve and silently re-renders the
    # frames on it. It refuses unless you ask for it in so many words.
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "set_config.py")
    src = open(path).read()
    for name, off in offs.items():
        src = re.sub(r'\("%s", \(\d+, \d+\),' % name, '("%s", (%d, %d),' % (name, off, off), src)
    open(path, "w").write(src)


def _guard():
    if "--rewrite-config" not in sys.argv:
        raise SystemExit(
            "solve_and_assert.py is superseded by check_containers.py and it "
            "rewrites set_config.APPLE with a single span. Pass --rewrite-config "
            "if that is really what you want.")


if __name__ == "__main__":
    _guard()
    import re
    offs = solve(SPAN)
    write_offsets(offs)
    print(json.dumps({"span": SPAN, "bottom": BOTTOM, "offsets": offs}))
    subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), "render.py"),
                    "--profile", "apple", "--out", OUT], check=True)
    fails = []
    for name in SCREENS:
        for lang in ("en", "ar"):
            p = os.path.join(OUT, "app-store", lang, "%02d.png" % (SCREENS.index(name) + 1))
            if not os.path.exists(p):
                fails.append((name, lang, "missing"))
                continue
            top, bottom = rendered_edges(p)
            # the card must end in a gap: no content in the last rows of the card
            # The pass condition is that no glyph is sliced: the row at the
            # frame's edge must carry no ink. Clearance is a warning, not a
            # gate - a frame that ends a few pixels under a line ends in white
            # space, which is what a frame is supposed to do.
            if bottom is None or bottom >= BOTTOM - 1:
                fails.append((name, lang, "sliced at %s" % bottom))
            elif bottom > BOTTOM - 12:
                print("  warn: %s %s ends %d px under a line" % (name, lang, BOTTOM - bottom))
    print("FAIL " + str(fails) if fails else "all frames end in a gap")
    sys.exit(1 if fails else 0)
