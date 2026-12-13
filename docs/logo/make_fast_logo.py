"""Draws the go-Bumble-BEEHAVE-fast logo as SVG, for dark backgrounds (go-bumblebeehave-fast-logo-dark.svg).

The logo is the word mark only: "go-Bumble-BEEHAVE" in Go Bold ("go-" in Go blue, the model name in honey),
followed by "fast". Two cues show speed:
- "fast" is set in Go Bold slanted forward, in Go blue,
- three speed lines in front of "fast", as in the Go brand logo.
(An icon with nest, foraging range, flower patches and a fast bumblebee was drawn up to commit bd36658.)

Usage:  python make_fast_logo.py [--font path/to/Go-Bold.ttf]
Needs:  fontTools (pip install fonttools). Without --font, Go-Bold.ttf is taken from the Go module cache
        (module golang.org/x/image).
"""

import argparse
import glob
import math
import os
import subprocess

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.ttLib import TTFont

HERE = os.path.dirname(os.path.abspath(__file__))

GO_BLUE = "#00ADD8"  # Go brand colour
HONEY = "#F5B72A"

SIZE = 120  # font size
MARGIN = 20
SLANT = 14  # forward slant of "fast" in degrees


def find_font():
    gomodcache = subprocess.run(["go", "env", "GOMODCACHE"], capture_output=True, text=True, check=True).stdout.strip()
    hits = sorted(glob.glob(os.path.join(gomodcache, "golang.org", "x", "image@*", "font", "gofont", "ttfs", "Go-Bold.ttf")))
    if not hits:
        raise SystemExit("Go-Bold.ttf not found in the Go module cache, pass --font")
    return hits[-1]


def word_mark(font, text, x, baseline, size, colours):
    """Returns SVG paths for text and the end x. colours: one colour per character."""
    s = size / font["head"].unitsPerEm
    glyphs = font.getGlyphSet()
    cmap = font.getBestCmap()
    out = []
    for ch, col in zip(text, colours):
        name = cmap[ord(ch)]
        pen = SVGPathPen(glyphs)
        glyphs[name].draw(pen)
        out.append(f'<path transform="translate({x:.2f},{baseline:.2f}) scale({s:.5f},{-s:.5f})" '
                   f'd="{pen.getCommands()}" fill="{col}"/>')
        x += font["hmtx"][name][0] * s
    return "\n  ".join(out), x


def slanted(font, text, x, baseline, size, colour):
    """Returns SVG paths for text in Go Bold, slanted forward by SLANT degrees, and the end x."""
    s = size / font["head"].unitsPerEm
    glyphs = font.getGlyphSet()
    cmap = font.getBestCmap()
    out = []
    for ch in text:
        name = cmap[ord(ch)]
        pen = SVGPathPen(glyphs)
        glyphs[name].draw(pen)
        out.append(f'<path transform="translate({x:.2f},{baseline:.2f}) skewX({-SLANT}) scale({s:.5f},{-s:.5f})" '
                   f'd="{pen.getCommands()}" fill="{colour}"/>')
        x += font["hmtx"][name][0] * s
    return "\n  ".join(out), x


def speed_lines(right, ys, lengths, width, colour):
    """Horizontal speed lines with round caps, right-aligned at x = right (shifted by the slant)."""
    out = []
    for y, length in zip(ys, lengths):
        r = right + (ys[-1] - y) * math.tan(math.radians(SLANT))  # upper lines end further right, along the slant
        out.append(f'<path d="M{r - length:.1f},{y:.1f} L{r:.1f},{y:.1f}" stroke="{colour}" stroke-width="{width}" '
                   f'stroke-linecap="round"/>')
    return "\n  ".join(out)


def logo(font):
    # Height: ascender above and descender below the baseline (the "g" reaches below it), plus the margins.
    s = SIZE / font["head"].unitsPerEm
    ascent, descent = font["hhea"].ascent * s, -font["hhea"].descent * s
    baseline = MARGIN + ascent
    height = math.ceil(baseline + descent + MARGIN)
    text, end = word_mark(font, "go-Bumble-BEEHAVE", MARGIN, baseline, SIZE, [GO_BLUE] * 3 + [HONEY] * 14)
    # speed lines in the x-height band, then "fast"; the distances are those of the former logo (size 200), scaled
    k = SIZE / 200
    xh = 0.53 * SIZE  # x-height of Go Bold
    lines_left = end + 46 * k
    lines = speed_lines(lines_left + 78 * k, [baseline - xh * 0.82, baseline - xh * 0.5, baseline - xh * 0.18],
                        [62 * k, 86 * k, 48 * k], 15 * k, GO_BLUE)
    fast, end = slanted(font, "fast", lines_left + 112 * k, baseline, SIZE, GO_BLUE)
    width = math.ceil(end + SIZE * math.tan(math.radians(SLANT)) * 0.75 + MARGIN)
    return f'''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}">
  <title>go-Bumble-BEEHAVE-fast</title>
  {text}
  {lines}
  {fast}
</svg>
'''


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--font", help="path to Go-Bold.ttf")
    args = ap.parse_args()
    font = TTFont(args.font or find_font())
    path = os.path.join(HERE, "go-bumblebeehave-fast-logo-dark.svg")
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(logo(font))
    print("wrote", path)


if __name__ == "__main__":
    main()
