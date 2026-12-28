"""Exact finite tests for the finiteness chapters. Python 3.10+, standard library."""
from functools import lru_cache
from itertools import combinations, permutations, product
from math import gcd


def check(claim, where):
    if not claim:
        raise AssertionError(where)


def descent():
    cases = 0
    for m in range(1, 8):
        for e in product((-1, 0, 1), repeat=m):
            if not any(e):
                continue
            c = sum(a << i for i, a in enumerate(e))
            check(0 < abs(c) < 2**m, "signed coefficient")
            for period in (12, 60, 105, 128, 243):
                first = next(n for n in range(1, period+1) if not n*c % period)
                check(first == period//gcd(period, c) and first*2**m > period,
                      "period lost")
                cases += 1
    for size, m, h in product(range(1, 51), range(1, 11), range(1, 11)):
        down = {x*h % size for x in range(size) if not x*m*h % size}
        cut = {x*h % size for x in range(size)} & {x for x in range(size) if not x*m % size}
        check(down == cut, "image of a cyclic torsion layer")
    check([sum(min(2, max(0, a-v)) for a in (3, 3, 1, 1)) for v in range(4)]
          == [6, 4, 2, 0], "tower lengths")
    print(f"Period tests {cases}. Cyclic images 5000.")


# All subspaces of F_2^3, represented as sets of three-bit integers.
V = frozenset(range(8))
O = frozenset({0})


@lru_cache(None)
def span(gens):
    out = {0}
    for g in gens:
        out |= {v ^ g for v in out}
    return frozenset(out)


def dim(a):
    return len(a).bit_length() - 1


@lru_cache(None)
def join(a, b):
    return span(a | b)


@lru_cache(None)
def dist(a, b):
    return dim(a)+dim(b)-2*dim(a & b)


def subspaces():
    return {span(frozenset(g)) for g in product(range(8), repeat=3)}


def flags():
    spaces = subspaces()
    chains = [(O, a, b, V) for a, b in product(spaces, repeat=2)
              if dim(a) == 1 and dim(b) == 2 and a < b]
    check((len(spaces), len(chains)) == (16, 21), "Fano plane")
    for c in chains:
        piv = {a: frozenset(i for i in range(3) if dim(a & c[i]) < dim(a & c[i+1]))
               for a in spaces}
        for a, b in product(spaces, repeat=2):
            check(len(piv[a]) == dim(a), "preserved marginal")
            check(piv[a & b] <= piv[a] & piv[b], "intersection inclusion")
            check(len(piv[a] ^ piv[b]) <= dist(a, b), "cut contraction")
            if a in c:
                check(piv[a & b] == piv[a] & piv[b], "fixed test pairing")
    bases = [b for b in permutations(range(1, 8), 3) if span(b) == V]
    adapted = {}
    for c in chains:
        adapted[c] = {b for b in bases if all(sum(v in a for v in b) == dim(a) for a in c)}
    for a, b in product(chains, repeat=2):
        check(bool(adapted[a] & adapted[b]), "pair splits")
    # Check the minor formula directly by projection, including tied scores.
    for a in spaces:
        admissible = [j for j in combinations(range(3), dim(a))
                      if len({tuple((v >> k) & 1 for k in j) for v in a}) == len(a)]
        for u in product(range(-2, 3), repeat=3):
            opt = min(sum(u[i] for i in j) for j in admissible)
            layers = -2 * dim(a)
            for t in range(-1, 3):
                cut = span(tuple(1 << i for i in range(3) if u[i] >= t))
                layers += dim(a & cut)
            check(opt == layers, "minimum minor weight")
    for a, z, b, w in product(spaces, repeat=4):
        check(dist(a & b, z & w) + dist(join(a, b), join(z, w))
              <= dist(a, z) + dist(b, w), "sorting")
    print("Common bases 441. Pivot pairs 5376. Minor minima 2000. Sorts 65536.")


def two_tests():
    # Units of 1/4. The two nonpreferred lines get height one.
    cuts = [a for a in subspaces() if a <= frozenset(range(4))]
    line = frozenset((0, 1))
    ht = {a: int(dim(a) == 1 and a != line) for a in cuts}
    zeros = [a for a in cuts if not ht[a]]
    rho = {a: frozenset(i for i, (x, y) in enumerate(((O, line), (line, frozenset(range(4)))))
                       if dim(a & x) < dim(a & y)) for a in cuts}

    def excess(a, z):
        return 2*(len(rho[a] & rho[z])-dim(a & z))

    def cost(a, z):
        flipped = frozenset(1-i for i in rho[a])
        return 4*(ht[a]+ht[z]) + 2*(len(rho[a] ^ rho[z]) + len(flipped ^ rho[z]))

    for a, z in product(cuts, repeat=2):
        check(0 <= excess(a, z) <= ht[a]+ht[z]-ht[join(a, z)]-ht[a & z], "test")
    for z in cuts:
        parts = []
        for a in zeros:
            w1 = ht[z] - ht[join(a, z)]
            parts.append((dim(a), w1, w1-excess(a, z)))
        for (_, u, v), (_, s, t) in zip(sorted(parts), sorted(parts)[1:]):
            check(0 <= u <= s <= ht[z] and 0 <= v <= t <= ht[z], "two parts")
    for a, z, b, w in product(cuts, repeat=4):
        check(cost(a & b, z & w) + cost(join(a, b), join(z, w))
              <= cost(a, z) + cost(b, w), "two-test cost")
    check(max(excess(a, z) for a, z in product(cuts, repeat=2)) == 2,
          "nontrivial reduction")
    print("Plane test inequalities 25. Paired cost sorts 625.")


def packets():
    failures = 0
    for w, d in product((4, 8, 16), (4, 8, 16)):
        for x, b, i, j in product(range(w), range(4), range(2), range(2)):
            raw = x - b*j
            image = (raw % w + b*i) % d
            intended = (x + b*(i-j)) % d
            if image != intended:
                check(raw < 0 and w % d != 0, "gate disagreement")
                failures += 1
    check(failures > 0, "wrap counterexample")
    for base, digits in ((2, 2), (2, 3), (4, 2)):
        size = base**digits
        pairs = set()
        for word in product(range(base), repeat=digits):
            for y in range(size):
                partial = 0
                for pos, b in enumerate(word):
                    for event, offset in product((0, 1), range(size)):
                        z = y - partial - event*b*base**pos
                        after = (z + event*b*base**pos + offset) % size
                        check((after-offset) % size == (y-partial) % size,
                              "shift after reduction")
                    partial += b*base**pos
                pairs.add((y, (y-partial) % size))
        check(len(pairs) == size**2, "joint endpoint bijection")
    check(len({(a+b) % 4 for a,b in product(range(2), repeat=2)}) == 3,
          "failed place values")
    for x, y in product(range(-5, 6), repeat=2):
        count = sum((x >= i) != (y >= i) for i in range(-4, 6))
        check(count == abs(x-y), "shared threshold")
    print(f"Wrap disagreements {failures}. Three schedules. Shared thresholds 121.")


if __name__ == "__main__":
    descent()
    flags()
    two_tests()
    packets()
