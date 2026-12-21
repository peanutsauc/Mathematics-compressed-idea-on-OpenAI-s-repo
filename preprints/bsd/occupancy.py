"""Exact finite checks for sampling.md. Python 3.10+ with no dependencies.

Run with python occupancy.py. The rank computation tracks rational row
spaces. It never calls the coupon calculation to decide a vector rank.
"""

from collections import defaultdict
from fractions import Fraction as Q
from functools import cache
from itertools import combinations, product
from math import comb, prod
import unittest

ZERO, ONE = Q(0), Q(1)


@cache
def coupons(m, k, p):
    """Success by inclusion-exclusion on the occupied nonblank subset."""
    d = len(p)
    if k <= 0:
        return ONE
    if m < k or k > d:
        return ZERO
    blank = 1 - sum(p)
    if min((blank,) + p) < 0:
        raise ValueError("negative mass")
    # Failure is the sum of exact-subset probabilities for sizes < k.
    # A given j-subset has coefficient sum_l (-1)^l C(d-j,l)
    # with 0 <= l <= k-1-j, which reduces to the coefficient below.
    failure = ZERO
    for j in range(k):
        coeff = (-1) ** (k-1-j) * comb(d-j-1, k-1-j)
        failure += coeff * sum((blank + sum(t)) ** m for t in combinations(p, j))
    return 1 - failure


def quantile_law(d, atoms):
    """Atoms have (squared length, probability). Split by first moment."""
    if sum(p for h, p in atoms) != 1 or any(min(h, p) < 0 for h, p in atoms):
        raise ValueError("invalid law")
    target = sum(h*p for h, p in atoms) / d
    if target <= 0:
        raise ValueError("positive mean required")
    need, i = target, 0
    out = [ZERO] * d
    for h, mass in sorted(atoms, reverse=True):
        while mass and h:
            take = min(mass, need/h)
            out[i] += take
            mass -= take
            need -= take*h
            if not need:
                i += 1
                need = target
    if i != d:
        raise ArithmeticError("moment not exhausted")
    return tuple(out)


@cache
def extend(basis, vector):
    """Canonical reduced row echelon form after adjoining one vector."""
    def pivot(row):
        return next(i for i, x in enumerate(row) if x)

    def subtract(row, v, a):
        return tuple(x - a*y for x, y in zip(row, v))

    for row in basis:
        vector = subtract(vector, row, vector[pivot(row)])
    if not any(vector):
        return basis
    j = pivot(vector)
    unit = tuple(x/vector[j] for x in vector)
    rows = [subtract(row, unit, row[j]) for row in basis]
    return tuple(sorted(rows + [unit], key=pivot))


def rank_tails(law, horizon):
    states = {(): ONE}
    d = len(law[0][0])
    for _ in range(horizon):
        new = defaultdict(Q)
        for basis, mass in states.items():
            for v, prob in law:
                new[extend(basis, v)] += mass * prob
        states = new
        yield tuple(sum((mass for s, mass in states.items() if len(s) >= k), ZERO)
                    for k in range(d+1))


def diagonal_frame(law, normalized):
    d = len(law[0][0])
    matrix = [[ZERO]*d for _ in range(d)]
    for v, p in law:
        size = sum(x*x for x in v)
        if size:
            weight = p/size if normalized else p
            for i, x in enumerate(v):
                for j, y in enumerate(v):
                    matrix[i][j] += weight*x*y
    if any(matrix[i][j] for i in range(d) for j in range(i)):
        raise ValueError("these examples require a diagonal second moment")
    return tuple(sorted(matrix[i][i] for i in range(d)))


def distribution(weighted):
    total = sum(w for v, w in weighted)
    return [(tuple(map(Q, v)), Q(w, total)) for v, w in weighted]


def deletion_weights(lam, mu):
    return tuple(prod((x-y for y in mu), start=ONE) /
                 prod((x-y for j, y in enumerate(lam) if i != j), start=ONE)
                 for i, x in enumerate(lam))


class ExactChecks(unittest.TestCase):
    def compare(self, weighted, *, isotropic=False, equality=False):
        law = distribution(weighted)
        beta = diagonal_frame(law, normalized=True)
        d = len(beta)
        if isotropic:
            self.assertEqual(len(set(diagonal_frame(law, normalized=False))), 1)
            p = quantile_law(d, [(sum(x*x for x in v), t) for v, t in law])
            for j in range(1, d+1):
                self.assertLessEqual(sum(p[:j]), sum(beta[:j]))
            self.assertEqual(sum(p), sum(beta))
        gap = False
        for m, tails in enumerate(rank_tails(law, 8), 1):
            self.assertEqual(tails[0], ONE)
            for k in range(1, d+1):
                bound = coupons(m, k, beta)
                self.assertGreaterEqual(tails[k], bound, (m, k, beta))
                gap |= tails[k] > bound
                if isotropic:
                    self.assertGreaterEqual(bound, coupons(m, k, p))
        self.assertEqual(gap, not equality)

    def test_unequal_axes_and_blank(self):
        self.compare([((2, 0), 1), ((0, 1), 4), ((0, 0), 1)],
                     isotropic=True, equality=True)

    def test_anisotropic_oblique(self):
        self.compare([((1, 2), 3), ((1, -2), 3), ((0, 1), 4), ((0, 0), 1)])

    def test_three_dimensional_signs(self):
        self.compare([(v, 1) for v in product((-1, 1), repeat=3)], isotropic=True)

    def test_unequal_lengths_oblique_isotropic(self):
        # (2,1),(2,-1) contribute diag(8,2). Six short rows supply diag(0,6).
        self.compare([((2, 1), 1), ((2, -1), 1), ((0, 1), 6)], isotropic=True)

    def test_four_dimensional_mixed_frame(self):
        axes = [tuple(int(i == j) for j in range(4)) for i in range(4)]
        signs = [(1,) + v for v in product((-1, 1), repeat=3)]
        self.compare([(v, 1) for v in axes + signs], isotropic=True)

    def test_split_atom(self):
        self.assertEqual(quantile_law(3, [(Q(4), Q(1, 4)), (Q(1), Q(1, 2)),
                                         (ZERO, Q(1, 4))]),
                         (Q(1, 8), Q(1, 8), Q(1, 2)))
        self.assertEqual(quantile_law(2, [(Q(4), Q(1, 4)), (Q(2), Q(1, 2)),
                                         (ZERO, Q(1, 4))]),
                         (Q(1, 4), Q(1, 2)))

    def test_interlacing_grid(self):
        checks = 0
        for d in range(2, 6):
            lam = tuple(Q(j, d*(d+1)//2 + 1) for j in range(1, d+1))
            intervals = [(a, (a+b)/2, b) for a, b in zip(lam, lam[1:])]
            for mu in product(*intervals):
                w = deletion_weights(lam, mu)
                self.assertEqual(sum(w), ONE)
                self.assertGreaterEqual(min(w), ZERO)
                for m in range(1, 7):
                    for k in range(1, d):
                        lower = sum(t * coupons(m, k, lam[:i]+lam[i+1:])
                                    for i, t in enumerate(w))
                        self.assertGreaterEqual(coupons(m, k, mu), lower)
                        checks += 1
        self.assertEqual(checks, 2556)

    def test_empty_and_blank(self):
        for m in range(6):
            self.assertEqual(coupons(m, 1, (ZERO, ZERO)), ZERO)
            self.assertEqual(coupons(m, 1, (Q(1, 3),)), 1-Q(2, 3)**m)
            self.assertEqual(coupons(m, 0, ()), ONE)

    def test_switch(self):
        balanced = (Q(8, 25), Q(8, 25))
        rare = (Q(1, 5), Q(4, 5))
        for law in (balanced, rare):
            self.assertEqual(sum(1/(4*x) for x in law), Q(25, 16))
        for m, left, right in [(2, "0.7952", "0.68"),
                               (3, "0.582208", "0.52"),
                               (4, "0.41083136", "0.4112")]:
            self.assertEqual(1-coupons(m, 2, balanced), Q(left))
            self.assertEqual(1-coupons(m, 2, rare), Q(right))
        self.assertEqual(coupons(4, 2, balanced)-coupons(4, 2, rare), Q(144, 390625))

    def test_endpoint_polynomials(self):
        for a in range(1, 11):
            for b in range(1, 11-a):
                p, q = Q(a, 10), Q(b, 10)
                s = p+q
                alpha = 4*p*q/s
                self.assertEqual(coupons(3, 2, (p, q)), 3*alpha*s*(2-s)/4)
                self.assertEqual(coupons(4, 2, (p, q)),
                                 alpha*(1-(1-s)**3) - alpha**2*s**2/8)
                gap = alpha*(1-alpha)*(8-17*alpha+7*alpha**2)/8
                self.assertEqual(alpha-alpha**2/8 -
                                 coupons(4, 2, (alpha/2, alpha/2)), gap)

    def test_four_axes(self):
        p = (Q(1, 4),)*4
        for m, expected in [(4, Q(3, 32)), (8, Q(5103, 8192)),
                            (16, Q(515396703, 536870912)),
                            (21, Q(272263605075, 274877906944))]:
            self.assertEqual(coupons(m, 4, p), expected)
            self.assertGreaterEqual(expected, 1-(1-Q(3, 32))**(m//4))
        self.assertLess(coupons(20, 4, p), Q(99, 100))
        self.assertGreater(coupons(21, 4, p), Q(99, 100))

    def test_exponential_rate(self):
        for d in range(2, 7):
            q = Q(1, 2*d)
            p = (q,) + ((1-q)/(d-1),)*(d-1)
            self.assertEqual(sum(1/x for x in p), 1/q + (d-1)**2/(1-q))
            for m in (d, 2*d, 10*d):
                failure = 1 - coupons(m, d, p)
                self.assertLessEqual((1-q)**m, failure)
                self.assertLessEqual(failure, d*(1-q)**m)


if __name__ == "__main__":
    unittest.main(verbosity=2)
