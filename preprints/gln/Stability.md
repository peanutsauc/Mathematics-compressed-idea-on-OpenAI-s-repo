# 20. The cost of approximating every selection

[Chapter 19](Selectors.md) · [Guide](README.md) · [Lean](../../lean/BallPatterns.lean) · [Exact checks](rigidity.py) · [Experiment](selectors.html)

This chapter develops a consequence in a separate model. The anonymous submission proves an exact statement about selectors modulo null sets. Here we ask what happens if each selector need only be **close in measure** to a fixed finite-dimensional space. No claim of priority is intended.

## 20.1 A sharp bound in the topology of the application

Let $`(X,\mu)`$ be an atomless probability space, $`K`$ a field with a non-Archimedean absolute value, and $`f,g:X\to K`$ measurable. Assume the field operations and distances used below are measurable, as for $`\mathbb Q_\ell`$. For a measurable set $`E`$ write $`h_E`$ for $`f`$ on $`E`$ and $`g`$ outside. At tolerance $`\delta\ge0`$ set

```math
L_\delta(h,v)=\mu\{x:|h(x)-v(x)|>\delta\},\qquad
A=\{x:|f(x)-g(x)|>\delta\},\quad m=\mu(A).
```

**Theorem 20.1.** Every nonempty finite-dimensional affine space $`V`$ of measurable $`K`$-valued functions satisfies

```math
\sup_E\ \inf_{v\in V} L_\delta(h_E,v)\ \ge\ \frac m2 .
```

Equality holds if $`V`$ contains $`f`$ and $`g`$. In particular the affine line joining them already attains the optimal worst-case value among finite-dimensional affine spaces of unrestricted finite dimension.

**Upper bound.** Choose whichever of $`f,g`$ agrees with $`h_E`$ on more of $`A`$. Outside $`A`$ both are within tolerance. The errors of these two choices are $`\mu(A\setminus E)`$ and $`\mu(A\cap E)`$. Their minimum is at most $`m/2`$.

The lower bound is more delicate. The coefficients of the best fit may change completely when a single piece changes. Evaluating independent masks at different exceptional points, as in Chapter 19, no longer works.

## 20.2 Compressing the successful coordinates

**Lemma 20.2.** At $`n`$ fixed sites consider an affine family of values

```math
v_i(c)=b_i+L_i c,\qquad c\in K^r,\quad L_i\in K^{1\times r}.
```

Each site has two target values $`y_{i0},y_{i1}`$ at distance greater than $`\delta`$. A parameter $`c`$ determines a partial binary word. Record the unique target within distance $`\delta`$ if it exists and a star otherwise. There is a list of at most

```math
M(n,r)=\sum_{k=0}^{\min(r,n)}2^k\binom nk
```

complete binary words such that every observed partial word agrees on **all its non-star positions** with some word on the list.

**Proof.** The two closed balls are disjoint by the ultrametric inequality. For a given $`c`$, let $`S`$ be its successful sites and $`k`$ the rank of their rows. Fix $`k`$ columns that retain this rank. Among $`k`$-subsets of $`S`$ choose $`B`$ maximizing the absolute determinant on those columns. For each $`i\in S`$ write

```math
L_i=\sum_{j\in B}\lambda_{ij}L_j .
```

The coefficients are unique. Cramer's rule on the chosen columns writes each as a row-replacement determinant divided by the maximal one. Therefore $`|\lambda_{ij}|\le1`$. A replacement duplicating a row gives zero. The relation holds on all columns because $`B`$ spans the original rows.

Keep only $`B`$ and the successful labels $`a_j`$ there. For every row expressible in the span of $`B`$ with coefficients of norm at most one, form

```math
z_i=b_i+\sum_{j\in B}\lambda_{ij}(y_{j,a_j}-b_j).
```

Predict the label whose ball contains $`z_i`$, defaulting to zero if there is none or if the row failed the span test. This rule uses neither $`c`$ nor $`S`$. For every $`i\in S`$,

```math
|z_i-v_i(c)|\le
\max_{j\in B}|\lambda_{ij}|\,|y_{j,a_j}-v_j(c)|\le\delta.
```

Thus $`z_i`$ is in the very same target ball. For $`k=0`$ all successful rows are zero and the offset alone gives the prediction. Enumerating the row subsets and their labels gives the stated count. $`\square`$

**Why no column index in the count?** The columns prove an inequality about the unique coefficients in a row basis. The decoder can solve for those coefficients from the full rows. It has no need to know which minor certified their size.

**Worked example.** In $`\mathbb Q_2`$ take the values $`(c,2c)`$, targets zero and one, and tolerance $`1/2`$. For $`c=1`$ the labels are $`(1,0)`$. The first row has absolute value one and the second has absolute value $`1/2`$. Knowing the first success determines the second. Solving in the opposite direction would multiply errors by $`|1/2|_2=2`$. At $`c=1/2`$ the first position is a star and the second is one. An extension of a partial word need not itself be realized by any parameter. Counting only realized full words would miss this case.

## 20.3 Two finite estimates

Let $`x`$ range uniformly over all binary words of length $`n`$, and let $`D(x)`$ be the number of failed target tests for an arbitrary parameter chosen separately for each $`x`$. By Lemma 20.2 some complete prediction $`w`$ has Hamming distance $`d_H(x,w)\le D(x)`$. The list is fixed before $`x`$ is chosen.

**Exact finite estimate.** For an integer $`0\le t\le n`$, put

```math
S(n,t)=\sum_{j=0}^{t-1}(t-j)\binom nj .
```

Every fixed prediction saves exactly $`S(n,t)`$ errors in total compared with charging $`t`$ for each word and counting only positive savings. Summing over predictions can overcount, which gives the safe inequality

```math
2^{-n}\sum_x D(x)\ \ge\ t-2^{-n} M(n,r)S(n,t).
```

Indeed $`t\le D(x)+\sum_w(t-d_H(x,w))_+`$. [BallPatterns.lean](../../lean/BallPatterns.lean) proves the bound given a covering list and proves the savings recurrence $`S(n+1,t)=S(n,t)+S(n,\max(t-1,0))`$ by splitting on the first bit. Its base case is $`S(0,t)=t`$. The row compression is a written proof. The [laboratory](selectors.html) maximizes the bound over integer thresholds.

**Asymptotic estimate.** For one fixed word the distance has distribution $`\mathrm{Binomial}(n,1/2)`$. For $`\lambda>0`$,

```math
\mathbb E\exp\bigl(\lambda(n/2-d_H(x,w))\bigr)
=\cosh(\lambda/2)^n\le \exp(n\lambda^2/8).
```

The last inequality follows by integrating $`\tanh u\le u`$ for $`u\ge0`$. Bound the exponential of the maximum by the sum over the list, use Jensen's inequality, and take logarithms. Thus

```math
n/2-\mathbb E D\le \frac{\log M(n,r)}{\lambda}+\frac{n\lambda}{8},
\qquad
\frac{\mathbb E D}{n}\ge\frac12-\sqrt{\frac{\log M(n,r)}{2n}} .
```

Optimize at $`\lambda=\sqrt{8\log M/n}`$, taking a limit if $`M=1`$. For fixed $`r`$ the count is polynomial in $`n`$, so the correction tends to zero. No independence between predictions was assumed.

## 20.4 From sampled sites back to measure

**Proof of the lower bound in Theorem 20.1.** The case $`m=0`$ is immediate. Otherwise split $`A`$ into $`n`$ measurable pieces of equal mass, using atomlessness. For completeness, arbitrarily small positive subsets exist by repeatedly keeping the smaller part of a nontrivial split. To carve a prescribed mass, add disjoint subsets no larger than the remaining gap, each of size at least half the supremum of allowed sizes in the remainder. If the limiting gap were positive, the remaining set would have a fixed positive subset smaller than the gap, contradicting convergence of the increments. Repeat to make the partition.

Use the $`2^n`$ binary words to choose between $`f,g`$ separately on these pieces, taking $`g`$ elsewhere. Fix $`\eta>0`$. For each resulting function choose one fit in $`V`$ within $`\eta`$ of its infimal loss. Choose representatives of an affine basis once. This finite list of fits is fixed **before sampling**.

Draw one point from each piece with its normalized restricted measure. At every realization of these sites apply the finite estimate to the restrictions of the same affine space. Integrate the resulting inequality over the sample. For a fixed word, the expected fraction of failed sites equals its error mass on $`A`$ divided by $`m`$. Therefore

```math
\sup_E\inf_{v\in V}L_\delta(h_E,v)+\eta
\ \ge\ m\left(\frac12-\sqrt{\frac{\log M(n,r)}{2n}}\right).
```

No measurable choice of maximizing minors is needed. The quantity integrated is the error of the previously fixed fits. Let $`n\to\infty`$ and then $`\eta\downarrow0`$. $`\square`$

## 20.5 What the theorem permits us to infer

If every selection of a probability kernel can be fitted by one fixed finite-dimensional affine space with error mass at most $`\alpha`$ at tolerance $`\delta`$, then **any two selectors differ beyond that tolerance on mass at most $`2\alpha`$**. All their splices are selectors. The factor two is sharp for a two-point law on the unit interval with the constant affine line. The conclusion is pairwise. A common exceptional set for all pairs would require another argument.

| Change the hypotheses | Failure or surviving conclusion |
| --- | --- |
| One atom of mass one | The full coordinate space fits both choices exactly. The equal-mass partition step fails. |
| Only the two original functions have to fit | Their affine line always suffices. The proof needs every measurable splice. |
| The dimension can grow with the partition | An $`n`$-dimensional space can fit all binary patterns on $`n`$ cells. |
| The field is real with the ordinary metric | At separation $`1`$ and tolerance $`0.6`$, the constant midpoint fits both. The ball argument fails. |

The topology here matches a central feature of [Chapter 18](Coherence.md), measurement error on sets of small mass. The source operates on a flow with possibly infinite total volume. Apply the lemma on a fixed normalized atomless region if its fitting hypothesis holds there. No uniform estimate for the upstream passage from finite samples to all selectors is asserted. That passage is a separate research problem.

## 20.6 A common exceptional set for a finite menu

Suppose we are given measurable candidates $`f_1,\dots,f_q`$ and are allowed to choose any one at each point by a measurable partition. Let $`s(x)`$ be the number of distinct closed balls of radius $`\delta`$ centered at the candidate values there. Two such balls are either equal or disjoint. The count is measurable by finitely many distance comparisons. We can do better than taking a union bound over pairs.

**Theorem 20.3 (variable number of choices).** Write $`\mathcal H`$ for all these selections. Then

```math
\inf_{\substack{V\ \mathrm{affine}\\\dim V<\infty}}
\ \sup_{h\in\mathcal H}\inf_{v\in V} L_\delta(h,v)
=\int_X\left(1-\frac1{s(x)}\right)d\mu(x).
```

Here the dimension is fixed before testing selections but can be chosen to fit the finite menu. The infimum over spaces is attained.

**Proof of the lower bound.** On the measurable stratum $`A_s=\{x:s(x)=s\}`$ choose the first representative of each distinct ball in order of appearance. Ignore zero-mass strata and $`s=1`$. Normalize each remaining stratum to mass one. At $`n`$ sampled sites the proof of Lemma 20.2 goes through with $`s`$ labels. Its list has size at most $`\sum_{k\le\min(r,n)}s^k\binom nk`$. For one complete prediction and a uniform word, the number of misses is binomial with parameter $`p=1-1/s`$.

Fix $`0<c<p`$. For $`t>0`$ the probability of fewer than $`n(p-c)`$ misses is at most

```math
\left[e^{t(p-c)}(1-p+pe^{-t})\right]^n
```

by applying Markov's inequality to the exponential of the negative miss count. At zero the bracket is one with derivative $`-c`$. Choose a small fixed positive $`t`$ making the bracket less than one. Even after multiplication by the polynomial list bound this tends to zero. The expected fraction of errors is therefore asymptotically at least $`p-c`$. Repeat the sampling argument of §20.4 and let $`c`$ decrease to zero.

For each stratum choose one splice whose error against **every** member of the restricted space is at least $`1-1/s-\eta`$ in normalized mass. These finitely many splices can be joined. Every single global fit must pay all their errors, so summing and letting $`\eta`$ tend to zero gives the lower bound. The individual worst cases need not attain a supremum.

**Proof of attainability.** Put $`L=\mathrm{lcm}(1,\ldots,q)`$. Make $`L`$ deterministic functions indexed from zero. On $`A_s`$, function $`j`$ takes representative $`1+(j\bmod s)`$. At every point exactly $`L/s(x)`$ functions match the selected ball. The mean loss over these functions equals the displayed integral, so at least one does as well as the mean. Their affine hull is finite-dimensional. In fact, all functions belong to the span of the stratum-restricted representatives, of dimension at most $`q(q+1)/2`$. $`\square`$

**Example.** Suppose half the region admits one ball, a third admits two, and a sixth admits three. The optimal worst loss is $`1/6+1/9=5/18`$. Six comparison functions suffice in the construction. A binary comparison on the ambiguous half could only establish $`1/4`$. The [finite checks](rigidity.py) verify the balanced counts and the average for every word on small examples. The atomless lower bound is an asymptotic argument.

**Corollary.** If one space fits all selections of this finite menu to loss at most $`\alpha`$, then the *entire* region where any two readings differ beyond tolerance has measure at most $`2\alpha`$, since $`1-1/s\ge1/2`$ there. The same bound holds for a countable menu by applying it to increasing finite submenus, provided the fitting hypothesis includes all their splices. This uses richer information than the pairwise estimates in §20.5.

## 20.7 Returning to the source

**Problem for further work.** In Lemma 19.1 the small-test threshold depends on the selector through the mass of a ball. If every selected ball has conditional mass at least $`\beta`$ outside a common set of mass $`\gamma`$, integration gives a test bound $`\epsilon+\gamma+\beta^{-1}\int\!\int H`$ on a probability region. Work out which parts of the gain comparison would have to be uniform to turn this into a simultaneous approximation statement. The bound for two fixed selectors alone cannot do it.

[Return to the guide and the verification boundary](README.md)
