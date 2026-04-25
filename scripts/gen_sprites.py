"""Generate Halloween-themed tank battle sprites via PIL.

Palette derived from lib/ds/app_colors.dart:
- primary  #FF6B1A (pumpkin orange)
- secondary #7209B7 (deep purple)
- background #1A0A1F
- text     #FFE6A7 (cream)
- accent   #39FF14 (toxic green)
"""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter

OUT = Path(__file__).resolve().parent.parent / "assets" / "sprites"
OUT.mkdir(parents=True, exist_ok=True)

PUMPKIN = (255, 107, 26, 255)
PUMPKIN_DARK = (170, 60, 0, 255)
PURPLE = (114, 9, 183, 255)
PURPLE_DARK = (50, 5, 80, 255)
TOXIC = (57, 255, 20, 255)
TOXIC_DARK = (20, 130, 8, 255)
ENEMY_RED = (220, 40, 40, 255)
ENEMY_DARK = (110, 15, 15, 255)
CREAM = (255, 230, 167, 255)
CONCRETE = (90, 90, 100, 255)
CONCRETE_DARK = (50, 50, 60, 255)
SAND = (200, 170, 90, 255)
SAND_DARK = (130, 100, 40, 255)


def _shadow_circle(img, box, blur=4, alpha=110):
    sh = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(sh)
    d.ellipse(box, fill=(0, 0, 0, alpha))
    img.alpha_composite(sh.filter(ImageFilter.GaussianBlur(blur)))


def _gradient_rect(size, c1, c2, vertical=True):
    img = Image.new("RGBA", size, (0, 0, 0, 0))
    px = img.load()
    w, h = size
    for y in range(h):
        for x in range(w):
            t = y / max(h - 1, 1) if vertical else x / max(w - 1, 1)
            r = int(c1[0] * (1 - t) + c2[0] * t)
            g = int(c1[1] * (1 - t) + c2[1] * t)
            b = int(c1[2] * (1 - t) + c2[2] * t)
            a = int(c1[3] * (1 - t) + c2[3] * t)
            px[x, y] = (r, g, b, a)
    return img


def tank_body(filename, base, dark, accent):
    """Top-down tank body 60x80, points UP (along -Y)."""
    img = Image.new("RGBA", (60, 80), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    _shadow_circle(img, (4, 56, 56, 76), blur=5, alpha=120)
    for tx in (2, 46):
        d.rounded_rectangle((tx, 6, tx + 12, 74), radius=4, fill=dark)
        for y in range(8, 73, 6):
            d.rectangle((tx + 1, y, tx + 11, y + 3), fill=(0, 0, 0, 180))
    hull = _gradient_rect((40, 60), base, dark, vertical=True)
    img.alpha_composite(hull, dest=(10, 10))
    d.rounded_rectangle((10, 10, 50, 70), radius=6, outline=dark, width=2)
    d.rectangle((14, 14, 46, 18), fill=accent)
    for cx, cy in [(15, 24), (45, 24), (15, 56), (45, 56)]:
        d.ellipse((cx - 2, cy - 2, cx + 2, cy + 2), fill=(0, 0, 0, 200))
    img.save(OUT / filename)


def tank_turret(filename, base, dark, accent):
    """Turret 30x60 — barrel points UP from a circular base."""
    img = Image.new("RGBA", (30, 60), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    _shadow_circle(img, (3, 33, 27, 57), blur=3, alpha=140)
    d.ellipse((3, 30, 27, 54), fill=base, outline=dark, width=2)
    d.ellipse((8, 35, 22, 49), fill=dark)
    d.rounded_rectangle((12, 2, 18, 36), radius=2, fill=base, outline=dark, width=1)
    d.rectangle((10, 0, 20, 5), fill=accent)
    img.save(OUT / filename)


def projectile():
    img = Image.new("RGBA", (12, 16), (0, 0, 0, 0))
    glow = Image.new("RGBA", (12, 16), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    gd.ellipse((0, 0, 11, 15), fill=(255, 200, 50, 120))
    img.alpha_composite(glow.filter(ImageFilter.GaussianBlur(2)))
    d = ImageDraw.Draw(img)
    d.ellipse((3, 1, 9, 13), fill=(255, 220, 100, 255))
    d.ellipse((4, 2, 8, 6), fill=(255, 255, 200, 255))
    img.save(OUT / "projectile.png")


def wall_destructible():
    img = Image.new("RGBA", (60, 60), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    for row, y in enumerate([4, 24, 44]):
        offset = 0 if row % 2 == 0 else 8
        for col in range(3):
            x = 2 + col * 19 + offset
            if x + 18 > 60:
                continue
            d.rounded_rectangle((x, y, x + 18, y + 14), radius=4, fill=SAND, outline=SAND_DARK, width=2)
            d.line((x + 4, y + 4, x + 14, y + 4), fill=SAND_DARK, width=1)
            d.line((x + 4, y + 11, x + 14, y + 11), fill=SAND_DARK, width=1)
    img.save(OUT / "wall_destructible.png")


def wall_solid():
    img = Image.new("RGBA", (60, 60), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    grad = _gradient_rect((56, 56), CONCRETE, CONCRETE_DARK, vertical=True)
    img.alpha_composite(grad, dest=(2, 2))
    d.rounded_rectangle((2, 2, 58, 58), radius=4, outline=(20, 20, 25, 255), width=2)
    for row, y in enumerate([12, 30, 48]):
        offset = 0 if row % 2 == 0 else 14
        d.line((2, y, 58, y), fill=(30, 30, 35, 200), width=1)
        for cx in range(2 + offset, 58, 28):
            top_y = y - 14 if row > 0 else 2
            d.line((cx, top_y, cx, y), fill=(30, 30, 35, 200), width=1)
    img.save(OUT / "wall_solid.png")


def explosion():
    img = Image.new("RGBA", (80, 80), (0, 0, 0, 0))
    halo = Image.new("RGBA", (80, 80), (0, 0, 0, 0))
    hd = ImageDraw.Draw(halo)
    hd.ellipse((4, 4, 76, 76), fill=(255, 80, 0, 90))
    img.alpha_composite(halo.filter(ImageFilter.GaussianBlur(6)))
    mid = Image.new("RGBA", (80, 80), (0, 0, 0, 0))
    md = ImageDraw.Draw(mid)
    md.ellipse((14, 14, 66, 66), fill=(255, 140, 30, 220))
    img.alpha_composite(mid.filter(ImageFilter.GaussianBlur(2)))
    d = ImageDraw.Draw(img)
    d.ellipse((26, 26, 54, 54), fill=(255, 220, 80, 255))
    d.ellipse((33, 33, 47, 47), fill=(255, 255, 220, 255))
    for ang_dx, ang_dy in [(30, 0), (-30, 0), (0, 30), (0, -30),
                            (22, 22), (-22, 22), (22, -22), (-22, -22)]:
        cx, cy = 40 + ang_dx, 40 + ang_dy
        d.ellipse((cx - 5, cy - 5, cx + 5, cy + 5), fill=(255, 100, 0, 200))
    img.save(OUT / "explosion.png")


def mascot():
    img = Image.new("RGBA", (200, 200), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    _shadow_circle(img, (30, 170, 170, 195), blur=8, alpha=140)
    grad = _gradient_rect((150, 130), (255, 140, 40, 255), (180, 60, 0, 255), vertical=True)
    mask = Image.new("L", (150, 130), 0)
    md = ImageDraw.Draw(mask)
    md.ellipse((0, 0, 149, 129), fill=255)
    img.paste(grad, (25, 50), mask)
    for cx in (60, 100, 140):
        d.line((cx, 60, cx, 175), fill=PUMPKIN_DARK, width=2)
    d.rounded_rectangle((92, 38, 108, 64), radius=4, fill=(60, 110, 30, 255))
    d.ellipse((75, 80, 125, 130), fill=PURPLE, outline=PURPLE_DARK, width=3)
    d.rounded_rectangle((96, 30, 104, 100), radius=2, fill=PURPLE, outline=PURPLE_DARK, width=2)
    for cx in (75, 125):
        d.polygon([(cx - 8, 110), (cx + 8, 110), (cx, 122)], fill=(0, 0, 0, 255))
        d.polygon([(cx - 5, 112), (cx + 5, 112), (cx, 119)], fill=TOXIC)
    d.polygon([(70, 145), (130, 145), (120, 158), (108, 152), (100, 158),
               (92, 152), (80, 158)], fill=(0, 0, 0, 255))
    img.save(OUT / "mascot.png")


def gen_all():
    tank_body("tank_player_body.png", TOXIC, TOXIC_DARK, CREAM)
    tank_turret("tank_player_turret.png", TOXIC, TOXIC_DARK, CREAM)
    tank_body("tank_enemy_body.png", ENEMY_RED, ENEMY_DARK, (255, 200, 50, 255))
    tank_turret("tank_enemy_turret.png", ENEMY_RED, ENEMY_DARK, (255, 200, 50, 255))
    projectile()
    wall_destructible()
    wall_solid()
    explosion()
    mascot()
    print(f"Generated {len(list(OUT.glob('*.png')))} sprites in {OUT}")


if __name__ == "__main__":
    gen_all()
