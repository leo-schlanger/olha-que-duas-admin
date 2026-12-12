#!/usr/bin/env python3
"""Céu de Cada Mês: put Teresa's medallion inside the empty gold frame of each Grok artwork.

Writes assets/ceu/<name>-capa.jpg (1600x1000), <name>-og.jpg (1200x630) and programa-900x1200.jpg.
The frame's inner disc is found by flood fill from its centre, so cards lying over the frame stay on top.
Usage: python3 scripts/capas/ceu-compor.py [aaaa-mm ...]   (no args: every episode + programa)
"""
import pathlib
import sys
import cv2
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

D = pathlib.Path(__file__).parent / "assets/ceu"
MED = Image.open(D / "medalhao-esrgan.png").convert("RGBA")  # ESRGAN x4 of the 128 px original, cleaned
GOLD = (227, 194, 126)
FILL = 0.92  # medallion diameter / inner disc diameter


def frame(img, seed):
    """Centre and inner diameter of the frame: walk from the seed to the first bright pixel (gold ring)."""
    g = np.asarray(img.convert("L")).astype(int)
    cx, cy = seed
    for _ in range(3):
        def edge(v, c, d):
            i = c
            while 0 < i < len(v) - 1 and v[i] < 70:
                i += d
            return i
        l, r = edge(g[cy], cx, -1), edge(g[cy], cx, 1)
        t, b = edge(g[:, cx], cy, -1), edge(g[:, cx], cy, 1)
        cx, cy = (l + r) // 2, (t + b) // 2
    return cx, cy, max(r - l, b - t)


def disc_mask(img, cx, cy, diam):
    """Inner disc minus anything lying over it (cards): flood fill inside the circle only."""
    a = cv2.GaussianBlur(np.asarray(img.convert("RGB")), (9, 9), 0)
    h, w = a.shape[:2]
    yy, xx = np.mgrid[: h + 2, : w + 2]
    m = ((np.hypot(xx - 1 - cx, yy - 1 - cy) > diam / 2 + 2) * 1).astype(np.uint8)  # blocked outside
    cv2.floodFill(a.copy(), m, (cx, cy), 0, (7, 7, 7), (7, 7, 7), cv2.FLOODFILL_MASK_ONLY | (255 << 8) | 8)
    m = ((m[1:-1, 1:-1] == 255) * 255).astype(np.uint8)
    return cv2.morphologyEx(m, cv2.MORPH_CLOSE, np.ones((15, 15), np.uint8))  # fill stars


def place(img, seed):
    cx, cy, diam = frame(img, seed)
    m = disc_mask(img, cx, cy, diam)
    d = int(round(diam * FILL))
    med = MED.resize((d, d), Image.LANCZOS)
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    x0, y0 = int(round(cx - d / 2)), int(round(cy - d / 2))
    layer.alpha_composite(med, (x0, y0))
    ring = ImageDraw.Draw(layer)
    s = max(2, round(d / 160))
    ring.ellipse((x0 - s, y0 - s, x0 + d + s, y0 + d + s), outline=GOLD + (255,), width=s)
    # only inside the frame's disc (cards over the frame stay in front)
    keep = Image.fromarray(cv2.dilate(m, np.ones((3, 3), np.uint8))).filter(ImageFilter.GaussianBlur(1))
    alpha = Image.fromarray(np.minimum(np.asarray(layer.getchannel("A")), np.asarray(keep)))
    layer.putalpha(alpha)
    out = img.convert("RGBA")
    out.alpha_composite(layer)
    return out.convert("RGB"), (cx, cy, diam)


def padded(img, left=0, top=0, right=0, bottom=0):
    """Extend the sky past the art's edges: blurred mirror (no lines survive) + real grain, feathered seam."""
    if not (left or top or right or bottom):
        return img
    a = np.asarray(img).astype(np.float32)
    h, w = a.shape[:2]
    m = cv2.copyMakeBorder(a, top, bottom, left, right, cv2.BORDER_REFLECT)
    soft = cv2.GaussianBlur(m, (0, 0), 20)
    clean = a[250:340, 150:240]  # empty dark sky in the left text zone
    grain = clean - cv2.GaussianBlur(clean, (0, 0), 3)
    H, W = m.shape[:2]
    soft += np.tile(grain, (H // 90 + 1, W // 90 + 1, 1))[:H, :W]
    inside = np.zeros((H, W), np.float32)
    inside[top:top + h, left:left + w] = 1
    k = cv2.GaussianBlur(cv2.erode(inside, np.ones((13, 13), np.uint8)), (0, 0), 3)[..., None]
    k = np.where(inside[..., None] > 0, np.maximum(k, 0), 0)
    out = m * k + soft * (1 - k)
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8))


def episodio(name, seed, zoom=1.0, fx=1052, ogx=None):
    src = Image.open(D / f"grok-{name}.jpg").convert("RGB")  # 1280x720
    comp, (cx, cy, _) = place(src, seed)
    # site cover 1600x1000: height-fit, frame centre near x=fx.
    # zoom < 1 shrinks the art so frame and cards both fit (art whose frame sits left of 70 %).
    pad = round((src.height / zoom - src.height) / 2)
    big = padded(comp, top=pad, bottom=pad)
    s = 1000 / big.height
    big = big.resize((round(big.width * s), 1000), Image.LANCZOS)
    x0 = int(min(max(cx * s - fx, 0), big.width - 1600))
    big.crop((x0, 0, x0 + 1600, 1000)).save(D / f"{name}-capa.jpg", quality=92)
    # og 1200x630: width-fit, vertical crop around the frame.
    # ogx: put the frame at this fraction of the og width, keeping the right edge (cards), by extending the sky left.
    if ogx:
        wide = (src.width - cx) / (1 - ogx)
        left = round(wide - src.width)
        vpad = max(0, round((wide * 630 / 1200 - src.height) / 2))
        comp, cx, cy = padded(comp, left=left, top=vpad, bottom=vpad), cx + left, cy + vpad
    s = 1200 / comp.width
    og = comp.resize((1200, round(comp.height * s)), Image.LANCZOS)
    y0 = int(min(max(cy * s - 315, 0), og.height - 630))
    og.crop((0, y0, 1200, y0 + 630)).save(D / f"{name}-og.jpg", quality=92)
    print(name, "frame", round(cx), round(cy))


if __name__ == "__main__":
    # seed = rough centre of the empty frame in the 1280x720 art; optional zoom/fx for the site cover
    EPS = {"2026-04": ((849, 362),), "2026-05": ((882, 325),), "2026-10": ((892, 364),), "2026-11": ((885, 349),),
           "2026-12": ((765, 340), 0.92, 935, 0.63)}  # Dec: frame at 60 % of the art, cards would be cut
    for name in sys.argv[1:] or EPS:
        episodio(name, *EPS[name])
    if sys.argv[1:]:
        sys.exit()
    prog, _ = place(Image.open(D / "grok-programa-900x1200.jpg").convert("RGB"), (448, 796))
    prog.save(D / "programa-900x1200.jpg", quality=93)
    print("programa ok")
