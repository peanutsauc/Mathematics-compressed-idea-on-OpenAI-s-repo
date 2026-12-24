# Can a sum over all primes determine the law at one prime?

**Arithmetic tensor geometry and information geometry · 382.2 · 23 December 2026**

[Previous paper](height.md) · [Exact and numerical tests](recovery.py) · [Lean identity](Probe.lean) · [BSD reading guide](../bsd/roadmap.md)

**Abstract.** Fix a simultaneous comparison system. Suppose only its total expected loss at scale one is given as a function of the integral tensor. We prove that these data determine the geometric functional and, separately at every prime, the joint law of all local evaluations. The needed probes are direct sums with one extra scalar block. A finite difference cancels every other prime. Its Taylor coefficients recover joint moments without taking tensor powers. A second construction uses powers to estimate a joint distribution function without differentiating. We give bounds for finite grids, atoms and errors in the input. Finally a Hessian identity separates categorical Fisher information from variation across the local realizations.

The input is a **function on tensors**, not one measured number or merely a height bound. No efficient procedure for evaluating this function on arbitrary tensors is assumed or obtained. These are deductions from the axioms used below. We make no priority claim.

## 1. Statement

Let $`S`$ be a finite set of planar sites with positive half-perimeter $`W=W(S)`$. A tensor may acquire trivial legs so that all sites are present. A direct sum on $`S`$ puts its summands in disjoint blocks at **each** site. Add a spare site if all the original legs coincide.

We work under the hypotheses and conclusions of [Simultaneous adelic comparison, Theorem 1.3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L174-L243), abbreviated [S]. We use its [tensor rules](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L129-L184), with natural logarithms. At scale one let $`H`$ be the geometric functional. At each prime $`p`$ there is a random pair $`(v,P)`$ of an absolute value over $`p`$ and a local functional. Expectations at this prime are denoted by $`\mathbb E_p`$. At a single draw, the **same** $`P`$ evaluates every block.

* Both functionals add on tensor products. For a nonzero scalar $`c`$, the values are $`0`$ and $`\log|c|_v`$, respectively, with $`|p|_v=p^{-1}`$.
* A direct sum has value $`W\log\sum_j\exp(V(T_j)/W)`$ for either functional $`V`$.
* For nonzero tensors with algebraic integer entries we are given the numbers

```math
\mathcal L(T)=\sum_q \mathbb E_q[H(T)-P(T)].
\tag{1}
```

The losses are nonnegative and [S] bounds their sum by the average logarithmic Frobenius norm. In particular the series is finite.

**Theorem 1 (identification).** Suppose two such systems have identical $`\mathcal L`$ on every nonzero integral placed tensor. Then their geometric functionals agree. At each prime their laws of $`(v,P)`$ agree in the pointwise topology of [S]. This includes the joint values at any finite list of scales in that theorem. No joint law *between* primes is asserted.

More locally, fix $`p`$ and integral nonzero $`T_1,\ldots,T_m`$ on $`S`$. To determine the joint distribution of $`X_i=P(T_i)`$ it suffices to know the differences of (1) on the pairs

```math
D_b(a)=p^b\ \oplus_S\ \bigoplus_{i=1}^m p^{a_i}T_i,
\qquad b=0,1,\qquad a_i\in\mathbb Z_{\ge0}.
\tag{2}
```

This narrower assertion needs neither different scales nor tensor powers. The tensors can have overlapping coordinate supports before they are put into the probe.

## 2. Isolating a single prime

Set $`h=\log p`$ and $`c=e^{-h/W}`$. The geometric values of the two probes coincide. At every prime $`q\ne p`$ all the inserted powers of $`p`$ are units, so the local values coincide there too. Consequently

```math
\begin{aligned}
\mathcal L(D_1(a))-\mathcal L(D_0(a))
   &=W\mathbb E_p\log\frac{1+\sum_i c^{a_i}Y_i}
                                  {c+\sum_i c^{a_i}Y_i},\\
Y_i&=\exp(X_i/W).
\end{aligned}\tag{3}
```

The sign matters. Increasing the valuation of the first block makes the total loss larger. The right side lies between zero and $`h`$. The cancellation uses the direct sum law, so no exchange of an infinite sum and a derivative is involved.

**Joint moments.** Write $`M_i`$ for the number of array entries of $`T_i`$. By the [entry bounds](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L298-L315), $`0\lt Y_i\le M_i`$. Replace $`c^{a_i}`$ in (3) by real variables $`z_i`$ and divide the right side by $`W`$. This defines a real analytic function $`f`$ near zero. For $`\sum_i M_i|z_i|\lt c`$ the two log series converge absolutely and locally uniformly, including before expectation. If $`\alpha`$ is a multi-index with $`k=|\alpha|\ge1`$, then

```math
[z^\alpha]f
 =\frac{(-1)^{k+1}}{k}(1-c^{-k})
      \binom{k}{\alpha}\mathbb E_p Y^\alpha .
\tag{4}
```

Every multiplier is nonzero. In particular the linear coefficient is negative and the coefficient of $`z_1z_2`$ is $`(c^{-2}-1)\mathbb E_p Y_1Y_2`$.

The data give $`f`$ on the product of $`m`$ copies of a sequence tending to zero. Work on a smaller open box about zero. Fix the last $`m-1`$ coordinates in the tails of their sequences. Two candidate functions coincide in the first variable by the one-variable identity theorem. Hold this now arbitrary first coordinate fixed and repeat in the second variable, then all the others. Thus all the Taylor coefficients coincide. A single diagonal sequence would not justify this step.

Polynomials are dense in the continuous functions on the compact box $`\prod_i[0,M_i]`$. The moments and the known mass one determine the law there. Taking $`W\log`$ coordinatewise is legitimate almost surely. This proves the local assertion.

**Completing the proof.** For any fixed integral $`T`$, the nonnegative summands in (1) tend to zero, so

```math
 H(T)=\lim_{p\to\infty}\mathbb E_p P(T),\qquad
 0\le H(T)-\frac1N\sum_{p\in A}\mathbb E_p P(T)
       \le \frac{\mathcal L(T)}N
\tag{5}
```

for any set $`A`$ of $`N`$ distinct primes. The expectations exist. Indeed, extracting a nonzero entry $`u`$ gives $`P(T)\ge\log|u|_v`$. There are only finitely many such values at a fixed prime in a field of definition. Equation (5) recovers the geometric functional without first specifying it.

Scalar probes in the same list recover the joint absolute values and hence the place. Clear denominators by multiplying each algebraic tensor by a positive integer, whose local contribution is known. The positioned tensors with algebraic coefficients and rational planar coordinates form a countable family. Moving one leg of dimension $`d`$ by distance $`s`$ changes either value by at most $`s\log d`$, by the [wire argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L277-L297). Thus all other coordinates are continuous limits of these countably many evaluations, uniformly in the functional for each fixed format. Their pointwise topology on the admissible pairs is already generated by the countable family. Finite-dimensional laws therefore determine the Borel law. Finally [S] defines $`P_\lambda(T;x)=\lambda P_1(T;x/\lambda)`$. Put the rescaled placements in one list and pad to their union. This proves the joint assertion. $`\square`$

**Why a reference block is necessary for this test.** If we compare only changes of the relative scalar weights on $`T_1,\ldots,T_m`$ with no fixed reference, adding the same random offset to all $`X_i`$ cancels in the difference of log-sum-exp values. The reference fixes that ambiguity in this observation model. This does not assert the existence of two admissible systems related by such an offset.

## 3. Information geometry of the measurement

Put $`T_0=1`$, $`X_0=0`$. For $`y\in\mathbb R^{m+1}`$ define

```math
 F(y)=W\mathbb E_p\log\sum_{i=0}^m e^{(X_i+y_i)/W},
 \qquad s_i(y)=\frac{e^{(X_i+y_i)/W}}{\sum_j e^{(X_j+y_j)/W}} .
```

The difference $`F(0)-F(y)`$ is directly observable for $`y_i=-h a_i`$ with nonnegative rational $`a_i`$ by comparing the untwisted sum to the sum of $`p^{a_i}T_i`$. Such roots are algebraic integers, and their absolute values are fixed at every extension of a rational prime. A common translation adds its amount to $`F`$. Thus continuity determines all differences. The rational exponents are a convenience here. Theorem 1 needed only integer exponents.

Write $`C(s)=\operatorname{diag}(s)-ss^\top`$ and $`\bar s=\mathbb E_p s`$. Conditional on the local realization, $`C(s)`$ is the Fisher information of the categorical distribution in logit coordinates. Differentiation gives

```math
 \nabla F=\bar s,\qquad
 W\nabla^2F=\mathbb E_p C(s),\qquad
 C(\bar s)-W\nabla^2F=\operatorname{Cov}_p(s).
\tag{6}
```

The first two derivatives are bounded for fixed $`W>0`$, justifying interchange with expectation. The last identity follows by expanding the matrices. It compares categorical covariance at the mean probabilities with the mean conditional covariance. Fisher information of the marginal observation parametrized by $`y`$ would require the Jacobian of $`\bar s`$.

**Corollary 2 (a test at one parameter).** At any one finite $`y`$, the last matrix in (6) vanishes if and only if the joint local vector $`X`$ is deterministic almost surely. Indeed, zero trace forces each $`s_i`$ to have zero variance. Then $`X_i=W\log(s_i/s_0)-y_i+y_0`$. The converse is immediate. In particular a strictly positive trace rules out a deterministic local description even when all the mean losses are known.

There is a finite displacement version. If $`D`$ is relative entropy with natural logarithms, expanding the log ratios gives

```math
 F(y')-F(y)-\nabla F(y)\cdot(y'-y)
 = W\mathbb E_p D(s(y)\Vert s(y'))
 \ge W D(\bar s(y)\Vert\bar s(y')) .
\tag{7}
```

The inequality follows by the log-sum inequality. The [preceding paper](height.md#3-an-exact-identity-for-sums) used relative entropy to measure a gap in heights. Here the gradient and Hessian distinguish variability of the local measurements from variability of a categorical draw at a fixed place.

## 4. A finite alternative to extracting Taylor coefficients

High coefficients in (4) can be ill-conditioned. There is a different construction if one can query tensor powers. Fix positive integers $`n,k`$. For a grid point $`t\in(h/n)\mathbb Z^m`$ choose integers $`b,a_i\ge0`$ with $`a_i-b=nt_i/h`$. A large enough common offset always works. Let $`D_b^{(n)}`$ denote (2) with $`T_i^{\otimes n}`$ in place of $`T_i`$. Compare the reference exponents $`b,b+k`$, keeping the other exponents fixed. Define

```math
 Q_{n,k}(t)=\frac{\mathcal L(D_{b+k}^{(n)})-\mathcal L(D_b^{(n)})}{kh}
 =\frac1{kh}\int_0^{kh}\mathbb E_p
 \frac{du}{1+\sum_i\exp((n(X_i-t_i)+u)/W)}.
\tag{8}
```

To see this, factor the first reference weight from both sums and integrate the negative derivative of its log-sum-exp as the reference value decreases. The $`n`$ copies in a tensor power use the same draw, giving $`nX_i`$ rather than a sum of independent random prices.

**Theorem 3 (resolution of the probe).** Let $`U`$ be uniform on $`[0,kh]`$ and let $`G_0,\ldots,G_m`$ be independent standard Gumbel variables, independent also of $`U,X`$. At every grid point (8) is the joint cumulative distribution function of

```math
 Z_i=X_i+\frac{U+W(G_i-G_0)}n .
\tag{9}
```

In particular the smoothing errors share both $`U`$ and $`G_0`$. Replacing them with independent noises on the different coordinates changes the answer.

**Proof.** Take $`G_i=-\log E_i`$ with independent rate-one exponential variables. Conditional on $`E_0=e,U=u,X`$, the event $`Z_i\le t_i`$ requires $`E_i\ge e\exp((n(X_i-t_i)+u)/W)`$. Multiply the exponential tails and integrate against $`e^{-e}\,de`$. This gives the integrand in (8). $`\square`$

### A bound for a single threshold

Let $`F_X`$ be the joint distribution function. A difference of two such Gumbels has upper and lower tails at distance $`z\ge0`$ bounded by $`e^{-z}`$ each, by the same exponential calculation. For $`0\lt\varepsilon\lt1`$ let $`d=(kh+W\log(2m/\varepsilon))/n`$. A union bound gives

```math
 F_X(t-d\mathbf 1)-\varepsilon\le Q_{n,k}(t)
                  \le F_X(t+d\mathbf 1)+\varepsilon .
\tag{10}
```

If each total loss is supplied with absolute error at most $`\eta`$, widen each side by $`2\eta/(kh)`$. A larger step reduces sensitivity to absolute error and widens the transition. For example choose $`k=\lceil\sqrt n\rceil`$ and $`\varepsilon=1/n`$ for $`n>1`$. To recover $`F_X(x)`$ even at atoms, round **up** to the first grid point at or above $`x+d\mathbf1`$ coordinatewise. The lower bound then uses at least $`F_X(x)`$ and the upper argument tends to $`x`$ from above. Right continuity settles the limit for uniformly bounded input errors. Probing the unshifted threshold can fail at an atom.

### Recovering a distribution on a finite grid

Let $`\Delta=h/n`$. Choose a grid box $`[A,B]^m`$ containing the support of $`X`$. For example use the entry upper bounds and a fixed nonzero integral entry per tensor for lower bounds. For an entry $`u`$ in a number field $`K`$, $`-\log|N_{K/\mathbb Q}(u)|`$ is a valid lower bound by integrality at all finite places and the local degree formula.

With exact answers, take the coordinatewise grid ceiling of $`Z`$, shift down by $`kh/(2n)+\Delta/2`$, then clip to the box. The resulting law $`\widehat\mu`$ is computable by finite differences of grid CDF values, collecting the tails at the endpoints. In detail, the event that the unshifted ceiling equals grid value $`j\Delta`$ is $`((j-1)\Delta,j\Delta]`$ in that coordinate. Merge the intervals mapping to each endpoint before differencing. An upper endpoint of infinity means omitting that coordinate from (8). A lower endpoint of negative infinity contributes zero to the corresponding CDF term.

For transport with cost $`\|x-y\|_\infty`$, we obtain

```math
 W_1(\widehat\mu,\operatorname{Law}(X))
 \le \frac{kh/4+h/2+W(1+\log(2m))}{n}.
\tag{11}
```

Use the coupling (9). Centered rounding costs at most $`\Delta/2`$, the mean absolute deviation of $`U`$ is $`kh/4`$, and integrating $`\min(1,2m e^{-z})`$ bounds the expected largest absolute Gumbel difference. Clipping cannot increase the distance to $`X`$. The grid grows exponentially with dimension. For noisy answers the mixed differences may be negative, so (11) is stated only for exact grid values.

## 5. Two pairs with identical marginal laws

Take $`K=\mathbb Q(i)`$, $`p=5`$, $`\alpha=2+i`$ and $`\bar\alpha=2-i`$. The two places over five have equal weight. Since $`\alpha\bar\alpha=5`$ and their difference is a unit there, exactly one factor has absolute value $`1/5`$ at each place. Put the direct sum on two sites one unit apart. Compare the scalar lists

```math
 A=(3\alpha,3\alpha),\qquad B=(3\alpha,3\bar\alpha).
```

The factor three deliberately adds a second contributing prime. At five each single coordinate has the same law in both experiments. Writing $`h=\log5`$ gives

| List | First realization of $`X`$ | Second realization of $`X`$ | Both coordinates at most $`-h/2`$ |
| --- | --- | --- | ---: |
| A | $`(-h,-h)`$ | $`(0,0)`$ | $`1/2`$ |
| B | $`(-h,0)`$ | $`(0,-h)`$ | $`0`$ |

For $`a=(0,0)`$, let $`\Delta\mathcal L`$ be the difference in (3). The prime three contributes $`\log(9/5)`$ to **both** probes and cancels. At five the two sums of non-reference weights for A are $`2/5`$ and $`2`$, while B always gives $`6/5`$. Hence

```math
 \exp(2\Delta\mathcal L_A)=\frac{35}{11},\qquad
 \exp(2\Delta\mathcal L_B)=\frac{121}{49}.
```

One pair of evaluations distinguishes the two cases. For even $`n`$ the threshold $`(-h/2,-h/2)`$ is on the grid. With $`k=1`$, (8) converges respectively to one half and zero.

An instructive failure occurs if one checks only the reference coordinate of (6). For B its probability is $`5/11`$ at both places, yet the last two probabilities exchange $`1/11`$ and $`5/11`$. Thus the trace of the covariance is $`8/121`$. For two equally likely vectors $`s,t`$ it is $`\|s-t\|^2/4`$. [Probe.lean](Probe.lean) checks the denominator-cleared finite identity behind this calculation. The derivative and reconstruction theorems are outside that formalization.

## 6. Reproduction and context

```sh
python preprints/atg/recovery.py
lake env lean preprints/atg/Probe.lean
```

The [Python tests](recovery.py) compute the two full finite-prime expressions with fractions before cancellation, compare the distribution formula and finite differences, and exercise the atom and dependence examples. They do not sample an unknown comparison law.

The question was motivated by [§III of the field guide](routes.md#iii-questions-for-further-research). There the measurements of a diagonal were made at many scales. Here we change the input tensor and use one scale. This does not settle the corrected height bound for arbitrary restrictions in [the previous note](height.md#6-boundary-of-the-argument).

* [S] OpenAI, [Simultaneous adelic comparison and arithmetic tensor geometry](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf), Theorem 1.3. We use the simultaneous system as an assumption throughout.
* F. Nielsen, [An Elementary Introduction to Information Geometry](https://arxiv.org/abs/1808.08271), for the exponential-family and divergence identities.
* J. Fox, K. Kim, S. Ryan and P. Bajari, [The random coefficients logit model is identified](https://doi.org/10.1016/j.jeconom.2011.09.002), *Journal of Econometrics* 166 (2012), 204–212. Related identification questions occur in discrete choice. Our arithmetic step uses a prime twist to isolate a local response from a global sum.
* I. Huijben, W. Kool, M. Paulus and R. van Sloun, [A Review of the Gumbel-max Trick and its Extensions](https://arxiv.org/abs/2110.01515). Equation (9) applies this classical sampling identity with a shared reference and an additional uniform shift.

Independent AI-assisted research note. No independent verification of [S] or claim of peer review is implied.
