# Half a logarithm of rank, from matrices to placed tensors

**Research note 382.1 · 22 December 2026**  
[Guide](README.md) · [Connections to other fields](routes.md) · [Numerical and exact checks](checks.py) · [Finite Lean identity](TwoCuts.lean)

**Abstract.** The matrix product formula in the simultaneous adelic comparison manuscript bounds losses at finite places by an archimedean height. We ask how much of this height must be reserved for geometric complexity. We prove a direct sum identity for the remaining difference. One term measures the discrepancy between the geometric and archimedean distributions of the blocks. The other measures the discrepancy at finite places. This yields a sharp correction for expressions built from matrices, shared indices and algebraic integer scalars by products and direct sums. We classify equality for weighted products of shared indices, including an arithmetic constraint on the coefficients. We also compute the exact error incurred when cut ranks are substituted for a spectral functional on a direct sum.

The identities below are our derivations. The existence of the simultaneous system is an input from an OpenAI preprint. All quantities on the explicit expressions in §§2–5 can also be evaluated by the rules below, independently of an existence theorem for general tensors. We make no claim of priority.

## 1. The question in two dimensions

Throughout this note $`\log`$ denotes the natural logarithm. Put the indices of a nonzero integer matrix $`M`$ one unit apart. Let $`r`$ be its rational rank and $`d_1\mid\cdots\mid d_r`$ its positive Smith factors. At scale $`\lambda>0`$ define

```math
L_p(M)=\log r-\log\sum_{j=1}^r p^{-\lambda v_p(d_j)} .
```

Reduction modulo $`p`$ forgets every positive exponent. The function $`L_p`$ remembers these exponents. For $`M=\mathrm{diag}(1,2^3)`$ the rank modulo two is one, just as for $`\mathrm{diag}(1,2)`$. At scale one the two losses are $`\log(16/9)`$ and $`\log(4/3)`$.

The opening comparison in [[S], lines 93–119](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L93-L119) is $`\sum_p L_p\le\lambda\log\|M\|_F`$. For integer matrices we have the refinement

```math
\sum_p L_p(M)\le\lambda\left(\log\|M\|_F-\tfrac12\log r\right). \tag{1}
```

The appearance of half a logarithm of rank has a precedent in [Bost and Chen, Proposition 4.2](https://arxiv.org/abs/1203.0216) for the degree of a line in a tensor product of Hermitian bundles. Our question concerns the finite-scale losses of [S]. We give an elementary matrix proof and then ask what replaces $`r`$ when the tensor has many sites.

**Proof of (1).** Jensen's inequality gives $`L_p\le(\lambda/r)\sum_j v_p(d_j)\log p`$. The product $`g=\prod_j d_j`$ is the gcd of the nonzero maximal minors by Smith normal form. If $`\sigma_j`$ are the positive singular values, Cauchy–Binet applied to the exterior power gives

```math
g\ \le\ \left(\sum_{|I|=|J|=r}|\det M_{I,J}|^2\right)^{1/2}
=\prod_j\sigma_j\ \le\ \left(\|M\|_F/\sqrt r\right)^r .
```

The first bound uses any one nonzero minor. The last is the arithmetic–geometric mean inequality for $`\sigma_j^2`$. Sum over primes and take logarithms. $`\square`$

**Equality.** Equality in Jensen at each prime forces all the $`d_j`$ to be the same integer $`a`$. Thus $`M/a`$ is integral. Equality in (1) requires $`\|M/a\|_F^2=r`$. A rank $`r`$ matrix has at least $`r`$ nonzero entries. Each costs at least one in the squared norm, so exactly $`r`$ entries are nonzero, each $`\pm1`$, in distinct rows and columns. Conversely every such matrix times $`a`$ attains (1).

## 2. The arithmetic tensor setting

Fix a finite set $`S`$ of distinct planar sites with at least two points. Write $`W=W(S)>0`$ for half the perimeter of its convex hull, with $`W`$ equal to length for a segment and zero for a singleton. Group the tensor factors at the same site. A restriction applies a separate linear map at each site. A direct sum on $`S`$ places its summands in disjoint coordinate blocks **at every site**, including sites that initially had just a one-dimensional factor.

We use [the rules and Theorem 1.3 of [S]](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L174-L239). For nonzero tensors with algebraic integer entries in a number field $`K`$, write $`H`$ for the geometric value and $`P_{p,\lambda}`$ for a random local value over $`p`$. The underlying place $`v`$ restricts to $`w\mid p`$ with probability $`[K_w:\mathbb Q_p]/[K:\mathbb Q]`$. Absolute values satisfy $`|p|_v=p^{-1}`$. The same draw is used for every block at a given prime. We suppress the scale subscript when convenient.

* Both values add under tensor products. For a scalar $`a\ne0`$ they are $`0`$ and $`\lambda\log|a|_v`$, respectively.
* For either value $`V`$, the direct sum rule on $`S`$ is $`V(\bigoplus_i T_i)=W\log\sum_i e^{V(T_i)/W}`$.
* Integral local restrictions cannot increase the local value. In particular, integral invertible changes with integral inverse preserve it. Trivial factors may be inserted or removed.
* For each nonzero integral tensor $`T`$ the loss $`L_p(T)=H(T)-P_{p,\lambda}(T)`$ is nonnegative on the support. Its sum in expectation is at most $`\lambda h_\infty(T)`$, where

```math
h_\infty(T)=\frac1{[K:\mathbb Q]}\sum_{\sigma:K\hookrightarrow\mathbb C}
             \log\|\sigma T\|_F .
```

For the diagonal $`D_I(d)=\sum_{a=1}^d\bigotimes_{x\in I}e_a`$ both values equal $`W(I)\log d`$. This follows by taking a direct sum of units on $`I`$ before adjoining trivial factors. For two sites at distance $`\ell`$, Smith reduction gives $`H=\ell\log r`$ and $`P_{p,\lambda}=\ell\log\sum_j |d_j|_p^{\lambda/\ell}`$. Thus (1) applies at scale $`\lambda/\ell`$, followed by multiplication by $`\ell`$.

Define the corrected difference

```math
B_S(T)=\lambda\left(h_\infty(T)-\frac{H(T)}{2W}\right)
                      -\sum_p\mathbb E L_p(T).\tag{2}
```

We will prove $`B_S\ge0`$ for a specified class. The assertion for a general integral tensor is left open in this note.

## 3. An exact identity for sums

For positive probability vectors write $`D(a\Vert b)=\sum_i a_i\log(a_i/b_i)`$ and $`\mathcal H(a)=-\sum_i a_i\log a_i`$. The inequality $`-\log x\ge1-x`$ gives $`D\ge0`$ with equality exactly at $`a=b`$.

**Theorem 1.** Let $`T=\bigoplus_{i=1}^m T_i`$ on $`S`$, with every block nonzero and integral. Define three distributions on the blocks,

```math
\pi_i=\frac{e^{H(T_i)/W}}{\sum_j e^{H(T_j)/W}},\qquad
\eta_{\sigma i}=\frac{\|\sigma T_i\|_F^2}{\sum_j\|\sigma T_j\|_F^2},\qquad
\nu_{pi}=\frac{e^{P_{p,\lambda}(T_i)/W}}{\sum_j e^{P_{p,\lambda}(T_j)/W}} .
```

Here $`\nu_p`$ depends on the draw at $`p`$, and $`\mathbb E_\sigma`$ means uniform averaging over the embeddings. Then

```math
\boxed{\begin{aligned}
 B_S(T)={}&\sum_i\pi_i B_S(T_i)\\
 &+\tfrac{\lambda}{2}\mathbb E_\sigma D(\pi\Vert\eta_\sigma)
 +W\sum_p\mathbb E D(\pi\Vert\nu_p).
\end{aligned}}\tag{3}
```

**Proof.** Taking logarithms of the three definitions and averaging with respect to $`\pi`$ yields

```math
\begin{aligned}
H(T)&=\sum_i\pi_i H(T_i)+W\mathcal H(\pi),\\
2h_\infty(T)&=2\sum_i\pi_i h_\infty(T_i)
+\mathcal H(\pi)+\mathbb E_\sigma D(\pi\Vert\eta_\sigma),\\
L_p(T)&=\sum_i\pi_i L_p(T_i)-W D(\pi\Vert\nu_p).
\end{aligned}
```

The second equality uses disjoint support, so the squared norms add. The third holds before averaging, which is why the common realization in [S] matters. The divergence term multiplied by $`W`$ lies between zero and the weighted sum of the nonnegative block losses. Thus the series converges in expectation by the comparison bound for the blocks. Substitute into (2). The two Shannon entropies cancel. $`\square`$

**Why the coefficient is forced.** In (2) replace $`1/2`$ by $`c`$. Equation (3) acquires the additional term $`\lambda(1/2-c)\mathcal H(\pi)`$. At $`T=D_S(d)`$ with $`d>1`$, the losses vanish and $`h_\infty=\tfrac12\log d`$. Every $`c>1/2`$ therefore fails even for a single shared index.

**Corollary 2 (closure).** The corrected comparison holds for every expression built from nonzero algebraic integer scalars, nonzero integer matrices on two distinct sites and shared indices on nonempty subsets, using tensor products, insertion of trivial sites and direct sums on the current sites.

**Proof.** For a scalar at positive ambient width the product formula gives equality. A shared index on $`I\subseteq S`$ has

```math
 B_S(D_I(d))=\tfrac\lambda2\left(1-\frac{W(I)}{W(S)}\right)\log d .
```

Matrices were covered in §1. At fixed $`S`$, (2) is additive on tensor products, since Frobenius norms multiply. Enlarging a set $`I`$ of positive width to $`S`$ by trivial factors adds $`\tfrac\lambda2 H(T)(1/W(I)-1/W(S))\ge0`$. Indeed $`H(T)\ge0`$ by extracting a nonzero entry. At a single site $`H=0`$ and the local value equals the maximum scalar value of the entries. One inequality follows by extraction and the other by factoring out an entry of largest local absolute value. Comparing with any fixed nonzero entry and applying the scalar product formula proves the bound there without division by zero. Finally use (3) at each direct sum of positive width. $`\square`$

The class is specified by the operations. An ordinary sum in overlapping coordinates or a contraction need not preserve this proof. Knowing that a restriction decreases $`H`$ leaves the changes in the norm and the local losses undetermined.

## 4. Equality, stability and the role of the primes

Consider a single direct sum on $`S`$ of blocks

```math
 T_i=a_i\bigotimes_j D_{I_{ij}}(d_{ij}),\qquad
 N_i=\prod_j d_{ij},\qquad
 w_i=\sum_j W(I_{ij})\log d_{ij},
```

with nonzero algebraic integer $`a_i`$. In this case $`\pi_i\propto e^{w_i/W}`$, $`\eta_{\sigma i}\propto |\sigma a_i|^2N_i`$ and $`\nu_{pi}\propto\pi_i|a_i|_v^{\lambda/W}`$. The local formula follows directly from the shared-label rule, so only the choice of place matters. Equation (3) becomes

```math
\begin{aligned}
 B_S(T)={}&\frac{\lambda}{2}\sum_i\pi_i
     \sum_j\left(1-\frac{W(I_{ij})}{W}\right)\log d_{ij}\\
 &+\frac{\lambda}{2}\mathbb E_\sigma D(\pi\Vert\eta_\sigma)
   +W\sum_p\mathbb E D(\pi\Vert\nu_p).
\end{aligned}\tag{4}
```

**Theorem 3 (equality).** For one, equivalently every, positive scale, $`B_S(T)=0`$ exactly when both conditions hold.

1. Every label of dimension greater than one in every block contains every extreme point of $`\mathrm{conv}(S)`$.
2. Every ratio $`a_i/a_1`$ is a root of unity.

**Proof.** Every term on the right of (4) is nonnegative. A proper compact convex subset of the hull has strictly smaller mean width. Indeed a separating linear functional gives a strict loss of support in one direction, hence on an open arc by continuity. Integration proves the claim, including the segment case. Equality of widths for a subset of a finite set is therefore equivalent to retaining all the extreme points.

It follows that $`w_i/W=\log N_i`$. Equality of $`\eta_\sigma`$ and $`\pi`$ now says that all $`|\sigma a_i|`$ coincide for each embedding. Equality of $`\nu_p`$ and $`\pi`$ says the same at each finite place, since every place over $`p`$ has positive probability. Each ratio is an algebraic unit with all conjugates on the unit circle. For completeness, all positive powers of such a unit have monic integral minimal polynomials of bounded degree and coefficients bounded by the binomial theorem. Only finitely many polynomials and roots occur. Two powers agree. The converse follows from unit absolute value at every place. $`\square`$

**Stability.** Suppose $`B_S(T)\le\varepsilon`$. For $`\delta>0`$, the $`\pi`$-mass of blocks containing a nontrivial label with $`W(I_{ij})\le(1-\delta)W`$ is at most $`2\varepsilon/(\lambda\delta\log 2)`$. Moreover

```math
\frac{\lambda}{4}\mathbb E_\sigma\|\eta_\sigma-\pi\|_1^2+
\frac{W}{2}\sum_p\mathbb E\|\nu_p-\pi\|_1^2\le\varepsilon .
```

The first bound follows by keeping one offending term in each such block. The second uses Pinsker's inequality with natural logarithms. To see its constant, group coordinates according to the sign of $`\pi_i-\nu_i`$. The log-sum inequality reduces the divergence to that of two Bernoulli laws. The latter as a function of the first parameter has second derivative $`1/[x(1-x)]\ge4`$ and vanishes to first order at the second parameter. The difference of the grouped probabilities is half the original $`\ell^1`$ distance. This controls the distributions of mass. A block with arbitrarily small geometric weight need not have a small coefficient ratio.

**What varying scale sees.** For rational integer coefficients fix a prime and put $`b_i=v_p(a_i)\log p`$. With the geometry fixed,

```math
L_p(\lambda)=-W\log\sum_i\pi_i e^{-\lambda b_i/W},\quad
L'_p(\lambda)=\mathbb E_{\nu_p} b,\quad
L''_p(\lambda)=-\mathrm{Var}_{\nu_p}(b)/W .\tag{5}
```

Differentiate the finite sum twice. In particular the first derivative at zero averages the orders, while the curvature measures their variation. At large scale the derivative tends to the smallest order times $`\log p`$. After subtracting the linear term $`\lambda\min b_i`$, the limit is $`-W\log\sum_{b_i=\min b}\pi_i`$, by factoring out the largest exponential. This is a finite example of how a continuous parameter resolves discrete divisibility.

### A calculation with two primes

Place $`A,B,C`$ at $`0,1,2`$, so $`W=2`$. On these three sites take the direct sum of $`2D_{AB}(4)`$ and $`3D_{ABC}(2)`$ at $`\lambda=2`$. Both unscaled blocks have value $`\log4`$. They have different numbers of unit entries. The common geometric distribution is $`(1/2,1/2)`$.

| Distribution | First block | Second block | Reason |
| --- | ---: | ---: | --- |
| $`\eta`$ | $`8/17`$ | $`9/17`$ | Squared norms $`16,18`$ |
| $`\nu_2`$ | $`1/3`$ | $`2/3`$ | The first coefficient loses one factor of two |
| $`\nu_3`$ | $`3/4`$ | $`1/4`$ | The second loses one factor of three |

We obtain $`H(T)=2\log4`$, $`L_2=2\log(4/3)`$ and $`L_3=2\log(3/2)`$. All other losses vanish. Both sides of (4) can be checked without a decimal approximation,

```math
 B_S(T)=\log34-\log4-2\log2
 =\tfrac12\log2+\tfrac12\log(289/288)+\log(3/2)
 =\log(17/8).
```

The first term on the right records the short wire, the second the difference of the squared norms, and the last the two primes. [Move the middle site and vary the scale](explorer.html) to see these three quantities change.

## 5. What goes wrong with averaging cuts?

For a line with unit normal $`n_\theta=(\cos\theta,\sin\theta)`$ and offset $`t`$, use the two open half-planes to split $`S`$. Disregard ties and lines that do not separate $`S`$. Give these lines measure $`\tfrac12\,dt\,d\theta`$ for $`0\le\theta<\pi`$. Its mass is $`W`$. Indeed, integrate first in $`t`$ to obtain the projection width. Around the hull the projected total variation is twice that width and the integral of the absolute projection of an edge of length $`\ell`$ over these angles is $`2\ell`$.

Let $`C`$ be a cut sampled from this measure divided by $`W`$. Grouping the sites on either side into a row and a column index gives a matrix of rank $`r_C(T)`$. Write $`R(T)=W\mathbb E_C\log r_C(T)`$. A label on $`I`$ contributes rank $`d`$ precisely on the cuts separating $`I`$, of mass $`W(I)`$. Hence products of shared indices give $`R=H`$. For arbitrary finite abelian subgroup tensors the agreement is the deeper [Gaussian cut formula of [A], Appendix A](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L6991-L7047). In the plane the Gaussian direction is uniform and the mean radius with the stated normalization gives exactly the line integral above.

### A quantitative direct sum obstruction

Set $`z_i(C)=\log r_C(T_i)`$, $`q_i(C)=e^{z_i(C)}/\sum_j e^{z_j(C)}`$ and $`\rho_i\propto e^{\mathbb E z_i(C)}`$. Matrix ranks add under a block direct sum across every nontrivial cut. Therefore

```math
\begin{aligned}
R(\bigoplus_i T_i)-W\log\sum_i e^{R(T_i)/W}
 &=W\mathbb E_C D(\rho\Vert q(C))\\
 &=W\min_\gamma\mathbb E_C D(\gamma\Vert q(C)).
\end{aligned}\tag{6}
```

In fact expanding the logarithm gives $`\mathbb E D(\gamma\Vert q)=D(\gamma\Vert\rho)+\mathbb E D(\rho\Vert q)`$ for any probability vector $`\gamma`$. This proves (6), with equality to zero exactly when the ratios of the cut ranks of the blocks are constant almost surely. If each block separately has $`R=H`$, the left side is precisely $`R(\bigoplus_i T_i)-H(\bigoplus_i T_i)`$. No assertion about the sign of $`R-H`$ on arbitrary tensors is required.

For two equally weighted cuts, put $`x_i=\sqrt{r_{C_1}(T_i)}`$ and $`y_i=\sqrt{r_{C_2}(T_i)}`$. Exponentiating twice the normalized excess gives $`\|x\|^2\|y\|^2/\langle x,y\rangle^2`$. The numerator minus the denominator is

```math
 \sum_{i\lt j}(x_i y_j-x_j y_i)^2 .
```

[TwoCuts.lean](TwoCuts.lean) proves this last identity for integer vectors presented as a list of pairs, including perfect-square cut ranks. In the collinear example of [[A], lines 561–581](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L561-L581), the rank lists are $`(d,1)`$ and $`(1,d)`$. Their squared minor is $`(d-1)^2`$. The excess in natural units is $`2\log(d+1)-\log d-2\log2`$.

**Amplification.** For $`U_n=\bigoplus_i T_i^{\otimes n}`$ with $`R(T_i)=H(T_i)`$, the excess divided by $`nW`$ differs from

```math
 \mathbb E_C\max_i z_i(C)-\max_i\mathbb E_C z_i(C)
```

by at most $`\log m/n`$. Apply $`\max u\le\log\sum e^{u_i}\le\max u+\log m`$ on each side. The limit vanishes precisely if some single block maximizes the rank on almost every cut. This asymptotic criterion is weaker than proportional rank profiles. It concerns a sum **after** taking powers. Taking the power of the whole direct sum multiplies both $`R`$ and $`H`$ by $`n`$.

## 6. Boundary of the argument

The full arithmetic theory has to compare a sum of different tensor descriptions across places. The example in §5 explains why a different best description for each cut is insufficient. In §3 the common random local functional makes the inequality pass through disjoint blocks. In a general sum the entries can cancel, and the squared norms no longer add.

A specific question is whether **one can choose** a simultaneous system satisfying (2) with $`B_S(T)\ge0`$ for all nonzero integral tensors on $`S`$. A first test outside our closure proof would be signed tensors with the same support as an abelian group code. The unsigned geometric value alone does not determine the new local values. The scope of this paper ends at Corollary 2 and the identities stated above.

### Sources and checks

* **[A]** OpenAI, [Arithmetic tensor geometry](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), December 11. The [two-error inequality](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L287) allows both a norm error and a divisible error. We use its discussion of cut ranks and the stated code theorem.
* **[S]** OpenAI, [Simultaneous adelic comparison and arithmetic tensor geometry](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf), December 14. See [matrix normalization, rank correction precedent and labels](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L257-L297) and [first-order losses](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1000-L1043). The simultaneous system is used as stated. We do not check its construction here.
* R. Stanley, [Smith Normal Form in Combinatorics](https://arxiv.org/abs/1602.00166), §2. J.-B. Bost and H. Chen, [Concerning the semistability of tensor products in Arakelov geometry](https://arxiv.org/abs/1203.0216), §4. I. Sason and S. Verdú, [f-Divergence Inequalities](https://arxiv.org/abs/1508.00335), for standard divergence comparisons.

Reproduction commands and the limits of the finite checks are in the [guide](README.md). This independent AI-assisted note concerns tensor inequalities. The number-theoretic claims in the source manuscripts require additional arguments.
