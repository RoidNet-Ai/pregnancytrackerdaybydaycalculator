# This set is stale in two ways, and it is not ours to rebuild

Read this before touching the framed set in `store/screenshots/`.

**1. It is the plum set.** `set_config.py` still names `#8A4F6D` as the primary,
`#5E3550` as the accent and `#F7F8FA` as the paper. The app's palette is now
teal (`#0F9C8E`, page ground `#EDF3F2`), so every framed screen carries a colour
the app no longer uses.

**2. Its bands were found by looking for pure white.** The frames end on a band
the solver found by scanning for rows with no pure-white card pixel across the
width, because the old cards were white on a tinted scaffold. The cards are
tinted grounds now, so those bands are not where the solver thinks they are and
`check_containers.py` will not be measuring the card edges it was written to
measure. Every offset and every `rows` span in `set_config.py` has to be
re-solved against fresh captures before a frame is built.

The captures themselves are current: `store/captures` (1170x2900) and
`store/captures_play` (1170x1640) are re-rendered from the app and the manifest
matches them. It is the framed set, not the captures, that has fallen behind.

**Owner's decision, 27 Dec 2026: do not rebuild it.** He took the store art in
hand on 26 December and is shooting sets himself, so a rebuild here would
duplicate his work. This note exists so that whoever picks the set up next knows
it is stale in two ways rather than one, and knows why it was left alone.
