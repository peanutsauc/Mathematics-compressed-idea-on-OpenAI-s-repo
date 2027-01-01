"""Independent checks of the parameter formula. No external dependencies."""
from itertools import combinations
from math import gcd
from pathlib import Path
from sys import argv

from spectrum import M, cuts, frames, intervals, spectrum, value


def direct(A, h):
    # Bit n is present exactly when the integer n occurs in the sumset.
    a,b,c = sorted(x-min(A) for x in A)[1:]
    bits = 1
    for _ in range(h):
        bits |= (bits << a) | (bits << b) | (bits << c)
    return bits.bit_count()


def independent(h):
    # Exhaust the diameter bound from section 6, plus the two sparse layers.
    result = {direct((0,1,h+1,(h+1)**2),h)}
    result.update(direct((0,1,p,h*p+1),h) for p in range(2,h+1))
    for c in range(3,h*h+1):
        for a,b in combinations(range(1,c),2):
            if a+b <= c and gcd(a,b,c) == 1:
                result.add(direct((0,a,b,c), h))
    return result


def check(limit):
    if not __debug__:
        raise RuntimeError("run without -O to keep assertions enabled")
    table = Path(__file__).with_name("sizes.txt").read_text().splitlines()
    # The worked example exercises a chain of length three.
    u, v = (-2,-1,1,2), (0,-4,3,1)
    terms = list(cuts(u,v))
    assert terms == [(4,1,2), (5,1,1), (6,1,1)]
    assert [value(h,3,4,terms) for h in range(1,9)] == [4,10,19,29,38,46,54,62]
    assert direct((0,1,2,11),5) == direct((0,3,5,9),5) == 36
    count = checks = longest = 0
    for p,q,u,v,A in frames(limit):
        count += 1
        full = list(cuts(u,v))
        longest = max(longest,len(full))
        assert p*q - sum(a*b for _,a,b in full) == max(A)-min(A)
        assert sum(a+b for _,a,b in full) <= 2*(p+q)
        assert all(d >= q for d,_,_ in full)
        for h in sorted({q-1,q,limit,2*limit+3}):
            n = value(h,p,q,full)
            assert n == value(h,p,q,cuts(u,v,h))
            assert direct(A,h) == n, (h,u,v,A,n,full)
            checks += 1
    print(count, "frames,", checks, "direct comparisons, longest list", longest)
    for h in range(1,limit+1):
        ans = spectrum(h)
        exact = independent(h)
        assert ans.keys() == exact, (h, ans.keys() ^ exact)
        assert all(direct(A,h) == size for size,A in ans.items())
        assert min(ans)==3*h+1 and max(ans)==M(h)
        assert (M(h)-7 in ans) == (h == 3)
        if h >= 6:
            assert set(range(20)) - {M(h)-t for t in ans} == {7}
        if h <= len(table):
            assert table[h-1] == f"{h} {len(ans)} " + intervals(ans).replace(", ", " ")
        print(h, len(ans), "sizes, matches direct enumeration", flush=True)


if __name__ == "__main__":
    check(int(argv[1]) if len(argv)>1 else 9)
