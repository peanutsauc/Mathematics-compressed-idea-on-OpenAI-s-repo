"""Reproducible examples from height.md and routes.md. Python 3.10+, standard library.

Exact tests use integers and fractions. Tests of logarithmic identities use
floating point with an absolute tolerance. No arithmetic conjecture is tested.
"""

import itertools as it
import math
import unittest
from fractions import Fraction as Q

log = math.log
prod = math.prod


def factors(n):
    if n <= 0:
        raise ValueError("positive integer required")
    out, p = {}, 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = 1
    return out


def det(a):
    if not a:
        return 1
    return sum((-1)**j * x * det([row[:j] + row[j+1:] for row in a[1:]])
               for j, x in enumerate(a[0]))


def smith(a):
    """Use determinantal divisors. Only for the small teaching examples."""
    out, prev = [], 1
    for k in range(1, min(len(a), len(a[0])) + 1):
        gcd = 0
        for rows in it.combinations(a, k):
            for cols in it.combinations(range(len(a[0])), k):
                gcd = math.gcd(gcd, det([[row[j] for j in cols] for row in rows]))
        if not gcd:
            break
        out.append(gcd // prev)
        prev = gcd
    return out


def normalized(xs):
    total = sum(xs)
    return [x/total for x in xs]


def kl(p, q):
    return sum(x*log(x/y) for x, y in zip(p, q) if x)


def gap(width, scale, blocks):
    """Each block is (coefficient, [(label width, dimension), ...])."""
    if not width > 0 or not scale > 0 or not blocks:
        raise ValueError("positive width and scale, nonempty sum required")
    if any(not a or any(not 0 <= w <= width or d < 1 for w, d in labels)
           for a, labels in blocks):
        raise ValueError("invalid coefficient, width or dimension")
    scores = [sum(w*log(d) for w, d in labels) for a, labels in blocks]
    ns = [prod(d for w, d in labels) for a, labels in blocks]
    norms = [a*a*n for (a, _), n in zip(blocks, ns)]
    z = [math.exp(s/width) for s in scores]
    h = width*log(sum(z))
    pi, eta = normalized(z), normalized(norms)
    geometry = scale/2 * sum(x*(log(n)-s/width) for x, n, s in zip(pi, ns, scores))
    infinity = scale/2 * kl(pi, eta)
    fac = [factors(abs(a)) for a, _ in blocks]
    finite, loss = 0.0, 0.0
    for p in sorted(set().union(*fac)):
        weights = [v*p**(-scale*f.get(p, 0)/width) for v, f in zip(z, fac)]
        finite += width*kl(pi, normalized(weights))
        loss += h - width*log(sum(weights))
    direct = scale/2 * (log(sum(norms))-h/width) - loss
    return direct, (geometry, infinity, finite)


class Exact(unittest.TestCase):
    def test_matrix_rigidity(self):
        # Exponentiate (1) after doubling it, with lambda = 1.
        seen = 0
        for entries in it.product(range(-2, 3), repeat=4):
            if not any(entries):
                continue
            s = smith([entries[:2], entries[2:]])
            r = len(s)
            vs = [factors(d) for d in s]
            product_loss = Q(1)
            for p in set().union(*vs):
                product_loss *= r / sum(Q(1, p**v.get(p, 0)) for v in vs)
            norm2 = sum(x*x for x in entries)
            self.assertLessEqual(product_loss**2, Q(norm2, r))
            vals = [abs(x) for x in entries if x]
            self.assertEqual(product_loss**2 == Q(norm2, r),
                             len(vals) == r and len(set(vals)) == 1)
            seen += 1
        self.assertEqual(seen, 624)

    def test_rectangular_smith(self):
        self.assertEqual(smith([[2, 2, 0], [0, 6, 6]]), [2, 6])
        self.assertEqual(smith([[2, 4, 6], [1, 2, 3]]), [1])
        self.assertEqual(smith([[1, 0], [0, 8]]), [1, 8])

    def test_two_cuts(self):
        for n in range(5):
            for pairs in it.product([(1, 1), (2, 1), (1, 2), (2, 2)], repeat=n):
                lhs = sum(x*x for x, y in pairs)*sum(y*y for x, y in pairs)
                lhs -= sum(x*y for x, y in pairs)**2
                rhs = sum((a*d-b*c)**2 for (a, b), (c, d) in it.combinations(pairs, 2))
                self.assertEqual(lhs, rhs)

    def test_binary_code(self):
        # Code C = {(x,y,x,x+y)}. Compute all ranks from actual 0-1 arrays.
        code = [(x, y, x, (x+y) % 2) for x, y in it.product(range(2), repeat=2)]
        for k in (1, 2, 3):
            for left in it.combinations(range(4), k):
                right = [i for i in range(4) if i not in left]
                edges = {(tuple(v[i] for i in left), tuple(v[i] for i in right))
                         for v in code}
                rows, cols = map(set, zip(*edges))
                a = [[int((x, y) in edges) for y in cols] for x in rows]
                r = len(smith(a))
                self.assertEqual(r*len(code), len(rows)*len(cols))
                self.assertEqual(smith(a), [1]*r)
                if left == (0, 2):
                    self.assertEqual(r, 2)
                if left == (0, 1):
                    self.assertEqual(r, 4)

    def test_chain_complex(self):
        # Boundary of a triangle with no 2-face, over the rationals.
        incidence = [[-1, 0, 1], [1, -1, 0], [0, 1, -1]]
        self.assertEqual(smith(incidence), [1, 1])
        self.assertEqual([sum(row) for row in incidence], [0]*3)
        self.assertEqual(smith([[2]]), [2])  # cellular boundary of RP^2

    def test_pressure(self):
        for t in (-4, -1, 0, 1, 5):
            weights = [-2, 0, 3]
            best = max(sum(a+t for a in sub) for n in range(4)
                       for sub in it.combinations(weights, n))
            self.assertEqual(best, sum(max(0, a+t) for a in weights))


class Numerical(unittest.TestCase):
    def test_two_primes(self):
        b, (g, u, v) = gap(2, 2, [(2, [(1, 4)]), (3, [(2, 2)])])
        self.assertAlmostEqual(b, log(17/8))
        self.assertAlmostEqual(g, log(2)/2)
        self.assertAlmostEqual(u, log(289/288)/2)
        self.assertAlmostEqual(v, log(3/2))

    def test_equality_and_decomposition(self):
        seen = 0
        for w, a, b, scale in it.product([1, 2, 3], range(1, 9), range(1, 9),
                                         [0.125, 1, 2, 3.25]):
            val, terms = gap(3, scale, [(a, [(w, 4), (3, 2)]), (-b, [(3, 3)])])
            self.assertAlmostEqual(val, sum(terms), delta=1e-11)
            self.assertGreaterEqual(min(terms), -1e-12)
            self.assertEqual(abs(val) < 1e-11, w == 3 and a == b)
            seen += 1
        self.assertEqual(seen, 768)

    def test_inactive_label(self):
        self.assertAlmostEqual(gap(2, 2, [(1, [(0, 1), (2, 3)])])[0], 0)

    def test_cut_gap(self):
        for d in [1, 2, 4, 10, 100]:
            q = normalized([d, 1])
            rho = [0.5, 0.5]
            direct = 2*log(d+1)-log(d)-2*log(2)
            self.assertAlmostEqual(direct, 2*kl(rho, q))
            for trial in [[0, 1], [0.9, 0.1], rho]:
                self.assertAlmostEqual(kl(trial, q)+kl(trial, q[::-1]),
                                       direct + 2*kl(trial, rho))

    def test_curvature(self):
        b = [log(2), 0, 3*log(2)]
        w = 2.5
        def loss(t):
            return -w*log(sum(math.exp(-t*x/w) for x in b)/len(b))
        for t in [0.1, 1, 4]:
            p = normalized([math.exp(-t*x/w) for x in b])
            mean = sum(x*q for x, q in zip(b, p))
            var = sum(q*(x-mean)**2 for x, q in zip(b, p))
            h = 0.0001
            self.assertAlmostEqual((loss(t+h)-loss(t-h))/(2*h), mean, delta=1e-7)
            self.assertAlmostEqual((loss(t+h)+loss(t-h)-2*loss(t))/h**2,
                                   -var/w, delta=3e-7)

    def test_amplification(self):
        for n in (1, 5, 10, 100):
            excess = 2*log(4**n+1)-n*log(4)-2*log(2)
            self.assertLessEqual(abs(excess/(2*n) - log(4)/2), log(2)/n+1e-13)

    def test_invalid_block(self):
        with self.assertRaises(ValueError):
            gap(1, 1, [(0, [(1, 2)])])


if __name__ == "__main__":
    unittest.main(verbosity=2)
