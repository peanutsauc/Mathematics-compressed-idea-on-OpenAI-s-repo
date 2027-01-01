# 18. The increment that forces finite rank

[Chapter 17](Filling.md) · [Guide](README.md) · [Lean](../../lean/LastIncrement.lean)

The second input to [Chapter 12](Boxes.md) is a compactness statement with a surprisingly strong order of quantifiers. One finite-dimensional space works for **all** qualifying sequences of observations. This chapter follows its finite-rank argument. [Chapter 19](Selectors.md) will explain how rank produces a single continuous limit.

## 18.1 State the theorem without the name

A [frame](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Defs.lean#L10-L27) consists of a finite-dimensional continuous real matrix action $`\rho`$, a row $`l`$ and a real exponent $`\beta`$. Real time $`t`$ acts by $`e^{\beta t}I`$. One reads $`l\rho(z)x`$ for a column $`x`$. Integrality of the frame allows a separate right translate and number field for each row coordinate. At all but finitely many primes, almost every place above that prime gives an algebraic integer in that field with all complex conjugates bounded by a fixed power of the prime. See [Small and Integral](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Defs.lean#L37-L54).

Fix the source's stage, a nontrivially normed proper field $`K`$ with its Borel structure, and a fractional character $`\chi:K\to\mathbb R/\mathbb Z`$. The latter is additive, has dense range, satisfies $`\|\chi(x)\|\le\|x\|`$, and admits a natural base $`b`$ nonzero in $`K`$ with $`\|b\|\ne1`$. In the application $`K=\mathbb Q_\ell`$ and $`\chi`$ is the fractional part.

Read [Rarely through Superrigid](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Defs.lean#L57-L80) as follows. Let $`\xi_j\to+\infty`$ and consider the points $`z_\omega=\theta_\omega`$ with $`|\log p-\xi_j|\le B`$. A sequence of events is rare at width $`B`$ if its weight in this window tends to zero.

* The measurable functions $`\psi_j:Z\to K`$ stay bounded if for each fixed $`B`$ some bound is exceeded only rarely.
* The frame reaches a sequence of circle readings if some columns $`x_j`$ of eventual size at most $`e^{C\xi_j}`$ realize those readings to every fixed tolerance outside rare events, at every fixed width.
* Assume reachability for $`\chi(u\psi_j)`$ for **each** $`u\in K`$. The columns and exponent may depend on $`u`$.

[Stage.superrigid](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/Main.lean#L11-L24) supplies a finite-dimensional right-translation-stable space $`\mathcal S\subset C(Z,K)`$ **before** the sequence is specified. There are a subsequence $`j_m`$ and $`\Phi\in\mathcal S`$ such that for every $`B`$ and $`\epsilon>0`$ the event

```math
\left\|\psi_{j_m}(z_\omega)-
\Phi\bigl(z_\omega\,\mathrm{real}(\xi_{j_m})^{-1}\bigr)\right\|>\epsilon
```

is rare. This is a moving-window statement in measure. An alternating sequence of zero and one illustrates why subsequence extraction matters even in a one-dimensional space. We study this particular `superrigid` theorem because [exists_residue](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Residues/Main.lean#L60-L88) invokes it directly.

## 18.2 The quantity being protected

A finite load has an index set, nonnegative spatial weights and a price. The source [forms a gain](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Averages/Defs.lean#L60-L68) by summing weighted responses to a trial flag and subtracting a price times normalized height. It chooses a mixed flag by an averaging condition. The remote band coherence is a limiting band integral of the squared norm of this mixed flag. For a frame there is a [further limit](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Coherence.lean#L49-L55) in the resolution of the markings. Denote the resulting number by $`C_N(W,\delta)`$, suppressing all fixed data. The shift $`\delta`$ alters the marks. This definition explains why a change of price during deletion would alter the argument.

For a region of density $`\kappa`$ and an integer $`I`$, [a run](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/LastDigit.lean#L13-L27) uses a subset of $`\{0,\ldots,I-1\}`$, the same weight $`\kappa`$ at every active index, price $`I^{10}`$, and a distinguished $`e`$ maximizing $`\|b\|^i`$. Thus when $`b=\ell`$ in $`\mathbb Q_\ell`$, the distinguished index is the **smallest** remaining index. Write $`W^-`$ for deletion of that one index. The natural frequencies $`b^i`$ are distinct.

[The spread](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/Defs.lean#L10-L25) associated to a candidate function $`\phi`$ and a finitary control $`u`$ has the form

```math
\Delta_e(i,z,x)=\chi\left(\frac{b^i}{b^e}\,u(x)\phi(z)\right).
```

A control reads only finitely many digit coordinates. The [Keeps condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/Defs.lean#L80-L93) says that for every region and final allowance $`\epsilon>0`$ there is an initial tolerance $`\eta>0`$ so that on sufficiently long runs

```math
C_N(W,0)\le C_N(W,\delta)+\eta
\quad\Longrightarrow\quad
C_N(W,0)\le C_N(W,\delta+\Delta_e)+\epsilon
```

for all admissible starting shifts. This quantifier makes composition possible. To compose two spreads, request the second one's tolerance first, then use that number as the first one's target. The [sliding submodule](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/Defs.lean#L108-L115) consists of measurable locally bounded functions with this property for every finitary control. Multiplying by a scalar can be absorbed into the control.

## 18.3 Integrality forces a jump

The difficult input [Integral.le_coh](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/LevelInduction/Main.lean#L52-L72) gives, subject to its size, price, region and resolution hypotheses,

```math
\frac{|W|^2}{4(|W|+2D n/N)}
\le C_N(W,0)+\epsilon .
```

Here $`D`$ is frame dimension and $`n`$ controls the allowed frequencies. For a full run $`|W|=I`$, choose $`n=C(2b)I`$ as in [le_coh_run](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/LevelInduction/Main.lean#L74-L87). For fixed sufficiently large $`N`$ and then sufficiently large $`I`$, the frequency condition $`\ell_0^N b^i\le\exp(n/C)`$ holds for $`i<I`$. The digit prime $`\ell_0`$ can differ from the coefficient prime. The proof of `Stage.superrigid` chooses digit prime two. The displayed fraction grows linearly in $`I`$, and the source obtains a constant $`a>0`$ with $`C_N(W,0)\ge a I`$ on full runs.

**Lemma 18.1.** Along a chain deleting the distinguished index until empty, at least one deletion loses at least $`a`$ if the full value is at least $`aI`$, the empty value is at most zero and $`I>0`$.

**Proof.** Reverse the chain and add its $`I`$ successive differences. Their sum is at least $`aI`$. If all were smaller than $`a`$, the sum would be smaller too. No monotonicity is needed. $`\square`$

The [source argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/LastDigit.lean#L75-L99) uses the safe margin $`c_0=a/2`$ and induction on removal of a maximum. The run with a jump may depend on $`I`$ and the region. It need not be the full run.

## 18.4 Independence would flatten every jump

Assume $`d`$ sliding functions $`\phi_i`$ independent modulo almost-everywhere equality. Their value vector pushes volume to a measure whose support spans $`K^d`$. Otherwise a nonzero functional annihilates the values almost everywhere. Choose a basis of support points and change coordinates to this basis. The [dual functions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/YoungMeasures/Main.lean#L10-L24) $`\psi_i`$ are still sliding and the set where the vector is arbitrarily close to each designated coordinate vector has positive measure.

**Two-dimensional example.** Suppose support contains $`(1,1)`$ and $`(1,-1)`$ over $`\mathbb Q_3`$. The new coordinates are $`(x+y)/2`$ and $`(x-y)/2`$. On a small ball around the first point only the first new coordinate is near one. Near the second point their roles reverse. The argument uses neighborhoods because single points can have zero mass.

The [flattening proof](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/SlidingFunctions.lean#L15-L55) now assigns independent blocks of control digits to the different coordinates. A finite table $`w`$ lifts circle digits approximately by density of $`\chi`$. On the region labelled $`l`$,

```math
y(z,x)=\sum_i w(U_i(x))\psi_i(z)
\quad\text{is close to}\quad w(U_l(x)).
```

The finite sum of the associated spreads keeps coherence. On the other hand [the last-digit estimate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/LastDigitControls.lean#L118-L132) controls the effect of removing the distinguished index. Three facts make its error small.

1. The region construction keeps each label mass $`m_i\le 2/d`$, so $`\sqrt{\sum m_i^2}\le2/\sqrt d`$. This controls the contribution from disjoint controls.
2. A term $`dB|W|^2/I^{10}`$ is at most $`dB/I^8`$ with the region and $`d`$ already fixed.
3. The bad-region mass is small, leaving a resolution cost proportional to $`1/\sqrt N`$.

[The final bound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/SlidingFunctions.lean#L73-L98) on this region is

```math
C_N(W,0)-C_N(W^-,0)
\le 2(C_{\rm digit}+4)/\sqrt N+9\epsilon
```

for **every** sufficiently long admissible run. Choose $`11\epsilon<c_0`$, then $`N`$ with $`(C_{\rm digit}+4)/\sqrt N\le\epsilon`$, then the required $`d`$. If an independent family exists, take its region and choose $`I`$ satisfying both eventual conclusions. The jump and its upper bound contradict each other. Thus the space of sliding functions modulo null changes has dimension less than $`d`$.

## 18.5 Why possible limits belong to that space

This implication needs an additional comparison. A [possible value](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/PossibleValues.lean#L11-L16) is a locally bounded measurable function passing a family of nonnegative Lipschitz tests. A test with small weighted value along arbitrarily late samples must have small integral on the function, uniformly at a tolerance fixed before choosing the test.

[StaysBounded.keeps](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/SlidingValues.lean#L96-L136) truncates to a bounded range, rounds to a finite net, and confines the relevant control changes to boundedly many indices. The [geometric decay](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/LastDigit.lean#L29-L50) comes from dividing powers by the maximal power in a run. The proof uses an additional gain comparison and [transfers the estimate back](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Rigidity/Superrigidity/SlidingValues.lean#L137-L160). Chapter 19 explains why selections of the limiting law pass the tests. The level-induction lower bound, gain comparison and analytic existence of the mixed flags remain upstream inputs. [LastIncrement.lean](../../lean/LastIncrement.lean) proves the deletion and incompatibility calculations.

**Reconstruction problem.** Suppose flattening provided just one small jump per large $`I`$. Could the proof proceed? No. Along the chain of values $`0,0,2,2,4`$ there are both zero increments and increments of two. The upper estimate must cover the particular run that the lower estimate eventually finds.

[Next · Why a limiting law has to choose a single value](Selectors.md)
