# 35. Recovering degree after small objects disappear

## 35.1 A discontinuity one cannot normalize away in advance

At index $`i`$ take a space of dimension $`i`$, with length normalized by $`i`$. Mark a line $`L_i`$ and assign to a cut $`Y`$ degree $`\dim(Y\cap L_i)`$. This is a toy degree on a single lattice. It satisfies the supermodular inequality because $`(Y\cap L_i)+(Z\cap L_i)`$ lies in $`(Y+Z)\cap L_i`$. The marked line vanishes in limiting length but retains one full unit of degree. Even the zero cut of the limit now has representatives of degrees zero and one. Moreover adjoining $`L_i`$ to any representative does not change the limiting cut. Every limiting cut has best lift of degree one. A meaningful normalized degree has to subtract one everywhere.

There is a second danger. In a sequence where a vanishing summand instead has a large negative degree, a lift of the limiting whole may discard that summand and improve its degree. The normalization at zero need not detect this. The lower bound on quotient degrees below addresses this second issue.

## 35.2 Passing to strict length

Use a fixed free ultrafilter on the positive integers. On bounded sequences of objects take the ultralimit of lengths. Kernels and cokernels are again bounded, by the source and target respectively. Length is additive since every finite sum commutes with the limit. The objects of limiting length zero form a Serre subcategory, closed under subobjects, quotients and extensions. Use the exact Serre quotient $`\pi`$ by this subcategory. The new length is strict. We use the [strict rank construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6429-L6474), including its representation of cuts. Here is the point of that representation.

A subobject is the image of an arrow. In the quotient that arrow can be represented by a map from a subobject of its source with null quotient to a quotient of its target by a null object. Pull its ordinary image back to the target. This gives a lift. Two lifts agree exactly when their symmetric discrepancy vanishes in the limit, since the two quotients by their intersection are then null. If the limiting cuts are nested, intersect the smaller lift with the larger to obtain nested representatives.

**Completeness.** From a Cauchy sequence of cuts choose a subsequence with successive limiting discrepancies less than $`2^{-j}`$. At coordinate $`i`$ choose the last term through level $`k\le i`$ for which all preceding consecutive discrepancies at that coordinate are at most $`2^{-j}`$. Start at level one. Every fixed finite set of tests holds on an ultrafilter-large set. Thus the chosen level tends to infinity along the ultrafilter. Its limiting distance from the term at level $`j`$ is at most $`\sum_{l\ge j}2^{-l}`$. This proves convergence. Increasing joins exist by taking finite joins approaching the supremum of their lengths and replacing the sequence by successive cumulative joins. Any proposed additional term adds zero length in the limit and hence is contained. Intersections follow dually.

On a fixed bar the Lipschitz estimate of Section 34.3 makes the reduction independent of the representative. Exactness passes finite diagrams, and normalization by a fixed positive factor changes no null objects. Moving an endpoint through a length tending to zero only inserts a null subbar.

## 35.3 The maximum over all lifts

Retain labels with finite whole degree, uniformly bounded subdegrees on each fixed tuple and the preliminary separation, shear and graph rules. Write $`d_0`$ for the preliminary limiting degree, possibly $`-\infty`$ on subobjects. For a cut $`Z`$ of $`\pi A`$ set
```math
b_A(Z)=\sup_{\pi Y=Z} d_0(Y),\qquad
 \deg_A Z=b_A(Z)-b_A(0).
```
The subtracted number is finite and nonnegative. We give the diagonal argument for bounded-above numerical degree sequences, allowing arbitrarily negative values. It also applies when $`d_0`$ is obtained by standard part before strictification.

**Maximum lemma.** Fix a representative $`X_i`$ of $`Z`$. Suppose that for every integer $`k>0`$ the set of coordinates admitting a cut $`Y_i`$ with
```math
\Delta_i(Y_i,X_i)<1/k,\qquad d_i(Y_i)>r-1/k
```
belongs to the ultrafilter. Choose a witness for the greatest feasible $`k\le i`$, using $`X_i`$ if there is none. The chosen $`k`$ tends to infinity. Hence these witnesses give a lift of $`Z`$ of degree at least $`r`$. For $`r=b_A(Z)`$ finite, take near-best lifts to meet each fixed test. For upper semicontinuity take cuts converging to $`Z`$ with best degrees approaching a limsup $`r`$. For each fixed $`k`$ choose one sufficiently close cut and a sufficiently good lift. The same two tests hold. This proves $`b_A(Z)\ge r`$. The case of limsup $`-\infty`$ is automatic.

**Separation.** Lift a finite-degree cut of $`\pi(A\oplus B)`$ by a maximizer. Its kernel and image are lifts of the true kernel and image. Their degrees are bounded above by the respective maxima. All the bar defects are unchanged by choosing this lift. This proves separation for $`b`$. For a sum of two cuts the reverse inequality follows by summing maximizing lifts when both degrees are finite. If one is $`-\infty`$, the upper bound already forces equality. In particular $`b_{A\oplus B}(0)=b_A(0)+b_B(0)`$, so subtraction preserves separation and additivity. Permutations and elementary shears transport the sets of lifts bijectively. For a rational arrow $`f`$, the preliminary shear by $`f`$ lowers the degree of any cut by at most $`p_0(f)`$. Shear a best lift of the source summand in the full direct sum. This gives a lift of the graph. Its normalization uses the same ambient constant as the summand, proving $`p(\pi f)\le p_0(f)`$ as in the [pole argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7080-L7149). This is where graph control enters.

## 35.4 Why differences survive two different modifications

On a fixed finite collection of windows a change of lattice adds an index $`i_M(Z)`$, computed from intersections in those windows. All lifts of $`Z`$ give the same index by the reduction bound. The index at zero is zero. Thus it passes straight through the supremum and leaves the normalizing constant unchanged. Any places discarded in forming the limit must make zero net contribution to the change.

Suppose $`d_0(A)-d_0(Y)\ge c|A/Y|`$ on finite-degree lifts for a finite real $`c`$. Every finite-degree lift of the limiting whole has null quotient. It follows that $`b_A(\pi A)=d_0(A)`$. In particular $`\deg_A(\pi A)\le d_0(A)`$. For two changes $`L,M`$ and any lift $`X`$,
```math
\begin{aligned}
 \deg_A^L(\pi A)-\deg_A^M(\pi X)
 &=d_0(A)+i_L(\pi A)-b_A(\pi X)-i_M(\pi X)\\
 &\le d_0^L(A)-d_0^M(X).
\end{aligned}
```
The identity cancels the common normalization before the inequality is used. Subtracting two upper bounds would give no such estimate. [Degree.lean](../../lean/Degree.lean) isolates the ordered arithmetic.


```lean
theorem two_modifications (whole x best zero left right : Rat)
    (lift : x ≤ best) :
    (whole+left-zero)-(best+right-zero) ≤ (whole+left)-(x+right) := by
  grind
```

A useful variant has an error $`o(1)`$ in the quotient lower bound. It vanishes before this argument begins. If all preliminary subdegrees are nonpositive, and the whole and zero have limiting degree zero, both maxima there equal zero. Every neutral lift stays neutral. This is how a family of increasingly narrow intervals can supply a semistable tape in Chapter 42. The general statement is [relaxation of degree](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7019-L7167).

**Check.** Reverse the sign of the marked-line example by using $`-\dim(\operatorname{im}(Y\to L_i))`$ for a fixed projection onto that line. The complementary hyperplane lifts the whole and has degree zero, while the actual whole has degree $`-1`$. Its quotient by the hyperplane has degree $`-1`$ and length $`1/i`$. No fixed lower slope bound works.
