"""Encode the shared ending CG and reserve its notification green slot."""
from pathlib import Path
import hashlib
import re

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "src/carts/walle_eva_creation.p8"
TARGET = ROOT / "src/data/ending_assets.lua"


def encode(pixels):
    runs = []
    i = 0
    while i < len(pixels):
        n = 1
        while n < 16 and i + n < len(pixels) and pixels[i + n] == pixels[i]:
            n += 1
        runs.append(f"{n - 1:x}" + pixels[i])
        i += n
    data = "".join(runs)
    seen, out, i = {}, [], 0
    while i < len(data):
        best, offset = 0, 0
        for at in reversed(seen.get(data[i:i + 3], [])[-1024:]):
            distance = i - at
            if distance > 4095:
                break
            n = 0
            while n < min(255, len(data) - i) and data[at + n] == data[i + n]:
                n += 1
            if n > best:
                best, offset = n, distance
        step = best if best >= 8 else 1
        out.append(f"~{offset:03x}{best:02x}" if best >= 8 else data[i])
        for j in range(i, i + step):
            seen.setdefault(data[j:j + 3], []).append(j)
        i += step
    return "".join(out)


def build():
    source = SOURCE.read_text(encoding="utf-8-sig")
    rows = source.split("__gfx__\n", 1)[1].split("\n__", 1)[0].strip().splitlines()
    if len(rows) != 128 or any(not re.fullmatch("[0-9a-f]{128}", r) for r in rows):
        raise ValueError("CG must contain 128 rows of 128 palette indices")
    palette = re.search(r"ipairs\(\{([\d, ]+)\}\)", source)[1].replace(" ", "")
    if len(palette.split(",")) != 16:
        raise ValueError("CG must declare its 16-color display palette")
    pixels = "".join(rows)
    # Reserve green for the ending notification; six midnight-blue CG pixels
    # use the adjacent dark blue instead, leaving the source artwork untouched.
    pixels = pixels.replace("e", "f")
    colors = palette.split(",")
    colors[14] = "11"
    palette = ",".join(colors)
    data = encode(pixels)
    TARGET.write_text(
        "-- Encoded pixel SHA256: " + hashlib.sha256(pixels.encode()).hexdigest() + "\n"
        + 'ending_palette=split("' + palette + '")\n'
        + 'function ending_image_load()\n decode_frame("' + data + '",0x8000,0x2000)\nend\n',
        encoding="utf-8", newline="\n",
    )
    print(f"Ending CG: {len(pixels)} pixel indices (green HUD slot reserved), {len(data)} encoded characters")


if __name__ == "__main__":
    build()
