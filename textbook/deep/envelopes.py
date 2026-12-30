"""Figures 8.1 and 64.1. Both renderings use the same data and drawing commands."""
from math import comb, exp, log, log1p
from pathlib import Path
from xml.sax.saxutils import escape

HERE = Path(__file__).resolve().parent
WIDTH, HEIGHT = 680, 300
INK = "#18364c"
MUTED = "#465f72"


def value(n, t):
    if n is None:
        return log1p(exp(-t))
    return max(log(comb(n, k))-k*t for k in range(n+1))/n


def drawing(line, label):
    x = lambda t: 48 + (t+2)*150
    y = lambda v: 250 - 91*v
    for v in (0, 0.5, 1, 1.5, 2):
        line([(x(-2), y(v)), (x(2), y(v))], "#d6e1e5", 0.8)
        label(37, y(v)+4, f"{v:g}", MUTED, 12, "end")
    for i in range(-2, 3):
        line([(x(i), y(0)), (x(i), y(2.23))], "#d6e1e5", 0.7)
        label(x(i), 268, str(i), MUTED, 12, "middle")
    label(x(0), 290, "Weight t", INK, 14, "middle")
    label(48, 24, "Value per copy", INK, 14, "start")
    for n, col, pos, name, style in (
        (1, "#aa4d16", 204, "n = 1", (6, 3)),
        (4, "#8c5888", 308, "n = 4", (1, 3)),
        (16, "#067c71", 412, "n = 16", ()),
        (None, INK, 531, "Limit", ()),
    ):
        line([(pos, 19), (pos+27, 19)], col, 2.4, style)
        label(pos+34, 24, name, col, 14, "start")
        ts = [-2 + i/100 for i in range(401)]
        # Include every switch of the maximizing branch on the plotted interval.
        if n:
            ts += [t for k in range(n)
                   if -2 < (t := log((n-k)/(k+1))) < 2]
        line([(x(t), y(value(n, t))) for t in sorted(set(ts))],
             col, 2.1 if n is None else 1.9, style)


THRESHOLD_TITLE = "Two optimal repairs of thresholds 0, 5, 5, 5, 5"


def thresholds(line, label):
    """The three paths in Section 64.5, with absolute deviations drawn vertically."""
    teal, rust, grid = "#006c62", "#ad4b18", "#d9e2e8"
    target = [0, 5, 5, 5, 5]
    for origin, heading, repaired in (
        (0, "Minimize the largest change", [2, 3, 4, 5, 5]),
        (344, "Minimize the total change", [4, 5, 5, 5, 5]),
    ):
        x = lambda i: origin + 42 + 63*i
        y = lambda t: 208 - 29*t
        label(origin+168, 22, heading, INK, 17, "middle")
        for j in range(6):
            line([(x(0), y(j)), (x(4), y(j))], grid, 1)
            label(x(0)-15, y(j)+5, str(j), MUTED, 13, "middle")
        for i, (a, b) in enumerate(zip(target, repaired)):
            if a != b:
                line([(x(i), y(a)), (x(i), y(b))], "#c7a17d", 2, (2, 5))
            label(x(i), y(0)+19, str(i), MUTED, 13, "middle")
        line([(x(i), y(t)) for i, t in enumerate(target)], rust, 3, (6, 5))
        line([(x(i), y(t)) for i, t in enumerate(repaired)], teal, 2.5)
        for i, t in enumerate(target):
            line([(x(i)-3, y(t)), (x(i)+3, y(t))], rust, 7)
        for i, t in enumerate(repaired):
            line([(x(i)-1, y(t)), (x(i)+1, y(t))], teal, 5)
        errors = [abs(a-b) for a, b in zip(target, repaired)]
        label(origin+168, 254, f"Maximum {max(errors)}     Total {sum(errors)}", INK, 16, "middle")
    line([(340, 8), (340, 256)], grid, 1)
    for pos, col, text, style in ((46, rust, "Original", (6, 5)),
                                  (185, teal, "Repaired", ())):
        line([(pos, 283), (pos+34, 283)], col, 2.6, style)
        label(pos+43, 288, text, col, 15, "start")
    label(641, 288, "Horizontal index, vertical order", MUTED, 14, "end")


def svg(draw=drawing, title="Binomial coefficient maxima approach log(1 + exp(-t))"):
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" role="img">',
        f'<title>{escape(title)}</title>',
        '<rect width="680" height="300" fill="white"/>'
    ]

    def line(points, col, size, dash=()):
        xy = " ".join(f"{a:.2f},{b:.2f}" for a, b in points)
        style = ' stroke-dasharray="%d %d"' % dash if dash else ""
        parts.append(f'<polyline points="{xy}" stroke="{col}" fill="none" '
                     f'stroke-width="{size}" stroke-linejoin="round" '
                     f'stroke-linecap="round"{style}/>')

    def label(x, y, s, col, size, anchor):
        parts.append(f'<text x="{x}" y="{y}" fill="{col}" text-anchor="{anchor}" '
                     f'font-size="{size}" font-family="Arial,sans-serif">{escape(s)}</text>')

    draw(line, label)
    return "\n".join(parts + ["</svg>", ""])


def pdf(path, draw=drawing):
    from reportlab.pdfgen.canvas import Canvas
    from reportlab.lib.colors import HexColor
    c = Canvas(str(path), pagesize=(WIDTH, HEIGHT), invariant=1)
    c.setLineCap(1)
    c.setLineJoin(1)

    def line(points, col, size, dash=()):
        c.setStrokeColor(HexColor(col))
        c.setDash(list(dash))
        c.setLineWidth(size)
        p = c.beginPath()
        p.moveTo(points[0][0], HEIGHT-points[0][1])
        for x, y in points[1:]:
            p.lineTo(x, HEIGHT-y)
        c.drawPath(p)

    def label(x, y, s, col, size, anchor):
        c.setFont("Helvetica", size)
        c.setFillColor(HexColor(col))
        {"middle": c.drawCentredString, "start": c.drawString,
         "end": c.drawRightString}[anchor](x, HEIGHT-y, s)

    draw(line, label)
    c.save()


if __name__ == "__main__":
    (HERE/"Coefficient-envelopes.svg").write_bytes(svg().encode("utf8"))
    (HERE/"Thresholds.svg").write_bytes(svg(thresholds, THRESHOLD_TITLE).encode("utf8"))
