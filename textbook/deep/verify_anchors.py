"""Exact finite checks for Chapters 11–13. Run with Python 3.10 or later.

These checks audit the examples and the rational inequalities. They do not
certify the analytic continuation or any cohomological comparison theorem.
"""
from fractions import Fraction as Q
from math import factorial, gcd
from itertools import product


def check(test, message):
    if not test:
        raise AssertionError(message)


def fiber(d, p):
    return 1+sum((y*y-x**3+d*d*x) % p == 0 for x, y in product(range(p), repeat=2))


def descent():
    for d in (1, 5):
        check([fiber(d,p) for p in (3,7)] == [4,8], "torsion fibers")
        for x in range(1, 128, 2):
            if x != d:
                num, den = d*(x+d), x-d
                g = gcd(num,den)
                check((num//g) % 2 == 0 or (den//g) % 2 == 0, "translation at 2")
    check(fiber(1,5)==8, "ordinary fiber")
    check((-4)**3 - 25*(-4)==6**2, "rank-one point")
    check(2**3+4*2==4**2 and 5**3+100*5==25**2, "dual point images")
    for a, modulus in ((2,125), (10,25)):
        squares = {w*w % modulus for w in range(modulus)}
        for u,v in product(range(modulus), repeat=2):
            if u % 5 or v % 5:
                check((a*u**4+(100//a)*v**4)%modulus not in squares,
                      f"primitive class {a} modulo {modulus}")
    for a,b in product(range(24),repeat=2):
        if gcd(gcd(a,b),24)==1 and all(
            (a*a+e*b*b)%24 in {x*x%24 for x in range(24)} for e in (5,-5)
        ):
            check(b%12==0,"square residues")
    print("Local fibers, isogeny witnesses, both primitive quartics and square residues passed.")


def heights():
    total=0
    for u,v in product(range(-160,161),range(1,161)):
        if gcd(u,v)!=1 or u in (0,5*v,-5*v):
            continue
        x,y = (u*u+25*v*v)**2,4*u*v*(u*u-25*v*v)
        m=max(abs(u),v)
        check(2500%gcd(x,y)==0 and m**4<=x<=676*m**4 and abs(y)<=104*m**4,
              "cancellation and bounds")
        total+=1
    check(Q((16+25)**2,4*(-4)*(16-25))==Q(41**2,12**2), "doubling")
    check(41**2-5*12**2==31**2 and 41**2+5*12**2==49**2, "shifted squares")
    check(2500<14**3 and Q(11,4)**4/Q(5,4)<Q(720,14), "lower height")
    check(4**3*676<Q(8,3)**11*Q(5,4),"generation")
    print(f"Height bounds for {total} coprime pairs, doubling and generator bounds passed.")


def eta(limit):
    # Coefficients of q times the two squared eta products through q^limit.
    a=[0]*(limit+1)
    a[1]=1
    for step in (4,8):
        for j in range(step,limit+1,step):
            for _ in range(2):
                for i in range(limit,j-1,-1):
                    a[i]-=a[i-j]
    return a


def series(x,n):
    return sum(x**j / factorial(j) for j in range(n+1))


def analytic():
    a=eta(256)
    twist=[x*(0,1,-1,-1,1)[n%5] for n,x in enumerate(a)]
    check([i for i,x in enumerate(twist[:10]) if x]==[1,9],"first tail term")
    check(all(not x or (n%4==1 and n%5) for n,x in enumerate(twist)), "support")
    primes=[p for p in range(3,257) if all(p%k for k in range(2,p))]
    for p in primes:
        check(a[p]==p+1-fiber(1,p),"untwisted trace")
        if p!=5:
            check(twist[p]==p+1-fiber(5,p),"twisted trace")
    check(series(Q(1),3)==Q(8,3) and Q(8,3)+Q(1,24)*Q(5,4)<Q(11,4), "e")
    check(series(Q(9,5),6)>6 and series(Q(4,5),2)>2,"tail constants")
    check(series(Q(13,8),5)>5,"logarithm")
    check(Q(8,9)>Q(20,27) and Q(13,4)+Q(20,27)==Q(431,108)<4,"derivative")
    check(Q(11,5)**2<5 and 8/(Q(11,5)*Q(15,16))==Q(128,33)<4,"square")
    print(f"Two eta series through 256, {len(primes)} odd primes and exact exponential bounds passed.")


def val(x,p):
    def exponent(k):
        if not k:
            raise ValueError("valuation at zero")
        j=0
        while k%p==0:
            k//=p
            j+=1
        return j
    return exponent(x.numerator)-exponent(x.denominator)


def central():
    # The rational factors can vary independently in this test.
    ex=(Q(1),Q(1,4),Q(4,3),Q(10,7),Q(5,2))
    count=0
    for p in (2,3,5,7):
        for l,b,d,e in product(ex,repeat=4):
            m=val(b*d,p)
            z=val(l*e,p)+val(d/e,p)-m
            check(z==val(l/b,p),"contraction")
            count+=1
    check(val(Q(1,3),3)==-1 and val(Q(3,4),3)==1, "prime three")
    check(val(Q(1,4),2)==-2, "prime two")
    print(f"{count} valuation contractions and the two reference primes passed.")


def companions():
    for d in (1,5):
        for p in (3,7,11,13,17,19,23,29,31,37,41,43):
            other=1+sum((y*y-x**3-4*d*d*x)%p==0 for x,y in product(range(p),repeat=2))
            check(other == fiber(d,p), "local isogeny")
    for d,expected in ((1,[1,7]*4),(5,[5,3]*4)):
        check([u*(u*u+d*d)//2%8 for u in range(1,16,2)]==expected, "dyadic table")
    check((2**2+1)%5==0, "Hensel seed")
    x,y=Q(5),Q(25)
    check(y*y==x**3+100*x, "point on companion")
    image=((x+100/x)/4,y*(1-100/x**2)/8)
    slope=Q(-6,-4)
    check(image==(slope*slope+4,-slope*(slope*slope+4)), "reverse isogeny")
    for a,b in product(range(-60,61),range(1,61)):
        if a and gcd(a,b)==1:
            check(400%gcd(a*a+100*b*b,4*a*b)==0, "height scaling")
    check(Q(1,2)*4/4**2==Q(1,8), "rank zero factors")
    check(Q(1,2)*Q(1,2)*8/2**2==Q(1,2), "rank one factors")
    print("Companion fibers, both dyadic tables, generator image and isogeny factors passed.")


if __name__=="__main__":
    descent()
    heights()
    analytic()
    central()
    companions()
