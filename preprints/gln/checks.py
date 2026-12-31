"""Exact finite checks for Chapters 1, 3, 4 and 5. Python 3.10+, no packages."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement, permutations, product
from math import prod


def tube():
    # Intersect the allowed intervals for t in (M*t, t), including M = 0.
    count = 0
    for m, x, y in product(range(13), range(-4, 5), range(-4, 5)):
        distance = Q(abs(x - m*y), m+1)
        for eps in {distance, distance/2, distance + Q(1, 27)}:
            if m == 0:
                feasible = abs(x) <= eps
            else:
                feasible = max(y-eps, (x-eps)/m) <= min(y+eps, (x+eps)/m)
            assert feasible == (distance <= eps)
            if feasible and (m+1)*eps < 1:
                assert x == m*y
            count += 1
    return count


def fourth():
    # Exhaust the sign assignments rather than expanding the fourth power.
    count = 0
    for n in range(6):
        for xs in product(range(-2, 3), repeat=n):
            total = sum(sum(x*s for x, s in zip(xs, signs))**4
                        for signs in product((-1, 1), repeat=n))
            squares = sum(x*x for x in xs)
            assert total == 2**n * (3*squares**2 - 2*sum(x**4 for x in xs))
            count += 1
    return count


def profiles():
    count = 0
    for a, b in product(product(range(3), repeat=3), repeat=2):
        joint = sum(map(max, a, b))
        gap = sum(abs(x-y) for x, y in zip(a, b))
        for w in range(14):
            observation = max(w-sum(a), 0) + max(w-sum(b), 0) - 2*max(w-joint, 0)
            assert 0 <= observation <= gap
            if w >= joint:
                assert observation == gap
            count += 1
    return count


def ranges(m):
    return [(i, j) for i in range(1, m+1) for j in range(i, m+1)]


def ranks(bars, m):
    return Counter({(i, j): sum(a <= i and j <= b for a, b in bars)
                    for i, j in ranges(m)})


def recover(r, m):
    out = []
    for i, j in ranges(m):
        mult = r[i, j] - r[i-1, j] - r[i, j+1] + r[i-1, j+1]
        assert mult >= 0
        out.extend([(i, j)]*mult)
    return tuple(out)


def width(r, m):
    return max(r[i, i] + r[i+1, i+1] - r[i, i+1] for i in range(m+1))


def realize(bars, m):
    """Greedy coordinate construction. Coordinates are indexed from zero."""
    last, spaces = [], [set() for _ in range(m+1)]
    for a, b in sorted(bars):
        # A coordinate ending at a-1 still conflicts with a birth at a.
        k = next((k for k, end in enumerate(last) if end < a-1), len(last))
        if k == len(last):
            last.append(b)
        else:
            last[k] = b
        for t in range(a, b+1):
            assert k not in spaces[t]
            spaces[t].add(k)
    observed = Counter({(i, j): len(set.intersection(*spaces[i:j+1]))
                        for i, j in ranges(m)})
    return len(last), observed


def barcodes(m=5):
    count = 0
    for n in range(5):
        for bars in combinations_with_replacement(ranges(m), n):
            r = ranks(bars, m)
            assert recover(r, m) == bars
            assert realize(bars, m) == (width(r, m), r)
            count += 1
    a, b = ranks([(1, 2), (2, 3)], 3), ranks([(1, 3), (2, 2)], 3)
    assert all(a[i, j] == b[i, j] for i, j in ranges(3) if j-i <= 1)
    assert (a[1, 3], b[1, 3]) == (0, 1)
    return count


def matrix_rank(rows):
    """Row reduction over Q, used on defining equations of subspaces."""
    basis = {}
    for row in rows:
        v = list(map(Q, row))
        for i, q in enumerate(v):
            if not q:
                continue
            if i not in basis:
                basis[i] = [x/q for x in v]
                break
            v = [x - q*y for x, y in zip(v, basis[i])]
    return len(basis)


def subspaces():
    # Kernels in Q^3. Include oblique lines and planes, zero and full space.
    e, f, g = (1, 0, 0), (0, 1, 0), (0, 0, 1)
    data = [(), (e,), (g,), ((1, 1, 0),), ((1, -1, 1),),
            (e, f), (f, g), ((1, 1, 0), (0, 1, 1)), (e, f, g)]
    count = 0
    for spaces in product(data, repeat=3):
        # An intersection satisfies all the equations from every cell.
        r = Counter({(i, j): 3-matrix_rank(sum(spaces[i-1:j], ()))
                     for i, j in ranges(3)})
        bars = recover(r, 3)
        n, observed = realize(bars, 3)
        assert n == width(r, 3) <= 3 and r == observed
        count += 1
    return count


def cycles(perm, signs):
    unseen = set(range(len(perm)))
    while unseen:
        i, length, weight = min(unseen), 0, 1
        while i in unseen:
            unseen.remove(i)
            length += 1
            weight *= signs[i]
            i = perm[i]
        yield length, weight


def det(a):
    """Integer determinant by cofactor expansion along a sparse row."""
    if not a:
        return 1
    return sum((-1)**j * x * det([r[:j]+r[j+1:] for r in a[1:]])
               for j, x in enumerate(a[0]) if x)


def multiply(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def test_matrix(u, returns):
    n = len(u)
    indices = range(n)
    # Equality at n+1 distinct points implies equality of polynomials of degree ≤ n.
    for t in range(-1, n):
        lhs = det([[int(i == j) - t*u[i][j] for j in indices] for i in indices])
        assert lhs == prod(1 - w*t**d for d, w in returns)
    power = u
    for k in range(1, n+2):
        assert sum(power[i][i] for i in indices) == sum(
            d*w**(k//d) for d, w in returns if k % d == 0)
        power = multiply(power, u)


def signed():
    count = 0
    for n in range(1, 6):
        for p in permutations(range(n)):
            for signs in product((-1, 1), repeat=n):
                u = [[signs[j] if p[j] == i else 0 for j in range(n)] for i in range(n)]
                test_matrix(u, list(cycles(p, signs)))
                count += 1
    return count


def block_cycle():
    # A genuine rank-two cycle with noncommuting steps A and B.
    # Compare a 4x4 determinant with the 2x2 return BA.
    a, b = [[0, 1], [1, 0]], [[1, 0], [0, -1]]
    r = multiply(b, a)
    assert r != multiply(a, b)
    u = [[0, 0]+row for row in b] + [row+[0, 0] for row in a]
    power, ret = u, [[1, 0], [0, 1]]
    for t in range(-3, 4):
        assert det([[int(i == j)-t*x for j, x in enumerate(row)]
                    for i, row in enumerate(u)]) == det(
            [[int(i == j)-t*t*x for j, x in enumerate(row)] for i, row in enumerate(r)])
    for k in range(1, 13):
        if k % 2 == 0:
            ret = multiply(ret, r)
        trace = sum(power[i][i] for i in range(4))
        assert trace == (0 if k % 2 else 2*(ret[0][0]+ret[1][1]))
        power = multiply(power, u)
    return 1


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so assertions are enabled.")
    for check in (tube, fourth, profiles, barcodes, subspaces, signed, block_cycle):
        print(f"{check.__name__:14} {check():6d} cases passed")
