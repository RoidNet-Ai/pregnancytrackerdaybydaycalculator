# -*- coding: utf-8 -*-
"""The container gate: does a crop start and end outside a card?

Ink on the last row is not the test. A crop can end in the blank lower half of a
card and show no ink at the edge while still cutting the card in two - that is
how a frame passes "ends in a gap" and is still wrong. This measures the cards
themselves: a card interior is white (#FFFFFF) across the card band, the paper
between cards is the scaffold (#F7F8FA), and a row is "inside a card" when the
row and the two rows either side of it are mostly white.

    python3 check_containers.py            # every screen in set_config, both languages
    python3 check_containers.py log        # one screen

Exit 1 if any crop starts or ends inside a card.
"""
import os, sys
from PIL import Image
import set_config as cfg

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
BAND = 150  # pixels ignored at each edge, so the scaffold gutters do not vote


def white_profile(path):
    im = Image.open(path).convert("RGB")
    w, h = im.size
    px = im.load()
    xs = list(range(BAND, w - BAND, 3))
    prof = []
    for y in range(h):
        n = 0
        for x in xs:
            r, g, b = px[x, y]
            if r >= 253 and g >= 253 and b >= 253:
                n += 1
        prof.append(n / len(xs))
    return prof, h


def ink_rows(path, y0, y1):
    """Rows in [y0, y1) that carry text, at the low threshold pale copy needs.

    The card test above cannot see this: a section label drawn on the paper is
    paper with glyphs in it, so the row still reads as a gap and a crop can start
    in the middle of a line without the card test noticing. The Arabic home did
    exactly that - its label sits 80 rows higher than the English one and the
    same offset cut it off.
    """
    im = Image.open(path).convert("RGB")
    w, _ = im.size
    px = im.load()
    xs = list(range(120, w - 120, 2))
    out = []
    for y in range(max(0, y0), y1):
        if sum(1 for x in xs if min(px[x, y]) < 205) > 3:
            out.append(y)
    return out


def inside(prof, y, h):
    return all(prof[max(0, min(h - 1, y + d))] > 0.5 for d in (-2, 0, 2))


def main():
    only = sys.argv[1] if len(sys.argv) > 1 else None
    bad = 0
    for shot in cfg.APPLE:
        name, offsets, _, _, _, span = shot[0], shot[1], shot[2], shot[3], shot[4], shot[5]
        if only and name != only:
            continue
        for lang, off in (("en", offsets[0]), ("ar", offsets[1])):
            path = os.path.join(ROOT, cfg.APP["captures_dir"],
                                "%s_ar.png" % name if lang == "ar" else "%s.png" % name)
            prof, h = white_profile(path)
            sp = span[0] if (isinstance(span, (tuple, list)) and lang == "en") else (
                span[1] if isinstance(span, (tuple, list)) else span)
            top, bot = off, off + sp - 1
            st = inside(prof, top, h)
            en = inside(prof, bot, h) if bot < h else False
            # report is the documented exception: its table card runs to the
            # bottom of the screen, so there is no gap to end in. A frame that
            # ends on the last row of the capture is ending at the device edge,
            # which is not a cut inside a card.
            if en and bot >= h - 1:
                en = False
                note = " (screen edge, accepted)"
            else:
                note = ""
            ink = ink_rows(path, top, min(top + 6, h))
            if ink and not st:
                st = True
                print("%-8s %-3s top %4d ink in the first %d rows (%s)" % (
                    name, lang, top, ink[-1] - top + 1, "label cut by the top edge"))
            bad += st + en
            print("%-8s %-3s top %4d %-11s bottom %4d %-11s" % (
                name, lang, top, "INSIDE CARD" if st else "clear",
                bot, "INSIDE CARD" if en else "clear") + note)
    print("containers: %s" % ("FAIL" if bad else "pass"))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
