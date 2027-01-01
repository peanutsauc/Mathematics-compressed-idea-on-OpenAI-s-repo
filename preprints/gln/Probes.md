# 13. Detecting a matrix from one valuation shell

[Chapter 12](Boxes.md) · [Guide](README.md) · [Chapter 14](Precision.md) · [Experiment](companions.py)

We need to transfer a translated recurrence from a real function to its $`\ell`$-adic companion. The arithmetic obstruction is an entire matrix. The estimates only see individual displacements, averaged over places. How can that be enough?

Sections 13.1–13.3 reconstruct the logic of [AdicRelations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L73-L83). Sections 13.4–13.5 develop a finite experimental design problem suggested by this argument. The finite design is an independent calculation. The actual distribution of Frobenius translates is supplied by the source's tower and need not be uniform on projective space.

## 13.1 Name the obstruction

Use the notation of Chapter 12 and fix a class over a rational prime $`p`$ at which the required inertia actions are trivial. Let $`F`$ denote its chosen Galois representative and put

```math
D=Q(A(F)),\qquad w(\sigma)=Q(A(\sigma))y .
```

If $`D=0`$, conjugation and triviality on inertia give $`Q(A(F'))=0`$ for the other allowed representatives. Applying $`\lambda A(x)`$ and $`y`$ gives the translated scalar recurrence. Hence the proof can aim at $`D=0`$.

The [residual estimate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L80-L100) has a striking order of quantifiers. For any prescribed exceptional mass $`\epsilon>0`$, it works outside a finite set of rational primes, **then** for all allowed $`Q`$ of bounded degree and every integer $`e\ge0`$. Where the real relation holds, the event $`\|w\|_\ell=\ell^{-e}`$ has mass at most $`\epsilon`$ in the indicated place measure.

This does **not** say the union of the shells has mass at most $`\epsilon`$. A probability distribution could spread uniformly over a hundred different nonzero shells. The proof must force one shell to carry a definite amount of mass if $`D\ne0`$.

## 13.2 Why the cost of testing a shell is independent of depth

Fix $`e`$. A vector of norm at most $`\ell^{-e}`$ lies in $`\ell^e\mathbf Z_\ell^s`$. Take the digit depth $`k=e+J`$ from the previous chapter. Multiplication by $`\ell^e`$ gives an additive bijection

```math
(\mathbf Z/\ell^J\mathbf Z)^s
 \longrightarrow
 \ell^e\mathbf Z_\ell^s/\ell^{e+J}\mathbf Z_\ell^s.
```

It is onto by divisibility. If two images agree, cancellation gives congruence modulo $`\ell^J`$. Thus the [finite list of representatives](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L17-L22) costs $`\ell^{Js}`$, independent of $`e`$. The source can union-bound over this finite list even when $`e`$ is chosen later. The gate depends only on the residue at depth $`k`$.

**Numerical example.** With $`\ell=3`$, $`s=2`$, $`J=2`$, there are 81 representatives in the ball at every depth. Exactly $`81-9=72`$ belong to the outer shell. At $`e=7`$ the full depth-nine space has $`3^{18}`$ vectors. The proof needs to pay for 81 candidates, not for that entire space.

Two small exceptional sets now have to be controlled.

1. For the powers in $`Q`$, [the crossing bound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L54-L64) gives small average flag distance. The real vector relation and [moved_le](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/TranslatedBox.lean#L88-L97) bound the flag displacement by an arbitrarily small allowance plus twice the sum of the distances. The relation coefficients enter the resolution requirement. The sum of distances is indexed by the powers.
2. A flag distance may underestimate the full distance. [The second estimate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L102-L120) controls this shortfall for the finite list of representatives, with a bound per candidate proportional to $`256/(\delta h\log p)`$. Once $`J`$ is fixed, increasing $`p`$ handles the whole list. A fourth-moment bound allows return from small average distance to the distance used in the detection statement.

Here is the finite counting lemma behind [nearly_sum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L32-L40). For nonnegative costs $`f_i(x,y)`$ with each double sum at most $`C`$, write $`B_y=\#\{x:\sum_i f_i(x,y)\ge a\}`$. Then

```math
ab\cdot\#\{y:B_y\ge b\}
 \le a\sum_y B_y
 \le \sum_{x,y,i}f_i(x,y)
 \le |I|C .
```

Each retained $`y`$ contributes at least $`b`$ qualifying $`x`$'s, each costing at least $`a`$. The order of the two counts matters. This controls most $`x`$ for most $`y`$, not every $`x`$ simultaneously. [TransferLoss.budget](../../lean/TransferLoss.lean) proves the integer version for arbitrary finite lists.

For an exceptional residual of norm $`\ell^{-e}`$ the depth $`e+J`$ makes the displacement large enough to trigger the lower bound of [exists_plain](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/TranslatedBox.lean#L98-L105). The two estimates together say its gate moves too little on too much of the band. This contradiction gives the shell estimate. The proof still needs to convert that estimate to an identity.

## 13.3 The largest-entry argument

**Lemma 13.1.** Let $`D\ne0`$ be an integral $`\ell`$-adic matrix, $`\lambda_0=\max_{ij}|D_{ij}|_\ell`$ and $`j`$ a column attaining that maximum. For every $`u`$ with $`\|u-e_j\|_\infty<1`$,

```math
\|Du\|_\infty=\lambda_0.
```

**Proof.** The ultrametric triangle inequality gives $`\|D(u-e_j)\|_\infty\le\lambda_0\|u-e_j\|_\infty<\lambda_0`$. The column $`De_j`$ has norm $`\lambda_0`$. When two summands have unequal nonarchimedean norms, their sum has the larger norm. $`\square`$

For a conjugate the residual takes the form

```math
A(g)D A(g)^{-1}y .
```

The outer action preserves the integral sup norm because it and its inverse have integral entries. Each set on which $`A(g)^{-1}y`$ is congruent to $`e_j`$ modulo $`\ell`$ has positive mass in the source's chosen band. This uses the orbit-basis property, continuity, surjectivity and the band normalization. There are only finitely many columns. Choose $`\epsilon`$ strictly below their minimum mass **before** choosing the prime.

Now choose the column and shell *after* seeing $`D`$. The tower's distribution law carries this entire positive-mass set into the one shell of height $`\lambda_0`$. This contradicts §13.1. Read the [choice of open sets](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L122-L139) and the [maximal-entry contradiction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L140-L156) together. The theorem `shell` in [TransferLoss.lean](../../lean/TransferLoss.lean) isolates the last counting implication with visibility on a heavy set as an explicit assumption.

## 13.4 An optimal finite experiment

Suppose now we can **choose** the distribution of probe vectors. This freedom belongs to the following model only. Divide $`D`$ by the largest power of $`\ell`$ dividing every entry and reduce modulo $`\ell`$. The resulting matrix $`\bar D`$ over $`\mathbf F_\ell`$ is nonzero. For a primitive probe $`u`$,

```math
\|Du\|_\infty=\|D\|_{\max}\quad\Longleftrightarrow\quad
 \bar D\bar u\ne0 .
```

Consequently the leading residue direction alone determines visibility. More digits in the same direction cannot fix a blind leading direction. Choose a probability distribution on the lines of $`\mathbf F_q^s`$, where $`q=\ell`$ and $`s\ge2`$. An opponent chooses any nonzero matrix. The score is the probability of visibility.

**Theorem 13.2.** The best possible worst-case score is

```math
\frac{q^{s-1}(q-1)}{q^s-1}.
```

Uniform mass on projective directions is the unique optimal distribution on directions. Lifts and scalar multiples within a direction may be chosen freely.

**Proof.** There are $`v=(q^s-1)/(q-1)`$ directions and equally many hyperplanes by duality. Every hyperplane contains $`r=(q^{s-1}-1)/(q-1)`$ directions. Each direction lies in $`r`$ hyperplanes, by counting linear forms vanishing on it. Every kernel of a nonzero matrix is contained in a hyperplane. Every hyperplane is the kernel of a rank-one matrix. Thus the worst failure probability is the largest mass of any hyperplane.

Summing hyperplane masses counts the total probability $`r`$ times. Some hyperplane has mass at least $`r/v`$. Uniform weights attain this bound, giving the stated score. Equality requires *every* hyperplane mass to equal $`r/v`$.

Fix direction $`i`$ with mass $`w_i`$. Two distinct directions lie together in $`\lambda=(q^{s-2}-1)/(q-1)`$ hyperplanes. Sum the masses of just those hyperplanes through $`i`$. The answer is

```math
r w_i+\lambda(1-w_i)=\lambda+(r-\lambda)w_i.
```

The left side of this counting procedure is $`r^2/v`$ for every $`i`$. Since $`r-\lambda=q^{s-2}>0`$, all $`w_i`$ coincide. $`\square`$

[IncidenceProbes.lean](../../lean/IncidenceProbes.lean) proves the double count and the stronger discrete rigidity implication for any incidence table with the stated pair counts. Two nonnegative integer allocations with the same total and ordered loads on every hyperplane must coincide. Clearing denominators covers rational allocations. The real probability argument and the finite-field incidence counts above are written proofs.

## 13.5 A quantitative consequence and a failure mode

If every hyperplane mass is at most $`r/v+\eta`$, the same pencil sum gives

```math
w_i\le\frac1v+\frac{r}{r-\lambda}\eta .
```

For $`q=2,s=3`$ there are seven directions, each plane contains three, and two distinct directions determine one plane. Uniform sampling sees every nonzero matrix with probability at least $`4/7`$. Sampling just the three coordinate vectors gives only $`1/3`$ against a matrix with one nonzero column. It still supplies a positive lower bound, which is all the source needs.

**Exercises.** For a rank-$`t`$ leading matrix, count the missed directions to derive the uniform score $`(q^s-q^{s-t})/(q^s-1)`$. Next allow probes divisible by $`\ell`$. They miss every leading shell and cannot improve the optimum. Finally replace the strict inequality in Lemma 13.1 by a weak one. Taking $`u=0`$ shows exactly where the proof breaks.

[Next · From one accurate block to all powers](Precision.md)
