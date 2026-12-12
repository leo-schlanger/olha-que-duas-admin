# December 2026 Grok art: the zodiac wheel came out as repeated goats/rams/centaurs.
# Keep one Sagittarius (centaur archer) and one Capricorn (goat with coiled tail), the month's signs,
# and erase every other figure (bright engraved strokes inside each box) by inpainting.
# Usage: python3 dezembro-roda.py <raw grok 1280x720> <out grok-2026-12.jpg> [preview.png]
import sys, numpy as np, cv2
src, out = sys.argv[1], sys.argv[2]
a = cv2.imread(src)
ERASE = [  # x0, y0, x1, y1 in the 1280x720 raw
    (575, 60, 650, 155),    # centaur (duplicate Sagittarius)
    (670, 25, 760, 115),    # goat
    (780, 30, 875, 120),    # ram
    (875, 70, 960, 150),    # winged beast with halo
    (950, 135, 1015, 205),  # coiled creature
    (455, 240, 540, 335),   # goat
    (495, 450, 585, 550),   # goat
    (570, 535, 660, 625),   # winged goat
    (670, 575, 760, 665),   # goat
    (775, 570, 870, 665),   # goat
    (880, 525, 960, 615),   # ram
    (945, 505, 1010, 550),  # creature behind the cards
]
KEEP = [(500, 145, 585, 240), (445, 355, 535, 450)]  # Sagittarius, Capricorn
g = cv2.cvtColor(a, cv2.COLOR_BGR2GRAY).astype(int)
med = cv2.medianBlur(g.astype(np.uint8), 31).astype(int)
mask = np.zeros(g.shape, np.uint8)
for x0, y0, x1, y1 in ERASE:
    sub = g[y0:y1, x0:x1] > med[y0:y1, x0:x1] + 8
    mask[y0:y1, x0:x1][sub] = 255
# never touch the gold frame or the cards (very bright, saturated gold): protect pixels far above the faint engraving
mask[g > 150] = 0
mask = cv2.dilate(mask, np.ones((7, 7), np.uint8))
# fill: smooth background (erosion removes the strokes, blur rebuilds the nebula) + real grain from clean sky
af = a.astype(np.float32)
bg = cv2.GaussianBlur(cv2.erode(a, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (25, 25))), (0, 0), 9).astype(np.float32)
ring = (cv2.dilate(mask, np.ones((25, 25), np.uint8)) > 0) & (mask == 0) & (g < 150)
bg += np.median(af[ring] - bg[ring], axis=0)  # level match against the untouched surroundings
clean = af[250:340, 150:240]  # empty dark sky, no stars
grain = clean - cv2.GaussianBlur(clean, (0, 0), 3)
reps = (a.shape[0] // 90 + 1, a.shape[1] // 90 + 1, 1)
bg += np.tile(grain, reps)[: a.shape[0], : a.shape[1]]
w = cv2.GaussianBlur(mask.astype(np.float32) / 255, (0, 0), 2)[..., None]
res = np.clip(af * (1 - w) + bg * w, 0, 255).astype(np.uint8)
# Emperor card: pseudo-letters carved on the throne's base panel -> plain stone (blurred panel + its own grain)
x0, y0, x1, y1 = 1057, 403, 1102, 428
pan = res[y0:y1, x0:x1].astype(np.float32)
flat = cv2.GaussianBlur(cv2.medianBlur(res[y0 - 4:y1 + 4, x0 - 4:x1 + 4], 9), (0, 0), 4)[4:-4, 4:-4].astype(np.float32)
fine = pan - cv2.GaussianBlur(pan, (0, 0), 1)
pm = np.zeros(pan.shape[:2], np.float32); pm[3:-3, 3:-3] = 1
pm = cv2.GaussianBlur(pm, (0, 0), 1.5)[..., None]
res[y0:y1, x0:x1] = np.clip(pan * (1 - pm) + (flat + 0.5 * fine) * pm, 0, 255).astype(np.uint8)
cv2.imwrite(out, res, [cv2.IMWRITE_JPEG_QUALITY, 95])
if len(sys.argv) > 3:
    p = a.copy()
    for b in ERASE: cv2.rectangle(p, b[:2], b[2:], (0, 0, 255), 1)
    for b in KEEP: cv2.rectangle(p, b[:2], b[2:], (0, 255, 0), 1)
    cv2.imwrite(sys.argv[3], np.hstack([p, res]))
print("masked px", int((mask > 0).sum()))
