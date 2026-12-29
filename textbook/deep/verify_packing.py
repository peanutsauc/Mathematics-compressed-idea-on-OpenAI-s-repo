"""Exact finite computations for Chapters 20 through 25. Python 3.10+."""
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from verify_finiteness import O, V, check, dim, join, subspaces


def center():
    # Use scores in units of log(2)/2 and r = theta = 1/2.
    # A flag is +1 on a line and -1 on the remaining coordinates.
    spaces = subspaces()
    lines = sorted((u for u in spaces if dim(u) == 1), key=sorted)
    pairs = [(a, b, a & b, join(a, b)) for a, b in product(spaces, repeat=2)]
    # Multiply D_z by six and by a common positive denominator. The sign
    # tests, submodularity and the minimizers are unchanged.
    @lru_cache(None)
    def mass(line, a, sign, z):
        high = dim(a & line)
        return (high * (1 << (4 + sign*(1-z))) +
                (dim(a)-high) * (1 << (4 + sign*(-1-z))))

    tests = 0
    for root in lines:
        for x, y in combinations(lines, 2):
            old = [V]
            for z in range(-3, 4):
                cost = {a: 2*mass(root, a, -1, z)
                        - mass(x, a, 1, z) - mass(y, a, 1, z) for a in spaces}
                for a, b, meet, union in pairs:
                    check(cost[a] + cost[b] >= cost[meet] + cost[union], "submodular")
                    tests += 1
                best = min(cost.values())
                good = [a for a in spaces if cost[a] == best]
                largest = O
                for a in good:
                    largest = join(largest, a)
                check(largest in good, "largest minimizing cut")
                check(all(largest <= previous for previous in old), "all levels nest")
                if z == -3:
                    check(good == [V], "full below range")
                old = good
            check(old == [O], "empty above range")
    print(f"Submodularity tests {tests}. Center families {len(lines)*21}.")


def coupling():
    # Lattice of ideals for a five-point partial order, with one point of
    # zero limiting mass. Rows are the increments of nu_i / N in integer units.
    pred = (0, 0, 1, 3, 2)
    rows = ((3, 0, 1), (1, 1, 0), (0, 2, 2), (0, 0, 0), (1, 1, 3))
    full = (1 << len(rows))-1
    ideals = [u for u in range(full+1)
              if all(not (u >> i & 1) or u & p == p for i, p in enumerate(pred))]

    def chains(u):
        if u == full:
            yield (u,)
        for v in ideals:
            if u != v and (u & v) == u:
                for tail in chains(v):
                    yield (u,) + tail

    def law(u):
        return tuple(sum(r[j] for i, r in enumerate(rows) if u >> i & 1)
                     for j in range(3))

    def draw(v, i, j):
        return Q(v[i]*v[j], sum(v)) if sum(v) else Q(0)

    @lru_cache(None)
    def rho(u, i, j):
        return sum((draw(r, i, j) for k, r in enumerate(rows) if u >> k & 1), Q(0))

    for u, v, i, j in product(ideals, ideals, range(3), range(3)):
        check(rho(u,i,j)+rho(v,i,j) == rho(u & v,i,j)+rho(u | v,i,j), "valuation")
        check(rho(u,i,j) == rho(u,j,i) and rho(u,i,j) >= 0, "symmetric")
        check(sum(rho(u,i,l) for l in range(3)) == law(u)[i], "marginal")
    diagonal = sum(rho(full,i,i) for i in range(3))
    count = maximal = 0
    for chain in chains(0):
        total = Q(0)
        for u, v in zip(chain, chain[1:]):
            w = tuple(y-x for x,y in zip(law(u),law(v)))
            total += sum(draw(w,i,i) for i in range(3))
        count += 1
        check(total <= diagonal, "agreement increases on refinement")
        if len(chain) == len(rows)+1:
            maximal += 1
            check(total == diagonal, "independent of the maximal chain")
    check(maximal > 1 and sum(draw(law(full),i,i) for i in range(3)) < diagonal,
          "strict change on refinement")
    print(f"Conditional laws on {count} chains, including {maximal} maximal chains.")


def variation():
    # Average over exact rational subintervals of the shared rounding shift.
    grid = [Q(i, 7) for i in range(-28, 29)]
    for x in grid:
        def rounded(y, j):
            return (y + Q(2*j+1, 14)) // 1
        check(sum(rounded(x,j) for j in range(7)) == 7*x, "unbiased rounding")
        for y in grid:
            if x <= y:
                check(all(rounded(x,j) <= rounded(y,j) for j in range(7)),
                      "same shift keeps cuts nested")

    trials = 0
    for r, q, root, dest, trial in product([Q(1,10),Q(1,3),Q(1,2),Q(9,10)],
                                          [Q(1,4),Q(2,3),Q(3,4)], range(-2,3),
                                          range(-2,3), range(-2,3)):
        theta = 1-r

        def cost(z, y):
            return (z-root)**2/(2*r)+(z-y)**2/(2*theta)

        d = Q((root-dest)**2)
        gap = cost(trial,dest)-d/2
        check(2*r*theta*gap == (trial-theta*root-r*dest)**2, "contract targets")
        shrunk = cost((1-q)*root+q*trial, (1-q)*root+q*dest)-q*q*d/2
        check(shrunk == q*q*gap and 0 <= shrunk <= q*gap, "contract both")
        trials += 1
    print(f"Rounding grid {len(grid)}. Contraction trials {trials}.")


if __name__ == "__main__":
    center()
    coupling()
    variation()
