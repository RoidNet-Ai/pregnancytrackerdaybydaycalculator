# -*- coding: utf-8 -*-
"""Build the Teacher Kit store set from the app's own captures.

    python3 render.py                # everything, into ./out
    python3 render.py --langs ar     # one language
    python3 render.py --profile play # one store
    python3 render.py --out /tmp/x   # somewhere else

Reads captures from the app's captures_dir (store/captures here) and fonts from <repo>/assets/fonts,
writes the frames into --out. The repo root is found from this file's path
(store/screenshots/tools/render.py -> three levels up), or pass --repo.
"""
import argparse, os, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

ROOT = None
import set_config as cfg
import canvas2
from framelib import Pal, icon, darken, fonts_css, MOTIFS

CHROME = os.environ.get("CHROME", "google-chrome")


def repo_root(explicit=None):
    if explicit:
        return os.path.abspath(explicit)
    return os.path.abspath(os.path.join(HERE, "..", "..", ".."))


def shot(html, path, size):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    hp = path.replace(".png", ".html")
    with open(hp, "w", encoding="utf-8") as f:
        f.write(html)
    # A stale png from an earlier run makes a failed render look like a good one:
    # chrome exits non-zero, the file from last time is still there, and the
    # existence check below passes. Clear it first so a failure is a failure.
    if os.path.exists(path):
        os.remove(path)
    subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--no-sandbox",
                    "--hide-scrollbars", "--force-device-scale-factor=1",
                    "--window-size=%d,%d" % size, "--allow-file-access-from-files",
                    "--virtual-time-budget=1500", "--screenshot=" + path,
                    "file://" + hp], capture_output=True, text=True, timeout=180)
    if not os.path.exists(path):
        raise RuntimeError("render failed: " + path)
    return path


def pal():
    p = cfg.APP["palette"]
    return Pal(p["primary"], p["paper"], p["accent"], ink=p["ink"])


def capture_path(name, lang, profile="apple"):
    """Where the store captures live: the app's own captures dir, never test/goldens.

    Play is a second capture pass at a viewport that fits the Play page whole, so
    it reads its own dir when the set names one.
    """
    d = cfg.APP.get("captures_dir") or os.path.join("test", "goldens")
    if profile == "play":
        d = cfg.APP.get("captures_dir_play") or d
    return os.path.join(ROOT, d, name + ("_ar" if lang == "ar" else "") + ".png")


def _ink_rows(im):
    """Per-row ink: pixels that are not the app's own surface colour."""
    g = im.convert("L")
    w, h = g.size
    px = g.load()
    out = []
    for y in range(h):
        n = 0
        for x in range(0, w, 4):
            if px[x, y] < 200:
                n += 1
        out.append(n)
    return out


def _require_gap(im, top, bottom):
    """Refuse a crop whose cut falls inside a line of text.

    Exact, not a threshold: the row just outside the cut and the row at the cut
    must not both carry ink. The capture's own edge is not a cut, so only an
    interior cut is tested.
    """
    ink = _ink_rows(im)
    h = len(ink)
    for cut, outside, inside, name in ((top, top - 1, top, "top"),
                                       (bottom, bottom, bottom - 1, "bottom")):
        if cut <= 0 or cut >= h:
            continue
        if ink[outside] > 0 and ink[inside] > 0:
            raise SystemExit(
                "crop %s at row %d cuts through a line: rows %d and %d both carry ink"
                % (name, cut, outside, inside))


def frame(shot_cfg, lang, out, profile="apple"):
    capture, offset, cap_en, cap_ar = shot_cfg[:4]
    # An optional fifth value sets the card's own height, so a frame can end in
    # the blank band between two cards instead of slicing the last one in half.
    phone_h = shot_cfg[4] if len(shot_cfg) > 4 else None
    if isinstance(offset, (tuple, list)):
        offset = offset[0] if lang == "en" else offset[1]
    if isinstance(phone_h, (tuple, list)):
        phone_h = phone_h[0] if lang == "en" else phone_h[1]
    src = capture_path(capture, lang, profile)
    if not os.path.exists(src):
        raise SystemExit("missing capture: " + src)
    # offset is a row in the capture itself, cropped with PIL before the card is
    # built. Cropping in css px with a negative margin put the cut at a position
    # that depended on the card's scale, so the same number landed inside the
    # app's heading in one language and in the gap above it in the other.
    # The crop is cut at both ends here, in capture rows, so the rendered
    # bottom edge is the row the fit solved for. Letting the card's css height
    # decide it put the cut a card lower than the solve, because the image is
    # scaled before the container clips it.
    rows = shot_cfg[5] if len(shot_cfg) > 5 else None
    if isinstance(rows, (tuple, list)):
        # The two languages wrap the same cards at different heights, so the span
        # that ends in a real gap is not the same number in both.
        rows = rows[0] if lang == "en" else rows[1]
    # The card's height has to be the crop's own rendered height. Left to the
    # profile default the card is shorter than the crop and clips it, so the
    # frame ends at whatever row the profile happens to cut and not at the row
    # the fit solved for. rows is a capture-row span, so the height is that span
    # times the rows-to-canvas factor for this profile.
    if rows and phone_h is None:
        row_scale = 396.0 * canvas2.PROFILES[profile]["phone_scale"] / 1170.0
        phone_h = int(round(rows * row_scale))
    shift = ""
    if offset or rows:
        from PIL import Image
        cropped = os.path.join(tempfile.gettempdir(),
                               "crop_%s_%s_%d_%s.png" % (capture, lang, offset or 0, rows))
        im = Image.open(src)
        bottom_row = (offset or 0) + rows if rows else im.height
        # Both ends are cut here, so both are tested: the row outside each cut and
        # the row at it must not both carry ink, or the frame opens or closes
        # inside a line of text.
        _require_gap(im, offset or 0, min(bottom_row, im.height))
        im.crop((0, offset or 0, im.width, min(bottom_row, im.height))).save(cropped)
        src = cropped
    inner = ("<div style='%sline-height:0'><img src='file://%s' "
             "style='display:block;width:396px'></div>" % (shift, src))
    name = cfg.APP["name_en"] if lang == "en" else cfg.APP["name_ar"]
    caption = cap_en if lang == "en" else cap_ar
    html = canvas2.canvas_html(pal(), lang, name, caption, "", inner,
                               motif=cfg.APP["motif"], profile=profile,
                               phone_h=phone_h,
                               phone_bottom=cfg.APP.get("phone_bottom"))
    size = (1080, 1920) if profile == "play" else (1290, 2796)
    return shot(html, out, size)


def graphics(lang, out_dir):
    cap = cfg.FEATURE["capture"] + ("_ar" if lang == "ar" else "")
    src = capture_path(cap, "en")
    p = pal()
    rtl = lang == "ar"
    fam = "'Almarai', sans-serif" if rtl else "'Noto Sans', 'Almarai', sans-serif"
    name = cfg.APP["name_en"] if lang == "en" else cfg.APP["name_ar"]
    promise = cfg.FEATURE["promise_en"] if lang == "en" else cfg.FEATURE["promise_ar"]
    nsize = 27 if len(name) < 30 else 24
    size = 46 if len(promise) < 34 else (40 if len(promise) < 46 else 35)
    html = """<!doctype html><html lang="%s" dir="%s"><head><meta charset="utf-8">
<style>%s
*{margin:0;padding:0;box-sizing:border-box}
body{width:1024px;height:500px;overflow:hidden;font-family:%s}
.g{position:relative;width:1024px;height:500px;overflow:hidden;
  background:linear-gradient(135deg,%s 0%%,%s 72%%,%s 100%%);color:#fff}
.txt{position:absolute;inset-inline-start:64px;top:0;bottom:0;width:560px;
  display:flex;flex-direction:column;justify-content:center}
.kicker{display:flex;align-items:center;gap:14px;margin-bottom:20px}
.icon{width:46px;height:46px;border-radius:15px;background:rgba(255,255,255,.18);
  display:flex;align-items:center;justify-content:center;flex:0 0 auto}
.name{font-size:%dpx;font-weight:700;letter-spacing:.01em;color:rgba(255,255,255,.95)}
h1{font-size:%dpx;font-weight:800;line-height:1.14;letter-spacing:-.01em}
.dev{position:absolute;inset-inline-end:58px;top:52px;width:224px;height:448px;
  border-radius:26px;overflow:hidden;background:%s;box-shadow:0 30px 70px rgba(0,0,0,.35)}
.dev img{display:block;width:224px}
</style></head><body><div class="g">
<div class="txt"><div class="kicker"><div class="icon">%s</div>
<span class="name">%s</span></div><h1>%s</h1></div>
<div class="dev"><img src="file://%s"></div>
</div></body></html>""" % (
        lang, "rtl" if rtl else "ltr", fonts_css(rtl), fam,
        p.primary, p.deep, darken(p.deep, 0.22),
        nsize, size, p.paper,
        icon(MOTIFS.get(cfg.APP["motif"], "list"), 26, "#fff"), name, promise, src)
    shot(html, os.path.join(out_dir, lang, "feature.png"), (1024, 500))

    # No search graphic. A 1290x2796 phone frame under graphics/<locale>/ is a
    # screenshot in the feature-graphic folder: the store tree takes exactly the
    # 1024x500 feature graphic there, and a text-led 1290x2796 image has no slot
    # in either store's listing (Apple 2.3.3 wants a screenshot of the app in
    # use, and this app has no Search Ads creative pipeline). It was written here
    # for months, so it is removed here rather than only deleted from the tree.


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo")
    ap.add_argument("--out", default=os.path.join(HERE, "out"))
    ap.add_argument("--langs", default="en,ar")
    ap.add_argument("--profile", default="both", choices=["apple", "play", "both"])
    ap.add_argument("--skip-graphics", action="store_true")
    args = ap.parse_args()
    global ROOT
    root = repo_root(args.repo)
    ROOT = root
    for cand in (os.path.join(root, "assets", "fonts", "almarai"),
                 os.path.join(root, "store", "fonts")):
        if os.path.isdir(cand):
            os.environ["APP_FONT_DIR"] = cand
            break
    langs = [x for x in args.langs.split(",") if x]
    made = 0
    for lang in langs:
        if args.profile in ("apple", "both"):
            for i, s in enumerate(cfg.APPLE, start=1):
                frame(s, lang, os.path.join(args.out, "app-store", lang, "%02d.png" % i))
                made += 1
        if args.profile in ("play", "both"):
            for i, s in enumerate(cfg.PLAY, start=1):
                frame(s, lang, os.path.join(args.out, "google-play", lang, "%02d.png" % i),
                      profile="play")
                made += 1
        if not args.skip_graphics and args.profile in ("apple", "play", "both"):
            graphics(lang, os.path.join(args.out, "graphics"))
            made += 1
    print("built %d files into %s (captures from %s)" % (made, args.out, cfg.APP["captures_commit"]))

    # A render is not done until the frames are known to be free of the
    # framework's debug banner: a flag in a harness can be dropped again, a pixel
    # check cannot. Non-zero here fails the render.
    import subprocess as _sp, sys as _sys
    _check = os.path.join(os.path.dirname(os.path.abspath(__file__)), "check_frames.py")
    if _sp.call([_sys.executable, _check, args.out]) != 0:
        raise SystemExit("render refused: a frame carries the framework's debug banner")


if __name__ == "__main__":
    main()
