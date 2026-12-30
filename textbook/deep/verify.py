"""Reproduce the finite checks in Proofs. Run with Python 3.10+."""
from fractions import Fraction as Q
from itertools import product
from math import comb, gcd, isqrt
import envelopes
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
LEAN = (HERE.parents[1] / "lean" / "Deep.lean").read_text(encoding="utf8")
MOTION = (HERE.parents[1] / "lean" / "Motion.lean").read_text(encoding="utf8")


NEWTON = (HERE.parents[1] / "lean" / "Newton.lean").read_text(encoding="utf8")
DISCOVERY = (HERE.parents[1] / "lean" / "Discovery.lean").read_text(encoding="utf8")


ANCHORS = (HERE.parents[1] / "lean" / "Anchors.lean").read_text(encoding="utf8")
CENTRAL = (HERE.parents[1] / "lean" / "Central.lean").read_text(encoding="utf8")


ISOGENY = (HERE.parents[1] / "lean" / "Isogeny.lean").read_text(encoding="utf8")


PERIODS = (HERE.parents[1] / "lean" / "Periods.lean").read_text(encoding="utf8")
LAYERS = (HERE.parents[1] / "lean" / "Layers.lean").read_text(encoding="utf8")
REPETITION = (HERE.parents[1] / "lean" / "Repetition.lean").read_text(encoding="utf8")


CUT_BALANCE = (HERE.parents[1] / "lean" / "CutBalance.lean").read_text(encoding="utf8")
PACKING = (HERE.parents[1] / "lean" / "Packing.lean").read_text(encoding="utf8")

VERTICAL = (HERE.parents[1] / "lean" / "Vertical.lean").read_text(encoding="utf8")
TERMS = (HERE.parents[1] / "lean" / "Terms.lean").read_text(encoding="utf8")
READINGS = (HERE.parents[1] / "lean" / "Readings.lean").read_text(encoding="utf8")
PROBES = (HERE.parents[1] / "lean" / "Probes.lean").read_text(encoding="utf8")

SQUARE_LEAN = {
    chapter: (HERE.parents[1] / "lean" / (module + ".lean")).read_text(encoding="utf8")
    for module, chapters in {
        "Degree": ("SquareRules", "Relaxation"),
        "Delays": ("Delays", "PolynomialLab"), "Bins": ("Budgets",),
        "Shells": ("Shells",), "Area": ("Area",),
        "GaussianLimit": ("GaussianLimit",),
        "Witness": ("Witness", "Selection", "Synchronization", "Amplification"),
        "Menu": ("Minimax",), "Mixture": ("Mixture", "FlagLaws"),
        "Differences": ("Pascal",), "Excess": ("Excess",), "Ramps": ("Ramps",),
        "ThresholdCost": ("Slack",), "Losses": ("ProbeBound",)
    }.items() for chapter in chapters
}


def check(ok, name):
    if not ok:
        raise AssertionError(name)


def row_bounds():
    # Arbitrary signed 2-by-2 matrices. Rank is determined independently
    # for each U. A zero expansion is counted for divisibility only.
    def det(M):
        a, b, c, d = M
        return a*d-b*c
    matrices = list(product(range(-2, 3), repeat=4))
    trials = 0
    for U in matrices:
        rank = 2 if det(U) else int(any(U))
        for V in product((-1, 0, 1), repeat=4):
            for m in (2, 6, 9):
                D = det(tuple(x+m*y for x,y in zip(U, V)))
                unit = m**(2-rank)
                check(D % unit == 0, "divisibility")
                check(D == 0 or abs(D) >= unit, "nonzero lower bound")
                trials += 1
    # Check the equality classification with no approximate logarithms.
    # Full rank requires equal Smith factors and equal singular values.
    equal = 0
    for A in matrices:
        if not any(A):
            continue
        a,b,c,d = A
        s = sum(x*x for x in A)
        h = gcd(*A)
        if det(A):
            zero_gap = abs(det(A)) == h*h and s == 2*abs(det(A))
        else:
            zero_gap = s == h*h
        pattern = (all(abs(x) in (0,h) for x in A)
                   and all(not x*y for x,y in ((a,b),(c,d),(a,c),(b,d))))
        check(zero_gap == pattern, "height equality")
        equal += 1
    print(f"Row expansion {trials} cases. Height equality {equal} cases.")


# Coefficients in ascending order in Q[t]/(t^3+2t^2-8t+2).
def multiply(u,v):
    c = [Q(0)]*5
    for i,x in enumerate(u):
        for j,y in enumerate(v):
            c[i+j] += x*y
    for k in (4,3):
        c[k-1] -= 2*c[k]
        c[k-2] += 8*c[k]
        c[k-3] -= 2*c[k]
    return tuple(c[:3])


def norm(a):
    u = a
    v = multiply(a,(0,1,0))
    w = multiply(a,(0,0,1))
    return (u[0]*(v[1]*w[2]-v[2]*w[1]) - u[1]*(v[0]*w[2]-v[2]*w[0])
            + u[2]*(v[0]*w[1]-v[1]*w[0]))


def descent():
    def P(x):
        return x**3+2*x*x-8*x+2
    a,b,c = 2,-8,2
    D = a*a*b*b-4*b**3-4*a**3*c-27*c*c+18*a*b*c
    check(D == 4*389 and 4*D < 81*81, "Minkowski bound")
    check(all(389 % n for n in range(2,isqrt(389)+1)), "prime discriminant factor")
    check([P(x) for x in (-5,-4,0,1,2)] == [-33,2,2,-3,2], "root boxes")
    check([(x,P(x)%3) for x in range(3)] ==
          [(x,(x-1)*(x*x+1)%3) for x in range(3)], "factor at three")
    for p,values in [(5,[2,2,2,3,1]),(7,[2,4,2,2,3,4,4])]:
        check([P(x)%p for x in range(p)] == values, "root test")
    check(norm((0,1,0)) == -2 and norm((-1,1,0)) == 3, "principal primes")
    k = (1,Q(-1,2),0)
    u = multiply(k,(0,0,1))
    w = (-6,7,2)
    check(u == (1,-4,2) and norm(u)==1, "norm-one unit")
    check(multiply(k,multiply(w,w)) == (13,2,0), "twist square identity")
    check(norm((5,1,0)) == 33, "dyadic norm")
    # Verify each stated point by substitution. Local point uses Y squared.
    def E(x,y):
        return y*y+y-x**3-x*x+2*x
    def F0(x,y):
        return y*y-x**3+2*x*x+8*x+2
    def F1(x,y):
        return y*y-x**3+4*x*x+32*x+16
    check(E(0,0)==E(1,0)==F1(13,33)==0 and F0(5,0)==-33, "points")
    root=1
    for n in range(3,81):
        if (root*root-33) % (2**(n+1)):
            root += 2**(n-1)
        check((root*root-33) % (2**(n+1)) == 0, "dyadic lifting")
    def rows(f,p):
        return [sum(f(x,y)%p==0 for y in range(p)) for x in range(p)]
    triples=[rows(f,3) for f in (E,F0,F1)]
    check(triples == [[2,2,1],[2,2,1],[0,1,0]], "ordinate lists")
    e,f,g = [sum(row)+1 for row in triples]
    check(Q(g*g,e*f) == Q(1,9), "Euler ratio at three")
    check(rows(E,2)==[2,2] and Q(2,1+sum(rows(E,2)))==Q(2,5), "E at two")
    print("Cubic field, witnesses, lifting through 2^81 and local counts passed.")


def motion():
    # Independent finite calculation of D_j L_i + L_i D_j on basis masks.
    def act(mask, i, insert):
        bit = 1 << i
        if bool(mask & bit) == insert:
            return 0, mask
        sign = (-1)**((mask & (bit-1)).bit_count())
        return sign, mask ^ bit

    cases = 0
    for q in range(1, 9):
        for mask, i, j in product(range(1 << q), range(q), range(q)):
            a, u = act(mask, i, True)
            b, v = act(u, j, False)
            c, w = act(mask, j, False)
            d, z = act(w, i, True)
            for out in {mask, v, z}:
                check(a*b*(v == out) + c*d*(z == out) == (i == j and out == mask),
                      "exterior identity")
            cases += 1
    # Check adjacent binomial ratios at both endpoints and at rational z.
    levels = 0
    for q in range(2, 61):
        for k in range(4, 4*q + 1):
            z = Q(k, 4)
            l = max(1, int(q/(1+z)))
            for degree, target in ((l, z), (q-l, 1/z)):
                r = comb(q, degree)
                plus = Q(comb(q, degree+1), r)
                minus = Q(comb(q, degree-1), r)
                check(target/8 <= plus <= 8*target, "upper wire")
                check(1/(8*target) <= minus <= 8/target, "lower wire")
                levels += 1
    # t = ln(a/b). Remove logarithms and multiply all terms by b**n.
    samples = 0
    for n, a, b in product(range(1, 65), range(1, 13), range(1, 13)):
        terms = [comb(n, k)*a**(n-k)*b**k for k in range(n+1)]
        total = (a+b)**n
        peak = max(terms)
        check(sum(terms) == total and peak <= total <= (n+1)*peak,
              "coefficient bound")
        k, rem = divmod((n+1)*b, a+b)
        expected = [k] if rem else [k-1, k]
        check([j for j, val in enumerate(terms) if val == peak] == expected,
              "maximizing exponents")
        samples += 1
    check((HERE/"Thresholds.svg").read_text(encoding="utf8") ==
          envelopes.svg(envelopes.thresholds, envelopes.THRESHOLD_TITLE),
          "Threshold graph drift")
    check((HERE/"Coefficient-envelopes.svg").read_text(encoding="utf8") == envelopes.svg(),
          "Figure 8.1 differs from plotted data")
    print(f"Exterior signs {cases} cases. Wire rounding {levels}. Binomial modes {samples}.")


def sources():
    for f in HERE.glob("*.md"):
        text=f.read_text(encoding="utf8")
        prose = re.sub(r"^```.*?^```$|\$`[^`]+`\$", "", text, flags=re.M|re.S)
        for url in re.findall(r"\]\(([^)]+)\)",prose):
            if url.startswith("https://"):
                continue
            file,_,fragment=url.partition("#")
            path=(f.parent/file).resolve() if file else f
            check(path.is_file(), url)
            if fragment and file.endswith(".lean"):
                first,_,last=fragment.lstrip("L").partition("-L")
                block=path.read_text(encoding="utf8").splitlines()[int(first)-1:int(last or first)]
                check(any(line.startswith("theorem ") for line in block), url)
        for code in re.findall(r"^```lean\n(.*?)\n```$",text,re.S|re.M):
            source = {"Motion": MOTION, "Newton": NEWTON, "Discovery": DISCOVERY,
                      "Derivative": ANCHORS, "Central": CENTRAL, "Isogeny": ISOGENY,
                      "Periods": PERIODS, "Detection": LAYERS, "Assembly": REPETITION,
                      "Coupling": CUT_BALANCE, "Packing": PACKING,
                      "Vertical": VERTICAL, "Grading": VERTICAL, "Gaussian": VERTICAL,
                      "Extremal": TERMS, "Twists": TERMS,
                      "Mean": READINGS, "Readings": READINGS, "Probes": PROBES,
                      **SQUARE_LEAN}.get(f.stem, LEAN)
            check(code in source, "Lean listing drift in "+f.name)
    print("Source paths and Lean listings checked.")


if __name__=="__main__":
    row_bounds()
    descent()
    motion()
    sources()
