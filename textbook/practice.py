"""Generate closed-book exercises or check their exact components. Python 3.10+."""
import argparse
from fractions import Fraction
import json
from pathlib import Path
from random import Random
import sys


def items(seed):
    """Return separate prompt and solution records for each lesson."""
    rng = Random(seed)
    pick = rng.randint
    problems = []
    keys = {}

    def add(lesson, prompt, answer, reason):
        name = f"{seed}/{lesson}"
        problems.append(dict(id=name, lesson=lesson, prompt=prompt))
        keys[name] = dict(id=name, answer=answer, justification=reason)

    s, n = pick(1, 8), pick(1, 6)
    add("1.2",
        f"Sites are (0,0), ({3*s},0), (0,{4*s}). For a common label on a set, "
        "charge half the convex hull perimeter times log2(label size), counting a "
        f"segment twice. All labels have size {2**n}. Return [cost of one shared "
        "label, total cost of three independent pair labels]. Explain whether the "
        "cost comparison alone constructs a restriction.",
        [6*s*n, 12*s*n],
        f"The side lengths are {3*s}, {4*s}, {5*s}. The common label uses half their "
        f"sum and the pair labels use all of it. Multiply by {n}. A monotone gives "
        "a necessary inequality only.")

    p, a, k = rng.choice([2, 3, 5, 7]), pick(0, 3), pick(1, 4)
    loss = Fraction(2*p**(a+k), p**k+1)
    add("2.1",
        f"The Smith factors are {p**a} and {p**(a+k)}. Set p={p}, "
        "L=log(2)-log(sum_j p^(-v_p(d_j))) using natural logs. Return "
        "[numerator, denominator] of exp(L) in lowest terms. Explain what rank "
        "modulo p forgets as the larger valuation increases.",
        [loss.numerator, loss.denominator],
        f"The valuations are {a} and {a+k}. Invert the mean of their two weights. "
        "Increasing the positive second valuation changes this mean without "
        "changing the number of zero valuations.")

    p, m = rng.choice([2, 3, 5, 7]), pick(2, 9)
    diff = Fraction((p*p-1)*(m-1)**2, 2)
    add("3.2",
        f"Let c=1/{p}. Law A gives equal masses to (1,1), ({m},{m}) and law B "
        f"to (1,{m}), ({m},1). With Z=xU+yV and F=E log((1+Z)/(c+Z)), find the "
        "xy coefficient of F_A-F_B near zero. Return [numerator, denominator] "
        "in lowest terms. Explain why single-coordinate samples miss the difference.",
        [diff.numerator, diff.denominator],
        f"The quadratic term is ({p*p}-1) E[Z^2]/2, whose mixed term uses 2UV. "
        f"The mixed moments differ by ({m}-1)^2/2. The two marginals agree.")

    w, h = pick(5, 10), pick(5, 10)
    i, j = pick(2, w-1), pick(2, h-1)
    u, v = pick(1, i-1), pick(j+1, h)
    codim = i*j+u*v-u*j
    add("4.2",
        f"Use monomials x^a y^b with 0<=a<{w}, 0<=b<{h}. Two projections keep "
        f"coefficients in rectangles (a<{i}, b<{j}) and (a<{u}, b<{v}). "
        "Return [rank of the combined map, dimension of its kernel]. Explain why "
        "adding the separate ranks overcounts.",
        [codim, w*h-codim],
        f"The visible coordinates form a union. Its overlap has {u*j} monomials, "
        f"so subtract that count once and subtract the rank from {w*h}.")

    w, x, y = (pick(2, 8) for _ in range(3))
    a, b, c = (pick(1, 4) for _ in range(3))
    path = w*x*y-a*a*y-b*b*w
    tri = path-c*c*x+2*a*b*c
    add("5.3",
        f"A symmetric matrix has diagonal ({w},{x},{y}) and entries "
        f"M12={a}, M23={b}, M13=t. An input theorem identifies the Euler "
        "characteristic with the determinant for forests of nonzero edges. "
        f"Return [det at t=0, det at t={c}, does that theorem by itself identify "
        f"the Euler characteristic at t={c} (1 yes, 0 no)]. Explain the two "
        "kinds of new determinant terms.",
        [path, tri, 0],
        f"The added transposition gives -{x*c*c} and two oriented cycles give "
        f"+{2*a*b*c}. The triangle violates the forest hypothesis. Its Euler "
        "characteristic is undecided by that theorem.")

    a, b, i, j = (pick(2, 8) for _ in range(4))
    t = pick(-7, 7)
    add("6.3",
        f"The pairing matrix is H=[[{a},1],[1,{b}]]. Replace the two bases by "
        f"columns of S=[[{i},{t}],[0,1]] and T=[[1,0],[{t},{j}]]. "
        "Return [absolute determinant of H, absolute determinant of S^t H T, "
        "factor by which volume changes]. Explain which entries do not affect "
        "the factor and why.",
        [a*b-1, (a*b-1)*i*j, i*j],
        f"The off-diagonal entries of the two triangular matrices do not affect "
        f"their determinants. Multiplicativity gives the index product {i*j}.")

    r, C = pick(1, 5), pick(1, 12)
    b, k = pick(4*r, 110), pick(1, 4*r)
    bound = min(Fraction(1), Fraction(8*C, b*k))
    add("7.2",
        f"Pad the positive eigenvalues of a random PSD matrix of rank at most "
        f"{4*r} to {4*r} entries with zeros. Suppose E[2 sum_j (lambda_j-1/4)^2] "
        f"<= {C}/{b}. Using only the contribution of zeros and Markov's inequality, "
        f"bound the probability of at least {k} zeros. Cap at one and return "
        "[numerator, denominator] in lowest terms. Does the argument exhibit "
        "a particular successful sample?",
        [bound.numerator, bound.denominator],
        f"The event costs at least {k}/8 in the nonnegative sum. Divide the mean "
        "bound by this amount and cap at one. This gives no witness. A bound of "
        "one does not even imply that a better sample exists.")

    r, a, b = pick(1, 4), pick(1, 10), pick(2, 5)
    p = rng.choice([3, 5, 7, 11])
    q = pick(-2, 2)
    unit = Fraction(a*(p+1-q), b**r*p)
    add("8.1",
        f"Near zero take holomorphic f(z)={a} z^{r}+O(z^{r+1}), "
        f"g(z)={b} z+O(z^2). Multiply f/g^{r} by the inverse local factor "
        f"1-({q})*{p}^(-1-z)+{p}^(-1-2z). Return [order at zero, numerator, "
        "denominator] of the resulting order and reduced leading coefficient. "
        "Explain why the factor changes the coefficient or leaves it unchanged.",
        [0, unit.numerator, unit.denominator],
        f"The orders cancel and the quotient tends to {a}/{b}^{r}. The multiplier "
        f"at zero is ({p}+1-({q}))/{p}, a nonzero value. It equals one exactly "
        "when the trace is one.")
    return problems, keys


def unique_fields(pairs):
    record = dict(pairs)
    if len(record) != len(pairs):
        raise ValueError("duplicate JSON field")
    return record


def grade(lines, keys):
    seen = set()
    passed = 0
    for n, line in enumerate(lines, 1):
        record = json.loads(line, object_pairs_hook=unique_fields)
        if type(record) is not dict or record.keys() != {"id", "answer", "justification"}:
            raise ValueError(f"line {n}: expected id, answer and justification")
        name, answer, reason = (record[k] for k in ("id", "answer", "justification"))
        if type(name) is not str or name not in keys or name in seen:
            raise ValueError(f"line {n}: unknown or repeated id")
        if type(answer) is not list or any(type(x) is not int for x in answer):
            raise ValueError(f"line {n}: answer must be an array of integers")
        if type(reason) is not str or not reason.strip():
            raise ValueError(f"line {n}: missing justification")
        seen.add(name)
        ok = answer == keys[name]["answer"]
        print(name, "correct" if ok else "revise")
        passed += int(ok)
    missing = keys.keys() - seen
    if missing:
        raise ValueError("missing ids: " + ", ".join(sorted(missing)))
    print(f"Exact answers {passed}/{len(keys)}. Justifications require separate review.")
    return int(passed != len(keys))


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("mode", choices=["questions", "key", "grade"])
    cli.add_argument("seed", type=int)
    cli.add_argument("responses", nargs="?", type=Path)
    args = cli.parse_args()
    if (args.mode == "grade") != (args.responses is not None):
        cli.error("only grade takes a responses file and it is required")
    problems, keys = items(args.seed)
    if args.mode == "grade":
        try:
            with args.responses.open(encoding="utf-8-sig") as answers:
                return grade(answers, keys)
        except (ValueError, OSError) as exc:
            print(f"Invalid submission: {exc}", file=sys.stderr)
            return 2
    for record in (problems if args.mode == "questions" else keys.values()):
        print(json.dumps(record))
    return 0


if __name__ == "__main__":
    sys.exit(main())
