"""Exact finite experiments for Chapters 50-67. Python 3.10+, no dependencies."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import ceil, comb
from pathlib import Path
import re


def require(ok, detail):
    if not ok:
        raise AssertionError(detail)


def mixtures():
    weights, lengths = (F(1, 3), F(2, 3)), (F(1, 100), F(1, 2))
    c = [p / length for p, length in zip(weights, lengths)]
    f = 1 / sum(c)
    require(f == F(3, 104), "volume")
    require([v * f for v in c] == [F(25, 26), F(1, 26)], "before slicing")
    require([v * l for v, l in zip(c, lengths)] == list(weights), "after slicing")
    game = ((0, 12), (6, 0))
    require([sum(w * v for w, v in zip(weights, col)) for col in zip(*game)]
            == [4, 4], "primal game")
    require([sum(w * v for w, v in zip(reversed(weights), row)) for row in game]
            == [4, 4], "dual game")
    count = 0
    Q = 17
    for n in range(1, 14):
        for a in range(n + 1):
            for b in range(n + 1 - a):
                q = [F(x, n) for x in (a, b, n - a - b)]
                units = [ceil(Q * x / 2) for x in q]
                require(sum(units) <= Q, ("reserve", q))
                units[-1] += Q - sum(units)
                rho = [(F(u, Q) + F(1, 3)) / 2 for u in units]
                require(sum(rho) == 1 and all(x <= 4*y for x, y in zip(q, rho)),
                        ("domination", q))
                count += 1
    print("Quantized distributions", count)


def cells(t):
    return [[t[i][j] - t[i + 1][j] - t[i][j + 1] + t[i + 1][j + 1]
             for j in range(len(t[0]) - 1)] for i in range(len(t) - 1)]


def flags():
    def tail(n, p):
        return [[F(sum(x >= i and y >= j for x, y in p), n)
                 for j in range(4)] for i in range(4)]

    def mix(a, b):
        return [[(x + 2*y) / 3 for x, y in zip(u, v)] for u, v in zip(a, b)]

    tables = []
    for perm in product(range(3), repeat=3):
        t = tail(3, list(enumerate(perm)))
        expected = [[F(int(perm[i] == j), 3) for j in range(3)] for i in range(3)]
        require(cells(t) == expected, ("joint recovery", perm))
        tables.append(t)
    for t, u in product(tables, repeat=2):
        require(cells(mix(t, u)) == mix(cells(t), cells(u)), "mixing")
    left, right, cycle = (1, 0, 0), (0, 0, 1), (1, 2, 0)
    require(sum(left[i]*right[cycle.index(i)] for i in range(3)) == 1, "inverse")
    require(sum(left[i]*right[cycle[i]] for i in range(3)) == 0, "orientation")
    print("Pairs of joint laws", len(tables)**2)


def paths(J, k, edge):
    """Exhaustive, no envelope, recurrence or minimization used here."""
    for first in range(k + 1):
        for steps in product((0, 1), repeat=J-1):
            xs = [first]
            for step in steps:
                xs.append(xs[-1] + step)
            if xs[-1] <= k and all(not edge or i+k <= J+x for i, x in enumerate(xs)):
                yield tuple(xs)


def repair(l, k, edge):
    J = len(l)
    floor = [max(0, j+k-J) if edge else 0 for j in range(J)]
    envelope = [min(l[i]+j-i for i in range(j+1)) for j in range(J)]
    A = max(l[j]-envelope[j] for j in range(J))
    E = max([0] + [b-x for b, x in zip(floor, l)])
    radius = max((A+1)//2, E)
    fit = tuple(max(b, min(k, m+radius)) for b, m in zip(floor, envelope))
    return radius, fit


def total_cost(l, k, edge):
    row = [abs(l[0]-z) for z in range(k+1)]
    for x in l[1:]:
        row = [abs(x-z) + min(row[z], row[max(0, z-1)]) for z in range(k+1)]
    floor = max(0, k-1) if edge else 0
    return min(row[floor:])


def optimize():
    count = 0
    for J in range(1, 7):
        for k in range(1, min(J, 5)+1):
            for edge in (False, True):
                legal = list(paths(J, k, edge))
                for l in combinations_with_replacement(range(k+1), J):
                    radius, fit = repair(l, k, edge)
                    errors = [[abs(u-v) for u, v in zip(x, l)] for x in legal]
                    require(fit in legal and max(abs(u-v) for u, v in zip(l, fit))
                            == min(map(max, errors)) == radius, ("radius", l, k, edge))
                    require(min(map(sum, errors)) == total_cost(l, k, edge),
                            ("total", l, k, edge))
                    for q in (1, 2, k+1):
                        rounded = [min(k, ((x+q-1)//q)*q) for x in fit]
                        require(all(x <= z < x+q for x, z in zip(fit, rounded)),
                                ("rounding", fit, q))
                        require(len(set(rounded)) <= 1+(k+q-1)//q, "block count")
                        for i, x in enumerate(rounded):
                            require(not edge or i+k <= J+x, "rounded edge")
                            require(all(rounded[j]-x <= j-i+q for j in range(i, J)),
                                    "rounded ramp")
                    count += 1
    print("Threshold tables compared to exhaustive search", count)


def pascal():
    count = 0
    for n in range(17):
        for j in range(19):
            for a in (F(0), F(1), F(-2), F(2, 3), F(-5, 7)):
                col = [comb(i, j)*a**i for i in range(n+1)]
                while len(col) > 1:
                    col = [b-c for c, b in zip(col, col[1:])]
                expected = 0 if n < j else comb(n, j)*a**j*(a-1)**(n-j)
                require(col[0] == expected, ("Pascal", n, j, a))
                count += 1
    print("Exact forward differences", count)


def rank(columns, p):
    """Independent column elimination over the prime field."""
    pivots = {}
    for v in columns:
        v = [x % p for x in v]
        for i in range(len(v)):
            val = v[i]
            if not val:
                continue
            if i not in pivots:
                pivots[i] = [x*pow(val, -1, p) % p for x in v]
                break
            v = [(x-val*y) % p for x, y in zip(v, pivots[i])]
    return len(pivots)


def graph_gain(l, k, r, p, m):
    """Two copies of F_p[y]/y^k glued modulo y^m. Use the original matrix."""
    J = len(l)
    def columns():
        for j, order in enumerate(l):
            for d in range(order, k):
                for sign, slope in ((1, 0), (-1, 1)):
                    yield [sign*comb(i, j)*comb(i, u-d)*slope**(u-d) if u >= d else 0
                           for i in range((r+1)*J) for u in range(m)]
    before = sum(max(m-x, 0) for x in l)
    return before, rank(columns(), p)


def enumerate_pairs(l, r):
    """Independent enumeration in F3[y]/y^2. Evaluate every input, no rank routine."""
    def branch(u):
        return [(a, b) for a, b in product(range(3), repeat=2)
                if (u == 0 or a == 0) and (u < 2 or b == 0)]
    options = [branch(u) for u in l]
    images = set()
    for a, b in product(product(*options), repeat=2):
        result = []
        for i in range((r+1)*len(l)):
            plus0 = sum(comb(i, j)*v[0] for j, v in enumerate(a))
            plus1 = sum(comb(i, j)*v[1] for j, v in enumerate(a))
            minus0 = sum(comb(i, j)*v[0] for j, v in enumerate(b))
            minus1 = sum(comb(i, j)*v[1] for j, v in enumerate(b))
            result.append(((plus0-minus0) % 3, (plus1-minus1-i*minus0) % 3))
        images.add(tuple(result))
    return len(images)


def local():
    for l, r, expected in [((0, 1), 2, (3, 3)), ((0, 2), 0, (2, 3)),
                           ((0, 0), 1, (4, 5)), ((0, 0), 0, (4, 4))]:
        require(graph_gain(l, 2, r, 3, 2) == expected, ("worked example", l, r))
        require(enumerate_pairs(l, r) == 3**expected[1], ("enumeration", l, r))
    count = exact = increased = 0
    for k in range(1, 4):
        for J in range(k, 5):
            for l in combinations_with_replacement(range(k+1), J):
                for r in range(3):
                    radius, _ = repair(l, k, r > 0)
                    optimum = total_cost(l, k, r > 0)
                    for p, m in product((2, 3, 5), range(1, k+1)):
                        a, b = graph_gain(l, k, r, p, m)
                        require(0 <= b-a <= 2*optimum, ("gain", l, k, r, p, m, a, b))
                        if radius == 0:
                            require(a == b, ("exact threshold", l, k, r, p, m))
                            exact += 1
                        increased += int(b > a)
                        count += 1
    print("Two-branch ranks", count, "exact profiles", exact, "strict increases", increased)


def windows():
    # In a line of slope p^s, a bar of length h sees min(h,s) excess.
    # Enlarging the second lattice by p^-g increases the relative slope by g.
    for p, s, g, h in product((2, 3), range(4), range(4), range(1, 5)):
        def excess(v, w):
            n = p**w
            size = sum((x*p**v) % n == 0 for x in range(n))
            require(size == p**min(v, w), "intersection enumeration")
            return min(v, w)
        old = excess(s, h)
        new = excess(s+g, h)
        require(-g <= excess(s, h+g)-new, "forward window")
        require(g <= excess(s+g, h+g)-old, "reverse window")
    print("Mixed window comparisons", 2*4*4*4)


def exam():
    final = [F(2, 5), F(3, 5)]
    v, l = [1, 2], [F(1, 20), F(1, 2)]
    volume = sum(p*a/b for p, a, b in zip(final, v, l))
    require(volume == F(52, 5), "exercise 1 volume")
    retained = [p*b/a for p, a, b in zip(final, v, l)]
    require(10*retained[1]/sum(retained) == F(150, 17), "exercise 1 error")
    u, v = "ABC", "BAA"
    require([sum(u[i] == v[(i-d)%3] for i in range(3))
             for d in (1, -1)] == [2, 1], "exercise 3")
    r = (0, 0, 4, 4, 4, 4)
    require(repair(r, 4, True)[0] == 2 and total_cost(r, 4, True) == 4, "exercise 7")
    require([graph_gain((0,0,0), 2, 1, p, 2) for p in (3,5)]
            == [(6,6), (6,7)], "exercise 9")
    print("Independent examination examples checked.")


def sources():
    root = Path(__file__).resolve().parent
    seen = set()
    for path in root.glob("*.md"):
        lines = path.read_text(encoding="utf8").splitlines()
        match = re.fullmatch(r"# (\d+)\. (.+)", lines[0])
        if not match or not 50 <= int(match[1]) <= 67:
            continue
        n = int(match[1])
        require(sum("# " + str(n) + ". " in line for line in lines) == 1,
                ("repeated heading", n))
        require(n not in seen, ("duplicate", n))
        seen.add(n)
        headings = [line.split()[1] for line in lines if line.startswith("## ")]
        require(headings and headings == [f"{n}.{j+1}" for j in range(len(headings))],
                ("headings", n))
        require(sum(line.startswith("\x60\x60\x60") for line in lines) % 2 == 0, path.name)
        for a, b in re.findall(r"main\.tex#L(\d+)-L(\d+)", "\n".join(lines)):
            require(1 <= int(a) <= int(b) <= 51044, ("source", n))
    require(seen == set(range(50, 68)), "interval chapters")
    for name in ("Intervals", "IntervalsKey"):
        body = (root.parent/"trials"/(name+".md")).read_text(encoding="utf8")
        points = re.findall(r"^## (\d+)\. .* \((\d+) marks\)$", body, re.M)
        require([int(i) for i, _ in points] == list(range(1, 11)), (name, points))
        require(sum(int(m) for _, m in points) == 80, name)
    print("Interval chapters and examination checked.")


if __name__ == "__main__":
    mixtures()
    flags()
    optimize()
    pascal()
    local()
    windows()
    exam()
    sources()
