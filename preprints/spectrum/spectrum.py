"""Four-point spectrum via the arithmetic formula in README.md. Python 3.10+."""
from argparse import ArgumentParser
from itertools import permutations
from math import comb, gcd


def M(n):
    return comb(n+3, 3) if n >= 0 else 0


def box(n, p, q):
    return M(n) - M(n-p) - M(n-q) + M(n-p-q)


def degree(u):
    return sum(abs(x) for x in u) // 2


def neg(v):
    return tuple(-x for x in v)


def add(u, v):
    return tuple(x+y for x, y in zip(u, v))


def grids(h):
    """Nondecreasing primitive rows up to overall sign. Keep support at least 3."""
    for a in range(-h, 0):
        for b in range(a, (-a)//3 + 1):
            if -a-min(0,b) > h:
                continue
            for c in range(b, (-a-b)//2 + 1):
                d = -a-b-c
                u = a,b,c,d
                if degree(u) <= h and not (b == c == 0) and gcd(*u) == 1:
                    yield u


def certificate(u, v):
    """Return the raw height vector (0,a,b,c) or None for a failed frame test."""
    _, i,j,k = u
    _, x,y,z = v
    a, b, c = j*z-k*y, k*x-i*z, i*y-j*x
    if a and b and c and a != b and a != c and b != c and gcd(a,b,c) == 1:
        return (0, a, b, c)
    return None


def frames(h):
    """Degree-bounded frames modulo harmless sign and permutation symmetries."""
    rows = sorted((degree(u),u) for u in grids(h))
    signed = {}
    for q, w in rows:
        for v in sorted(set(permutations(w))):
            if v < neg(v):
                signed.setdefault(q, []).append(v)
    for p,u in rows:
        if u > tuple(sorted(neg(u))):
            continue
        ties = tuple(i for i in range(3) if u[i] == u[i+1])
        for q in range(p, h+1):
            for v in signed.get(q, ()):
                if any(v[i] > v[i+1] for i in ties):
                    continue
                if degree(add(u,v)) < q or degree(add(u,neg(v))) < q:
                    continue
                if (raw := certificate(u,v)) is not None:
                    yield p,q,u,v,raw


def cuts(u,v,h=None):
    """Emit the shift, width and height of every nonzero correction.
    For reduced inputs we may skip subtrees starting beyond the cutoff h.
    """
    stack = [(u,v), (u,neg(v))]
    while stack:
        r,s = stack.pop()
        a = b = 0
        for x,y in zip(r,s):
            if x < 0 < y:
                a += min(-x,y)
            elif y < 0 < x:
                b += min(x,-y)
        if a and b:
            w = add(r,s)
            d = degree(w)
            if h is None or d <= h:
                yield d,a,b
                stack.extend(((r,w),(w,s)))


def value(h,p,q,terms):
    return box(h,p,q) - sum(box(h-d,a,b) for d,a,b in terms)


def spectrum(h):
    """Map each attainable size to one explicit set, keeping the first hit only."""
    if h < 1:
        raise ValueError("the order must be positive")
    base = h+1
    seen = {M(h): (0,1,base,base*base)}
    for p in range(2, h+1):
        seen.setdefault(M(h)-M(h-p), (0,1,p,1+h*p))
    for p,q,u,v,raw in frames(h):
        size = value(h,p,q,cuts(u,v,h))
        if size not in seen:
            seen[size] = tuple(x-min(raw) for x in sorted(raw))
    return seen


def intervals(seq):
    parts = []
    for n in sorted(seq):
        if parts and parts[-1][1] + 1 == n:
            parts[-1][1] = n
        else:
            parts.append([n,n])
    return ", ".join(str(a) if a == b else f"{a}-{b}" for a,b in parts)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("h", type=int)
    parser.add_argument("--witnesses", action="store_true")
    args = parser.parse_args()
    found = spectrum(args.h)
    print("order", args.h, "count", len(found))
    print("sizes", intervals(found))
    print("gaps", intervals(set(range(3*args.h+1, M(args.h)+1))-found.keys()) or "none")
    if args.witnesses:
        for n in sorted(found):
            print(n, *found[n])
