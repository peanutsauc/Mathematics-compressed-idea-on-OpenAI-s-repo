# 14. How an approximate tail forces an exact identity

[Chapter 13](Probes.md) · [Guide](README.md) · [Chapter 15](Realization.md) · [Interactive experiment](precision.html)

Fix a good prime $`p`$ and write $`Q(X)=a_0+\cdots+a_{d-1}X^{d-1}+X^d`$ for the common recurrence polynomial. This chapter uses $`d`$ for the recurrence order, which can differ from the dimension of a representation. Assume $`d\ge1`$. If $`Q=1`$, the relation already forces the function to be zero.

The real and $`\ell`$-adic readings now obey the **same** recurrence by [Chapter 13](Probes.md). Why should their numerical values agree? Two solutions can obey exactly the same recurrence and still differ. The missing input is arbitrarily accurate comparison at large exponents.

## 14.1 Why the arithmetic makes time reversible

From [the absolute value of the constant coefficient](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/PolynomialCoefficients.lean#L22-L35) for a Weil polynomial of weight $`a`$,

```math
|a_0|=(\sqrt p)^{ad},\qquad a_0^2=p^{ad}.
```

This uses the product of the complex roots and monicity. If $`\ell\ne p`$, then $`\ell\nmid a_0`$, so $`a_0`$ has an inverse in $`\mathbf Z_\ell`$. No estimate on its ordinary size is required. The same equation also forces $`ad`$ even when $`p`$ is prime.

Let $`x_n`$ be the difference of the two readings after applying $`\phi`$ to the real one and identifying rationals inside $`\mathbf Q_\ell`$. The integer coefficients commute with additive $`\phi`$, so

```math
a_0x_n+a_1x_{n+1}+\cdots+a_{d-1}x_{n+d-1}+x_{n+d}=0.
```

**Lemma 14.1.** The block maximum $`B_n=\max_{0\le i<d}|x_{n+i}|_\ell`$ is independent of $`n`$.

**Proof.** Solving for $`x_{n+d}`$ costs at most $`B_n`$ by integrality and the ultrametric inequality, so $`B_{n+1}\le B_n`$. Solving for $`x_n`$ costs at most $`B_{n+1}`$ since $`|a_0|_\ell=1`$. Thus both inequalities hold. $`\square`$

Equivalently the companion matrix sending $`(x_n,\ldots,x_{n+d-1})`$ to the next block has determinant $`(-1)^d a_0`$. It and its inverse have integral entries, hence it is an isometry in the sup norm. This explains how to use the result even when complex roots have very large magnitudes.

**Corollary.** If for every positive integer $`k`$ there is *some* block of $`d`$ consecutive terms bounded by $`\ell^{-k}`$ in norm, then $`x_n=0`$ for every $`n`$. The block may be different for each $`k`$. Indeed $`B_0`$ is at most every $`\ell^{-k}`$. This hypothesis is weaker than convergence of the entire tail.

## 14.2 Where the accurate tail comes from

Two geometric conclusions in the submission have different jobs. [exists_plain](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/TranslatedBox.lean#L98-L105) was used to eliminate a matrix residual. [exists_minimal_weight](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/MinimalWeightPrice.lean#L88-L104) is used to compare the values themselves. The latter selects a price $`N^A`$ along arbitrarily large $`N`$ with a range of admissible thicknesses. It supplies small defect together with an information condition named `Knows`. Small defect by itself would also allow a constant marking.

Here is the logic of [eventually_near](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/ExactIdentity.lean#L31-L64), with the geometric inputs made explicit.

1. Fix an accuracy $`\epsilon>0`$. The proof chooses a positive information threshold, a thickness estimate and a sufficiently economical scale. The gate estimates then choose a digit depth capable of seeing errors larger than $`\epsilon`$.
2. The position of $`\theta^m`$ is $`m\log p`$. The proof compares this with an interval on the scale of $`\sqrt n`$ for an auxiliary resolution $`n`$. Translating a base point by $`\theta^m`$ puts it in the remote region where defect is small. [nearly_defect](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/ExactIdentity.lean#L24-L27) turns the integrated bound into two successive statements about exceptional sets.
3. The real reading at $`\theta^m`$ has the required algebraicity and growth bound. Its coordinate is therefore an integer. The gate effect formula uses that integer to compare the real and adic shifts. If their discrepancy were too large, the resulting shift would force detectable movement.
4. The thickness, small-defect and fixed-marking bounds instead force too little movement, contradicting the information condition. The result is an $`\epsilon`$ estimate for all sufficiently large $`m`$, almost everywhere over the fixed prime. The required growth condition on the real reading remains an explicit premise.

The [exact comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/ExactIdentity.lean#L66-L89) uses the countable tolerances $`1/(j+1)`$ and countably many exponents. Intersecting these full-measure conditions leaves a common full-measure set. On it, backward recurrence gives equality for every $`m`$, including zero. A new ingredient is required to pass from almost every place over $`p`$ to an arbitrary allowed Frobenius representative.

In [val_eq](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Traces.lean#L49-L67) the real reading is constant on the relevant class modulo inertia. Continuity makes the disagreement set for a fixed exponent open. The tower law shows its relevant inverse image has measure zero. A single disagreeing representative would produce a point of that open set in the interior of a normalized band, after conjugating and translating in the real direction. A nonempty open subset there has positive measure. This contradiction removes the last exceptional representatives. The cofinite set of rational primes still remains.

**Three different upgrades.** Shell detection transferred the recurrence. Reversibility transferred accuracy from late powers to early ones. Positive measure of open sets transferred an almost-everywhere identity to each allowed representative. Interchanging these arguments loses one of their hypotheses.

## 14.3 A worked computation in both directions

Take $`Q=X^2-2X+5`$ and $`\ell=3`$. Modulo 27, the inverse of 5 is 11. From the state $`(u_3,u_4)=(5,16)`$ compute

```math
u_2=11(2\cdot5-16)\equiv15,\quad
 u_1=11(2\cdot15-5)\equiv5,\quad
 u_0=11(2\cdot5-15)\equiv26\pmod{27}.
```

Check forwards using $`u_{n+2}=2u_{n+1}-5u_n`$. The recovered states visit $`(26,5),(5,15),(15,5),(5,16)`$. If two observations agree in their last two entries modulo 27, their initial states agree modulo 27 as well.

At $`\ell=p=5`$, take the same $`Q`$. The solutions with initial states $`(0,0)`$ and $`(1,0)`$ become indistinguishable after one shift modulo 5. There is even a characteristic-zero counterexample for a different weight polynomial. For $`Q=X-5`$ the solution $`x_n=5^n`$ converges to zero 5-adically while $`x_0=1`$. It satisfies the root-size condition for $`p=5,a=2`$. The excluded prime cannot simply be added back into the backward argument.

## 14.4 An extension for missing or inaccurate observations

The following finite results are deductions for the reading project. The submission does not require a noisy observation model.

**Theorem 14.2.** Fix a tolerance and suppose the block argument is reversible at that tolerance. If at most $`t`$ readings in a run of $`d(t+1)`$ positions fail the tolerance, then every reading satisfies it. The length is best possible for general reversible recurrences.

**Proof.** Divide the run into $`t+1`$ disjoint blocks of length $`d`$. At least one is clean. Apply Lemma 14.1. For sharpness compare zero with the periodic sequence that is one exactly at indices $`d-1,2d-1,\ldots`$ and zero elsewhere. It obeys $`X^d-1`$ and the first $`d(t+1)-1`$ positions have just $`t`$ failures at any tolerance below one. $`\square`$

Thus $`t`$ known erasures can safely be treated as failures of comparison. For adversarially corrupted observations the locations are unknown, and two possible underlying sequences can accuse different positions of being corrupt.

**Theorem 14.3.** For two candidates obeying the same such recurrence, if each agrees with one observed run except at most $`t`$ times, $`d(2t+1)`$ positions guarantee that they agree everywhere at the prescribed precision. No shorter length gives a uniform guarantee.

**Proof.** Outside the union of the two failure sets the candidates agree at the same precision by the ultrametric inequality. Apply Theorem 14.2 with $`2t`$. One position short of the proposed bound, the pulse sequence and zero differ at exactly $`2t`$ points. Let the observation agree with each candidate at half those points. Each candidate then incurs only $`t`$ errors. The modulus can be any power of a prime. $`\square`$

The theorems assert uniqueness at a precision. An algorithm that finds a candidate when it exists can test successive blocks of length $`d`$, propagate each proposed state in both directions and discard candidates exceeding the error budget. At the guaranteed length at least one observed block has no errors. Reducing values modulo $`\ell^k`$ makes this a finite procedure.

**Hypotheses worth testing.** Different recurrences need not give a reversible difference sequence of the same order. A common annihilator, for example the product of two monic polynomials with unit constant terms, restores a sufficient bound at its own degree. Also, an infinite sequence of isolated accurate readings is insufficient. With $`d=2`$ the alternating pulse is zero at every even position.

## 14.5 What the formal files prove

[UnitWindows.lean](../../lean/UnitWindows.lean) starts with an actual integer recurrence of arbitrary order. `shift` proves the equivalence between adjacent windows of divisibility given cancellation at the modulus. `fromBlock` propagates it everywhere. `exactOfBlocks` handles a separating family of precisions under the abstract reversible-window hypothesis. [BlockFaults.lean](../../lean/BlockFaults.lean) proves the disjoint-block lower bound, the erasure implication, the two-candidate upper bound and the sharp periodic count. The split of the pulse disagreements between two observations is the written argument above. The local modules do not implement adic analysis or the geometric comparison.

[Try removing one observation in the laboratory](precision.html) · [Next · From virtual traces to continuous representations](Realization.md)
