# What does the rank leave undetermined?

**BSD seminar · Family 387 · 27 December 2026**

[Rank argument](roadmap.md) · [Arithmetic tensor geometry](../atg/README.md) · [Release log](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/history.md) · [Check for changes](updates.py)

Write $`z=s-1`$ and expand $`L(A/K,1+z)=c z^r+O(z^{r+1})`$, where $`c\ne 0`$. The [December 19 argument](roadmap.md) identifies the exponent for elliptic curves over $`\mathbb Q`$. The [December 25 main theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L155-L170) gives both the exponent and the coefficient for abelian varieties over number fields. The first question counts independent points. The second asks how the periods, heights and finite arithmetic groups fix an exact number.

Here is a way to feel the difference. Omit a single good Euler factor of an elliptic curve. That multiplies the function by $`1-a_p p^{-s}+p^{1-2s}`$. Its value at one is $`\#E(\mathbb F_p)/p`$, which is nonzero. [The rank stays the same](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L177-L196) while the leading coefficient changes by this factor. On the [conductor 389 curve](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L218-L225), $`y^2+y=x^3+x^2-2x`$, both sides vanish for every affine pair modulo two. Adding the point at infinity gives five points. Omitting the factor at two multiplies the leading coefficient by **5/2**. No improvement in the precision of the rank could detect this error.

## One family, two numbering systems

The [two](https://github.com/openai/math/pull/10) [merges](https://github.com/openai/math/pull/11) were about seven days apart. They date publication. The [project description](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/README.md#how-the-results-were-produced) gives an aggregate compute figure but no start date or compute budget for this family. The eight main TeX files alone contain 211,265 lines, including front matter, references, comments and blank lines. Use the Roman numerals in the left column when following cross-paper citations. Four of the eight papers form the separately numbered *Synthetic arithmetic cohomology* series.

| Paper | What to look for | Where it matters |
| --- | --- | --- |
| I · [Artin interpolation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L216-L228) | Replace a test by a nonnegative one on a half-line while matching derivatives through multiplicity minus one at the zeros. | [Enlarging the class of divisors](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L164-L177) in II. |
| II · [Cohomology I](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L944-L965) | Arithmetic sections have a real-valued length and a common rule for taking intersections. | Vanishing conditions can be imposed together. |
| III · [Cohomology II](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L345-L365) | Recover localization maps with finite coefficients. In the displayed compact comparison the top active degree only gives an injection. | Integral arithmetic data and a [product formula with a defect term](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L3180-L3200). |
| IV · [Cohomology III](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L280-L298) | Compare central volumes of geometrically isogenous products over $`\mathbb Q`$ of equal rational rank. | Relative values for V and VI. |
| V · [Elliptic curves](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L660-L674) | Evaluate a quotient whose central zeros cancel. | Gives the strong elliptic result and one way to normalize a unit of rank. |
| VI · [Cohomology IV](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L301-L346) | Separate the order, the absolute value of the coefficient and a possible normalization error. Prove that error vanishes. | Leaves the choice of a positive branch to VII. |
| VII · [Number fields](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L527-L564) | Cancellation in sums of Frobenius traces gives a logarithm on the right half-plane $`\Re s>1`$. | Fixes the sign and yields the single-valued formula. |
| VIII · [Artin twists](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L183-L215) | Project to a representation and replace total rank by multiplicity. | A refinement. No general formula for the complex phase is claimed. |

## Why the earlier tensor geometry still matters

Two lines in a plane have dimension one each. Their intersection has dimension one if they coincide and zero otherwise. Separate measurements of the two dimensions lose exactly the information needed to impose both constraints. Arithmetic sections pose a more elaborate version of this problem.

Paper II [names its tensor inputs](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L9561-L9586). To multiply sections, first take their exterior product and then restrict to the diagonal. The rank of that restriction on a sum of subobjects depends on how they meet. The authors [turn a list of matrices into a tensor](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L23118-L23173) by treating the position in the list as another index. Their [simultaneous restriction theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L25772-L25785) gives one Gaussian tensor functional for the specified pencils, inclusions and Taylor conditions. This is the point of contact with the [common measurements in the earlier argument](roadmap.md#where-arithmetic-tensor-geometry-enters).

The new construction also connects to spectral analysis. In the [two-axis zeta example](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L487-L516), one adjusted width is set to zero. Both outer cohomology groups vanish. Riemann–Roch leaves

```math
\ell H^1(D)=\frac12\sum_\rho |P(\rho)|^2 .
```

Here $`P`$ is the transform of a test and $`\rho=1/2+i\gamma`$ ranges over nontrivial zeros with multiplicity, using the cited critical-line input. Add a suitably rescaled translate to the test and readjust the width. Each summand changes by the rule

```math
\frac12 |P(\rho)|^2 |1+e^{iu\gamma}|^2
=|P(\rho)|^2(1+\cos(u\gamma)).
```

Thus a length measured as a function of the shift $`u`$ carries frequencies at the zero ordinates. A zero with $`P(\rho)=0`$ is invisible to this test. At a finite Galois level [character orthogonality](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L517-L526) separates contributions at a shared ordinate. This example explains what the new objects can measure. The critical-line input is used in the calculation itself.

## From equal ranks to an exact coefficient

Let $`\mathcal B(A/K)`$ stand for the predicted positive value, in the [normalization of VII](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L155-L190). With $`A^\vee`$ the dual abelian variety, the claim is

```math
\frac{L^{(r)}(A/K,1)}{r!}
=\frac{\Omega_K(A)\, R_K(A)\,\#\mathrm{Sha}(A/K)}
{\# A(K)_{\mathrm{tors}}\,\# A^\vee(K)_{\mathrm{tors}}}
\prod_{v\nmid\infty} c_v(A)
=\mathcal B(A/K).
```

Here $`\Omega`$ is the period, $`R`$ the determinant of the height pairing in absolute value, and $`c_v`$ the component counts. The finiteness of the Tate–Shafarevich group is imported from family 386.

### A computation with three curves

Use the conductor 389 curve above and its twists $`F_0,F_1`$ by $`-2,-1`$. The ranks are $`2,0,1`$. In [Paper V](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L218-L246), the old rank theorem gives

```math
U(s)=\frac{L(E,s)L(F_0,s)}{L(F_1,s)^2},
\qquad
U(1)=\frac{(L''(E,1)/2)L(F_0,1)}{L'(F_1,1)^2}.
```

The apparent singularity is removable because $`2+0-2=0`$. Now the products $`E\times F_0`$ and $`F_1^2`$ become isomorphic over the algebraic closure and have equal rational rank. [The relative theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L660-L674) evaluates this same quotient as $`\mathcal B(E)\mathcal B(F_0)/\mathcal B(F_1)^2`$. With the separate evaluations for the twists, cancellation gives the desired coefficient for $`E`$.

**What is lost in taking ratios?** Write $`x_X=\log(L^*(X)/\mathcal B(X))`$ for positive leading terms. The quotient imposes just $`x_E+x_{F_0}-2x_{F_1}=0`$. Any triple $`(2t-s,s,t)`$ passes. The [rank-zero and rank-one calibrations](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L682-L721) force $`s=t=0`$. The two ranks by themselves supply neither calibration. This elementary calculation is a useful test of any proposed shortcut.

### The obstruction in higher dimension

Paper VI, Theorem 1.2, obtains a holomorphic unit $`u`$ on each arriving branch with

```math
L(A/K,1+z)=z^r u(z),\qquad
\frac{1}{[K:\mathbb Q]}\log\frac{|u(0)|}{\mathcal B(A/K)}
=\delta(\overline A).
```

[Additivity and Galois invariance](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L301-L338) leave one possible error per orbit of simple geometric isogeny classes. Even knowing every elliptic coefficient leaves an absolutely simple surface uncalibrated by this argument. A new input is necessary.

1. For a variety over $`\mathbb Q`$, [write the error as a sum](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1021-L1036) of changes of local volume, $`\delta(A)=\sum_v\lambda_v(A)`$. Changing a norm at just one prime shows why invariance under a change of basis alone cannot force the sum to vanish.
2. [Descent of Lie coordinates](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14042-L14059) produces one isomorphism in the arithmetic category that induces all the required local comparisons. Its inverse belongs to that category too.
3. [Paper III, Theorem 7.10](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L3056-L3067), gives the product formula. Applied to this isomorphism, [it kills the sum](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1790-L1806). If only the inverse local maps came from an arithmetic morphism in the direction considered by the authors, [the error could still be a cokernel length](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1816-L1835). This is where local invertibility falls short.
4. For $`A/K`$ put $`B=\mathrm{Res}_{K/\mathbb Q}A`$. Its geometric factors are the conjugates of $`A`$. [Paper VII](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L401-L419) obtains $`0=\delta(\overline B)=[K:\mathbb Q]\delta(\overline A)`$. This fixes the modulus. Positivity on the real ray coming from [Frobenius cancellation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L527-L564) fixes the sign.

### A second way to close the argument

[Paper VII also gives a second deduction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L432-L479). A split torus contributes one copy of a zeta pole for each unit of rank. Removing these factors restores $`r\log|z|`$ and cancels the associated finite-prime constants. This route still uses harmonicity from Paper V, but needs no elliptic leading coefficient.

The [last analytic step](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L481-L507) is short. Write the restored potential as $`r\log|z|+H(z)`$ with $`H`$ harmonic and $`H(0)=\log\mathcal B(A/K)`$. On a disk choose holomorphic $`h`$ with $`\Re h=H`$ and $`h(0)=H(0)`$. On the right half of the disk,

```math
\left|\frac{L(A/K,1+z)}{z^r e^{h(z)}}\right|=1
```

almost everywhere, hence everywhere by continuity. The open mapping theorem forces the quotient to be constant. Along the positive real ray its phase tends to zero, so the constant is one. This proves the asserted continuation near the center. Global continuation and a general functional equation remain separate questions.

## What was checked

This independent, AI-assisted guide follows selected source arguments. The [Lean scope statement](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/docs/387.md) lists eleven comparison targets. The Artin-twist target concerns the order of vanishing. I did not rebuild those proofs or independently certify the eight manuscripts. The earlier [177-result index](atlas.html) covers only the December 19 rank paper. The [correction to Proposition 18.3](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/README.md#correction-december-25-2026) concerns a generator bound in the separate finiteness paper. Its theorem statement is unchanged.

All line links target revision `0364b3e`. If GitHub truncates a large file, use its **Raw** view with the indicated line range. From the repository root, run `python preprints/bsd/updates.py` for an on-demand comparison of the public release log with this revision. It shows corrections and removals as well as new announcements. It cannot detect an edit omitted from that log.

To reproduce the comparison used here, run

```sh
python preprints/bsd/updates.py --base 25d68c071b4859f800ddbe07a3d51f37830104d2 --head 0364b3e06d1c3b91010358658966a9ae79491f15
```
