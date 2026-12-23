"""Draw the Local Notes icon as windows/icon.ico and mac/icon.png (needs Pillow).

An amber tile with a white note card: a blue tick and two grey lines.
"""
import pathlib
from PIL import Image, ImageDraw

K = 4                      # draw at 4x and scale down for smooth edges
S = 512 * K
def s(*v): return [round(x * K) for x in v]

grad = Image.new("RGBA", (1, S))
for y in range(S):
    t = y / (S - 1)
    grad.putpixel((0, y), tuple(round(a + (b - a) * t) for a, b in zip((0xFB, 0xBF, 0x24), (0xF5, 0x9E, 0x0B))) + (255,))
grad = grad.resize((S, S))
mask = Image.new("L", (S, S), 0)
ImageDraw.Draw(mask).rounded_rectangle(s(0, 0, 511, 511), radius=114 * K, fill=255)
im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
im.paste(grad, (0, 0), mask)
d = ImageDraw.Draw(im)
d.rounded_rectangle(s(112, 88, 400, 424), radius=36 * K, fill=(255, 255, 255, 255))
d.line(s(170, 200, 214, 244, 300, 150), fill=(37, 99, 235, 255), width=34 * K, joint="curve")
for (x, y) in [(170, 200), (300, 150)]:
    d.ellipse(s(x - 17, y - 17, x + 17, y + 17), fill=(37, 99, 235, 255))
d.ellipse(s(214 - 17, 244 - 17, 214 + 17, 244 + 17), fill=(37, 99, 235, 255))
for y, x2 in [(310, 342), (366, 290)]:
    d.rounded_rectangle(s(170, y - 14, x2, y + 14), radius=14 * K, fill=(156, 163, 175, 255))

big = im.resize((512, 512), Image.LANCZOS)
root = pathlib.Path(__file__).resolve().parent.parent
(root / "mac").mkdir(exist_ok=True)
big.save(root / "mac" / "icon.png")
big.save(root / "windows" / "icon.ico", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
print("icon.ico + icon.png written")
