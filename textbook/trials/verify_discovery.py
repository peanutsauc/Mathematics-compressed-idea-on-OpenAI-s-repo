"""Exact checks for Chapters 9-10 and the independent transfer questions.

This tests examples, not participants or the truth of any BSD statement.
Run with Python 3.10+. Uses only the standard library.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, gcd
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent


def check(ok, label):
    if not ok:
        raise AssertionError(label)


def prefixes():
    leaves = list(product((0, 1), repeat=3))
    words = [w for k in range(4) for w in product((0, 1), repeat=k)]
    mask = [sum(1 << j for j, leaf in enumerate(leaves)
                if leaf[:len(w)] == w) for w in words]
    for selection in range(1 << len(words)):
        seen = total = 0
        for i, group in enumerate(mask):
            if selection & (1 << i):
                total |= group
                if group & seen:
                    check(group & seen == group, "crossing prefixes")
                else:
                    seen |= group
        check(seen == total, "cover misses leaves")
    # A crossing row and column with zero sums can have a nonzero union.
    cell = [1, -1, -1, 0]
    check(cell[0]+cell[1] == cell[0]+cell[2] == 0 != sum(cell[:3]),
          "crossing obstruction")
    # 3b >= 2n is the exact integer cut in Section 9.11.
    for n in range(1, 65):
        gone = sum(comb(n,b) for b in range(n+1) if 3*b >= 2*n)
        if n == 6:
            check((gone, 2**n-gone) == (22, 42), "six copies")
        # Markov bound with multiplier 2^b, cleared by cubing.
        check(gone**3 * 2**(2*n) <= 3**(3*n), "tail bound")
    check(2*Q(3,2)**8 < 257, "price improvement")
    print("Prefix families", 1 << len(words), "and 64 exact tail bounds passed.")


def denominator(n, primes):
    m = 1
    for p in primes:
        power = 1
        while power*p <= 2**n:
            power *= p
        m *= power
    return m


def approximation():
    for n in range(7, 101):
        m = denominator(n, (3,5,7))
        check(m*105 >= 2**(3*n) and m >= 2**(2*n), "rounding in 9.8")
    for n in range(28, 129):
        primes = (5,7,11,13)
        m = denominator(n, primes)
        z = ((m+6**n//2)//(6**n))*6**n
        c = Q(z,m)
        check(2*4**n >= 5005*3**n, "threshold in E")
        check(abs(c-1)*2**n <= 1, "real place")
        check(c.numerator % 6**n == 0 and gcd(c.denominator,6)==1, "two and three")
        d = c.denominator
        for p in primes:
            power = 1
            while d%p == 0:
                d //= p
                power *= p
            check(power <= 2**n, "local cap")
        check(d==1, "other denominators")
    print("94 rounding bounds and 101 rational approximations passed.")


def rank(rows):
    a = [[Q(x) for x in row] for row in rows]
    i = 0
    for col in range(len(a[0])):
        j = next((j for j in range(i,len(a)) if a[j][col]),None)
        if j is None:
            continue
        a[i],a[j] = a[j],a[i]
        a[i] = [x/a[i][col] for x in a[i]]
        for j in range(i+1,len(a)):
            if a[j][col]:
                a[j] = [x-a[j][col]*y for x,y in zip(a[j],a[i])]
        i += 1
    return i


def transfer():
    labels = "RRRBBGGG"
    sizes = [2,5,11,4,7,1,3,8]
    scores = [4,13,31,-4,5,8,14,29]
    rows = [[int(c==k) for k in "RBG"]+[r] for c,r in zip(labels,sizes)]
    measured = (1,3,5,6)
    check(rank([rows[i] for i in measured])==rank(rows)==4, "measurement rank")
    check([scores[i] for i in measured] == [13,-4,8,14], "given scores")
    check(rank([row+[x] for row,x in zip(rows,scores)])==4, "score solution")
    # Check same-shape, same-size data independently for every list up to length 5.
    reference = {}
    for length in range(6):
        for xs in product(range(8), repeat=length):
            key = (tuple(sorted(labels[i] for i in xs)),sum(sizes[i] for i in xs))
            value = sum(scores[i] for i in xs)
            check(reference.setdefault(key, value)==value, "comparison")
    for sign in (1,-1):
        anchors = dict(R=5,B=4,G=1)
        values = [sign**((r-anchors[c])%2) for c,r in zip(labels,sizes)]
        check(all(values[i]==1 for i in measured), "phase")
        check(values[0]==sign, "distinguishes assignments")
    exponents = [0,1,2,4]
    check([sum(min(a,j) for a in exponents) for j in range(1,6)] ==
          [3,5,6,7,7], "lengths")
    for n in range(1, 65):
        for r in range(1, 9):
            check((Q(2**n+1,2**n)**r).denominator == 2**(r*n),
                  "counterfeit denominator")
    print("Transfer comparisons on 37,449 lists, phase witnesses, lengths and 512 denominators passed.")


def matrix_lab():
    # Evaluate the determinant by the permutation formula, without Smith form.
    def det(m):
        return sum(sign*m[0][i]*m[1][j]*m[2][k]
                   for i,j,k,sign in [(0,1,2,1),(1,2,0,1),(2,0,1,1),
                                      (0,2,1,-1),(2,1,0,-1),(1,0,2,-1)])

    u, d = (1,2,-1), (2,3,5)
    k = ((-2,1,0), (1,0,1))
    for v in k:
        check(sum(a*b for a,b in zip(u,v)) == 0, "kernel vector")
    check(det(((1,0,0), *k)) == 1, "integral basis")
    g = [[sum(a*b*c for a,b,c in zip(x,y,d)) for y in k] for x in k]
    check(g == [[11,-4],[-4,7]], "induced map")
    for j in range(1,33):
        h = [[j*j*g[0][0], j*g[0][1]], [j*g[1][0], g[1][1]]]
        check(6*(h[0][0]*h[1][1]-h[0][1]*h[1][0]) == 366*j*j, "index square")
    for z in range(-100,101):
        a = [[6*u[i]*u[j]+(z*d[i] if i==j else 0) for j in range(3)]
             for i in range(3)]
        check(det(a)==366*z*z+30*z**3, "pencil identity")

    chapter = (HERE/"Matrix.md").read_text(encoding="utf8")
    lab = (HERE.parents[1]/"lean"/"MatrixLab.lean").read_text(encoding="utf8")
    listings = re.findall(r"^`{3}lean\n(.*?)\n`{3}$",chapter,re.S|re.M)
    check(len(listings)==1 and listings[0] in lab, "matrix listing")
    print("Matrix lattice, 32 indices, 201 pencil values and Lean listing checked.")


def resources():
    for name in ("FirstAttempt.md","Transfer.md","Examiner.md"):
        text = (HERE/name).read_text(encoding="utf8")
        check(text.count("$" + chr(96)) == text.count(chr(96) + "$"),
              "inline delimiters")
        for url in re.findall(r"\]\(([^)]+)\)", text):
            check(name == "Examiner.md", "external cue on candidate sheet")
            check((HERE/url).is_file(), "exam link")
    print("Separate candidate sheets and examiner references checked.")


if __name__ == "__main__":
    prefixes()
    approximation()
    transfer()
    matrix_lab()
    resources()
