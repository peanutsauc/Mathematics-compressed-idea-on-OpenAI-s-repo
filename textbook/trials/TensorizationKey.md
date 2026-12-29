# Solutions for From arithmetic degrees to independent scores

Retain a copy of the [first submission](Tensorization.md) before using these solutions. Allocate two marks for each of the three steps in every solution. A correct final estimate with missing hypotheses earns only the marks for the steps justified.

## 1. Imperfect support

Write $`d=d(x_1,x_2)`$ and $`E=\epsilon_1+\epsilon_2+\eta_1+\eta_2`$. The two values at their own flags give the two squared norms up to total error $`\eta_1+\eta_2`$. Subtracting the two cross values costs at most twice the pairing plus $`\epsilon_1+\epsilon_2`$. Thus the mixed expression is at least $`d^2-E`$. Its assumed upper bound gives
```math
d^2-Dd-E\le0,\qquad d\le(D+\sqrt{D^2+4E})/2 .
```
The second inequality uses the upper root and holds also for $`D=0`$.

On the real line take $`x_1=s`$, $`x_2=-s`$ and $`b_1(X)=b_2(X)=-X^2`$. Completing the square gives $`-X^2-x_i X\le s^2/4`$ at every real test. At the two distinguished points choose $`\eta_i=2s^2`$. Here $`D=0`$ and $`d=2|s|`$. These functions test the stated stability problem. They need not arise as degrees of a bundle.

In the arithmetic calculation, the same height function must occur in both degrees so it cancels. The local index representation, its four-point bound in both variables and contraction of the map from flags to local lattices then give $`D=\sum_v\alpha_v d(C_v,D_v)`$. The support property alone would not produce this estimate.

## 2. Small probabilities

For the indicator average $`F_r`$, summing the $`r`$ variances and the $`r(r-1)`$ ordered covariances gives
```math
\mathrm{Var}(F_r)\le
\frac{b(1-b)}r+\frac{(r-1)\kappa}{r^2}.
```
Conditional Jensen gives $`\theta_r(a_r-b)^2\le\mathrm{Var}(F_r)`$. Hence the bias is at most $`\sqrt{(b(1-b)+\kappa)/(r\theta_r)}`$. This tends to zero when $`\theta_r=r^{-1/2}`$.

For $`r\ge2`$ let an event of probability $`1/r`$ force all indicators to be one. Off the event take conditionally independent Bernoulli variables of parameter $`(r-2)/(2(r-1))`$. The unconditional means are $`1/2`$ and distinct covariances equal $`1/[4(r-1)]\le1/(2r)`$. This follows either by conditioning or from the variance of the conditional mean. Yet the conditional mean on the event is one for every $`r`$. Thus convergence need not hold for $`\theta_r=r^{-1}`$.

The common law lets us define a single $`F_r`$ and compare its unconditional second moment to its integral on the specified event. Pairwise moments by themselves give the formal variance expansion but do not supply this joint conditional random variable. Section 28.2 establishes the common law used there. Also the event in that chapter has fixed positive mass, and the conditional probability to be recovered is independent of the number of copies.

## 3. Extremality and the order of tests

A vector strictly dominating a different feasible vector is excluded by using the latter twice. Among the three candidates the middle vector is the mixture
```math
(2,1)=\tfrac13(0,3)+\tfrac23(3,0).
```
At either endpoint the zero coordinate forces both vectors in any dominated mixture to have that coordinate zero. Their other coordinates are at least three, so domination forces both equalities. Exactly the endpoints survive.

The displayed weights give the requested measure. Both endpoints have value $`1+e^{-3}`$, versus $`e^{-2}+e^{-1}`$ at the original budget. The gain factors as $`(1-e^{-1})(1-e^{-2})>0`$. This also illustrates why randomized replacement can improve the criterion even if one must keep the coordinate means exactly fixed.

A term of weight zero contributes zero whatever its discrepancy, so a nonzero error on just that atom can escape detection. After all atomic identifications, first minimize the distances of $`(x,y)`$ and $`(x,z)`$ in either order. The images of the two inner sums are then the corresponding target sums, by preservation of the midpoint and dilation. Minimize the distance between $`x+y`$ and $`x+z`$ before comparing the score law of the outer sum. Any further internal tests in $`x,y,z`$ must precede these if they themselves are composite.

## 4. Scales and trees

For fixed shift $`t`$ choose $`k`$ nearest to $`tm^2`$. With $`L_m=m^3`$ the modulus of continuity term is at most $`\omega(1/(2m^2))`$ and the endpoint term at most $`2\|g\|_\infty |k|/m^3`$, which both tend to zero. For $`L_m=m^2`$ take $`g(x)=\sin(\pi x)`$ and shift by one. The average over the unshifted grid tends along each parity to $`(-1)^{m+1}2/\pi`$ in the sense that the difference from this sequence tends to zero, by a Riemann sum. The shifted average is its negative. Every free ultrafilter selects one parity, giving different limits.

At the minimizer $`b`$ the tracking coordinate is at most $`3/40`$ by Markov. Error below $`1/50`$ gives bad weight less than $`3/40+1/50=19/200<1/10`$. The total product error bounds every coordinate error.

Write $`V\le5`$ for the mean squared distance to $`b`$. Convexity at fraction $`t`$ from $`b`$ to $`x`$ and minimality give a mean squared distance to $`x`$ at least $`V+(1-t)d(x,b)^2`$. Let $`t`$ decrease to zero. Now interpolate towards the next leaf with fraction $`1/(n+1)`$. Taking the last mean first, the negative curvature term uses that variance inequality and gives
```math
(n+1)^2a_{n+1}\le n^2 a_n+V
```
for the iterated mean squared error $`a_n`$ at the root. Since $`a_1=V`$, one gets $`a_n\le5/n`$. Choose $`n=12501`$ for strict error below $`(1/50)^2`$ on some list. The iteration assigns equal weights by induction. Each mean ignores scales above any fixed cutoff, so such a list can be taken below the cutoff.

## 5. Repairing a table

One unit means four words. Rounding leaves four on each diagonal and zero elsewhere. Each row and column lacks one unit. Let $`I`$ be the identity permutation matrix and $`P`$ the cyclic shift by one place. Two repairs in counts are $`8I`$ and $`4I+4P`$. In both cases, the rounded part occupies 16 words. Among the remaining four words per row, keep the one already at the designated target column of that row and reassign the other three. This preserves the first reading and moves $`12/32=3/8`$ of the joint outcomes for either repair. The general upper bound based solely on discarded mass is $`16/32`$.

Split eight-count cells into two groups of four and use a single group for a four-count cell. The resulting eight equal groups give a balanced three-bit refinement. Through this particular flag the distance of the two repaired flags is bounded by $`2\sqrt{\log 8-\log 4}=2\sqrt{\log 2}`$. The first repair actually has zero distance because the readings coincide. A chosen common refinement can be wasteful.

If $`\rho\le e^{-cn}`$ for some fixed $`c>0`$, the weakened estimate costs $`O(n^{-\gamma})`$ per changed bit. Zero disagreement costs zero. Replacement of $`O(n)`$ bits followed by division by $`\sqrt n`$ costs $`O(n^{1/2-\gamma})`$. The proof still gives the exact inequality for $`\gamma>1/2`$. At equality this reasoning only gives a bounded additive error for fixed typical-set tolerance, with no guarantee of decay. Constants can also depend on that tolerance. The calculation does not refute the entropy inequality for smaller exponents.
