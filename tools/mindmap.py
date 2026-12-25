#!/usr/bin/env python3
"""Mind map helper for this repo. Standard library only.

  import   indented outline (.txt)  ->  FreeMind source (.mm)
  render   FreeMind source (.mm)    ->  .svg, .png (via headless Chrome) and .md outline

Outline format for `import`: one node per line, two spaces per level.
The first line is the central topic. Prefix a main branch with "[L] " or
"[R] " to choose its side (otherwise sides are balanced automatically).

Examples:
  python3 tools/mindmap.py import notes.txt -o software/Topic.mm
  python3 tools/mindmap.py render software/Topic.mm
"""
import argparse
import os
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape

# ---------------------------------------------------------------- style
# Mirrors the look of the existing FreeMind exports in software/.
FONT = "'Helvetica Neue', Helvetica, Arial, sans-serif"
SIZE = {0: 22, 1: 18, 2: 15, 3: 13, 4: 12}           # font size by depth
COLOR = {0: "#000000", 1: "#0b3bdc", 2: "#079a1c", 3: "#a10000", 4: "#000000"}
EDGE_W = {1: 3.2, 2: 1.6, 3: 1.0, 4: 0.8}            # edge width by child depth
EDGE_COLOR = "#7f7f7f"
HGAP = {1: 46, 2: 24, 3: 20, 4: 18}                   # gap before a node, by depth
VGAP = 6
MARGIN = 24
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

# Helvetica advance widths (per 1000 em), close enough for layout.
_W = {" ": 278, "a": 556, "b": 556, "c": 500, "d": 556, "e": 556, "f": 278, "g": 556,
      "h": 556, "i": 222, "j": 222, "k": 500, "l": 222, "m": 833, "n": 556, "o": 556,
      "p": 556, "q": 556, "r": 333, "s": 500, "t": 278, "u": 556, "v": 500, "w": 722,
      "x": 500, "y": 500, "z": 500, "A": 667, "B": 667, "C": 722, "D": 722, "E": 667,
      "F": 611, "G": 778, "H": 722, "I": 278, "J": 500, "K": 667, "L": 556, "M": 833,
      "N": 722, "O": 778, "P": 667, "Q": 778, "R": 722, "S": 667, "T": 611, "U": 722,
      "V": 667, "W": 944, "X": 667, "Y": 667, "Z": 611, ".": 278, ",": 278, ":": 278,
      ";": 278, "(": 333, ")": 333, "-": 333, "/": 278, "+": 584, "=": 584, ">": 584,
      "<": 584, '"': 355, "'": 191, "&": 667, "@": 1015, "~": 584, "_": 556, "!": 278,
      "?": 556, "%": 889, "→": 1000, "↔": 1000, "≈": 584, "|": 260, "*": 389, "#": 556}


def text_width(s, size):
    return sum(_W.get(ch, 556) for ch in s) * size / 1000.0


# ---------------------------------------------------------------- model
class Node:
    def __init__(self, text, side=None):
        self.text, self.side, self.children = text, side, []
        self.depth = 0

    @property
    def lines(self):
        return self.text.split("\n")


def parse_mm(path):
    def walk(el, depth):
        n = Node(el.get("TEXT", ""), el.get("POSITION"))
        n.depth = depth
        n.children = [walk(c, depth + 1) for c in el if c.tag == "node"]
        return n
    root_el = ET.parse(path).getroot().find("node")
    if root_el is None:
        sys.exit(f"{path}: no <node> found")
    return walk(root_el, 0)


def parse_outline(path):
    stack, root = [], None
    with open(path, encoding="utf-8") as f:
        for raw in f:
            if not raw.strip() or raw.lstrip().startswith("#"):
                continue
            indent = len(raw) - len(raw.lstrip(" "))
            level = indent // 2
            text = raw.strip().replace("\\n", "\n")
            side = None
            if level == 1 and text[:4] in ("[L] ", "[R] "):
                side = "left" if text[1] == "L" else "right"
                text = text[4:]
            node = Node(text, side)
            node.depth = level
            if level == 0:
                root, stack = node, [node]
                continue
            if root is None or level > len(stack):
                sys.exit(f"{path}: bad indentation at: {raw.rstrip()}")
            del stack[level:]
            stack[-1].children.append(node)
            stack.append(node)
    return root


def write_mm(root, path):
    def emit(n, out, pad):
        attrs = f'TEXT="{escape(n.text, {chr(34): "&quot;", chr(10): "&#xa;"})}"'
        if n.depth == 1 and n.side:
            attrs += f' POSITION="{n.side}"'
        if n.depth > 0:
            attrs += f' COLOR="{COLOR.get(n.depth, "#000000")}"'
        if not n.children:
            out.append(f"{pad}<node {attrs}/>")
            return
        out.append(f"{pad}<node {attrs}>")
        if n.depth <= 1:
            out.append(f'{pad}  <font NAME="SansSerif" SIZE="{SIZE[n.depth]}"/>')
        for c in n.children:
            emit(c, out, pad + "  ")
        out.append(f"{pad}</node>")
    out = ['<map version="1.0.1">',
           "<!-- Open with FreeMind or Freeplane. Render: python3 tools/mindmap.py render <this file> -->"]
    emit(root, out, "")
    out.append("</map>")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")


# ---------------------------------------------------------------- layout
def measure(n):
    size = SIZE.get(n.depth, SIZE[4])
    n.size = size
    n.line_h = size * 1.3
    n.w = max(text_width(line, size) for line in n.lines) + 4
    n.h = n.line_h * len(n.lines) + 4
    for c in n.children:
        measure(c)
    kids = sum(c.block for c in n.children) + VGAP * max(0, len(n.children) - 1)
    n.block = max(n.h, kids)


def place(n, x_edge, top, side):
    """x_edge: where the node's connecting edge meets it (left end on the right side)."""
    n.side = side
    n.cy = top + n.block / 2
    n.uy = n.cy + n.h / 2                       # underline y
    n.x0, n.x1 = (x_edge, x_edge + n.w) if side == "right" else (x_edge - n.w, x_edge)
    kids = sum(c.block for c in n.children) + VGAP * max(0, len(n.children) - 1)
    y = top + (n.block - kids) / 2
    for c in n.children:
        gap = HGAP.get(c.depth, HGAP[4])
        place(c, n.x1 + gap if side == "right" else n.x0 - gap, y, side)
        y += c.block + VGAP


def layout(root):
    measure(root)
    right = [c for c in root.children if c.side == "right"]
    left = [c for c in root.children if c.side == "left"]
    for c in root.children:                     # balance unassigned branches
        if c.side not in ("left", "right"):
            (right if sum(b.block for b in right) <= sum(b.block for b in left) else left).append(c)
    root.rx, root.ry = root.w / 2 + 16, root.h / 2 + 9
    root.cy, root.x0, root.x1 = 0.0, -root.rx, root.rx
    for side, branches, edge in (("right", right, root.rx + HGAP[1]),
                                 ("left", left, -root.rx - HGAP[1])):
        total = sum(b.block for b in branches) + VGAP * 2 * max(0, len(branches) - 1)
        y = -total / 2
        for b in branches:
            place(b, edge, y, side)
            y += b.block + VGAP * 2
    root.sides = (right, left)


# ---------------------------------------------------------------- svg
def walk_all(n):
    yield n
    for c in n.children:
        yield from walk_all(c)


def render_svg(root):
    layout(root)
    nodes = list(walk_all(root))
    rest = nodes[1:]
    minx = min(n.x0 for n in nodes) - MARGIN
    maxx = max(n.x1 for n in nodes) + MARGIN
    miny = min([n.uy - n.h for n in rest] + [-root.ry]) - MARGIN
    maxy = max([n.uy + 2 for n in rest] + [root.ry]) + MARGIN
    W, H = int(maxx - minx + 1), int(maxy - miny + 1)
    tx, ty = -minx, -miny
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" '
           f'viewBox="0 0 {W} {H}" font-family="{FONT}">',
           f'<rect width="{W}" height="{H}" fill="#ffffff"/>',
           f'<g transform="translate({tx:.1f},{ty:.1f})">']

    def edge(p, c):
        if p.depth == 0:
            sx = root.rx * (1 if c.side == "right" else -1)
            sy = 0.0
        else:
            sx = p.x1 if c.side == "right" else p.x0
            sy = p.uy
        ex = c.x0 if c.side == "right" else c.x1
        ey = c.uy
        mx = (sx + ex) / 2
        out.append(f'<path d="M{sx:.1f},{sy:.1f} C{mx:.1f},{sy:.1f} {mx:.1f},{ey:.1f} {ex:.1f},{ey:.1f}" '
                   f'fill="none" stroke="{EDGE_COLOR}" stroke-width="{EDGE_W.get(c.depth, 0.8)}"/>')

    for n in nodes:
        for c in n.children:
            edge(n, c)
    for n in nodes:
        color = COLOR.get(n.depth, COLOR[4])
        if n.depth == 0:
            out.append(f'<ellipse cx="0" cy="0" rx="{root.rx:.1f}" ry="{root.ry:.1f}" '
                       f'fill="#ffffff" stroke="{EDGE_COLOR}" stroke-width="1.4"/>')
            first = -(len(n.lines) - 1) * n.line_h / 2
            for i, line in enumerate(n.lines):
                out.append(f'<text x="0" y="{first + i * n.line_h + n.size * 0.35:.1f}" '
                           f'font-size="{n.size}" text-anchor="middle" fill="{color}">{escape(line)}</text>')
            continue
        out.append(f'<line x1="{n.x0:.1f}" y1="{n.uy:.1f}" x2="{n.x1:.1f}" y2="{n.uy:.1f}" '
                   f'stroke="{EDGE_COLOR}" stroke-width="{EDGE_W.get(n.depth, 0.8)}"/>')
        anchor, x = ("start", n.x0 + 2) if n.side == "right" else ("end", n.x1 - 2)
        last_base = n.uy - n.size * 0.32
        for i, line in enumerate(n.lines):
            y = last_base - (len(n.lines) - 1 - i) * n.line_h
            out.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{n.size}" text-anchor="{anchor}" '
                       f'fill="{color}">{escape(line)}</text>')
    out.append("</g></svg>")
    return "\n".join(out) + "\n", W, H


def render_png(svg_path, png_path, W, H, scale):
    if not os.path.exists(CHROME):
        chrome = shutil.which("google-chrome") or shutil.which("chromium")
    else:
        chrome = CHROME
    if not chrome:
        print("Chrome not found; skipped PNG (open the SVG and export it instead).")
        return
    subprocess.run([chrome, "--headless=new", "--disable-gpu", "--hide-scrollbars",
                    f"--force-device-scale-factor={scale}", f"--window-size={W},{H}",
                    f"--screenshot={os.path.abspath(png_path)}",
                    "file://" + os.path.abspath(svg_path)],
                   check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def render_md(root):
    out = [f"# {root.text.replace(chr(10), ' ')}", ""]

    def emit(n, level):
        out.append("  " * level + "- " + n.text.replace("\n", " "))
        for c in n.children:
            emit(c, level + 1)
    for b in root.children:
        out.append(f"## {b.text}")
        out.append("")
        for c in b.children:
            emit(c, 0)
        out.append("")
    return "\n".join(out)


# ---------------------------------------------------------------- cli
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    imp = sub.add_parser("import", help="outline .txt -> FreeMind .mm")
    imp.add_argument("outline")
    imp.add_argument("-o", "--output", required=True)
    ren = sub.add_parser("render", help="FreeMind .mm -> .svg/.png/.md next to it")
    ren.add_argument("mm")
    ren.add_argument("--scale", type=float, default=2, help="PNG pixel density (default 2)")
    ren.add_argument("--no-png", action="store_true")
    args = ap.parse_args()

    if args.cmd == "import":
        write_mm(parse_outline(args.outline), args.output)
        print("wrote", args.output)
        return
    root = parse_mm(args.mm)
    base = os.path.splitext(args.mm)[0]
    svg, W, H = render_svg(root)
    with open(base + ".svg", "w", encoding="utf-8") as f:
        f.write(svg)
    with open(base + ".md", "w", encoding="utf-8") as f:
        f.write(render_md(root))
    print(f"wrote {base}.svg ({W}x{H}) and {base}.md")
    if not args.no_png:
        render_png(base + ".svg", base + ".png", W, H, args.scale)
        if os.path.exists(base + ".png"):
            print(f"wrote {base}.png")


if __name__ == "__main__":
    main()
