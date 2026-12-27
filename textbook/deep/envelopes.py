"""Figure 8.1. Both renderings use the same data and drawing commands."""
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


def svg():
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" role="img">',
        '<title>Binomial coefficient maxima approach log(1 + exp(-t))</title>',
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

    drawing(line, label)
    return "\n".join(parts + ["</svg>", ""])


def pdf(path):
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

    drawing(line, label)
    c.save()


if __name__ == "__main__":
    (HERE/"Coefficient-envelopes.svg").write_bytes(svg().encode("utf8"))
