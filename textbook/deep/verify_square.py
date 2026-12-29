"""Exact finite tests for Chapters 34–48. Run with Python 3.10+."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from pathlib import Path
import re


def require(test, where):
    if not test:
        raise AssertionError(where)


# Binary coefficient vectors for polynomials over the field of two elements.
def times(f, g):
    total = 0
    while g:
        if g & 1:
            total ^= f
        f <<= 1
        g >>= 1
    return total


def rem(f, g):
    while f and f.bit_length() >= g.bit_length():
        f ^= g << (f.bit_length() - g.bit_length())
    return f


def power(f, n):
    v = 1
    for _ in range(n):
        v = times(v, f)
    return v


def relations(columns):
    """Eliminate the images, retaining the corresponding source vectors."""
    pivots = {}
    for j, c in enumerate(columns):
        x = 1 << j
        while c and c.bit_length() in pivots:
            d, y = pivots[c.bit_length()]
            c, x = c ^ d, x ^ y
        if c:
            pivots[c.bit_length()] = c, x
        else:
            yield x


def rank(columns):
    columns = list(columns)
    return len(columns) - len(list(relations(columns)))


def space(w, test=1):
    # A divides f. C divides f+g. D divides g. Optional test divides both.
    A, C, D = 0b111, 0b1011, 0b1101
    mu = test.bit_length() - 1
    def residue(f, g):
        return (rem(f, A) | (rem(f ^ g, C) << 2) | (rem(g, D) << 5)
                | (rem(f, test) << 8) | (rem(g, test) << (8+mu)))
    cols = [residue(1 << i, 0) for i in range(w)] + [residue(0, 1 << i) for i in range(w)]
    return [(r % (1 << w), r >> w) for r in relations(cols)]


def place(w, width, start, vectors):
    z = (power(0b11, width-w-start) << start)
    return [times(f, z) | (times(g, z) << width) for f, g in vectors]


def polynomial_tapes():
    checks = 0
    test = 0b10011  # x^4+x+1
    mu = test.bit_length() - 1
    b = [space(w) for w in range(41)]
    b0 = [space(w, test) for w in range(41)]
    for w in range(41):
        require(len(b[w]) == 2*max(0, w-4), ("dimension", w))
        require(len(space(w, 7)) == 2*max(0, w-5), ("common factor", w))
        expected = [(times(test, f), times(test, g)) for f, g in b[max(0, w-mu)]]
        require(len(expected) == len(b0[w]), ("kernel length", w))
        together = expected + b0[w]
        require(rank(f | (g << w) for f, g in together) == len(expected), ("kernel", w))
        checks += 1
    require(any(len(space(w, 7)) != len(b[max(0, w-2)]) for w in range(15)),
            "common factor must break translation")
    print("First thirteen dimensions", [len(x) for x in b[:13]])
    for W in (16, 21, 27):
        require(rank(power(3, W-i-1) << i for i in range(W)) == W, ("coordinates", W))
        for spaces, start in ((b, 1), (b0, mu+1)):
            for w in range(start, W+1):
                columns = [v for j in range(W-w+1) for v in place(w, W, j, spaces[w])]
                gain = len(spaces[w])-len(spaces[w-1])
                expected = len(spaces[w]) + (W-w)*gain
                require(rank(columns) == expected, ("overlap", W, w))
                checks += 1
    print("Polynomial kernel and overlap tests", checks)


def profiles():
    cases = 0
    for rank_ in range(8):
        for ds in combinations_with_replacement(range(9), rank_):
            values = [sum(max(0, s-d) for d in ds) for s in range(10)]
            slopes = [y-x for x, y in zip(values, values[1:])]
            recovered = [slopes[0]] + [y-x for x, y in zip(slopes, slopes[1:])]
            require(recovered == [ds.count(i) for i in range(9)], ("inverse", ds))
            for w in range(10):
                require(values[w] == max(w*j - sum(ds[:j]) for j in range(rank_+1)),
                        ("maximizer", ds, w))
            cases += 1
    require(all(max(0, w-8) == 0 for w in range(9)), "sharp endpoint")
    print("Delay multisets", cases)


def sums():
    count = 0
    for n in range(1, 8):
        for jumps in product(range(3), repeat=n):
            z = [0]
            for increase in jumps:
                z.append(z[-1]+increase)
            for d in (Q(1), Q(2, 5)):
                W = (n+1)*d+Q(1, 7)
                left = sum((W-d*i)*(z[i]-z[i-1]) for i in range(1, n+1))
                right = (W-d*n)*z[-1]+d*sum(z[1:])-d*z[-1]
                require(left == right, ("right endpoints", jumps, d))
                count += 1
    print("Mesh summations", count)


def repair(table, size):
    """Keep the largest whole blocks in each cell. Match residual row and column counts."""
    old = [list(row) for row in table]
    row_totals = [sum(row) for row in old]
    column_totals = [sum(col) for col in zip(*old)]
    require(all(n % size == 0 for n in row_totals+column_totals), "indivisible margin")
    out = [[v-v % size for v in row] for row in old]
    columns = [j for j, (want, col) in enumerate(zip(column_totals, zip(*out)))
               for _ in range((want-sum(col))//size)]
    offset = 0
    for row, want in zip(out, row_totals):
        n = (want-sum(row))//size
        for j in columns[offset:offset+n]:
            row[j] += size
        offset += n
    require(offset == len(columns), "column use")
    require([sum(row) for row in out] == row_totals, "row counts")
    require([sum(col) for col in zip(*out)] == column_totals, "column counts")
    require(all(v % size == 0 for row in out for v in row), "cells")
    require(all(b >= a-a % size for x, y in zip(old, out) for a, b in zip(x, y)),
            "retained entries")
    return out


def balances():
    count = 0
    for block in (2, 3, 4):
        rows = [row for row in product(range(7), repeat=3) if sum(row) % block == 0]
        for row in rows:
            for other in rows:
                if all((a+b) % block == 0 for a, b in zip(row, other)):
                    repair([row, other], block)
                    count += 1
    require(repair([[5, 2, 1], [3, 2, 3]], 4) == [[8, 0, 0], [0, 4, 4]],
            "lexicographic example")
    for j in range(10):
        table = [[0]*2 for _ in range(2)]
        for y, *bits in product(range(2), repeat=j+1):
            table[y][y ^ int(all(bits))] += 1
        require(table == [[2**j-1, 1], [1, 2**j-1]], ("gate law", j))
    print("Integral row and column repairs", count, "and 10 flip tables")



def examination():
    delays = [0, 2, 2, 4, 5, 5]
    require([sum(max(w-d, 0) for d in delays) for w in range(7)]
            == [0, 1, 2, 5, 8, 12, 18], "exam observations")
    xs, ys = [0, 2, 2, 2, 2, 4], [1, 1, 1, 3, 3, 3]
    require([sum(max(w-d, 0) for d in xs)-sum(max(w-d, 0) for d in ys)
             for w in range(7)] == [0, 1, -1, 1, 0, 0, 0], "sharp example")
    require(xs.count(2)-ys.count(2) == 4, "sharp error")
    count = 0
    for n in range(1, 6):
        for widths in product((1, 3), repeat=n):
            R, W, h = sum(widths), sum(widths)+5, max(widths)
            for jumps in product((0, 1, 3), repeat=n):
                s, z, area, lhs = 0, 0, 0, 0
                for d, step in zip(widths, jumps):
                    s += d
                    z += step
                    area += d*z
                    lhs += (W-s)*step
                require(area == lhs-(W-R)*z+sum(d*t for d, t in zip(widths, jumps)),
                        "uneven area identity")
                require(area <= lhs-(W-R)*z+h*z, "uneven area inequality")
                count += 1
    # Independent complete enumeration of solutions to Question 7 for small widths.
    for w in range(8):
        solutions = [(a, b) for a, b in product(range(1 << w), repeat=2)
                     if not rem(a, 4) and not rem(a ^ b, 15)]
        require(len(solutions) == 2**(max(0, w-2)+max(0, w-3)), ("exam count", w))
        for test, dim in [(7, max(0, w-4)+max(0, w-5)),
                          (4, max(0, w-2)+max(0, w-5))]:
            outputs = [(rem(a, test), rem(b, test)) for a, b in solutions]
            require(outputs.count((0, 0)) == 2**dim, ("exam kernel", test, w))
            require((len(set(outputs)) == 16) == (test == 7 and w >= 5),
                    ("exam image", test, w))
    print("Uneven meshes", count, "and exam polynomial pairs through width 7")


def sources():
    root = Path(__file__).resolve().parent
    files = list(root.glob("*.md"))
    names = {}
    for f in files:
        lines = f.read_text(encoding="utf8").splitlines()
        match = re.fullmatch(r"# (\d+)\. (.+)", lines[0])
        if not match or not (34 <= int(match[1]) <= 49):
            continue
        n = int(match[1])
        require(n not in names, ("duplicate chapter", n))
        names[n] = f.name
        sections = [line.split()[1] for line in lines if line.startswith("## ")]
        require(sections and sections == [f"{n}.{i+1}" for i in range(len(sections))],
                ("section sequence", n))
        require(sum(line.startswith("\x60\x60\x60") for line in lines) % 2 == 0,
                ("fences", n))
        for a, b in re.findall(r"main\.tex#L(\d+)-L(\d+)", "\n".join(lines)):
            require(1 <= int(a) <= int(b), ("citation interval", f.name))
    require(set(names) == set(range(34, 50)), "square chapters")
    print("Numbered chapters and sections", len(names))


if __name__ == "__main__":
    polynomial_tapes()
    profiles()
    sums()
    balances()
    examination()
    sources()
