# 12. A box with two coordinate systems

[Chapter 11](Companions.md) · [Guide](README.md) · [Chapter 13](Probes.md)

A continuous complex-valued function need not remain continuous after an abstract change of coefficient field. The companion construction faces an even more basic problem. The real input is on a group $`Z`$, while the desired action lives on a Galois group. We examine the intermediate object that allows the proof to compare them.

## 12.1 Two finite-dimensional models

Write $`\pi:Z\to G`$ for the tower's Galois map, $`f`$ for the real function of Chapter 11, and $`\phi:\mathbf R\to\mathbf Q`$ for an additive coordinate functional. On the coefficient field, $`\phi`$ is chosen to read an integral coordinate of algebraic integers. This is a rational-linear construction. No continuity of $`\phi`$ on the real line is required.

[IsResidue](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Defs.lean#L40-L52) asks for a continuous $`\ell`$-adic function $`\chi`$ on $`G`$ with finite-dimensional translate span. At each positive tolerance it must approximate $`\phi(f(\theta_\omega))`$ at the corresponding Galois images for most places in the source's averaging sense. This is a statement about the chosen family of prime windows. Do not replace it by pointwise equality outside a fixed finite set.

**Where existence enters.** [exists_residue](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Residues/Main.lean#L60-L82) invokes a superrigidity result with a fractional-part reading, obtains a finite-dimensional stable space, and pulls functions back along $`\pi`$. Surjectivity makes pullback injective. The auxiliary measurable function is defined by retaining the values on the countable number field and using zero elsewhere. This avoids assuming that an arbitrary extension of $`\phi`$ is Borel measurable. [Chapter 18](Coherence.md) follows the finite-rank argument and [Chapter 19](Selectors.md) constructs the continuous representative.

**Linear model.** For a function $`u`$ write $`R_g u(x)=u(xg)`$. Since $`R_gR_h=R_{gh}`$, the translate span carries an action. Evaluation at the identity gives $`u(g)=\operatorname{ev}_1(R_gu)`$. Every orbit of the vector $`u`$ spans by construction. If a vector vanishes under every translated evaluation, it vanishes at every group element. This explains the cyclicity and observability conditions in the [Box structure](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/Defs.lean#L15-L32).

The submission's [exists_box](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Traces.lean#L27-L43) chooses coordinates with stronger integral properties. With row vectors $`b,\lambda`$ the resulting expressions have the form

```math
f(z)=bM(z)x,\qquad \chi_B(\sigma)=\lambda A(\sigma)y .
```

Here $`M`$ is real, $`A`$ acts on an integral $`\ell`$-adic module, and the translates of $`x`$ and $`y`$ include the respective basis vectors. The real evaluation map on vectors is injective. On the adic side $`\lambda A(\sigma)w=0`$ for all $`\sigma`$ forces $`w=0`$. Read the conclusion carefully. `exists_box` identifies the real function and $`\phi`$ and stores an approximation property. We do not need to assume the initial approximate $`\chi`$ is unique.

For a recurrence $`Q=\sum c_iX^i`$, the identity of functions $`\sum c_i f(\,\cdot\,z^i)=0`$ now implies the vector identity

```math
\sum_i c_i M(z^i)x=0.
```

Indeed, apply every translated evaluation and use injectivity. This is the [conversion used in the proof](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/PolynomialCoefficients.lean#L39-L44). Scalar equality at the identity alone would only test one row.

## 12.2 Why the coordinates are coupled by digits

A [register in the box](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/Defs.lean#L51-L68) reads a vector $`u`$ modulo $`\ell^k`$. A disjoint register reads a scalar $`b_0`$ modulo $`\ell^k`$. The shift applied to the real marking has the form

```math
\frac{\langle\lambda A(\pi\zeta),u\rangle\bmod\ell^k}{\ell^k}
 + b_0\tau\quad\bmod 1 .
```

The first term is the additive-circle reading of the residue. The second permits a controlled displacement. The [gate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/Defs.lean#L70-L85) uses the same scalar to move real digits and the vector register. This shared scalar is essential for comparing a proposed real relation to its adic counterpart.

**Finite calculation.** At $`\ell=3,k=2`$ take the row $`(2,4)`$, vector $`(1,2)`$, scalar $`b_0=2`$ and displacement $`w=(1,1)`$. The row reads $`10\equiv1\bmod9`$. After $`u\mapsto u+2w`$ it reads $`22\equiv4\bmod9`$. Its circle value changes by $`1/3`$. Shifting $`\tau`$ by $`-6/9`$ changes the second term by $`-12/9`$, cancelling that change modulo one. In general the compensating parameter is $`-\langle\lambda A,w\rangle/\ell^k`$. This elementary identity explains the shared control. It does not prove the existence of the geometric markings.

The real part of the [vector construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/Defs.lean#L81-L85) rounds a scaled real orbit vector. The adic part is the negative of $`A(\pi z)y`$. An exact linear relation among unrounded real vectors leaves a bounded rounding error. For nearest-integer rounding and integer coefficients,

```math
\left\|\sum_i c_i\,\operatorname{round}(Lv_i)\right\|_\infty
 \le \tfrac12\sum_i |c_i|\qquad\text{if }\sum_i c_iv_i=0 .
```

Subtract $`L\sum_i c_iv_i`$ before applying the triangle inequality. The proof must still arrange scales at which these errors are harmless.

## 12.3 Where geometry does work

The mixed marking $`Y(z)`$ is a subspace flag. In [the defect integral](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/Defs.lean#L34-L42), compare $`Y(z)`$ with $`Y(z\theta_\omega)`$ by a ramp distance at a thickness depending on the place. Integrate first over a prime window and then over a unit band in the position variable of $`z`$. A small integral controls an average displacement.

Why not take a constant flag? It would have zero defect but could never detect a translation. [exists_plain](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/TranslatedBox.lean#L98-L111) requires both small defect and a uniform obstruction to almost-invariance for every sufficiently large adic displacement. The order of choices is the point.

| Chosen once | May depend on the preceding choices |
| --- | --- |
| A positive detection constant $`c`$ | A desired defect tolerance $`\delta`$ |
| For that tolerance, scales $`N,h`$ and an offset $`J`$ | A digit depth $`k`$, then a sufficiently large resolution $`n`$ |
| A displacement with $`\lVert w\rVert\ge\ell^{J-k}`$ | The resolution required to detect that displacement |

One mechanism maintaining this balance is the [digit induction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/DigitInduction/Main.lean#L12-L33). Raising the digit level compares a defect to the zero-level defect plus a prescribed error. In [the lifting inequality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/DigitInduction/InductionStep.lean#L55-L65) the compared flags are close after adding a common auxiliary flag, with a loss involving a pairing divided by $`\delta`$. The proof needs the average of an intermediate pairing to be at most $`\delta^2`$. A [bounded-entropy reading lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/DigitInduction/BlindCoordinateRemoval.lean#L45-L51) gives a way to control that pairing along a sequence of auxiliary flags.

**Check the constant.** In [defect_le](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/DigitInduction/InductionStep.lean#L86-L100), denote the integrated intermediate term by $`M`$. The proof bounds the extra cost by

```math
12 M/\delta +4(11\delta)\le56\delta\qquad(M\le\delta^2).
```

The factor four bounds the mass of the prime window. The square-root estimate in this calculation is $`\sqrt x\le\delta+x/(4\delta)`$, equivalent to $`(\sqrt x-2\delta)^2\ge0`$. This is a reason a quadratic smallness hypothesis produces a linear final loss. [TransferLoss.lean](../../lean/TransferLoss.lean) checks the arithmetic after clearing a positive denominator.

A second ingredient is [the plateau argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Boxes/MinimalWeightPrice.lean#L88-L102). For $`0\le F(N,A)\le C`$ it is impossible that for each fixed $`A`$, eventually $`F(N,A)-F(N,\operatorname{next}(A))>\epsilon`$. Iterate from zero for an integer number $`r>C/\epsilon`$ of steps. Only finitely many eventual conditions need intersecting. Summing them gives a drop larger than $`C`$. Hence some fixed $`A`$ works along arbitrarily large $`N`$. This produces a useful subsequence, with no assertion of convergence on every scale.

## 12.4 From a window of primes to powers of one prime

The [crossing estimate for averages](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/Congruences.lean#L62-L78) brings in a stage-level comparison. Under its fineness, scale and good-prime conditions, estimates on arbitrarily large prime windows over all sufficiently remote bands give estimates over the places of a single good $`p`$, **uniformly in the power**. In the [box specialization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/AdicRelations.lean#L54-L71) the resulting integral bound is $`200\delta`$, with reduced thickness $`\delta h/16`$.

A triangle inequality along $`i`$ successive moves would cost up to $`i`$ times a one-step bound and would also move the band. Even for one fixed power, a small average over many primes can hide one exceptional prime. The theorem supplies both changes of quantifier. Chapter 13 shows the use of these estimates for the finitely many powers in a translated relation.

**Connection to arithmetic tensor geometry.** [Chapter 1](Crossing.md) treated the crossing of tensor wires and the construction of matrix costs. Here the visible objects are charged subspaces, distances, mixed markings and bounds on the cost of auxiliary coordinates. The argument just traced uses [digit removal](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/DigitInduction/InductionStep.lean#L86-L100) and [averaged prime crossing](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Values/Congruences.lean#L69-L78). The word “crossing” refers to different statements in these files. The present calculation does not derive prime crossing from a tensor flattening bound. [Chapter 16](PrimeCrossing.md) traces the comparison to a stabilizer and an integrated excess identity. [Chapter 17](Filling.md) reconstructs the two stage estimates under the indicated hypotheses.

## 12.5 Questions for a second reading

1. If $`M(z)=\operatorname{diag}(1,-1)`$, $`x=(1,1)`$ and the only observed row is $`(1,0)`$, why does $`Q=X-1`$ seem to work? Which vector remains?
2. If the displacement threshold depended on $`k`$ through an uncontrolled $`J(k)`$, what would go wrong with the shell argument?
3. Why is it legitimate to take one sufficiently large resolution for all coefficients of a **fixed** relation?

**Checks.** The row sees only the first entry. The vector error is $`(0,-2)`$. In the second problem one would need $`k-J(k)\ge e`$ for a prescribed valuation $`e`$, which can fail for every $`k`$. In the third problem one intersects finitely many eventual conditions. That reasoning alone cannot give a common threshold for infinitely many unrelated relations.

[Next · How one valuation shell detects an entire matrix](Probes.md)
