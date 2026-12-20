"""Exact small examples for the BSD Gram-matrix note. Python 3.9+, no packages."""

from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial, prod


def dot(x, y):
    return sum(u * v for u, v in zip(x, y))


def determinant(a):
    """Cofactor expansion is adequate for the matrices of size at most four."""
    if not a:
        return 1
    return sum(
        (-1)**j * x * determinant([row[:j] + row[j+1:] for row in a[1:]])
        for j, x in enumerate(a[0]) if x
    )


def psd(a):
    """A real symmetric matrix is PSD iff all principal minors are nonnegative."""
    for k in range(1, len(a) + 1):
        for rows in combinations(range(len(a)), k):
            if determinant([[a[i][j] for j in rows] for i in rows]) < 0:
                return False
    return True


def shifted(a, scale, shift):
    return [[scale * x + shift * (i == j) for j, x in enumerate(row)]
            for i, row in enumerate(a)]


def verify(name, rows, scale, sharp):
    # Draw independently with replacement. The actual vectors are sqrt(scale)
    # times these integer rows. All Gram entries are therefore rational.
    n, d = len(rows), len(rows[0])
    h = [scale * dot(v, v) for v in rows]
    r, b = sum(h) / n, sum(x*x for x in h) / n
    assert r > 0
    for i, j in product(range(d), repeat=2):
        entry = scale * sum(v[i]*v[j] for v in rows) / n
        assert entry == (r/d if i == j else 0)  # uncentered second moment
    print(f"{name}   d={d}, r={r}, b={b}")
    for k in range(1, d + 1):
        c = Q(factorial(k) * comb(d, k), d**k)
        mu, bound = c*r**k, c*(r*r/b)**k
        lo, hi = r*(d-k+1)/(4*d*k), 4*k*b/r
        total = hits = good = 0
        first = second = mixed = weighted = Q(0)
        # Simultaneous permutation of rows and columns preserves each test.
        for ix in combinations_with_replacement(range(n), k):
            mult = factorial(k) // prod(factorial(ix.count(i)) for i in set(ix))
            total += mult
            g = [[scale*dot(rows[i], rows[j]) for j in ix] for i in ix]
            det = determinant(g)
            assert 0 <= det <= prod(h[i] for i in ix)
            first += mult*det
            second += mult*det**2
            mixed += mult*det*sum(h[i] for i in ix)
            weighted += mult*det*prod(1 + h[i] for i in ix)
            if det > 0:
                hits += mult
                if psd(shifted(g, 1, -lo)) and psd(shifted(g, -1, hi)):
                    good += mult
        assert total == n**k
        assert first == total*mu
        assert second <= total*c*b**k
        assert weighted <= total*c*(r+b)**k  # Lemma 2 with f(x) = 1 + x
        assert mixed == total*mu*k*b/r
        assert Q(hits, total) >= bound
        assert Q(good, total) >= bound/4
        if sharp:
            assert second == total*c*b**k and Q(hits, total) == bound
        elif k == d:
            assert Q(hits, total) > bound
        print(f"  k={k}  E(det)={first/total}  P(full)={Q(hits,total)}"
              f"  lower={bound}  P(interval)={Q(good,total)}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to keep assertions enabled.")
    axes = [tuple(int(i == j) for j in range(4)) for i in range(4)]
    verify("Coordinate axes", axes, Q(1), True)
    verify("Half zero", [(0,)*4]*4 + axes, Q(2), True)
    # One representative of each antipodal pair of cube vertices.
    verify("Cube", [(1,) + v for v in product((-1, 1), repeat=3)], Q(1, 4), False)
    verify("Unequal lengths", [(2, 0)] + [(0, 1)]*4, Q(5, 8), False)
    print("All exact checks passed.")
