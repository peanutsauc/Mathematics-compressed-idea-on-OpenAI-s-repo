# 19. Why the limiting law chooses one value

[Chapter 18](Coherence.md) · [Guide](README.md) · [Lean](../../lean/SelectorCuts.lean) · [Experiment](selectors.html)

Weak limits can introduce randomness. Divide the unit interval into $`2n`$ equal cells and alternate the values zero and one. Against each continuous test $`H(x,y)`$ the graph integrals tend to

```math
\frac12\int_0^1 H(x,0)\,dx+\frac12\int_0^1 H(x,1)\,dx .
```

Pair adjacent cells and use uniform continuity in $`x`$ for each value of $`y`$. Each conditional law is the same two-point distribution. There is no convergence in measure along a subsequence to a single function. Such convergence would give a further subsequence converging almost everywhere, hence graph integrals of a point-valued function. Testing against $`a(x)y`$ would force that function to equal $`1/2`$ almost everywhere, impossible for a limit of zero-one values. The tests here need only be bounded on the sampled range.

The source avoids this phenomenon through a dimension bound on **all measurable selections** of the limiting distribution.

## 19.1 The object that survives the limit

A probability kernel $`z\mapsto\nu_z`$ assigns a probability measure to each point and makes $`z\mapsto\nu_z(A)`$ measurable for each measurable set $`A`$. A selector $`f`$ is measurable and satisfies $`f(z)\in\mathrm{supp}(\nu_z)`$ for almost every $`z`$. The selection is from the support, so a selected value can have individual probability zero.

In [exists_law](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L74-L104) the two sampled coordinates are

```math
\left(\theta_\omega\,\mathrm{real}(\xi_j)^{-1},
       \psi_j(\theta_\omega)\right).
```

The first coordinate has been moved back to a common region. After taking a subsequence, weighted joint integrals with a compactly supported continuous cutoff $`\kappa`$ in position space and a continuous test $`0\le H\le1`$ converge to

```math
\int \kappa(z)\int H(z,y)\,d\nu_z(y)\,dz .
```

The source uses a Young-measure compactness theorem and its arithmetic marginal estimate here. Its local support bound on finite position slabs also matters. The next step needs tests chosen *after* a selector has been given.

## 19.2 Why support membership is enough

**Lemma 19.1.** Work in a separable metric target and suppose $`\kappa\ge0`$ has integral one. For a selector $`f`$ and any $`\epsilon>0`$ there is an integer $`n\ge1`$ such that every measurable test $`H`$ with values in $`[0,1]`$ that is 1-Lipschitz in its second argument satisfies

```math
\int\kappa(z) H(z,f(z))\,dz
\le 2\epsilon+n\int\kappa(z)\int H(z,y)\,d\nu_z(y)\,dz .
```

**Proof.** Write $`m(z)=\nu_z(B(f(z),\epsilon))`$, positive almost everywhere. It is measurable by integrating the indicator of the measurable moving ball against the kernel. The sets $`m<1/n`$ decrease to a null set. Choose $`n`$ so that their weighted mass is at most $`\epsilon`$. Off this bad set each value on the ball is at least $`H(z,f(z))-\epsilon`$. If this lower bound is positive, integrate over the ball and multiply by $`n`$. If it is negative, the claim is automatic. Charge one on the bad set and integrate. $`\square`$

This proves the mechanism of [Selects.le](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L33-L68). Take $`\epsilon`$ to be a third of the target tolerance, and only then choose a smallness threshold for the test integral. If the sampled integral is below that threshold arbitrarily late, convergence gives the same upper bound in the limit. The selector therefore passes the possible-value test from Chapter 18. [HasLaw.possible](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L116-L134) also changes the selector on a null set to enforce local boundedness on countably many slabs.

**Practice.** Take $`\nu_z=(1-z)\delta_0+z\delta_1`$ on $`[0,1]`$ and choose $`f=1`$. For $`0<\epsilon<1`$, $`m(z)=z`$ almost everywhere. There is no uniform positive lower bound. Yet any integer $`n\ge1/\epsilon`$ suffices with uniform base measure. This is why the argument allows the exceptional set.

## 19.3 The splicing lemma

Let $`V`$ be a linear space of measurable functions modulo almost-everywhere equality, of dimension at most $`r`$. Assume it contains the class of every selector. The distinction between a function and its class is essential. Values on a null set can generate infinitely many independent pointwise modifications.

**Theorem 19.2.** For any two selectors $`f,g`$, the disagreement set cannot contain $`r+1`$ disjoint measurable subsets of positive measure.

**Proof.** Suppose such pieces $`E_i`$ exist. Use $`f`$ on $`E_i`$ and $`g`$ elsewhere. This is again a selector. Subtract $`g`$ to get $`u_i=1_{E_i}(f-g)\in V`$. For any relation $`\sum a_i u_i=0`$ almost everywhere, take a point of $`E_i`$ off the exceptional set of this relation. Only one summand survives, and its value before multiplying by $`a_i`$ is nonzero. Thus $`a_i=0`$ for every $`i`$, a contradiction. $`\square`$

The source [chooses disjoint balls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/Main.lean#L28-L37) meeting the disagreement set in positive measure. The argument requires no intersection over all possible coefficient vectors. [SelectorCuts.lean](../../lean/SelectorCuts.lean) makes this order explicit in an integer-valued version with an arbitrary class of exceptional sets.

**Consequence.** On an atomless probability space one can divide every positive-measure disagreement set into arbitrarily many positive pieces. All selectors therefore agree almost everywhere. On a space with atoms, ambiguity between a given pair can remain on at most $`r`$ atoms up to null sets. Indeed, start with the disagreement set and split a non-atom in two positive parts while possible. The process must stop by the bound. The example of $`r`$ isolated points with both zero and one allowed at each point has selector span exactly $`r`$.

**A finite refinement.** On a finite positive-mass base let $`A`$ be all ambiguous sites and choose one selector $`g`$. The span of all selectors has dimension

```math
|A|+\mathbf 1_{\{g\text{ is nonzero somewhere outside }A\}} .
```

The individual differences give every coordinate vector at the ambiguous sites, and all selectors differ from $`g`$ only there. This also proves that the affine dimension is exactly $`|A|`$. If the ambient linear space contains every translate under a transitive permutation group, **one** ambiguous site forces the entire coordinate space. Translate its point vector to every site. The [experiment](selectors.html) separates these three counts.

## 19.4 From uniqueness to a point law

Uniqueness of any two selectors is vacuous if none exists. In [exists_point](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L20-L31) the source realizes the kernel by a jointly measurable map $`F(z,t)`$ with $`t`$ uniform on the unit interval. For almost every fixed $`t`$ the section is a selector, by support membership and Fubini. Fix one such $`t_0`$. Almost every section agrees almost everywhere with $`F(\cdot,t_0)`$. Fubini again shows that for almost every $`z`$, almost all $`t`$ give the same $`F(z,t_0)`$. Therefore $`\nu_z`$ is a Dirac mass almost everywhere. The order of these two applications avoids an uncountable intersection of full-measure sets.

## 19.5 The continuous representative

Let $`R_g f(z)=f(zg)`$. By [translation of the law](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L105-L116) and the possible-value argument, the class of each $`R_g f`$ lies in the same finite-dimensional space. Choose measurable representatives $`b_1,\ldots,b_s`$ of a basis. Then for each $`g`$ there is a unique vector $`a(g)`$ such that

```math
f(zg)=\sum_i a_i(g)b_i(z)\quad\text{for almost every }z .
```

It is tempting to evaluate at the identity. For each $`g`$, the exceptional set might contain that point. Two additional steps in [exists_continuous](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/FiniteTranslateContinuity.lean#L65-L80) repair this.

1. If $`g_j\to g`$, every subsequence has a further subsequence with $`f(zg_j)\to f(zg)`$ almost everywhere, by [the translation lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/FiniteTranslateContinuity.lean#L45-L64). Along this countable subsequence all the displayed expansions hold simultaneously almost everywhere. The vectors $`v`$ for which $`a(g_j)\cdot v\to a(g)\cdot v`$ form a linear subspace. It contains the basis-value vectors $`(b_i(z))_i`$ almost everywhere. These span $`K^s`$ by independence modulo null sets. Hence all coefficients converge along that further subsequence. The subsequence criterion gives continuity of $`a`$.
2. Joint measurability now permits Fubini. Choose one $`z_0`$ for which the expansion holds for almost every $`g`$. The formula $`\Phi(x)=\sum_i a_i(z_0^{-1}x)b_i(z_0)`$ is continuous and agrees with $`f`$ almost everywhere.

The [common space](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/FiniteTranslateContinuity.lean#L82-L95) consists of continuous functions whose **every** translate has class in the original finite-dimensional space. Translation stability follows by composition. The class map is injective there because a continuous difference nonzero somewhere is nonzero on an open set of positive volume. This proves finite dimensionality.

Finally test the limiting graph against $`\min(1,\mathrm{dist}(y,\Phi(z))/\epsilon)`$ with a cutoff equal to one on the desired slab. The limiting integral is zero and bounds the bad mass, as in [HasLaw.convergesTo](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/LimitLaws.lean#L136-L147). [exists_space](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/Main.lean#L41-L66) assembles the pieces. This is the space used before factoring the reading through the Galois map in [Chapter 12](Boxes.md).

[Next · How much ambiguity survives approximate fitting?](Stability.md)
