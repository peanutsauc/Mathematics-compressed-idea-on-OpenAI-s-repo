"""Finite checks and examples for Chapters 8–10. Python 3.10+, standard library.

Run with python preprints/gln/monodromy.py. The exhaustive oracle below builds
comparisons directly from ranks or labelled cuts, independently of greedy.
"""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement


def check(ok, *where):
    if not ok:
        raise AssertionError(where)


def rank(lengths, k):
    return sum(max(0, n-k) for n in lengths)


def greedy(windows):
    """Return both an optimal hitting set and a disjoint lower bound."""
    marks, witness = [], []
    for a, b in sorted(windows, key=lambda w: w[1]):
        if not 1 <= a <= b:
            raise ValueError((a, b))
        if not marks or marks[-1] < a:
            marks.append(b)
            witness.append((a, b))
    return tuple(marks), tuple(witness)


def lengths_plan(xs):
    xs = sorted(xs)
    return greedy(zip(xs, xs[1:]))


def partitions(n, lo=1):
    if not n:
        yield ()
    for a in range(lo, n+1):
        for rest in partitions(n-a, a):
            yield (a,) + rest


def bits(qs):
    mask = 0
    for k in qs:
        mask |= 1 << (k-1)
    return mask


def discrepancy(a, b):
    check(a[0] == b[0] and len(a) == len(b), a, b)
    return bits(k for k in range(1, len(a)) if a[k] != b[k])


def check_plans(windows, differences, n, example, counts):
    """Compare all 2^n schedules to the full set of possible strict rivals."""
    marks, witness = greedy(windows)
    intervals = {bits(range(a, b+1)) for a, b in windows}
    check(all(z & bits(marks) for z in intervals), example)
    check(all(b < c for (_, b), (c, _) in zip(witness, witness[1:])), example)
    optimum = n+1
    for mask in range(1 << n):
        oracle = all(mask & d for d in differences)
        predicted = all(mask & d for d in intervals)
        check(oracle == predicted, example, mask, differences, intervals)
        if oracle:
            optimum = min(optimum, mask.bit_count())
    check(len(marks) == optimum == len(witness), example)
    counts["schedules"] += 1 << n


def scalar_checks(limit):
    counts = Counter()
    for n in range(limit+1):
        profiles = {xs: tuple(rank(xs, k) for k in range(n+1)) for xs in partitions(n)}
        counts["partitions"] += len(profiles)
        for xs, a in profiles.items():
            diffs = set()
            for ys, b in profiles.items():
                if xs != ys and all(x <= y for x, y in zip(a, b)):
                    diffs.add(discrepancy(a, b))
                    counts["strict pairs"] += 1
            check_plans(list(zip(xs, xs[1:])), diffs, n, xs, counts)
    print("Scalar", dict(counts))


def filtered_checks(limit):
    """Columns of N are zero or standard basis vectors. -1 denotes zero.
    Distinct nonzero image indices give a basis, even with repeated columns.
    """
    cases = 0
    for a in range(1, limit+1):
        for b in range(a, limit+1):
            # e_1,...,e_b,f_1,...,f_a. The last f maps to e_a.
            image = list(range(1, b)) + [-1] + list(range(b+1, b+a)) + [a-1]
            levels = list(range(1, b+1)) + list(range(a))
            check(all(y == -1 or levels[y] == levels[x]+1 for x, y in enumerate(image)), a, b)
            cols = list(range(a+b))
            for k in range(a+b+1):
                actual = len(set(cols) - {-1})
                check(actual == rank((a-1, b+1), k) == rank((a, b), k) + (a <= k <= b), a, b, k)
                cols = [-1 if i == -1 else image[i] for i in cols]
                cases += 1
    print("Filtered matrix powers", cases)


# A segment is (line, inclusive lower endpoint, inclusive upper endpoint).
def linked_windows(segs):
    out = []
    for (z, a, b), (w, c, d) in combinations(sorted(segs), 2):
        if z == w and a < c <= b+1 and b < d:
            out.append((b-c+2, d-a))
    return out


def cut(segs, k):
    return Counter((z, t) for z, a, b in segs for t in range(a+k, b+1))


def labelled_checks(width, degrees, size):
    """The family size bound does not exclude any possible upward rival.

    A strict upward move cannot have more segments than the starting family:
    weighted rank at k=1 is not needed here, since cut 1 is included linewise.
    On each line (#points at cut 0) - (#points at cut 1) counts its segments.
    Any rival also has the same support, so stays on this grid.
    """
    pieces = [(z, a, b) for z in range(len(degrees)) for a in range(width)
              for b in range(a, width)]
    groups = defaultdict(list)
    counts = Counter()
    for m in range(size+1):
        for ss in combinations_with_replacement(pieces, m):
            cs = [cut(ss, k) for k in range(width+1)]
            rs = tuple(sum(degrees[z]*v for (z, _), v in row.items()) for row in cs)
            # Mixed differences, including zero padding at the grid edges.
            def C(z, i, j):
                return cs[j-i][z, j] if 0 <= i <= j < width else 0
            for z, i, j in pieces:
                delta = C(z, i, j)-C(z, i-1, j)-C(z, i, j+1)+C(z, i-1, j+1)
                check(delta == ss.count((z, i, j)), ss, z, i, j)
            groups[tuple(sorted(cs[0].items()))].append((ss, cs, rs))
            counts["families"] += 1
    for group in groups.values():
        for ss, cs, rs in group:
            diffs = set()
            for tt, ct, rt in group:
                if ss == tt:
                    continue
                if all(c <= t for c, t in zip(cs, ct)):
                    diffs.add(discrepancy(rs, rt))
                    counts["strict pairs"] += 1
                elif ss < tt and rs == rt:
                    counts["incomparable collisions"] += 1
            check_plans(linked_windows(ss), diffs, width-1, ss, counts)
    print("Labelled", width, degrees, dict(counts))


def examples():
    x = (1, 2, 2, 4, 6, 9, 9)
    q, _ = lengths_plan(x)
    check(q == (2, 6, 9) and [rank(x, k) for k in (0,)+q] == [33, 20, 6, 0])
    s = [(0, 0, 2), (0, 2, 4), (0, 6, 6), (0, 6, 6)]
    check(greedy(linked_windows(s))[0] == (4,))
    check(lengths_plan([b-a+1 for _, a, b in s])[0] == (1, 3))
    x = [(0, 1, 2), (0, 0, 0)]
    y = [(0, 0, 1), (0, 2, 2)]
    check(cut(x, 0) == cut(y, 0) and cut(x, 1) != cut(y, 1))
    check(all(cut(x, k).total() == cut(y, k).total() for k in range(4)))


if __name__ == "__main__":
    examples()
    filtered_checks(24)
    scalar_checks(12)
    labelled_checks(5, (1,), 4)
    labelled_checks(3, (1, 2), 4)
    print("All checks passed.")
