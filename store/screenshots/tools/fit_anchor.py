# -*- coding: utf-8 -*-
"""Solve a store crop that satisfies the two container-edge conditions.

A frame is valid when:
  1. its first row is a card's own top edge (or the screen's top), so nothing is
     hidden behind a rounded corner, and
  2. its last row sits in the gap between two cards, so the next card is
     entirely outside the frame and no empty sliver shows.

The interior row test (no ink inside the crop's edges) is the second gate and is
applied on top. Content is any pixel darker than the app's paper, because this
app draws headings, muted labels and card borders in pale grey.

    python3 store/screenshots/tools/fit_anchor.py <capture> <span>
"""
import sys

import numpy as np
from PIL import Image


def content_rows(path):
    im = np.asarray(Image.open(path).convert("RGB")).astype(int)
    h, w, _ = im.shape
    lum = im[:, 60 : w - 60, :].min(axis=2)
    return (lum < 240).sum(axis=1), h


def card_tops(content):
    tops = {0}
    for y in range(1, len(content)):
        if content[y] > 0 and content[y - 1] == 0:
            tops.add(y)
    return tops


def gap_rows(content):
    return {y for y in range(len(content)) if content[y] == 0}


def solve(path, span, margin=3):
    content, h = content_rows(path)
    tops = card_tops(content)
    gaps = gap_rows(content)
    out = []
    for off in range(0, h - span - 1):
        if off not in tops:
            continue
        if off + span not in gaps:
            continue
        # second gate: no content within `margin` rows inside either edge
        if content[off : off + margin + 1].sum() != 0:
            continue
        if content[off + span - margin : off + span + 1].sum() != 0:
            continue
        out.append(off)
    return out


def ranges(vals):
    out = []
    for v in sorted(vals):
        if out and v == out[-1][1] + 1:
            out[-1][1] = v
        else:
            out.append([v, v])
    return " ".join(f"{a}" if a == b else f"{a}-{b}" for a, b in out) or "NONE"


if __name__ == "__main__":
    path, span = sys.argv[1], int(sys.argv[2])
    print(path, "span", span, "->", ranges(solve(path, span)))
