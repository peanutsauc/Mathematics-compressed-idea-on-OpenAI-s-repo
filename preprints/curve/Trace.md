# 9. How a prime sum becomes an inequality between two energies

[Contents](README.md) · [Previous · Euler product](Ray.md) · [Next · Lie coordinates](Descent.md) · [TraceBudget.lean](../../lean/TraceBudget.lean)

Which step supplies the half power of $`X`$ in §8.3? We will locate it by reconstructing the proof in reverse. We first deduce the estimate from the allocation lemma. We then ask which two properties of the prime graphs force that lemma. **NF** denotes the [number-field paper](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L780-L805). Here $`r`$ counts rows of a translate space. It has no relation to the Mordell–Weil rank in Chapters 8 and 12.

## 9.1 What an edge must remember

Let $`E`$ be the coefficient field, $`\lambda`$ the chosen finite place and $`q`$ its residue cardinality. The class function $`c`$ has a finite-dimensional translation space. After the paper's fixed scaling, one can factor its table over the local integers as

```math
                   c(g^{-1}h)=R(h)C(g).
```

Here $`C(g)`$ is a column of length $`r`$. Choose $`r`$ evaluation points separating the row space, so the integral span of the rows embeds in the free module of rank $`r`$. Over a discrete valuation ring the span is free. Rows lifting a basis modulo $`\lambda`$ generate by Nakayama, and the ranks agree. Read off their values at $`g`$ and expand the row at $`h`$ in this basis. This proves the [factorization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L1961-L1986).

At finite precision $`M`$, if the transition is Frobenius at $`p`$ up to conjugacy in the relevant quotient, adding $`m C(g)`$ to a source vector adds $`m c_p`$ to its sink evaluation modulo $`\lambda^M`$. A **single** source change has consequences at all incident sinks. The appended cyclotomic coordinates record the powers of $`p`$ needed for polynomial changes of the time variable. The exclusion in §8.3 is what lets the paper separate those extra directions from the trace directions.

## 9.2 The two costs

Write $`n=\log_q X`$ and take translations of size $`d=X^{-\eta}`$. A word of length $`b`$ is a residue modulo $`\lambda^b`$, with $`q^b`$ choices. The following two conversions of scale are different.

| Step | Conversion | Reason |
|---|---|---|
| Near primes, of order $`1/d`$ up to logarithms | Reserve $`r\kappa n+O(1)`$ digits with $`\kappa=\sum_j d_j(\alpha_j\eta+\theta)`$ | At each infinite place $`j`$ of local degree $`d_j`$ the trace grows at most like $`p^{\alpha_j}`$. Multiply the padded sizes over the places. |
| Far primes, of order $`X`$ | Moving $`e_i`$ digits costs $`q^{e_i/d_*}`$ at the chosen place | Units balance the other archimedean sizes. The remaining one has weight $`d_*`$ in the norm. |

See the [choice of words and representatives](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2004-L2045). With $`b_0=\sigma n+O(1)`$ the full word remains available, even when only its last $`e_i`$ digits move. Put $`\epsilon_g=n^3/\sqrt{Xd}`$. Here is why this error contains a square root.

### Balance the two ranks

The [near and far table](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2104-L2148) assigns the far graph an auxiliary bundle rank $`H`$. Its two competing rank errors scale as

```math
                 \frac{n}{dH}\quad\text{and}\quad\frac{nH}{X}.
```

Increasing $`H`$ divides the first error and multiplies the second. Their product is $`n^2/(Xd)`$, so the larger is at least $`n/\sqrt{Xd}`$. Setting $`H=\sqrt{X/d}`$ attains that bound in the continuous model. The actual rank must be a multiple of the near rank $`n^4/d`$ up to rounding. Rounding down changes the relative size by at most $`O(n^4/\sqrt{Xd})=o(1)`$. The graph bound $`\epsilon_g`$ allows two further logarithmic powers. The minimization explains the exponent. Proving both rank bounds is the geometric work. [NF lists the inputs](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L826-L835), including restriction families, Riemann–Roch, local contacts and earlier analytic results on Artin and Dedekind functions.

### Recover the prime sum from the edges

On a source cell at time $`t_y`$ with color $`g_y`$, a prime sends time to $`t_y+\log p`$ and color to $`g_y\operatorname{Frob}_w`$, one possibility for each place $`w\mid p`$ of the finite Galois field $`F`$. Source cells straddling a sink boundary after translation are discarded. There are $`O(X)`$ relevant primes, $`O(X^K)`$ sink boundaries and $`O(X^{-3K})`$ time lost per combination, hence total loss $`O(X^{1-2K})=o(d)`$ for the chosen $`K`$.

Give each place weight $`[F_w:\mathbb Q_p]/[F:\mathbb Q]`$. The sum over places is one. If the Frobenius class has size $`m`$, the [edge weights](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2167-L2196) in an all-color sink cell of density $`b_z`$ split $`b_z(\log p)/p`$ equally over $`m`$ edges. Multiplying each by the same trace and a test value divided by $`b_z`$ recovers the correct prime weight. Counting each edge at full weight would introduce the class size.

This explains the [response condition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2204-L2232). With $`Q=q^{b_0}`$ and $`W_y=(e^{-t_y}-1)/d`$, it asks for a uniform approximation on all sources, with edge weights $`f_e`$,

```math
 \frac1{S_i}\sum_{e=(y,z)} f_e\,\iota_*(c_p)\,a_{i,z}
       =P_i(W_y)_*+O(Q^{-2}),\qquad |a_{i,z}|\le A_i .
```

The sum uses the first far sink side. The bounded polynomials must have a uniformly invertible block of low coefficients. That condition will determine our basis choice in §9.3.

For polynomial response $`i`$, let $`S_i`$ be its amplitude and $`A_i`$ bound the coefficients used at the sinks. Under NF's graph, sampling and response hypotheses, the [allocation lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2233-L2263) says

```math
 0\le e_i\le b_0,\quad
 \liminf\sum_i e_i/n>r\kappa
 \quad\Longrightarrow\quad
 \max_{e_i>0}\left(n\epsilon_g X^{\alpha_*}q^{e_i/d_*} A_i/S_i\right)\gg1.
```

This conclusion singles out **some** row receiving digits. Giving digits to several rows would allow the estimate to land on a row irrelevant to the desired prime sum.

## 9.3 Force the lemma to select the desired row

Write $`\mathcal L_X`$ for the weighted prime sum of §8.3. Normalize the test to $`C^k`$ norm at most one on a fixed support interval. Work on a slightly larger interval for translations. In a hypothetical sequence of failures,

```math
 |\mathcal L_X(\psi)|\ge X^{\alpha_*-1/2+\varepsilon}.
```

1. Expand $`\mathcal L_X(\psi(\cdot-\log(1+dW)))`$ at $`W=0`$ through degree $`k-1`$. Each differentiation contributes a factor $`d`$ with bounded denominators on $`|W|\le1`$. The sum of the absolute weighted traces in the enlarged interval is $`O(X^{\alpha_*})`$ by Chebyshev. The remainder is $`O(X^{\alpha_*}d^k)`$.
2. Choose a coefficient of largest modulus $`S`$. Its degree $`i`$ can move with $`X`$. By the constant term, $`S\ge|\mathcal L_X(\psi)|`$. Divide by the chosen coefficient, including its phase. Replace row $`i`$ of the monomial basis by this polynomial. The change is $`I+e_i v^t`$ in standard basis notation with $`v_i=0`$. Its inverse is $`I-e_i v^t`$, uniformly bounded for fixed $`k`$.
3. Apply NF's sampling construction at constant sink density to this row. Its coefficients have bound $`A_i=O(1)`$. The relative sampling and Taylor errors are $`O(X^{2-K-\varepsilon})`$ and $`O(X^{1/2-k\eta-\varepsilon})`$. For $`K>4`$ sufficiently large and $`k\eta>3`$ both are negligible even at relative precision $`X^{-2\sigma}`$.
4. Give this row all $`b_0`$ digits and every other row zero. If $`r\kappa<\sigma`$, the lemma forces

```math
 S\ll n^4 X^{\alpha_*-1/2+\eta/2+\sigma/d_*}.
```

Choose $`0<\sigma<1`$ first, then $`\eta,\theta`$ small, then $`k`$ large. The strict inequality $`\eta/2+\sigma/d_*<\varepsilon`$ absorbs the logarithms and contradicts step 2. Compare [NF's deduction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L2322-L2379). The test can vary along the sequence. That uniformity is what licensed the moving windows in Chapter 8.

**Worked choice.** Over $`\mathbb Q`$, take $`r=2`$, $`\alpha_*=1/2`$, $`\varepsilon=1/8`$, $`\eta=1/32`$, $`\theta=1/128`$, $`\sigma=1/16`$, $`k=97`$. Then $`r\kappa=6/128<8/128`$ and the loss is $`5/64`$. The upper bound divided by the proposed lower bound tends to zero like $`O(n^4 X^{-3/64})`$. In units of $`1/128`$, `grid` takes base 6, width 4 and doubled cap 32. More generally there is an integer strictly above the base satisfying the strict upper inequality precisely when width plus twice the base plus **three** fits. Two units pay for moving one grid step and the third enforces strictness.

## 9.4 Why forgetting the same number of digits can change the energy

Here is the [definition used by NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L3485-L3519). A bounded score is a decreasing flag $`F_s`$ of subobjects of $`V`$, full below $`-h`$ and zero above $`h`$. Write $`|U|`$ for normalized rank. For a finite law on flags set

```math
 \begin{aligned}
 d_F(U)&=\int_{-h}^h |U\cap F_s|\,ds-h|U|,\qquad d(U)=\mathbb E d_F(U),\\
 Z(t)&=\sup_{U\subseteq V}(d(U)-t|U|),\\
 \mathsf E&=2\int_{-h}^h\big[Z(t)-\mathbf1_{t<0}(d(V)-t|V|)\big]\,dt .
 \end{aligned}
```

To see the order of operations, restrict to coordinate subsets with counting measure. Let $`m_j`$ be the mean score of coordinate $`j`$. The optimizer includes exactly the coordinates with $`m_j>t`$, up to ties. For $`m_j\ge0`$ its energy contribution is $`2\int_0^{m_j}(m_j-t)\,dt=m_j^2`$. For $`m_j<0`$ it is $`2\int_{m_j}^0(t-m_j)\,dt=m_j^2`$. Thus one squares the **mean**.

Three readers each see four of six slots. If all omit slots 1 and 2, energy is 4. If each omits a different disjoint pair, every slot has mean visibility $`2/3`$, so energy is $`8/3`$. The mean count and the mean of the individual squared norms are both 4 in both experiments. Only the aggregation before optimization distinguishes them.

In NF there is no assumed common coordinate basis. The [initial and final readings](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L4553-L4568) are compared using auxiliary tests and a recoding. The final bound has a recognizable term. Out of $`T`$ active slots, $`Nb`$ are seen with probability $`1-1/N`$. Their contribution plus the always visible part is $`T-2b+b/N`$. The paper controls the small difference between $`b`$ and $`b_0`$ and the errors from clipping. For $`\gamma=\liminf(\sum_i e_i/n-r\kappa)>0`$ its [gap proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L4630-L4640) and [final subtraction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L4936-L4953) give

```math
 \mathsf E_0-\mathsf E_1\ge
 \sigma\left(\frac1{N-\gamma/\sigma}-\frac1N\right)-o_*(1).
```

In the construction $`N=r+k+1`$ and the number of rows receiving digits is at most $`k`$, so for nonzero trace the denominators are positive. Clearing them leaves numerator $`\sigma\gamma`$, as in `gapNumerator`. At equality of the two digit counts this argument loses its positive lower bound.

## 9.5 Why the far graph cannot afford this change

The contradiction requires two substantive results beyond the coordinate calculation.

- [Comparison of readings](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L4119-L4154) allows the two endpoint energies to be computed on the far graph at cost $`o(1)`$ for fixed clipping height. Knowing only the number of digits per reader would fail, as §9.4 shows.
- [Transport of the derivative](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L5407-L5434), followed by [period averaging](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L5503-L5512), bounds the derivative of the averaged cost by $`O_h(n\epsilon_g\max_e\|\omega_e\|_w)`$. Here $`\omega_e`$ are the velocities inducing the prescribed change.

One can reconstruct an important part of the derivative argument without the geometry. Sort weights $`1\ge a_1\ge\cdots\ge a_m\ge0`$ and write $`m_j=C(\{1,\ldots,j\})-C(\{1,\ldots,j-1\})`$ for a set function with $`C(\varnothing)=0`$. The cost above a random common threshold has integral $`\sum_j a_j m_j`$. Each increment occurs on an interval of length $`a_j`$. Tied increments telescope. This is the Lovász extension, differentiable on a fixed strict ordering. The lemma `single` proves the integer-grid contribution of a signed increment. Moving the derivative through the paper's averaging and controlling the rank error require the cited result.

Suppose every row receiving digits violates the desired lower bound along a subsequence with maximum tending to zero. The [endpoint construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L5542-L5590) has $`\max_e\|\omega_e\|_w\ll q^{e_i/d_*}X^{\alpha_*}A_i/S_i`$ for move $`i`$. Integrating the derivative now costs $`o(1)`$ per move. At most $`k+1`$ moves are needed. First choose $`h`$ large enough to keep the near gap positive, then **fix it** and let $`X`$ tend to infinity. The uniform cost bound on $`[-h,h]`$ and vanishing first moments force the far energy difference to tend to zero. The estimate

```math
 N_0-N_1=(N_0-F_0)+(F_0-F_1)+(F_1-N_1)
```

for near and far endpoint energies contradicts §9.4. The Lean results `pathBound` and `bridge` isolate these last inequalities for integer costs. The deep inputs are construction, comparison and derivative control. Neither telescoping nor a finite rank example supplies them.

**Reconstruction challenge.** Would independent thresholds on the sources give the same derivative? Take $`C(S)=1`$ for nonempty sets and zero otherwise on two sources. At weights $`(3/4,1/2)`$ the common-threshold expectation is $`3/4`$ and the independent one is $`7/8`$. With a common threshold the second weight can move locally at zero cost. With independent thresholds its marginal is $`1/4`$. The averaging convention is part of the proof.
