#!/usr/bin/env python3
"""Compose store frames from real captures. No price/free/discount wording."""
import os
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = os.path.dirname(os.path.abspath(__file__))
CAP_P = os.path.join(ROOT, "captures10_phone")
CAP_T = os.path.join(ROOT, "captures10_ipad")
OUT = os.path.join(ROOT, "out")
F_XB = os.path.join(ROOT, "fonts/Almarai-ExtraBold.ttf")
F_B = os.path.join(ROOT, "fonts/Almarai-Bold.ttf")
F_R = os.path.join(ROOT, "fonts/Almarai-Regular.ttf")

SCREENS = ["01_home", "02_week", "03_tools", "04_kicks", "05_contractions",
           "06_assistant", "07_names", "08_postpartum", "09_foods", "10_program"]
HEAD = {
 "en": [("Your week, first", "Week and day, days left, baby size"),
        ("Short clear cards", "Your baby, your body, what to do"),
        ("Every tool in one place", "Calculators and timers together"),
        ("Count baby movements", "Tap each kick, see the pattern"),
        ("Time contractions calmly", "Know when to call the unit"),
        ("Ask the assistant", "Simple answers, day or night"),
        ("Baby names to love", "Girl and boy names with meanings"),
        ("12 weeks after birth", "Recovery, feeding and sleep"),
        ("What to eat, what to avoid", "Clear food answers, one by one"),
        ("Week by week plan", "Every week, one clear step")],
 "ar": [("أسبوعك الحالي أولًا", "الأسبوع واليوم والأيام المتبقية وحجم طفلك"),
        ("بطاقات قصيرة واضحة", "طفلك وجسمك وما تفعلينه"),
        ("كل الأدوات في مكان واحد", "حاسبات ومؤقتات معًا"),
        ("عدّي حركات طفلك", "اضغطي مع كل حركة وشاهدي النمط"),
        ("وقّتي الطلق بهدوء", "اعرفي متى تتصلين بالمستشفى"),
        ("اسألي المساعد", "إجابات بسيطة في أي وقت"),
        ("أسماء أطفال جميلة", "أسماء بنات وأولاد مع المعاني"),
        ("12 أسبوعًا بعد الولادة", "التعافي والرضاعة والنوم"),
        ("ما تأكلينه وما تتجنبينه", "إجابات واضحة عن الأكل"),
        ("خطة أسبوع بأسبوع", "كل أسبوع خطوة واضحة")],
}
# gradient stops: deep teal -> plum -> rose (app hero family)
STOPS = [(0.0, (14, 61, 58)), (0.55, (74, 47, 82)), (1.0, (150, 58, 84))]
GOLD = (255, 205, 130)
WHITE = (255, 255, 255)
SUBC = (235, 228, 238)

_BG={}
def bg(w, h):
    if (w,h) in _BG: return _BG[(w,h)].copy()
    img = Image.new("RGB", (w, h))
    px = img.load()
    # vertical gradient via resize trick
    grad = Image.new("RGB", (1, h))
    gp = grad.load()
    for y in range(h):
        t = y / max(h - 1, 1)
        for i in range(len(STOPS) - 1):
            t0, c0 = STOPS[i]; t1, c1 = STOPS[i + 1]
            if t0 <= t <= t1:
                f = (t - t0) / (t1 - t0)
                gp[0, y] = tuple(int(c0[k] + (c1[k] - c0[k]) * f) for k in range(3))
                break
    img = grad.resize((w, h))
    # soft glow circles
    glow = Image.new("RGB", (w, h), (0, 0, 0))
    gd = ImageDraw.Draw(glow)
    gd.ellipse([-w * 0.35, -h * 0.18, w * 0.45, h * 0.22], fill=(30, 90, 84))
    gd.ellipse([w * 0.62, h * 0.72, w * 1.35, h * 1.12], fill=(96, 40, 58))
    glow = glow.filter(ImageFilter.GaussianBlur(radius=max(w, h) // 9))
    from PIL import ImageChops
    out = ImageChops.add(img, glow)
    _BG[(w,h)] = out
    return out.copy()

def font(path, size):
    return ImageFont.truetype(path, size)

def text_w(draw, text, fnt, rtl):
    kw = {"direction": "rtl", "language": "ar"} if rtl else {}
    return draw.textlength(text, font=fnt, **kw)

def draw_center(draw, cx, y, text, fnt, fill, rtl):
    kw = {"direction": "rtl", "language": "ar"} if rtl else {}
    draw.text((cx, y), text, font=fnt, fill=fill, anchor="ma", **kw)
    return y + fnt.size * 1.25

def fit_font(draw, text, path, start, max_w, rtl):
    size = start
    while size > 20:
        f = font(path, size)
        if text_w(draw, text, f, rtl) <= max_w:
            return f
        size -= 4
    return font(path, size)

def device(screen_path, screen_w, bezel_ratio=0.035, radius_ratio=None):
    if radius_ratio is None:
        radius_ratio = 0.045 if screen_w > 1200 else 0.09
    scr = Image.open(screen_path).convert("RGB")
    sh = int(screen_w * scr.height / scr.width)
    scr = scr.resize((screen_w, sh), Image.LANCZOS)
    bez = max(8, int(screen_w * bezel_ratio))
    W, H = screen_w + bez * 2, sh + bez * 2
    dev = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(dev)
    r = int(W * radius_ratio)
    d.rounded_rectangle([0, 0, W - 1, H - 1], radius=r, fill=(18, 18, 22, 255))
    mask = Image.new("L", (screen_w, sh), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, screen_w - 1, sh - 1],
                                           radius=max(6, r - bez), fill=255)
    dev.paste(scr, (bez, bez), mask)
    return dev

def paste_shadow(canvas, dev, x, y):
    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    sd.rounded_rectangle([x + 10, y + 26, x + dev.width - 10, y + dev.height + 10],
                         radius=int(dev.width * 0.09), fill=(0, 0, 0, 150))
    shadow = shadow.filter(ImageFilter.GaussianBlur(28))
    canvas.paste(Image.alpha_composite(canvas.convert("RGBA"), shadow).convert("RGB"), (0, 0))
    canvas.paste(dev, (x, y), dev)
    return canvas

def frame(cap_dir, screen, lang, idx, W, H, head_size, sub_size, screen_w, top_pad):
    rtl = lang == "ar"
    canvas = bg(W, H)
    d = ImageDraw.Draw(canvas)
    head, sub = HEAD[lang][idx]
    fh = fit_font(d, head, F_XB, head_size, W * 0.88, rtl)
    y = draw_center(d, W // 2, top_pad, head, fh, WHITE, rtl)
    fs = fit_font(d, sub, F_R, sub_size, W * 0.88, rtl)
    y = draw_center(d, W // 2, y + int(sub_size * 0.25), sub, fs, SUBC, rtl)
    # gold rule
    rw = int(W * 0.14)
    d.rounded_rectangle([W // 2 - rw // 2, y + int(sub_size * 0.35),
                         W // 2 + rw // 2, y + int(sub_size * 0.35) + max(6, W // 160)],
                        radius=6, fill=GOLD)
    dev = device(os.path.join(cap_dir, f"{screen}_{lang}.png"), screen_w)
    x = (W - dev.width) // 2
    dy = H - dev.height - int(H * 0.035)
    canvas = paste_shadow(canvas, dev, x, dy)
    return canvas

def save(img, *parts):
    path = os.path.join(OUT, *parts)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path, optimize=True)
    print(path.replace(ROOT + "/", ""), img.size, os.path.getsize(path))

def wide(lang, W, H, title, sub, screens, phone_w, title_size, sub_size, fname):
    rtl = lang == "ar"
    canvas = bg(W, H)
    d = ImageDraw.Draw(canvas)
    devs = [device(os.path.join(CAP_P, f"{s}_{lang}.png"), phone_w) for s in screens]
    total_w = sum(v.width for v in devs) + int(W * 0.03) * (len(devs) - 1)
    # text block opposite side for single/double phone; centered top for 3
    if len(devs) >= 3:
        fh = fit_font(d, title, F_XB, title_size, W * 0.9, rtl)
        y = draw_center(d, W // 2, int(H * 0.055), title, fh, WHITE, rtl)
        fs = fit_font(d, sub, F_R, sub_size, W * 0.9, rtl)
        draw_center(d, W // 2, y + 10, sub, fs, SUBC, rtl)
        x = (W - total_w) // 2
        for v in devs:
            canvas = paste_shadow(canvas, v, x, H - v.height - int(H * 0.04))
            x += v.width + int(W * 0.03)
    else:
        # phones on the end side, text on start side (mirrored for Arabic)
        margin = int(W * 0.055)
        if rtl:
            x = margin
            text_cx = W - margin - int(W * 0.24)
        else:
            x = W - margin - total_w
            text_cx = margin + int(W * 0.24)
        for v in devs:
            canvas = paste_shadow(canvas, v, x, (H - v.height) // 2)
            x += v.width + int(W * 0.03)
        d = ImageDraw.Draw(canvas)
        fh = fit_font(d, title, F_XB, title_size, W * 0.46, rtl)
        # wrap title into 2 lines if needed
        words = title.split()
        lines = [title]
        if text_w(d, title, fh, rtl) > W * 0.46 and len(words) > 1:
            half = len(words) // 2
            lines = [" ".join(words[:half]), " ".join(words[half:])]
            fh = fit_font(d, max(lines, key=len), F_XB, title_size, W * 0.46, rtl)
        block_h = len(lines) * fh.size * 1.25 + sub_size * 2.2
        y = (H - block_h) // 2
        for line in lines:
            y = draw_center(d, text_cx, y, line, fh, WHITE, rtl)
        fs = fit_font(d, sub, F_R, sub_size, W * 0.46, rtl)
        draw_center(d, text_cx, y + int(sub_size * 0.4), sub, fs, SUBC, rtl)
    save(canvas, fname)

def main():
    for lang in ("en", "ar"):
        loc = "en-US" if lang == "en" else "ar-SA"
        for i, s in enumerate(SCREENS):
            save(frame(CAP_P, s, lang, i, 1290, 2796, 104, 52, 920, 120),
                 "apple", loc, "iphone", f"{i+1:02d}.png")
            save(frame(CAP_T, s, lang, i, 2048, 2732, 118, 58, 1420, 110),
                 "apple", loc, "ipad", f"{i+1:02d}.png")
            if i < 8:
                save(frame(CAP_P, s, lang, i, 1080, 1920, 76, 40, 620, 70),
                     "play", lang, "phone", f"{i+1:02d}.png")
        title = "Pregnancy Tracker" if lang == "en" else "متابعة الحمل يوم بيوم"
        sub = ("Your week first, in short clear cards" if lang == "en"
               else "أسبوعك أولًا، في بطاقات قصيرة واضحة")
        wide(lang, 3840, 1646, title, sub, ["01_home", "04_kicks"], 560, 190, 84,
             os.path.join("apple", loc, "header.png"))
        wide(lang, 3840, 2560, title, sub, ["01_home", "02_week", "08_postpartum"],
             820, 200, 88, os.path.join("apple", loc, "search.png"))
        wide(lang, 1024, 500, title, sub, ["01_home"], 190, 64, 34,
             os.path.join("play", lang, "featureGraphic.png"))
    # Play icon from real Android icon (192 -> 512, only used if listing icon missing)
    icon = Image.open(os.path.join(ROOT, "icon-android.png")).convert("RGB")
    save(icon.resize((512, 512), Image.LANCZOS), "play", "icon-512.png")

if __name__ == "__main__":
    main()
