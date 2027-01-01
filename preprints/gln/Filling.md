# 17. How overlapping cells fill the quotient

[Chapter 16](PrimeCrossing.md) · [Guide](README.md) · [Lean](../../lean/PeriodCover.lean)

The previous argument charges a deficit to the first endpoint. We must exhibit one auxiliary object that works there and is still admissible at the other endpoint. Choosing it separately for each sampled place would change the order of integration.

## 17.1 What must be constructed?

At a threshold $`\tau`$, a [level](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Values/CellTranslates.lean#L68-L85) gives a target rank $`r\in[0,1]`$, a witness $`X`$ and several estimates. The rank of $`Y(z)_\tau`$ is within $`\epsilon`$ of $`r`$ outside a set of band mass at most $`\epsilon^2`$ sufficiently far out. A *low* witness $`\Xi`$ satisfies height, site and eventual excess conditions. Its starting position $`F`$ can be late. This is why Chapter 16 needed arbitrarily large windows even at a fixed band.

Write $`\operatorname{fill}(\Xi,v,z)=s_{\bar K_h(z)}(\bar\Xi)`$ at the prescribed depth. The source's [Fills](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Values/Crossing/Surjectivity.lean#L95-L112) asks for

```math
\exists F,\Xi,\quad \mathrm{Low}(F,\tau,\Xi)
\quad\text{and}\quad
\mathbb E_{v,z}\operatorname{fill}(\Xi,v,z)\ge r-e.
```

With $`e=1/n`$ the expected deficit is bounded by $`\epsilon+\epsilon^2+1/n\le 2/n`$ for the stage parameters. Multiplication by $`b/n`$ and summation over the $`n`$ thresholds give $`2b/n`$, exactly the third row of the table in §16.4.

## 17.2 A finite version of the spanning argument

Let $`V\subseteq K^m`$ be a vector space over a field. For a coordinate set $`A`$, let $`H(A)=\dim\pi_A V`$. This is the excess over the kernel of the coordinate projection in units of one dimension. On a finite field it is also the entropy of the projection of a uniform point of $`V`$, taking logarithms to the field size. Every nonempty fiber has the same cardinality by translation.

**Theorem 17.1 (finite Shearer inequality).** If a family $`A_i`$, with repetitions allowed, covers each coordinate at least $`s`$ times, then

```math
\sum_i H(A_i)\ge s H(\{1,\ldots,m\}).
```

**Proof.** On $`V`$ consider the coordinate functionals $`e_j^*`$. Their span for $`j\in A`$ has dimension $`H(A)`$ by duality. The marginal contribution of $`j`$ is zero or one. Enlarging the earlier span can only reduce it. Let $`w_j=H([j])-H([j-1])`$ in the full order. Summing the marginal contributions within an individual $`A_i`$ gives $`H(A_i)\ge\sum_{j\in A_i}w_j`$. Interchange the two finite sums and use the covering multiplicity. $`\square`$

**Example.** For $`V=\{(x,y,x+y)\}`$ the three pairs each have dimension two. The sum is six, the lower bound four. For $`V=K^3`$ the same cover attains equality. The marginal weights in the first example are $`(1,1,0)`$. The last coordinate becomes informative when either earlier coordinate is removed. [PeriodCover.shearer](../../lean/PeriodCover.lean) checks the weighted incidence calculation after the marginal inequalities are supplied.

The source uses a continuous counterpart. At fixed depth and place take a position interval $`V_0`$ of length $`\log p`$. To an open $`U\subset V_0`$ associate the reduced kernel $`R(U)`$ of the height-$`h`$ indicator profile. Larger sets give smaller kernels. For any test subspace $`D_0`$ the set function $`U\mapsto e(D_0,R(U))`$ satisfies the source's entropy conditions. In [ae_spans](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L21-L71), compatibility on disjoint unions, rank and invariance under null changes produce those conditions. The proof applies a continuous Shearer inequality to translates of the inner support. This continuous covering theorem is an input here.

The resulting [Spans estimate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L18-L21) supplies, for each starting band $`s`$, a subspace $`N`$ satisfying

```math
w(1-\mathrm{rk}\,N)=h\log p,\qquad
\mathrm{mass}(\mathrm{inner})\,e(D_0,N)
\le\int_{[s,s+\log p+\iota)} e(D_0,\bar K_h(z))\,dz
```

for every $`D_0`$. Intervals in such integrals mean their inverse images under position. Compare the [other stage theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Values/Crossing/Congruence.lean#L81-L96), whose second branch needs tiles. The [finite-cover version](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L169-L184) uses the spanning estimate instead. Overlap is allowed because one counts how often information is seen.

## 17.3 Why there are two scales

**Large logarithm.** If $`R^6\le\log p`$, [fills_large](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Values/Crossing/Surjectivity.lean#L114-L133) takes the original level witness. A height bound limits how much rank a join can lose on reduction. The depth contains the large factor $`\log p`$. After averaging the loss and allowing for the exceptional set, the deficit is at most $`12\epsilon/h+2\epsilon`$.

**Controlled logarithm.** Assume $`\log p\le\epsilon^{-1}`$ and $`2h\log p+4b\le w`$, together with the band and scale assumptions of [fills_small](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L128-L166). Ask the chain condition of the level for a new low witness at

```math
c=(1+\epsilon)h\log p,\qquad Q=T(c).
```

The chain gives $`w e(\Xi,Q)\ge rc-\epsilon`$ and $`w(1-\mathrm{rk}\,Q)=c`$. Subtraction yields $`w(1-\mathrm{rk}(\Xi\vee Q))\le(1-r)c+\epsilon`$. Pass to a fixed positive depth chosen for the entire band. If reduction loses rank $`L_v`$ in the join, replace the last error by $`e_v=\epsilon+wL_v`$. The height estimate gives $`\mathbb E e_v\le 2\epsilon`$.

Why add $`Q`$? Its reduction lies inside each relevant cell kernel at this fixed depth, so it disappears in the integrand of the spanning estimate. But the codimension bound for $`\bar\Xi\vee\bar Q`$ gives a lower bound for the left side. Indeed $`e(D_0,N)\ge \mathrm{rk}(D_0)-\mathrm{rk}(N)`$. This is how a global rank constraint becomes a local filling inequality. [fills_place](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L97-L126) derives, with $`P=\log p+\iota`$,

```math
\int_{[s,s+P)} u(z)\,dz\le 18\epsilon\log p+e_v/h,\qquad
u=r+13\epsilon-\operatorname{fill}(\Xi,v,\cdot)
```

at the fixed depth, for every $`s\ge\xi`$. A final depth monotonicity comparison allows the actual depth to vary with $`z`$.

## 17.4 Why a signed estimate needs a correction

A long integral of zero can hide a unit integral of any size if large negative values are allowed outside the unit interval. Even the list $`(1,-1)`$ illustrates the problem. The [period lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/ArbitraryCells.lean#L75-L95) uses $`u\ge-1`$ and, on every later unit band, a bound $`e`$ for the measure of $`u<0`$. Here [Level.share_le](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Values/Reduction.lean#L176-L180) supplies $`e=4\epsilon`$.

**Lemma 17.2.** If each later interval of length $`P\ge1/2`$ has signed integral at most $`D`$, then

```math
\int_{B_\xi}u\le 2\bigl(D+\lceil P\rceil e\bigr).
```

**Proof.** Write $`u_+=u+u_-`$. Cover an interval of length $`P`$ by $`\lceil P\rceil`$ unit bands. The negative part costs at most $`\lceil P\rceil e`$. Cover the target unit band by two length-$`P`$ intervals starting at $`\xi`$ and $`\xi+1/2`$. Restrict the nonnegative integrand $`u_+`$ to the target. $`\square`$

The source relaxes the ceiling to $`P+1`$. Using its constants and then averaging over $`v`$ gives the second bound below.

| Regime | Deficit | Sufficient condition for at most $`1/n`$ |
| --- | --- | --- |
| Large | $`12\epsilon/h+2\epsilon`$ | $`\epsilon\le n^{-3}`$ |
| Controlled | $`8\log p\,(22\epsilon+8\epsilon/h)`$ | $`\epsilon\log p\le n^{-3}`$ |

Both rows also use $`h\ge1/n`$ and $`n\ge100`$. Verify by multiplying by $`n^3`$ and bounding the numerators by $`12n+2`$ and $`8(22+8n)`$ respectively.

## 17.5 One threshold for all primes

A fixed stage might satisfy neither row for an intermediate prime. The proof [chooses two models before seeing the prime](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/Congruences.lean#L42-L67). If the first has $`R=j^K`$, use it whenever $`\log p\ge j^{6K}`$. The complementary inequality now gives an upper bound known when designing the second model. The second gets additional width and a factor $`j^{-6K}`$ of precision. Both sets of eventual conditions on $`j`$ can be imposed simultaneously.

Set $`\eta=j^{-(a+1)}`$. The chosen grid has $`b_{\rm stage}/n=\eta`$. Entering the model costs $`8\eta`$ on the window and returning costs $`2\eta`$ at a fixed prime by [the comparison lemmas](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/Congruences.lean#L18-L31). Thus

```math
D_{\rm out}\le \frac{16}{3}(d+8\eta)+104\eta+2\eta
=\frac{16}{3}d+\frac{446}{3}\eta.
```

For $`j\ge200`$ the remainder fits inside $`j^{-a}`$. As a check, [the final specialization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/Congruences.lean#L69-L78) takes exponent two, input thickness $`4h`$, and $`d\ge j^{-1}`$. It exports $`100d`$. Already $`16d/3+j^{-2}\le6d`$ for $`j\ge4`$ under those hypotheses. This last simplification is ours. It does not improve the underlying geometric inequalities.

**Closed-book test.** Identify the two distinct witnesses in the small-prime branch. The low witness $`\Xi`$ is fixed before integrating over places. The spanning kernel $`N`$ may depend on the place and the period start. Interchanging their quantifiers destroys the use of the same $`\Xi`$ at both endpoints.

[Next · Why a space of possible readings has finite rank](Coherence.md)
