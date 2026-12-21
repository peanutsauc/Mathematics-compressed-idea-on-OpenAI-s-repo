# How many rows does it take to find a basis?

**Sharp rank tails for random Gram matrices** · Research note 386.2 · December 2026

[First paper](paper.md) · [Exact computations](occupancy.py) · [Lean lemma](CouponConcavity.lean) · [Project](../../README.md)

**Abstract.** Suppose a consistent family of random Gram matrices has limiting frame operator proportional to the identity. Given the distribution of a single diagonal entry, how small can the probability of reaching rank $`k`$ in $`m`$ rows be? We give the exact answer for every $`m,k`$. Sort the squared lengths from largest to smallest and split their distribution into $`d`$ portions of equal first moment. The probabilities of the positive-length portions are the frequencies of a coupon collector. The number of different coupons seen is a sharp stochastic lower bound for rank. One law attains every bound at once. The proof turns a hyperplane compression into a random deletion of an eigenvalue using interlacing and separate concavity. If only two moments are fixed, the optimization becomes finite dimensional and the worst law can change between three and four draws.

## 1. From one block to all subsets

Four rows in four dimensions might miss a basis. What if we have sixteen rows and may choose **any** four? In the equal-length setting of Theorem 1, a prescribed block succeeds with probability at least $`3/32`$. With independent disjoint blocks, four attempts give a guarantee of about $`32.55\%`$. Using every subset raises the sharp guarantee to $`96.00\%`$, even without assuming independence of blocks.

The question comes from [OpenAI's proposed BSD rank argument, §10.30](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex). Our [first note](paper.md) estimated the probability of a prescribed positive definite minor. Here the event is the **existence** of such a minor in the whole sample. The arithmetic construction is used only in §6.

Let $`G_n`$ be real positive semidefinite of size $`n`$ and rank at most a fixed $`d\ge1`$. Write $`h_i=(G_n)_{ii}`$. Assume the following.

1. Every principal submatrix on $`m`$ increasing indices has law $`G_m`$.
2. The diagonal entries are pairwise independent with common law $`H\ge0`$ and $`0<r=\mathbb E H<\infty`$.
3. The nonzero eigenvalues of $`G_n/n`$, padded to $`d`$ with zeros, converge in probability to $`(r/d,\ldots,r/d)`$.

For a list $`p=(p_1,\ldots,p_d)`$ of nonnegative numbers with sum at most one, let $`F_{m,k}(p)`$ be the probability of seeing at least $`k`$ distinct **nonblank** labels in $`m`$ independent draws. Label $`i`$ has probability $`p_i`$ and the remaining probability gives a blank. Set $`F_{m,0}=1`$ and $`F_{m,k}=0`$ for $`k>d`$.

### The extremal frequencies

Let $`Q`$ be a decreasing quantile of $`H`$ on $`(0,1)`$, so $`Q(U)`$ has law $`H`$ for uniform $`U`$. Starting with $`a_0=0`$, define

```math
a_j=\min\left\{s\in[0,1]:\int_0^s Q(u)\,du\ge\frac{jr}{d}\right\},
\qquad p_j=a_j-a_{j-1}.\tag{1}
```

The integral is continuous. Each interval contributes exactly $`r/d`$. Since $`Q`$ decreases, $`0<p_1\le\cdots\le p_d`$ and $`a_d=\Pr(H>0)`$. A boundary inside an atom splits that atom. Zeros give blanks.

**Theorem 1 (sharp rank tails).** Under assumptions 1–3, for every $`m\ge1`$ and $`1\le k\le d`$,

```math
\boxed{\Pr(\mathrm{rank}\,G_m\ge k)\ \ge\ F_{m,k}(p).}\tag{2}
```

For a fixed diagonal law, a single family attains equality for every $`m,k`$.

**Attainment.** Draw $`U`$ independently for each row. Use $`X=\sqrt{Q(U)}e_j`$ when $`a_{j-1}<U\le a_j`$ and $`X=0`$ otherwise. Then $`\mathbb E XX^{\mathsf T}=(r/d)I`$ by (1). Its empirical average converges by the law of large numbers. The Gram matrix has the same positive eigenvalues as the sum of the outer products. Its rank counts precisely the occupied labels. This also explains why the longest vectors belong to the rarest labels.

For example, take $`d=2`$ and put probabilities $`1/4,1/2,1/4`$ on $`H=4,2,0`$ respectively. Each axis needs first moment $`1`$. The label probabilities are $`1/4,1/2`$ with blank probability $`1/4`$. The exact worst probability of spanning in $`m\ge1`$ draws is

```math
1-(3/4)^m-(1/2)^m+(1/4)^m .
```

## 2. Why a compression behaves like a deletion

We will need two elementary properties of $`F_{m,k}`$. Both hold up to the boundary of the probability simplex, where this function is still a polynomial.

**Separate concavity.** Vary one probability $`x`$, keeping all others fixed. Pool this label with the blank. Their total probability $`w`$ is fixed. Condition on the positions of the pooled draws and the labels elsewhere. If the other labels leave us one short of the target and the pool has $`L`$ draws, the conditional success probability is

```math
1-(1-x/w)^L .
```

In every other case it is constant. This proves concavity in $`x`$ by averaging. The case $`w=0`$ has no variation.

**Balancing.** At fixed total probability, making two labels more equal cannot decrease success. Pool the pair, now of total mass $`w>0`$. If both labels are needed, the conditional probability for $`L\ge1`$ is $`1-(x/w)^L-(1-x/w)^L`$. Otherwise the split has no effect. This is the pairwise smoothing argument for generalized coupon collection [2].

In particular, if two lists $`p,q`$ are sorted increasingly with equal totals, then

```math
\sum_{i=1}^j p_i\le\sum_{i=1}^j q_i\quad(1\le j<d)
\quad\Longrightarrow\quad F_{m,k}(p)\le F_{m,k}(q).\tag{3}
```

Indeed, on the segment from $`p`$ to $`q`$ the partial derivatives $`D_i`$ of $`F_{m,k}`$ are nonincreasing in $`i`$ by balancing and symmetry. Summation by parts writes the derivative along the segment as $`\sum_{j<d}(D_j-D_{j+1})\sum_{i\le j}(q_i-p_i)\ge0`$.

The next lemma uses **separate** concavity. Joint concavity would be too much to ask. For two labels, $`F_{2,2}(x,y)=2xy`$.

**Lemma 2 (interlacing interpolation).** Let $`B`$ be positive semidefinite with trace at most one and eigenvalues $`\lambda_1\le\cdots\le\lambda_d`$. Let $`u`$ be a unit vector with coordinates $`u_i`$ in an orthonormal eigenbasis. Write $`\mu`$ for the eigenvalues of the compression of $`B`$ to $`u^\perp`$. For any continuous symmetric separately concave function $`f`$ of $`d-1`$ nonnegative variables of sum at most one,

```math
f(\mu)\ \ge\ \sum_{i=1}^d |u_i|^2 f(\lambda_{\widehat i}),\tag{4}
```

where a hat deletes one entry.

**Proof.** First take distinct eigenvalues. Cauchy interlacing [3] gives $`\lambda_j\le\mu_j\le\lambda_{j+1}`$. The characteristic polynomial of the compression is the cofactor in direction $`u`$. Expanding the adjugate in the eigenbasis gives

```math
\prod_{j=1}^{d-1}(z-\mu_j)
=u^{\mathsf T}\mathrm{adj}(zI-B)u
=\sum_{i=1}^d |u_i|^2\prod_{\ell\ne i}(z-\lambda_\ell).
```

Evaluation at $`z=\lambda_i`$ recovers the weights

```math
w_i(\mu)=\frac{\prod_j(\lambda_i-\mu_j)}
{\prod_{\ell\ne i}(\lambda_i-\lambda_\ell)}.\tag{5}
```

We prove (4) with weights (5) for **every** interlacing list by induction on $`d`$. The empty list is immediate. The difference between the two sides is concave in $`\mu_1`$ since each weight is affine in that variable. It suffices to prove nonnegativity at $`\mu_1=\lambda_1`$ and $`\mu_1=\lambda_2`$. Both endpoints are admissible since $`\sum_j\mu_j\le\sum_{i=2}^d\lambda_i`$.

At either endpoint write $`\mu_1=\lambda_s`$. The weight $`w_s`$ vanishes. In each remaining weight the factor $`\lambda_i-\lambda_s`$ cancels. Delete the common entry from the two lists. The shorter lists interlace, and the claim is precisely the induction hypothesis with the argument $`\lambda_s`$ held fixed in $`f`$. Formally the induction works on any simplex of total mass at most $`M`$ with $`\sum_i\lambda_i\le M`$, reducing $`M`$ to $`M-\lambda_s`$. This proves both endpoint inequalities.

For repeated eigenvalues approximate the diagonal in the chosen eigenbasis by a convex combination with a strictly increasing positive list of sum less than one, letting its coefficient tend to zero. The compression eigenvalues vary continuously and the weights $`|u_i|^2`$ in (4) stay fixed. $`\square`$

## 3. A spectral comparison for independent draws

**Proposition 3.** Let $`X`$ be any random vector in $`\mathbb R^d`$. Write $`V=X/\|X\|`$ off zero and $`V=0`$ at zero. Put $`B=\mathbb E VV^{\mathsf T}`$ with eigenvalues $`\lambda`$. For $`m`$ independent copies,

```math
\Pr\big(\dim\mathrm{span}(X_1,\ldots,X_m)\ge k\big)
\ \ge\ F_{m,k}(\lambda).\tag{6}
```

The coordinate law with probabilities $`\lambda_i`$ in an eigenbasis, and a zero vector otherwise, attains equality with the same $`B`$.

**Proof.** Normalize every nonzero draw. Induct on $`m`$ simultaneously in all dimensions. The cases $`m=0`$, $`k=0`$ and $`k>d`$ are immediate. If the first draw vanishes, induction gives $`F_{m-1,k}(\lambda)`$ for the remaining draws as a lower bound.

Otherwise condition on the first direction $`u`$ and put $`P=I-uu^{\mathsf T}`$. The remaining projected vectors span exactly the additional dimensions. For each subsequent direction $`v`$, independently keep $`Pv/\|Pv\|`$ with probability $`\|Pv\|^2`$, replacing it by zero otherwise. A zero projection is always discarded. Thinning can only reduce rank. The normalized second moment after thinning, conditional on $`u`$, is exactly

```math
\mathbb E\left[(Pv)(Pv)^{\mathsf T}\mid u\right]=PBP
```

on $`u^\perp`$. The retention probability cancels the normalization. Thus induction and Lemma 2 bound the conditional success probability from below by

```math
F_{m-1,k-1}(\mu)\ge
\sum_i |u_i|^2 F_{m-1,k-1}(\lambda_{\widehat i}).
```

Averaging over the first draw uses $`\mathbb E V_i^2=\lambda_i`$, including its mass at zero. The resulting lower bound is

```math
(1-\textstyle\sum_i\lambda_i)F_{m-1,k}(\lambda)
+\sum_i\lambda_i F_{m-1,k-1}(\lambda_{\widehat i})
=F_{m,k}(\lambda).
```

This is exactly the first-draw recursion. After seeing label $`i`$, its future occurrences count as blanks. $`\square`$

## 4. Passing to consistent matrices

**Proof of Theorem 1.** We use independence only in an auxiliary resampling experiment. Realize $`G_n`$ as the Gram matrix of $`x_1,\ldots,x_n`$ in $`\mathbb R^d`$. Define $`v_i`$ by normalizing as in Proposition 3, and set

```math
A_n=\frac1n\sum_i x_ix_i^{\mathsf T},\qquad
B_n=\frac1n\sum_i v_iv_i^{\mathsf T}.
```

All spectral quantities here are intrinsic to the Gram matrix. In particular $`B_n`$ has the positive spectrum of the Gram matrix normalized on its nonzero diagonal, divided by $`n`$. Write $`\beta_1\le\cdots\le\beta_d`$ for its padded eigenvalues.

Draw $`m`$ indices independently and uniformly with replacement conditional on $`G_n`$. Proposition 3 bounds success from below by $`F_{m,k}(\beta)`$. Conditional on distinct indices, sorting them leaves rank unchanged and consistency gives the desired rank law after averaging over $`G_n`$. A union bound on collisions gives, for $`n\ge m`$,

```math
\Pr(\mathrm{rank}\,G_m\ge k)\ge
\mathbb E F_{m,k}(\beta)-\frac{\binom m2}{n}.\tag{7}
```

It remains to compare the two lists of probabilities. For $`1\le j<d`$ project onto the $`j`$ smallest eigendirections of $`B_n`$ using $`P_j`$. Put $`z_i=\|P_jv_i\|^2\in[0,1]`$. For every $`t>0`$,

```math
\begin{aligned}
\frac{jr}{d}-j\left\|A_n-\frac rd I\right\|_{\mathrm{op}}
&\le \mathrm{tr}(P_jA_n)=\frac1n\sum_i h_i z_i\\
&\le t\sum_{\ell\le j}\beta_\ell+\frac1n\sum_i(h_i-t)_+ .
\end{aligned}\tag{8}
```

The first error tends to zero in probability by assumption 3. The final average converges in probability to $`\mathbb E(H-t)_+`$. Indeed truncate at a fixed level, use pairwise independence to bound the variance of the bounded average by a constant divided by $`n`$, then use the finite first moment to remove the truncation.

Choose $`t>0`$ at the quantile cut $`a_j`$, so $`\Pr(H>t)\le a_j\le\Pr(H\ge t)`$. Such a finite positive cut exists since $`0<a_j<a_d`$. By splitting any boundary atom,

```math
\frac{jr}{d}=\int_0^{a_j}Q(u)\,du=t a_j+\mathbb E(H-t)_+ .
```

Hence every lower partial sum of $`\beta`$ is at least $`a_j`$ up to an error tending to zero in probability. Also $`\sum_i\beta_i=n^{-1}\sum_i\mathbf 1_{\{h_i>0\}}`$ converges in probability to $`a_d`$. By compactness of the ordered simplex, the distance to the closed set satisfying these partial-sum bounds and the limiting total tends to zero in probability. Otherwise a sequence of lists with vanishing violations staying a fixed distance away would have a limit in that set.

On this set (3) gives $`F_{m,k}(\beta)\ge F_{m,k}(p)`$. Uniform continuity and boundedness therefore give $`\liminf_n\mathbb E F_{m,k}(\beta)\ge F_{m,k}(p)`$. Let $`n`$ tend to infinity in (7). The construction in §1 proves sharpness. $`\square`$

## 5. What survives if only two moments are known?

Fix $`\mathbb E H=r`$ and $`\mathbb E H^2=b<\infty`$. Put $`\alpha=r^2/b`$.

**Corollary 4 (finite optimization).** The minimum of $`\Pr(\mathrm{rank}\,G_m\ge k)`$ over the families in Theorem 1 with these moments is

```math
\min\left\{F_{m,k}(p):\ p_i>0,\quad
\sum_i p_i\le1,\quad\sum_i\frac1{p_i}\le\frac{d^2}{\alpha}\right\}.\tag{9}
```

**Proof.** On each quantile interval, Cauchy–Schwarz gives $`(r/d)^2\le p_i\int_{a_{i-1}}^{a_i}Q^2`$. Summing after division by $`p_i`$ proves feasibility. The set is compact since every coordinate is at least $`\alpha/d^2`$. At a minimizer we can scale all probabilities down until the reciprocal constraint is tight. This replaces some draws by blanks and cannot increase success. Use independent rows on axis $`i`$ with probability $`p_i`$ and squared length $`r/(dp_i)`$, assigning any remaining mass to zero. These rows have second moment matrix $`(r/d)I`$, the requested diagonal moments and exactly the minimizing rank law. $`\square`$

For $`m=k=d`$, success is $`d!\prod_i p_i`$. Applying the arithmetic–geometric mean inequality to the reciprocals gives $`d!(\alpha/d)^d`$, the bound of the [first note](paper.md). Equal frequencies and a blank of mass $`1-\alpha`$ attain it.

### A change of optimizer in dimension two

Set $`d=k=2`$. On the tight constraint write $`s=p_1+p_2`$, so $`p_1p_2=\alpha s/4`$. The discriminant condition gives the whole interval $`\alpha\le s\le1`$. Inclusion–exclusion gives

```math
\begin{aligned}
F_{m,2}&=1-(1-p_1)^m-(1-p_2)^m+(1-s)^m,\\
F_{3,2}&=\tfrac{3\alpha}{4}s(2-s),\\
F_{4,2}&=\alpha\big[1-(1-s)^3\big]-\tfrac{\alpha^2}{8}s^2 .
\end{aligned}
```

The three-draw minimum is at $`s=\alpha`$. The four-draw expression is concave in $`s`$, so only the two endpoints compete. Its value at $`1`$ minus its value at $`\alpha`$ is

```math
\frac{\alpha(1-\alpha)}8(8-17\alpha+7\alpha^2).
```

For $`(17-\sqrt{65})/14<\alpha<1`$, the four-draw minimum is at $`s=1`$. In this range the equal-frequency extremizer for three draws loses to two unequal frequencies without blanks at four draws.

Take $`r=1`$, $`b=25/16`$, so $`\alpha=16/25`$. Here are the **failure** probabilities. Larger means worse.

| Draws | Frequencies 8/25, 8/25 and blank 9/25 | Frequencies 1/5, 4/5 and no blank |
| ---: | ---: | ---: |
| 2 | **0.7952** | 0.6800 |
| 3 | **0.582208** | 0.520000 |
| 4 | 0.41083136 | **0.41120000** |

The gap at four draws is exactly $`144/390625`$. The two laws have different diagonal distributions, so the switch is compatible with Theorem 1.

### An explicit bound in all dimensions

For $`d\ge2`$, let $`q\in(0,1/d]`$ be the unique solution on that interval of

```math
\frac1q+\frac{(d-1)^2}{1-q}=\frac{d^2}{\alpha}.\tag{10}
```

The left side decreases from infinity to $`d^2`$. For the smallest frequency $`x`$, the sum of the other reciprocals is at least $`(d-1)^2/(1-x)`$ by Cauchy–Schwarz. Thus $`x\ge q`$. A union bound for missing labels and the example with frequencies $`q,(1-q)/(d-1),\ldots,(1-q)/(d-1)`$ give

```math
(1-q)^m\le\sup\Pr(\mathrm{rank}\,G_m<d)\le d(1-q)^m .\tag{11}
```

Here the supremum fixes $`d,r,b`$. The example uses the squared lengths in Corollary 4. Missing the rare label suffices for failure, proving that the exponential base is exact.

## 6. Return to the BSD manuscript

All line numbers refer to the [December 19 TeX source](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex) at [25d68c0](https://github.com/openai/math/commit/25d68c071b4859f800ddbe07a3d51f37830104d2). For positive analytic rank $`r`$, put $`d=4r`$ and use one real coordinate per row.

| Source | Input to the comparison |
| --- | --- |
| §10.29, lines 52801–52809 and 52830–52834 | Rank at most $`d`$, bounded diagonal second moment and stabilization on active rows. |
| §10.29, lines 52866–52868 | Consistency on sublists and independence on disjoint lists. Only the singleton case of independence is needed here. |
| §10.30, lines 52894–52956 | The mean is $`r`$ and the expected sum of squared eigenvalue deviations from $`1/4`$ is $`O(1/m)`$ in the stabilized law. |
| §10.30, lines 52957–52972 | The authors obtain full rank using independent disjoint blocks and transfer the failure bound to the original word. |

The transfer works for every rank threshold. Let $`A`$ denote the original real matrix and $`A_\ell`$ its counterpart on active rows of a longer word. The manuscript gives $`\mathbb E[A_\ell\mid A]=A`$. If $`P`$ projects onto $`\ker A`$, then $`\mathbb E\,\mathrm{tr}(P A_\ell)=0`$. Positivity forces $`A_\ell P=0`$ almost surely, so $`\mathrm{rank}\,A_\ell\le\mathrm{rank}\,A`$. The set of matrices of rank less than $`k`$ is closed, since all $`k`$-minors vanish there. Passing to the manuscript's weak limit along its ultrafilter gives

```math
\Pr(\mathrm{rank}\,A<k)
\le\Pr(\mathrm{rank}\,G_m<k)
\le 1-F_{m,k}(p).
```

The frequencies come from the **stabilized** diagonal law. If only its first two moments are available, (11) still applies as an upper bound.

For scale, suppose $`d=4`$ and $`H=1`$ almost surely. Inclusion–exclusion gives $`F_{m,4}=1-4(3/4)^m+6(1/2)^m-4(1/4)^m`$ for $`m\ge1`$.

| Rows | Disjoint four-row tests with independence | All subsets, sharp lower bound |
| ---: | ---: | ---: |
| 4 | 9.38% | 9.38% |
| 8 | 17.87% | 62.29% |
| 16 | 32.55% | 96.00% |
| 21 | 38.87% | 99.05% |

The left column uses $`1-(1-3/32)^{\lfloor m/4\rfloor}`$. Constant length is an illustrative extra assumption. The manuscript does not need it. A spanning set can still be poorly conditioned, and its rows need not form several prescribed disjoint bases. The later use of such bases in §10.30 remains a separate step. Sharpness here concerns the abstract matrix hypotheses. This note does not independently establish any arithmetic claim.

## 7. Reproducibility and references

[occupancy.py](occupancy.py) uses exact rational arithmetic to check interlacing interpolation, rank distributions for finite vector laws, quantile cuts through atoms, and the two tables. [CouponConcavity.lean](CouponConcavity.lean) treats the scalar concavity inequality in §2 after clearing rational denominators. Its scope is the one-variable power inequality. Lean 4.28.1 checked `Ideas.BSD.couponSecant` with axioms `propext`, `Classical.choice` and `Quot.sound`. The repository pins 4.24.0, which was not tested. The matrix and probability proofs are on paper.

From the repository root, run

```sh
python preprints/bsd/occupancy.py
lake env lean preprints/bsd/CouponConcavity.lean
```

1. OpenAI. [On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf), December 19, 2026, §§10.29–10.30.
2. E. Anceaume, Y. Busnel, E. Schulte-Geers and B. Sericola. [Optimization results for a generalized coupon collector problem](https://arxiv.org/abs/1504.03878), 2015, §2. Their pairwise balancing theorem compares coupon laws. The additional step in §§2–3 above compares vector samples with a coupon law.
3. D. A. Spielman. [Spectral Graph Theory, Lecture 5](https://cs.yale.edu/homes/spielman/561/2009/lect05-09.pdf), 2009, Theorem 5.4.1. Apply principal-submatrix interlacing in an orthonormal basis ending in $`u`$.

This is an independent, AI-assisted research note. No claim of priority or peer review is made.
