"""Exact finite tests for Chapters 26–33. Run with Python 3.10 or later."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, isqrt


def check(condition, name):
    if not condition:
        raise AssertionError(name)


def support():
    # Mean and signed half-difference on two equally weighted coordinates.
    grid = [Q(i, 2) for i in range(-6, 7)]
    points = list(product(grid, repeat=2))

    def optimum(m, a):
        return m, max(a-1, 0) + min(a+1, 0)

    def sq(p):
        return p[0]**2 + p[1]**2

    def distance2(x, y):
        return sq((x[0]-y[0], x[1]-y[1]))

    for m, a in points:
        x = optimum(m, a)
        for u, v in points:
            degree = m*u + a*v - abs(v)
            check(degree <= x[0]*u+x[1]*v, "support")
            check(2*degree-sq((u, v)) <= sq(x)-distance2(x, (u, v)), "objective")
            check(distance2(x, optimum(u,v)) <= distance2((m,a), (u,v)), "Lipschitz")
        check(m*x[0]+a*x[1]-abs(x[1]) == sq(x), "attainment")
    check(optimum(0, Q(3, 2))[1] == Q(1, 2) and optimum(0, 3)[1] == 2, "scaling")
    print(f"Two-coordinate support, objective and contraction: {len(points)**2} pairs.")


def conditioning():
    for r in range(2, 258):
        # A vanishing slice with a nonvanishing conditional bias, exam 2.
        w = Q(1, r)
        p = Q(r-2, 2*(r-1))
        mean = w + (1-w)*p
        covariance = w+(1-w)*p*p-mean*mean
        check(mean == Q(1,2), "fair")
        check(covariance == Q(1,4*(r-1)) <= Q(1,2*r), "covariance")
        var = mean*(1-mean)/r + Q(r-1,r)*covariance
        check(w*(1-mean)**2 <= var, "conditional Jensen")
    # For independent bits condition on every symmetric event up to 9 copies.
    cases = 0
    for r in range(1, 10):
        for mask in range(1, 1 << (r+1)):
            weights = [comb(r,k) if (mask >> k) & 1 else 0 for k in range(r+1)]
            total = sum(weights)
            cond = Q(sum(k*c for k,c in enumerate(weights)), r*total)
            check(Q(total,2**r)*(cond-Q(1,2))**2 <= Q(1,4*r), "symmetric event")
            cases += 1
    print(f"Conditioning: {cases} symmetric events and 256 rare-event examples.")


def tree():
    # A tripod has three unit rays, distance x+y across rays.
    # Uniform leaves are the three endpoints. The barycenter is the origin.
    # After n steps the current radius is j/n. A leaf on the same ray
    # raises j by one, a different ray reduces it by one.
    paths = {0: 1}
    for n in range(1, 51):
        new = Counter()
        for j, count in paths.items():
            new[j+1] += count
            new[abs(j-1)] += 2*count
        check(sum(new.values()) == 3**n, "tripod paths")
        check(sum(j*j*c for j,c in new.items()) <= n*3**n, "variance bound")
        paths = new
    check(Q(3,40)+Q(1,50) < Q(1,10), "exam threshold")
    check(Q(5,12501) < Q(1,50)**2 == Q(5,12500), "strict tree size")
    check(Q(2,21)+Q(1,210) == Q(1,10), "good leaves")
    print("Equal-weight interpolation on the tripod through 50 steps.")


def toggles():
    # Check both factorizations on an actual two-copy table at rho = 1/256.
    m = 256
    # Each single toggle has m-1 marker strings. Both toggles have one.
    multiplicities = [0, m-1, m-1, 1]
    row, col, table = [0]*m, [0]*m, {}
    offset = 0
    for d in (1, 2, 3):
        size = multiplicities[d]
        side = isqrt(size-1)+1
        check(offset+side <= m, "squares fit")
        for j in range(side):
            row[offset+j] = col[offset+j] = d
        for j in range(size):
            table[offset+j//side, offset+j%side] = d
        offset += side
    counts = Counter()
    for i, j in product(range(m), repeat=2):
        d = table.get((i,j),0)
        counts[d] += 1
        check(bool(d)*row[i] == d == bool(d)*col[j], "two descriptions")
    check(counts[0] == (m-1)**2, "zero entries including holes")
    for d in range(1, 4):
        check(counts[d] == multiplicities[d], "vector multiplicity")
    for h,x,i,g in product(range(2), range(16), range(2), range(16)):
        aux, payload = h, x
        for _ in range(2):
            aux ^= i
            payload ^= aux*g
        check((aux,payload) == (h,x ^ (i*g)), "restore auxiliary bit")
    # A larger table can be tested by counting each Hamming weight.
    for e in range(8, 21):
        m = 2**e
        n = 2*(isqrt(m)//8)
        sides = sum(comb(n,j)*(1+isqrt((m-1)**(n-j)-1)) for j in range(1,n+1))
        check(sides <= m**(n//2), "marker capacity")
    print("65,536 marker cells, 1,024 gate tests and 13 square capacity tests.")


def repair(table, unit, reverse=False):
    # All margins must be multiples of the unit. Zip the missing row and
    # column lists. Repeated labels restore many units to the same row.
    n = len(table)
    part = [[x-x%unit for x in row] for row in table]
    rows, cols = [], []
    for i in range(n):
        a = sum(table[i])-sum(part[i])
        b = sum(r[i] for r in table)-sum(r[i] for r in part)
        check(a % unit == b % unit == 0, "dyadic margins")
        rows.extend([i]*(a//unit))
        cols.extend([i]*(b//unit))
    if reverse:
        cols.reverse()
    for i,j in zip(rows,cols,strict=True):
        part[i][j] += unit
    check(list(map(sum,part)) == list(map(sum,table)), "row projection")
    check(list(map(sum,zip(*part))) == list(map(sum,zip(*table))), "column projection")
    check(all(x%unit == 0 for r in part for x in r), "balanced refinement")
    discarded = sum(x%unit for r in table for x in r)
    moved = sum(max(0,x-y) for r,s in zip(table,part) for x,y in zip(r,s))
    check(moved <= discarded, "mass moved")
    return part, moved


def margins():
    # Enumerate all nonnegative 4-by-4 integer tables with all margins four.
    rows = [r for r in product(range(5), repeat=4) if sum(r) == 4]
    count = 0
    for a,b,c in product(rows,repeat=3):
        d = tuple(4-x-y-z for x,y,z in zip(a,b,c))
        if min(d) < 0:
            continue
        for unit in (2,4):
            repair((a,b,c,d),unit)
            repair((a,b,c,d),unit,True)
        count += 1
    check(count == 10147, "table enumeration")
    total = [[1+4*int(i == j) for j in range(4)] for i in range(4)]
    for shift in (0,1):
        out = [[4*(int(i == j)+int((i+shift)%4 == j)) for j in range(4)]
               for i in range(4)]
        moved = sum(max(0,x-y) for r,s in zip(total,out) for x,y in zip(r,s))
        check(moved == 12, "exam repair")
    print(f"Balanced tables: {count}. Repairs: {4*count}.")


def probes():
    # Binomial blocks and their inverses. Nonzero rational scalars test
    # the matrix formula independently of the algebraic unit condition.
    entries = 0
    for z in (Q(-1), Q(1), Q(2,3), Q(-5,2)):
        for size in range(1, 14):
            for i,j in product(range(size),repeat=2):
                value = sum(z**i*comb(i,r)*(-1)**(r-j)*comb(r,j)*z**(-j)
                            for r in range(j,i+1))
                check(value == int(i == j), "binomial inversion")
                entries += 1
            coeff = [Q((-1)**j*(2*j+1)) for j in range(size)]
            for j in range(3*size):
                row = sum(z**j*comb(j,i)*coeff[size-1-i] for i in range(size))
                check(row == coeff_at_degree(j, z, size), "row advance")

    # Finite meshes with the same inequalities as the two threshold tests.
    # Check all ordered pairs via a running minimum of l_i - i.
    comparisons = 0
    for L,r0,k0,den,alpha in [(4,2,16,64,Q(1,2)),(8,4,32,512,Q(1,4)),
                               (16,8,64,4096,Q(1,8))]:
        J = k0*L**2
        check(2*(L*r0+1) <= alpha*den and 2 <= alpha*k0, "mesh")
        for step in range(-8*r0, 10):
            last, minimum = -1, k0+1
            for i in range(J):
                xi = i*den//J
                mark = max(0,min(den,L*(step*(den//8)+r0*xi)))
                cut = k0*mark//den
                minimum = min(minimum, cut-i)
                check(last <= cut and cut-i <= minimum+alpha*k0, "first threshold")
                if step == -r0//2:  # x = -r0/16 = -4*C0
                    check(i+k0-cut <= J, "second threshold")
                last = cut
                comparisons += 1
    print(f"Binomial inverse entries: {entries}. Threshold positions: {comparisons}.")


def coeff_at_degree(j, z, size):
    # Direct recurrence modulo X^size for multiplication by z*(1+X).
    f = [Q((-1)**r*(2*r+1)) for r in range(size)]
    for _ in range(j):
        f = [z*(x+y) for x,y in zip(f,[Q(0)]+f)]
    return f[-1]


if __name__ == "__main__":
    support()
    conditioning()
    tree()
    toggles()
    margins()
    probes()
