# 31. A homogeneous mean from small scales

## 31.1 Divide first and average afterwards

Write $`Z_s(C)=\lambda_{sC}/s`$ for $`s>0`$ and a tuple of height zero. Chapter 26 gave
```math
\|Z_s(C)\|\le R_C=\mathbb E_v\|C_v\|,\qquad
h(Z_s(C))\le sR_C^2/4 .
```
Why take an average? Vanishing heights give no convergence of the flags. Even on the real line $`s\mapsto\sin(\log s)`$ stays bounded and is uniformly continuous in logarithmic scale, but has no limit at zero. We need one choice of scales that works under changes of unit and for several inputs at once.

Let $`\mathcal I`$ be the infinite set of grid indices with $`A_m(b_*)\le2`$ found in Chapter 29. Fix a free ultrafilter containing $`\mathcal I`$. For a bounded function $`f`$ on all positive scales put
```math
M f=\lim_{\mathcal U}\frac1{m^2}\sum_{j=0}^{m^2-1} f(e^{-m-j/m}).
```
Use only its restriction to grid points if that is where $`f`$ is defined. This is a positive normalized linear functional by the corresponding elementary properties of finite averages and ultralimits. It ignores any scale range bounded away from zero. No countable additivity of $`M`$ will be needed.

**Shift lemma.** If $`g(x)=f(e^x)`$ is bounded and uniformly continuous, then $`M_s f(as)=M_s f(s)`$ for every fixed $`a>0`$. Choose the nearest integer $`k`$ to $`m\log a`$. Replacing $`\log a`$ by $`k/m`$ costs at most $`\omega_g(1/(2m))`$ where $`\omega_g`$ is the modulus of continuity. The two index ranges translated by $`k`$ overlap in all but at most $`|k|`$ positions of each. The absolute error is at most
```math
\omega_g(1/(2m))+2\|g\|_\infty |k|/m^2\longrightarrow0 .
```
Both the mesh tending to zero and the length tending to infinity have been used. A mesh of one can retain the phase of a periodic function. A grid filling only a fixed interval can keep losing a positive fraction of its points at one end.

## 31.2 A minimizer in a curved space

For fixed $`C`$ put $`F_C(x)=M_s d(x,Z_s(C))^2`$ on the complete state cone. It is finite and continuous on bounded sets by the difference of squares and the uniform norm bound. The midpoint inequality passes through the mean. If $`m_0=\inf F_C`$, it gives
```math
\tfrac14d(x,y)^2\le\tfrac12(F_C(x)+F_C(y))-m_0.
```
A minimizing sequence is Cauchy. Its limit is the unique minimizer, denoted $`\Phi(C)`$. The same calculation a small fraction along the segment from $`\Phi(C)`$ to $`x`$ gives the stronger **variance inequality**
```math
F_C(x)\ge F_C(\Phi(C))+d(x,\Phi(C))^2 .
```
Indeed for fraction $`t\in(0,1)`$ the increase at $`x`$ is at least $`(1-t)d(x,\Phi(C))^2`$ by minimality at the initial point and squared-distance convexity. Send $`t`$ to zero.

For any $`\eta>0`$ project $`\Phi(C)`$ onto the closed convex hull of leaves $`Z_s(C)`$ at grid scales below $`\eta`$. By the projection inequality of Section 30.4 this decreases squared distance to each such leaf by at least the squared projection distance. The leaves outside the cutoff are ignored by $`M`$. Thus the minimizer lies in the hull. Height on the whole hull is at most $`\eta R_C^2/4`$ by convexity and lower semicontinuity. Letting $`\eta`$ decrease to zero proves $`h(\Phi(C))=0`$. If $`C`$ is a chamber tuple on $`A`$ then every leaf lies in $`J_A`$, so $`\Phi(C)\in H_A`$.

## 31.3 One tree for all tuples

Given $`C_1,\ldots,C_d`$, work in the metric product of $`d`$ copies of the cone and a real line with squared distances added. Use leaves
```math
W_s=(Z_s(C_1),\ldots,Z_s(C_d),{\bf1}_{u_s(b_*)>21}).
```
The minimizer of the product objective is $`b=(\Phi(C_1),\ldots,\Phi(C_d),\beta)`$ by separation of the terms. Minimization on the real line gives $`\beta=M_s{\bf1}_{u_s(b_*)>21}\le 2/21`$ by Markov on each selected grid. We use the indicator directly. We do not assume it is uniformly continuous.

For every cutoff, $`b`$ lies in the closed convex hull of the restricted leaves by the same projection argument. The union of all finite interpolation trees is convex since any two roots can be joined by one extra interpolation. Its closure is exactly that hull. Approximate $`b`$ to product distance less than $`\min(\epsilon,1/210)`$. Each coordinate error is below $`\epsilon`$. At every real node the value is the same linear combination of the two child values as the interpolation weights. At the root it equals the sum of path weights of all bad leaves. Thus it is strictly below $`2/21+1/210=1/10`$. This proves the simultaneous approximation and the good-weight assertion.

**Why an extra coordinate?** If two states are identically zero at all scales, a tree supported entirely on bad scales approximates both exactly. Accuracy in the original product cannot detect this choice. The indicator coordinate measures precisely the lost information.

## 31.4 A quantitative exercise with solution

**Problem.** Can one bound the number of leaves if the only available average is finitely additive? Give a bound for this construction without choosing a sampling distribution on a countably infinite set.

**Solution.** Put $`V=M_s d(b,W_s)^2`$. The zero test shows $`V\le1+\sum_i R_{C_i}^2`$. Let $`x_1=W_{s_1}`$ and define $`x_{n+1}`$ at fraction $`1/(n+1)`$ from $`x_n`$ to $`W_{s_{n+1}}`$. Use iterated means, applying the mean in the last variable first. The order is fixed. All functions involved are bounded for fixed tuples because interpolation stays within a fixed ball about zero.

For a fixed $`x=x_n`$ and $`t=1/(n+1)`$ apply the squared-distance inequality to the new point. The variance inequality in the product gives
```math
\begin{aligned}
M_s d((1-t)x+tW_s,b)^2
&\le(1-t)d(x,b)^2+tV-t(1-t)M_s d(x,W_s)^2\\
&\le(1-t)^2d(x,b)^2+t^2V .
\end{aligned}
```
If $`a_n`$ is the iterated mean of $`d(x_n,b)^2`$, then $`a_1=V`$ and $`(n+1)^2a_{n+1}\le n^2a_n+V`$. Induction gives $`a_n\le V/n`$. Choose
```math
n>\frac{1+\sum_i R_{C_i}^2}{\min(\epsilon,1/210)^2}.
```
Some list then achieves the required strict error, since a pointwise lower bound would pass through every mean. All scales can be taken below the cutoff since each mean ignores its complement. Every step gives the new leaf weight $`1/(n+1)`$ and multiplies each previous weight by $`n/(n+1)`$. The final weights are $`1/n`$. This is an existence bound on the size of the tree. It gives no effective rule for locating the scales in an arithmetic model.

## 31.5 Passing the identities through the tree

At each scale
```math
d(Z_s(C),Z_s(D))\le\mathbb E_v d(C_v,D_v).
```
Take a common tree for $`C,D`$. Geodesic convexity of distance propagates this bound to the two roots. Taking the approximation error to zero proves it for $`\Phi`$. The same method proves order and translation because interpolation respects order and translates by the interpolated shift, and order is closed. The trace identity passes because trace is affine and continuous. A diagonal tuple of height zero has constant leaves by Section 26.6. Gates act isometrically on each leaf and commute with interpolation, so $`\Phi`$ is equivariant.

For chamber tuples on disjoint blocks take the same tree for $`C,D,C+D`$. At each scale Section 30.3 applied to $`sC,sD`$ gives $`Z_s(C+D)=Z_s(C)+Z_s(D)`$. The isometric product embedding of Section 30.4 preserves every segment. Interpolating the two sums therefore gives the sum of the corresponding interpolants. Induct up the tree and pass to the root limit. This proves the asserted additivity. It uses the disjoint supports at each leaf.

The following proof from [Readings.lean](../../lean/Readings.lean) checks this induction for arbitrary types of inputs and outputs and rational interpolation weights. The function `combine` here stands for the product embedding. Its interpolation law is a hypothesis, justified in this application by the metric proof. The same file checks the good-weight threshold.


```lean
theorem common_tree
    (u : Rat → A → A → A) (v : Rat → B → B → B)
    (z : Rat → C → C → C) (combine : A → B → C)
    (law : ∀ w a b c d, 0 ≤ w → w ≤ 1 → z w (combine a b) (combine c d) =
      combine (u w a c) (v w b d))
    (f : I → A) (g : I → B) (T : Tree I) (ok : Valid T) :
    fold z (fun i => combine (f i) (g i)) T =
      combine (fold u f T) (fold v g T) := by
  induction T with
  | leaf i => rfl
  | node w l r ihl ihr =>
    obtain ⟨lo,hi,hl,hr⟩ := ok
    rw [fold, fold, fold, ihl hl, ihr hr, law _ _ _ _ _ lo hi]
```

## 31.6 Recovering homogeneity

One law has not yet been proved. At a fixed scale $`Z_s(aC)`$ need not equal $`aZ_s(C)`$. What is exact is $`Z_s(aC)=aZ_{as}(C)`$ for $`a>0`$. To apply Section 31.1, for $`0<s\le t`$ insert $`\lambda_{sC}/t`$ between $`Z_s(C)`$ and $`Z_t(C)`$. The radial change costs at most $`R_C(1-s/t)`$. The remaining change costs at most the same by Section 26.5. Therefore
```math
d(Z_s(C),Z_t(C))\le 2R_C(1-s/t)\le 2R_C|\log t-\log s|.
```
For fixed $`x`$, the squared-distance test is bounded and uniformly continuous in $`\log s`$. The shift lemma now yields
```math
F_{aC}(ax)=a^2 M_s d(x,Z_{as}(C))^2=a^2 F_C(x).
```
Dilation by $`a>0`$ is onto. Uniqueness of the minimizer gives $`\Phi(aC)=a\Phi(C)`$. The case zero follows from the diagonal rule.

**Use in Chapter 19.** The tree supplies a common choice of small scales and a mass bound for good leaves. Identifying the functionals $`u_s`$ with the particular degree comparisons for the switches still needs the arithmetic construction of that chapter. A bound on tree size cannot supply those comparisons.

**Source.** Compare the [mean flag and grid argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44122-L44221). Section 31.4 adds a quantitative derivation from the same midpoint inequality. It does not assert an effective search procedure.
