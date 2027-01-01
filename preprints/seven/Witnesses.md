# Filling the other nineteen positions

[Theorem and exclusion proof](README.md) · [Finite witnesses](small.csv) · [Verification](check.py)

We construct every defect from 0 to 19 except 7 when $`h\ge6`$, and every one through 12 except 7 when $`h=4,5`$. The three-direction construction adapts [Zhang, Lemma 7.2](https://arxiv.org/abs/2610.02216) by allowing a direction just beyond the threshold. The four-direction construction below supplies 13, 16 and 19. We use Zhang's Proposition 5.1 for 17.

## 1. Two tests for a construction

Write a relation in coordinates indexed by $`0,1,2,3`$ and let a prime on a vector mean removal of coordinate zero. For $`A=\{0,a,b,c\}`$, if zero-sum rows $`u,v`$ satisfy

```math
               u'\times v'=\pm(a,b,c),\qquad \gcd(a,b,c)=1,
```

they form an integral basis of the homogeneous relation lattice. Indeed, append a third projected row with dot product one against the normal. The determinant is a unit. Every integral vector orthogonal to the normal then has third coefficient zero. Restore coordinate zero by homogeneity.

We will count all collision pairs using this basis. When three points in a fiber would require signed steps $`u,v`$ from a common vertex, their negative parts must overlap in mass by at least $`d(u)+d(v)-h`$. This follows by taking their coordinatewise maximum, as in §2 of the [gap proof](README.md). Ruling out triples makes the pair count exact.

## 2. Sums of three basic defects

Let $`h\ge17`$. Choose $`r,s,b`$ independently from $`h+1,h,h-1,h-2`$. Define $`\alpha`$ by the following rule.

- For odd $`b`$, take $`(b-1)/2`$.
- For $`4\mid b`$, take $`b/2-1`$.
- Otherwise take $`b/2-2`$.

These choices are coprime to $`b`$ and lie between $`b/2-2`$ and $`b/2`$, inclusively. Set

```math
 x=b-\alpha,\qquad \beta=r+\alpha-s,\qquad
 D=rb-\beta x,\qquad A=\{0,x,b,D\}.
```

Then $`D/b=(\alpha/b)r+(1-\alpha/b)s-\alpha(1-\alpha/b)\ge h-2-b/4>h/2`$. In particular the entries increase strictly. A basis by the cross-product test is

```math
 R=(-\alpha,b,-x,0),\qquad S=(s-\alpha-1,\beta,-r,1).
```

Here $`0<\beta<b`$, $`s-\alpha-1>0`$ and $`x<r`$ from the displayed bounds. The three directions $`R,S,S-R`$ have degrees $`b,r,s`$ respectively.

**Exhaustion.** For a vector of degree at most $`h`$, the sum over any subset of coordinates has absolute value at most $`h`$. Therefore

```math
 |Dz_3|=|x(z_1+z_2)+\alpha z_2|\le bh .
```

Thus $`|z_3|\le1`$. If zero, only $`\pm R`$ can occur since $`2b>h`$. Otherwise change sign to write the vector as $`S+jR`$. For $`j\ge1`$ the third entry has magnitude at least $`r+x>h`$. For $`j\le-2`$ the second has magnitude at least $`2b-\beta\ge 3b/2-3>h`$. Only $`j=0,-1`$ remain. A listed direction of degree $`h+1`$ is simply absent.

**No triples.** In basis coordinates the allowable steps, up to sign, are $`(1,0),(0,1),(-1,1)`$. Any triangle uses all three, hence contains signed $`R,S`$ steps at a common vertex. The four possible overlaps are bounded by $`\max(\alpha,x,\beta)\le b/2+3<h-4`$ by inspection of their signs. A common vertex would require at least $`h-4`$.

So the defect is $`M_{h-r}+M_{h-s}+M_{h-b}`$ with $`M_{-1}=0`$. Sums of three members of $`\{0,1,4,10\}`$ in the desired interval give

```math
           0,1,2,3,4,5,6,8,9,10,11,12,14,15,18 .
```

## 3. Four directions for 13, 16 and 19

Here the box geometry is useful again. We design two relations so that their degree norm on integer combinations is close to a multiple of the maximum norm. The first square of coefficients contains four unsigned directions. The next square is outside the degree cutoff.

Put $`h=2m+e`$ with $`e\in\{0,1\}`$, $`t=h(h-1)/2`$ and retain $`h\ge17`$. Use the following sets $`A=\{0,a,b,c\}`$.

| Defect | Condition | $`a`$ | $`b`$ | $`c`$ |
|---|---|---|---|---|
| 13 | $`e=0`$ | $`m-1`$ | $`t-m`$ | $`t`$ |
| 13 | $`e=1`$ | $`1`$ | $`t-2m`$ | $`t`$ |
| 16 | $`e=0`$ | $`1`$ | $`t-3m+3`$ | $`b+2m-1`$ |
| 16 | $`e=1`$ | $`2`$ | $`t-4m+1+(m\bmod2)`$ | $`b+4m`$ |
| 19 | either | $`1`$ | $`\lceil(h-2)^2/2\rceil`$ | $`b+h-1-e`$ |

All entries increase. In the first row $`t\equiv1\bmod (m-1)`$. In the fourth row $`b`$ is odd. Thus every row is primitive.

For a directly checkable certificate, set

```math
 u=m(1,-1,-1,1)+U,\qquad
 v=m(-1,1,-1,1)+V.
```

The last column lists the four integers $`h-d(w)`$ in the order $`w=u,v,u+v,u-v`$.

| Defect and case | $`U`$ | $`V`$ | Differences from the cutoff |
|---|---|---|---|
| 13 even | $`(0,0,1,-1)`$ | $`(1,0,0,-1)`$ | $`1,1,1,0`$ |
| 13 odd | $`(1,0,-1,0)`$ | $`(1,0,0,-1)`$ | $`0,2,0,0`$ |
| 16 even | $`(-1,2,0,-1)`$ | $`(0,1,1,-2)`$ | $`2,1,0,0`$ |
| 16 odd, $`m`$ even | $`(1,1,-1,-1)`$ | $`(1,1,0,-2)`$ | $`1,2,0,0`$ |
| 16 odd, $`m`$ odd | $`(0,2,-1,-1)`$ | $`(0,2,0,-2)`$ | $`2,1,0,0`$ |
| 19 even | $`(0,1,0,-1)`$ | $`(1,0,1,-2)`$ | $`1,2,1,0`$ |
| 19 odd | $`(0,1,-1,0)`$ | $`(1,0,0,-1)`$ | $`1,2,0,1`$ |

To verify the table, multiply out $`(u_2v_3-u_3v_2,u_3v_1-u_1v_3,u_1v_2-u_2v_1)`$. The entries give $`(a,b,c)`$ in each row. For instance, in the even 16 row the two vectors are $`(m-1,2-m,-m,m-1)`$ and $`(-m,m+1,1-m,m-2)`$. The cross product gives $`(1,2m^2-4m+3,2m^2-2m+2)`$. Their sum is $`(-1,3,1-2m,2m-3)`$ and difference is $`(2m-1,1-2m,-1,1)`$. Taking positive parts gives degrees $`2m-2,2m-1,2m,2m`$.

**Why this list is exhaustive.** By the first test, every relation is $`iu+jv`$. Put $`k=\max(|i|,|j|)`$. The unperturbed degree equals $`m(|i-j|+|i+j|)=2mk`$. Every correction row satisfies $`d(U),d(V)\le2`$. Hence

```math
                  d(iu+jv)\ge(2m-4)k .
```

For $`k\ge2`$ this exceeds $`2m+e`$. For $`k=1`$ we get exactly the four unsigned directions in the table.

**Why every pair counts.** In basis coordinates any fiber has range at most one in each coordinate. Three points would occupy three corners of a unit square, with signed $`u,v`$ at their right angle. For every sign choice the negative supports intersect in one position, of overlap at most $`m+2<h-4`$. They need at least $`h-4`$. Thus every nonsingleton fiber has size two. Summing $`M_j`$ for the four entries $`j`$ of the last column gives the indicated defect. The two rows for 13 exhibit different degree patterns with the same total loss.

## 4. The remaining value and small orders

For 17 use [Zhang, Proposition 5.1](https://arxiv.org/abs/2610.02216), applicable for $`h\ge9`$. With $`v=h-1`$, $`u=v-2`$, take $`\{0,u-1,u+v-1,uv\}`$ if $`3\nmid v`$ and $`\{0,u,2v-1,uv\}`$ otherwise. The construction gives eighteen pairs with one triple fiber. Its three edges lose only two values, explaining the correction to seventeen.

This completes every positive assertion for $`h\ge17`$. For the remaining orders the finite certificate [small.csv](small.csv) contains 12 rows for each of $`h=4,5`$ and 19 for each $`6\le h\le16`$. For each row, form a set by inserting $`ia+jb+kc`$ for $`0\le i\le h`$, $`0\le j\le h-i`$, $`0\le k\le h-i-j`$. Subtract its size from $`M_h`$. [check.py](check.py) checks equality with the indicated defect and exact coverage of the required pairs of order and defect. All remaining summands are zeros, so this is a direct finite proof of existence. No bound on the diameter of arbitrary four-sets enters the argument. ∎
