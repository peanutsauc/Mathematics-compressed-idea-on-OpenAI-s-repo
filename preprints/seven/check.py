"""Check the finite witness certificate and independently test the large families."""
from collections import Counter
from itertools import combinations, product
from math import comb, gcd
from pathlib import Path
import csv
import sys

HERE = Path(__file__).resolve().parent
TARGET = set(range(20)) - {7}


def M(n):
    return comb(n + 3, 3)


def spectrum(h):
    return TARGET if h >= 6 else TARGET & set(range(13))


def defect(h, A):
    assert tuple(sorted(set(A))) == A and len(A) == 4 and A[0] == 0
    _, x, y, z = A
    bits = 1
    for _ in range(h):
        bits = bits | bits << x | bits << y | bits << z
    return M(h) - bits.bit_count()


def direct(h, A):
    # A separate method, with multiplicities of unordered representations.
    _, a, b, c = A
    return Counter(i*a + j*b + k*c for i in range(h+1)
                   for j in range(h-i+1) for k in range(h-i-j+1))


def discover():
    # Find positive examples only. Failure to find one would prove nothing.
    print("h,defect,a,b,c")
    for h in range(4, 17):
        todo = spectrum(h).copy()
        for c in range(3, (h+1)**2+1):
            if not todo:
                break
            for a in range(1, c//2+1):
                for b in range(a+1, c-a+1):
                    if gcd(a,b,c) > 1:
                        continue
                    delta = defect(h,(0,a,b,c))
                    if delta in todo:
                        print(h,delta,a,b,c,sep=",")
                        todo.remove(delta)
        assert not todo, (h,todo)


def three(h, i, j, k):
    r, s, b = h-i, h-j, h-k
    alpha = (b-1)//2 if b%2 else b//2 - (1 if b%4 == 0 else 2)
    x = b-alpha
    beta = r+alpha-s
    return 0, x, b, r*b-beta*x


def four(h, d):
    m, e = divmod(h,2)
    t = h*(h-1)//2
    if d == 13:
        return (0,1,t-2*m,t) if e else (0,m-1,t-m,t)
    if d == 16:
        a, b = (2,t-4*m+1+m%2) if e else (1,t-3*m+3)
        return 0, a, b, b+a*(h-1)
    assert d == 19
    b = ((h-2)**2+1)//2
    return 0, 1, b, b+h-1-e


def seventeen(h):
    v = h-1
    u = v-2
    if v%3:
        return 0, u-1, u+v-1, u*v
    return 0, u, 2*v-1, u*v


def chart():
    """Verify the printed four-direction table by polynomial identities."""
    import re
    from ast import literal_eval
    rows = []
    for line in (HERE / "Witnesses.md").read_text(encoding="utf8").splitlines():
        entries = re.findall(r"\x60(\([^()]+\))\x60",line)
        if line.startswith("| ") and len(entries)==2:
            rows.append((int(line.split()[1]), *map(literal_eval,entries),
                         tuple(map(int,line.split("|")[-2].strip(" $" + chr(96)).split(",")))))
    assert [r[0] for r in rows] == [13,13,16,16,16,19,19]
    # For each row let m=m0+step*t for t>=0. Take three values of t.
    # The cross products and normal coordinates have degree at most two.
    # The last two rows for 16 require the parity of m to be fixed.
    for (d,U,V,deficits),(m0,step,e) in zip(rows,[
            (9,1,0),(8,1,1),(9,1,0),(8,2,1),(9,2,1),(9,1,0),(8,1,1)]):
        assert sum(U)==sum(V)==0 and sum(map(abs,U))<=4 and sum(map(abs,V))<=4
        assert sum(M(j) for j in deficits)==d
        for t in range(3):
            m=m0+step*t
            h=2*m+e
            u=tuple(x+m*y for x,y in zip(U,(1,-1,-1,1)))
            v=tuple(x+m*y for x,y in zip(V,(-1,1,-1,1)))
            n=tuple(u[i]*v[j]-u[j]*v[i] for i,j in [(2,3),(3,1),(1,2)])
            assert (0,*n)==four(h,d)
            assert all(x*y>0 for x,y in zip(u,(1,-1,-1,1)))
            assert all(x*y>0 for x,y in zip(v,(-1,1,-1,1)))
            assert max(map(abs,u+v))<=m+2
            vectors=[u,v,tuple(x+y for x,y in zip(u,v)),tuple(x-y for x,y in zip(u,v))]
            if t==0:
                first=vectors
            if t==1:
                # Each coordinate is affine and stays on one side of zero,
                # so each positive-part sum is affine on the entire ray.
                for v0,v1 in zip(first,vectors):
                    assert all(x*(y-x)>=0 for x,y in zip(v0,v1))
            assert tuple(h-sum(max(0,x) for x in z) for z in vectors)==deficits
    print(len(rows),"printed rows verified on their polynomial parameter ranges")


def verify():
    assert __debug__, "Run without Python optimization"
    chart()
    keys = set()
    with (HERE/"small.csv").open(encoding="utf8") as src:
        for row in list(csv.reader(src))[1:]:
            h, d, *tail = map(int,row)
            A = (0,*tail)
            assert (h,d) not in keys
            keys.add((h,d))
            assert M(h)-len(direct(h,A)) == defect(h,A) == d
    assert keys == {(h,d) for h in range(4,17) for d in spectrum(h)}
    assert defect(3,(0,1,3,4)) == 7
    print(len(keys),"positive certificates checked twice, h = 4 to 16")
    count = 0
    for h in range(17,61):
        got = set()
        for args in product((-1,0,1,2), repeat=3):
            A = three(h,*args)
            d = sum(M(i) if i>=0 else 0 for i in args)
            assert defect(h,A) == d, (h,A,args)
            got.add(d)
            count += 1
        for d in (13,16,17,19):
            A = seventeen(h) if d == 17 else four(h,d)
            assert defect(h,A) == d, (h,A,d)
            if h <= 30:
                fibers = direct(h,A)
                assert max(fibers.values()) == (3 if d==17 else 2)
                assert list(fibers.values()).count(3) == int(d==17)
            got.add(d)
            count += 1
        assert got & set(range(20)) == TARGET
    print(count,"sampled family instances checked, h = 17 to 60")
    # Stress test only. The proof excluding seven works without a diameter bound.
    tested = 0
    for a,b,c in combinations(range(1,49),3):
        for h in range(4,13):
            assert defect(h,(0,a,b,c)) != 7
            tested += 1
    print(tested,"small instances with defect different from seven")


if __name__ == "__main__":
    if sys.argv[1:] == ["--discover"]:
        discover()
    else:
        if not __debug__:
            raise SystemExit("Run without -O")
        verify()
