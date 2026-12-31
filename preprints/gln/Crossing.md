# 1. What would it cost to cross two wires?

[Guide](README.md) · [Next — Prime codes](Codes.md) · [NearSpan.lean](../../lean/NearSpan.lean) · [ChargeMoments.lean](../../lean/ChargeMoments.lean)

Start with four terminals in cyclic order. Give each terminal a word of $`k`$ bits. Can a network check that the first and third words agree and the second and fourth agree? If diagonal wires can carry whole words, the answer is immediate. The interesting question is what remains possible when the two diagonals are tiny, the other four wires share a budget, and one can combine the outputs of many networks.

## 1.1 Read the negation first

In [the seed definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/PlanarCrossing/Defs.lean#L20-L39) put $`N=2^k`$. The desired tensor is
```math
X(a,b,c,d)=\mathbf 1_{a=c}\mathbf 1_{b=d}.
```
A square tensor is a count of consistent hidden labels. On four edges use $`i,j,l,r`$ in cyclic order and on the two diagonals use $`p,q`$. Choose four Boolean predicates. Their contraction is
```math
F(a,b,c,d)=\sum_{i,j,l,r,p,q}
 A(a,r,i,p) B(b,i,j,q) C(c,j,l,p) D(d,l,r,q).
```
Each summand is zero or one. Different witnesses add, so the output may exceed one. In `IsThin` one may choose a separate $`\theta\in[0,1]`$ for each tensor.

| Edge pair | Upper bound on each alphabet size |
| --- | --- |
| $`AB,CD`$ | $`2^{(\theta+\delta)k}`$ |
| $`BC,DA`$ | $`2^{(1-\theta+\delta)k}`$ |
| $`AC,BD`$ | $`2^{\delta k}`$ |

For example, if $`\delta\ge1`$, take edge sizes one around the square, transmit the words directly on the diagonals, and check equality locally. There is a unique witness for each accepted input. This helps explain the quantifier *every positive* $`\delta`$.

Write $`P(\delta,C,k)`$ for the existence of at most $`2^{\delta k}`$ thin tensors whose near-span at radius $`2^{-Ck}`$ contains $`X`$. The [submitted seed theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/PlanarCrossing/Main.lean#L17-L20) asserts `Claim`. Unfold its name and negate the filters to get
```math
\exists\delta>0\;\exists C\in\mathbb R\;\forall k_0\;\exists k\ge k_0,\quad
\neg P(\delta,C,k).
```
Thus an unbounded sequence of bad sizes suffices. The constants are fixed before the sizes. A numerical failure for one size would leave both issues open. The visible proof combines a rounding statement with cuts, drawings, machines, sorting, packing and a surface estimate. The next argument explains one feature of its target. It does not prove that theorem.

## 1.2 The order of three operations

Let $`\mathcal F\subset\mathbb Z^I`$ be finite, with $`I`$ finite. The [definition of nearSpan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/PlanarCrossing/Defs.lean#L11-L18) specializes to
```math
V=\operatorname{span}_{\mathbb R}\mathcal F,\qquad
N_\epsilon=\operatorname{span}_{\mathbb Q}
 \{z\in\mathbb Z^I:\exists v\in V,\ \|z-v\|_\infty\le\epsilon\}.
```
First allow real linear combinations. Then keep integer points in the tube. Finally allow arbitrary rational linear combinations of the retained points. No budget is placed on those final coefficients. Testing the distance of the target alone can therefore miss membership.

**Lemma 1 (integral separation).** If $`u\in\mathbb Z^I`$ annihilates $`\mathcal F`$ and $`\epsilon\|u\|_1<1`$, it annihilates $`N_\epsilon`$.

**Proof.** On every retained $`z`$, the integer $`u\cdot z=u\cdot(z-v)`$ has absolute value at most $`\epsilon\|u\|_1`$. It vanishes. Extend by rational linearity. In particular a single such $`u`$ with $`u\cdot X\ne0`$ certifies failure for that proposed family. ∎

For a fixed family, row reduction over $`\mathbb Q`$ supplies a finite basis of annihilators. Clear denominators. Below the reciprocal of their largest 1-norm, the near-span equals the ordinary rational span. The reverse inclusion holds at every nonnegative radius. In the crossing problem both the family and the dimension change with $`k`$. This argument gives no uniform bound on the annihilators.

**Proposition 2 (an exact threshold).** Take $`\mathcal F=\{(M,1)\}`$ for an integer $`M\ge0`$. Then
```math
N_\epsilon =
\begin{cases}
\operatorname{span}_{\mathbb Q}\{(M,1)\}&0\le\epsilon<1/(M+1),\\
\mathbb Q^2&\epsilon\ge 1/(M+1).
\end{cases}
```
Indeed, $`(1,-M)`$ proves the first line. At equality use $`v=(M,1)/(M+1)`$. The error vector from $`v`$ to $`(1,0)`$ is $`(1,-1)/(M+1)`$. The new point and the old generator span the plane. More generally the distance of $`(x,y)`$ to the real line is exactly $`|x-My|/(M+1)`$, by the same functional and the approximant $`t(M,1)`$ with $`t=(x+y)/(M+1)`$.

For $`M=9`$ and $`\epsilon=1/10`$ even $`(0,1)`$ belongs, although its distance is $`9/10`$. Use $`(9,1)-9(1,0)`$. At $`99/1000`$ the extra direction disappears. The strict sign in Lemma 1 is sharp.

[Lean](../../lean/NearSpan.lean) clears denominators. For $`e/d`$ with $`d>0`$, `defect` bounds the integer functional, `onLine` uses its gap, and `threshold` tests entry of $`(1,0)`$ with common denominator $`d(M+1)`$. The displayed real minimizer explains why allowing every real approximant gives the same threshold.

## 1.3 A failed proof by flattening

Flatten $`X`$ with rows $`AB`$ and columns $`CD`$. Its matrix is the identity of size $`N^2`$. Fixing the labels across that partition expresses a square tensor as a sum of outer products, so its matrix rank is bounded by $`|BC||DA||AC||BD|`$. Interchange the two adjacent partitions to obtain a second bound. For the **same** tensor the smaller bound is at most
```math
2^{(1+4\delta)k},
```
since $`\min(\theta,1-\theta)\le1/2`$. It follows that if **every** tensor shares one $`\theta`$ and the span is exact, rank subadditivity gives the upper bound $`2^{(1+5\delta)k}`$. This rules out $`X`$ for $`\delta<1/5`$ and $`k>0`$ in that restricted problem.

Two steps fail in the source problem. The cheap partition can switch from summand to summand. Even with a common partition, the integer points selected by the tube need not inherit any rank bound of the generating family. Lemma 1 shows what a different sort of certificate would have to control.

## 1.4 How the obstruction enters a price

Follow [the constructor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CostComplexityMeasures/Main.lean#L10-L27). It applies `swapArrayLowerBound_of_claim` to the seed, supplies free merging and batching to `exists_sizes`, then packages sizes into a family of matrix costs. The constructor exposes several hypotheses beyond the seed. It would be a logical error to deduce the entire theory from the flattening calculation.

A [complexity measure](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CostComplexityMeasures/Defs.lean#L81-L103) is nonnegative, contracts under allowed left and right matrix operations, is subadditive on block diagonals and satisfies a triangular comparison. Two unusual normalization rules are especially informative.

* A shift by $`e`$ scales cost by $`\exp(-e)`$.
* Replacing a block by $`r>0`$ copies shifted by $`\log r`$ leaves the cost of the whole block diagonal unchanged, even in the presence of a second block.

The second rule requires equality in a context where subadditivity alone gives only an upper bound. The [family](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CostComplexityMeasures/Defs.lean#L106-L130) coordinates these costs across places, coefficients and scales. It bounds a one-site merge row above by $`1+C2^{-j}\exp(-2^j a)`$ for $`a\ge0`$, yet requires some row of unshifted terms to cost strictly more than one. The latter prevents a degenerate normalization.

The [volume selection lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Cube/Volumes/Main.lean#L15-L28) has a particularly important order of choices. With covering data, positive scale and admissible reference volume $`x`$ fixed, it finds **one tuple** of local volumes satisfying
```math
\exists(w_p)_{p\in P}\quad \forall M\ \text{full},\qquad
|P|x(M)\le\sum_{p\in P}w_p(M).
```
Its proof displays compactness, convexity, continuous affine evaluations and combination of tests by block sums. This is the point of contact with the [minimax chapter](../../textbook/deep/Minimax.md).

**Check your understanding.** On $`[0,1]`$ take two payoffs $`2t-1`$ and $`1-2t`$. Each has positive maximum, but their common nonnegative region is the singleton $`1/2`$. If the choices were just the endpoints, the common region would be empty. If both functions were lowered by $`1/10`$, their sum would certify infeasibility even on the convex interval. The sum is why combining tests matters.

## 1.5 Where probability enters

[Initial models](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Cube/Main.lean#L8-L12) use volumes, factorial scaling and a limit over sites. The [next construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Main.lean#L144-L152) passes through operators, a tensor degree structure, steps and charges. Read the [charge interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Defs.lean#L10-L35) before giving these words a probabilistic interpretation.

For a finite set of bit positions injected into the sites, a vector $`\xi`$ determines a height-zero flag $`q_\xi`$ supported on the used positions. Its mean is zero. Its pairing with $`q_\eta`$ equals $`\sum_i\xi_i\eta_i`$ and the fourth moment of its law is at most $`C(\sum_i\xi_i^2)^2`$. The **same** $`C`$ must work for every finite register in the model. A gate also acts on subobjects, respects support and preserves prescribed flags when the weights are constant on its active set.

**Finite calculation.** For independent uniform signs let $`S=\sum_i\xi_i\varepsilon_i`$. The pairing is immediate since $`\mathbb E\varepsilon_i\varepsilon_j=\mathbf1_{i=j}`$. In degree four only quadruples and pairs of pairs survive. Therefore
```math
\mathbb E S^4=\sum_i\xi_i^4+6\sum_{i<j}\xi_i^2\xi_j^2
=3\left(\sum_i\xi_i^2\right)^2-2\sum_i\xi_i^4.
```
For $`(1,2)`$ the four outcomes are $`3,-1,1,-3`$ and the fourth moment is $`41`$. For $`n`$ unit coefficients the normalized fourth moment is $`3-2/n`$. Thus the optimal uniform constant for these sign sums is 3.

[ChargeMoments.lean](../../lean/ChargeMoments.lean) proves the identity for arbitrary integer lists by summing over both signs recursively. To make induction work, first compute the sum with an arbitrary starting offset $`x`$. The two recursive calls change $`x`$ to $`x\pm a`$.

**Where the analogy stops.** Even the one-bit flip takes the ordinary sign variable to its negative, although any weight is constant on a singleton. Its positive threshold set changes. Ordinary pullback of such threshold sets fails the gate invariance just required. A fourth moment computation cannot construct the charged model. The next chapter asks what the extra structure buys.

[Next — Prime codes and the analytic inequality](Codes.md)
