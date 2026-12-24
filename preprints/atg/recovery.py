"""Checks and an example for recovery.md, using only the standard library."""
from fractions import Fraction as F
from itertools import product
from math import exp, log, log1p, ceil, sqrt
from statistics import mean
import unittest

# Each row lists |T_i|_v at one of two equiprobable places over 5.
# The common 3 in every scalar contributes separately over 3.
A = ((F(1, 5), F(1, 5)), (F(1), F(1)))
B = ((F(1, 5), F(1)), (F(1), F(1, 5)))
H = log(5)


def loss_exp2(pair, a, b, n=1):
    """Return exp(2 * total loss) for the 3-block probe before cancellation."""
    p3 = F(3) / (1 + 2 * F(1, 3)**n)
    result = p3**2
    for row in pair:
        local = F(1, 5)**b + sum(F(1, 5)**i * x**n for i, x in zip(a, row))
        result *= 3 / local
    return result


def response(pair, j, n=1, k=1):
    """Equation 8 at t_i = j_i log(5)/n. All powers in the probes are integral."""
    b = max(0, -min(j))
    a = tuple(i + b for i in j)
    ratio = loss_exp2(pair, a, b+k, n) / loss_exp2(pair, a, b, n)
    return log(float(ratio)) / (2*k*H)


def smoothed(row, j, n, k):
    """Conditional CDF in (9), integrating the uniform shift analytically."""
    z = sum(float(x)**n * 5.0**(-i) for i, x in zip(j, row))
    return 1 + (log1p(z) - log1p(z * 5**k)) / (k*H)


def cdf(law, t):
    return mean(int(all(log(float(x)) <= y for x, y in zip(row, t))) for row in law)


def logits(row, y):
    terms = [float(x)*exp(z) for x, z in zip((1,)+row, y)]
    return [x / sum(terms) for x in terms]


def potential(pair, y):
    return mean(log(sum(x*exp(z) for x, z in zip((1,)+r, y))) for r in pair)


def average_prob(pair, y):
    return [mean(col) for col in zip(*(logits(r, y) for r in pair))]


def kl(s, t):
    return sum(x*log(x/y) for x, y in zip(s, t))


class Recovery(unittest.TestCase):
    def test_same_marginals(self):
        for a, b in zip(zip(*A), zip(*B)):
            self.assertEqual(sorted(a), sorted(b))
        self.assertEqual(cdf(A, (-H/2,)*2), 0.5)
        self.assertEqual(cdf(B, (-H/2,)*2), 0)
        self.assertEqual(mean(x*y for x, y in A), F(13, 25))
        self.assertEqual(mean(x*y for x, y in B), F(1, 5))

    def test_prime_cancellation(self):
        for law, exact in [(A, F(35, 11)), (B, F(121, 49))]:
            self.assertEqual(loss_exp2(law, (0, 0), 1) / loss_exp2(law, (0, 0), 0), exact)
            for a, b, n, k in product(product(range(3), repeat=2), range(3), (1, 4), (1, 3)):
                z = [sum(x**n*F(1, 5)**i for x, i in zip(row, a)) for row in law]
                target = F(1)
                for value in z:
                    target *= (value+F(1, 5)**b) / (value+F(1, 5)**(b+k))
                self.assertEqual(loss_exp2(law, a, b+k, n) / loss_exp2(law, a, b, n), target)

    def test_grid_cdf(self):
        for law, n, k in product((A, B), (1, 4, 8), (1, 3)):
            def q(i, j):
                return response(law, (i, j), n, k)
            grid = range(-n-2, 4)
            values = {(i, j): q(i, j) for i, j in product(grid, repeat=2)}
            for (i, j), z in values.items():
                direct = mean(smoothed(row, (i, j), n, k) for row in law)
                self.assertAlmostEqual(z, direct, places=12)
                if i > grid.start and j > grid.start:
                    mass = z-values[i-1, j]-values[i, j-1]+values[i-1, j-1]
                    self.assertGreaterEqual(mass, -1e-13)

    def test_uniform_integral(self):
        for law, j, n, k in product((A, B), ((0, 0), (-1, 1)), (2, 6), (1, 2)):
            def midpoint(row):
                z = sum(float(x)**n*5.0**(-i) for i, x in zip(j, row))
                return sum(1/(1+exp(k*H*(r+0.5)/2000)*z) for r in range(2000))/2000
            self.assertAlmostEqual(response(law, j, n, k), mean(map(midpoint, law)), delta=3e-8)

    def test_threshold_bound(self):
        eps = 0.02
        for n in (4, 12, 32):
            k = ceil(sqrt(n))
            d = (k*H+log(4/eps))/n
            for law, j in product((A, B), product(range(-n-1, 3, 2), repeat=2)):
                t = [i*H/n for i in j]
                z = response(law, j, n, k)
                self.assertGreaterEqual(z, cdf(law, [x-d for x in t])-eps)
                self.assertLessEqual(z, cdf(law, [x+d for x in t])+eps)

    def test_boundary_atom(self):
        # The raw threshold misses part of the mass at (0,0).
        self.assertLess(response(A, (0, 0), 100), 0.8)
        for law in (A, B):
            n = 400
            k = ceil(sqrt(n))
            j = ceil(k + log(4*n)/H)
            self.assertGreaterEqual(response(law, (j, j), n, k), 1-1/n)

    def test_mixed_coefficient(self):
        def f(law, z, w):
            return mean(log((1+z*x+w*y)/(0.2+z*x+w*y)) for x, y in law)
        for law in (A, B):
            t = 1e-4
            estimate = sum(i*j*f(law, i*t, j*t) for i, j in product((-1, 1), repeat=2))/(4*t*t)
            self.assertAlmostEqual(estimate, 24*float(mean(x*y for x, y in law)), delta=1e-5)

    def test_information(self):
        for law, y in product((A, B), [(0, 0, 0), (0.1, -0.3, 0.5)]):
            probs = [logits(r, y) for r in law]
            avg = average_prob(law, y)
            step = 1e-5
            for i, j in product(range(3), repeat=2):
                def deriv(t):
                    return average_prob(law, [z+t*(k == j) for k, z in enumerate(y)])[i]
                hess = (deriv(step)-deriv(-step))/(2*step)
                cov = mean((s[i]-avg[i])*(s[j]-avg[j]) for s in probs)
                self.assertAlmostEqual(avg[i]*((i == j)-avg[j])-hess, cov, places=9)
        b1, b2 = [logits(r, (0, 0, 0)) for r in B]
        self.assertEqual(b1[0], b2[0])
        self.assertAlmostEqual(sum((x-y)**2 for x, y in zip(b1, b2))/4, 8/121)

    def test_finite_displacement(self):
        y, yp = (0.2, 0, -0.8), (0, 0.3, 0.7)
        for law in (A, B):
            s = average_prob(law, y)
            diff = potential(law, yp)-potential(law, y)-sum(v*(b-a) for v, a, b in zip(s, y, yp))
            self.assertAlmostEqual(diff, mean(kl(logits(r, y), logits(r, yp)) for r in law))
            self.assertGreaterEqual(diff, kl(s, average_prob(law, yp))-1e-14)


if __name__ == "__main__":
    print("At t = (-log(5)/2, -log(5)/2), target probabilities are 0.5 and 0.")
    for n in (2, 4, 8, 16, 32):
        print(f"n={n:2}", *(f"{response(law, (-n//2,)*2, n):.9f}" for law in (A, B)))
    unittest.main(verbosity=2)
