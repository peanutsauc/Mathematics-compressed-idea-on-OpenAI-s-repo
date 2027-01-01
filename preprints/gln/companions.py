"""Independent finite experiments for Chapters 11–15. Standard library only."""
from collections import Counter
from itertools import combinations_with_replacement, product
from math import gcd


def check(test, *details):
    if not test:
        raise AssertionError(details)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def steps(coeffs, state, mod, length):
    """Monic recurrence, coefficients in increasing order without the leading 1."""
    out = list(state)
    while len(out) < length:
        out.append(-dot(coeffs, out[-len(coeffs):]) % mod)
    return out[:length]


def recover_state(coeffs, last, mod, n):
    out = list(last)
    inverse = pow(coeffs[0], -1, mod)
    for _ in range(n):
        head = -(out[-1] + dot(coeffs[1:], out[:-1])) * inverse % mod
        out = [head] + out[:-1]
    return tuple(out)


def recurrence_tests():
    systems = 0
    # Every state for every monic recurrence with a unit constant in these rings.
    # Linearity means all pairs can be tested by comparing differences to zero.
    for q in (2, 3, 4):
        for d in range(1, 5):
            rows = list(product(range(q), repeat=d))
            for coeff in rows:
                if gcd(coeff[0], q) != 1:
                    continue
                for start in rows:
                    u = steps(coeff, start, q, 6*d)
                    check(start == recover_state(coeff, u[-d:], q, 5*d), coeff, start)
                    # Check the invariant at each shifted block, including overlaps.
                    content = gcd(q, *start)
                    check(all(gcd(q, *u[i:i+d]) == content for i in range(5*d+1)), coeff, u)
                    if any(start):
                        for b in range(1, 6):
                            check(sum(x != 0 for x in u[:b*d]) >= b, u, b)
                    systems += 1
    check(recover_state((5, -2), (5, 16), 27, 3) == (26, 5))
    check(steps((5, -2), (1, 0), 5, 6) == [1, 0, 0, 0, 0, 0])
    print("Recurrence and state pairs", systems)


def sharp_tests():
    count = 0
    for d in range(1, 17):
        for t in range(9):
            L = (2*t+1)*d
            pulse = steps((-1,)+(0,)*(d-1), (0,)*(d-1)+(1,), 9, L)
            check(sum(pulse[:(t+1)*d-1]) == t, d, t)
            check(sum(pulse[:-1]) == 2*t and sum(pulse) == 2*t+1, d, t)
            received = [x if i < t*d else 0 for i, x in enumerate(pulse[:-1])]
            check(sum(received) == sum(x != y for x, y in zip(received, pulse[:-1], strict=True)) == t)
            count += 1
    print("Boundary witnesses", count)


def directions(q, s):
    return [v for v in product(range(q), repeat=s) if next((x for x in v if x), 0) == 1]


def probes():
    matrices = allocations = 0
    for q, s in ((2, 2), (2, 3), (2, 4), (3, 2), (3, 3), (5, 2)):
        pts = directions(q, s)
        n, r, common = [(q**k-1)//(q-1) for k in (s, s-1, s-2)]
        check(len(pts) == n)
        planes = [tuple(i for i, x in enumerate(pts) if dot(x, h) % q == 0) for h in pts]
        check(all(len(a) == r for a in planes))
        # Encode each row's nonvanishing directions as a bit mask.
        rows = list(product(range(q), repeat=s))
        masks = [sum(1 << i for i, v in enumerate(pts) if dot(w, v) % q) for w in rows]
        worst = n
        for matrix in product(masks, repeat=s):
            visible = 0
            for m in matrix:
                visible |= m
            if not visible:
                continue
            k = visible.bit_count()
            check(k >= n-r, q, s, k)
            worst = min(k, worst)
            matrices += 1
        check(worst == n-r)
        # Equal total to one probe per point. Include highly concentrated allocations.
        if n <= 7:
            for sample in combinations_with_replacement(range(n), n):
                w = Counter(sample)
                loads = [sum(w[i] for i in H) for H in planes]
                check(max(loads) >= r and ((max(loads) == r) == (len(w) == n)))
                for i in range(n):
                    pencil = sum(y for H, y in zip(planes, loads, strict=True) if i in H)
                    check(pencil == common*n + (r-common)*w[i])
                allocations += 1
    print("Nonzero matrices", matrices, "probe allocations", allocations)


def digits():
    count = 0
    for q in (2, 3, 5):
        for k in range(1, 4):
            m = q**k
            for b, u, r in product(range(m), repeat=3):
                # Shift u by b (unit displacement), compensate by -r.
                check((r*((u+b) % m) - b*r - r*u) % m == 0)
                count += 1
            for e in (0, 1, 4, 7):
                scale = q**e
                reps = {(scale*u % (m*scale), scale*v % (m*scale))
                        for u, v in product(range(m), repeat=2)}
                check(len(reps) == m*m)
                outer = sum(bool(u % (q*scale) or v % (q*scale)) for u, v in reps)
                check(outer == m*m - (m//q)**2)
    print("Register identities", count)


def from_traces(p):
    c = [1]
    for k in range(1, len(p)+1):
        a = -sum(p[j-1]*c[k-j] for j in range(1, k+1))
        check(a % k == 0, k, p)
        c.append(a//k)
    return c


def newton():
    count = 0
    for d in range(8):
        for roots in combinations_with_replacement(range(-3, 4), d):
            c = [1]
            for x in roots:
                c = [a-x*b for a, b in zip(c+[0], [0]+c, strict=True)]
            p = [sum(x**i for x in roots) for i in range(1, d+1)]
            check(c == from_traces(p), roots)
            count += 1
    check(from_traces([7, 17, 43]) == [1, -7, 16, -12])
    print("Newton multisets", count)


if __name__ == "__main__":
    recurrence_tests()
    sharp_tests()
    probes()
    digits()
    newton()
    print("All companion checks passed.")
