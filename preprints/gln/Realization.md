# 15. From a virtual trace to a continuous companion

[Chapter 14](Precision.md) · [Guide](README.md) · [Checks](companions.py)

The previous chapter produced exact values on Frobenius powers. We still owe the reader a representation. Three gaps remain. A linear combination of characters can have negative coefficients. Purity can be obscured when different weights occur in a sum. Finally, even a complex representation obtained algebraically must yield a continuous action over the intended coefficient field.

## 15.1 What the submission calls a motive

Read [System, SmallTraces and Motive](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Statement/Representations.lean#L39-L66) before interpreting the claim. In this development a system over a number field model $`k`$ and a prime $`\ell`$ includes a continuous semisimple matrix representation over $`\mathbf Q_\ell`$, unramified away from finitely many primes of $`k`$. It has a density-one set on which Frobenius traces are integers bounded by $`C(N\mathfrak p)^\beta`$ for some $`C,\beta`$.

After a chosen field embedding $`\iota:\mathbf Q_\ell\to\mathbf C`$, a motive in that system is an irreducible complex matrix representation $`U`$ with a nonzero intertwiner

```math
\iota(S(\sigma)) A=A U(\sigma).
```

The kernel of $`A`$ is invariant. Irreducibility and $`A\ne0`$ imply the kernel is zero, so this realizes a constituent inside the transported representation. The [weight predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Statement/Representations.lean#L70-L75) imposes the expected root moduli at the system's good primes. The [character-level definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Systems/Defs.lean#L147-L152) records membership among the irreducible pieces of a system character.

**Interpretive boundary.** The record itself does not ask for a smooth projective variety, an algebraic correspondence, or an idempotent cycle cutting out the representation. Identifying all these objects with motives in a particular geometric category would require further comparison. A precise report of this theorem must specify which meaning is in use.

## 15.2 A linear span is an intermediate result

Suppose the real coefficient field has integral basis $`\beta_1,\ldots,\beta_m`$. Reading its coordinates gives rational-linear maps $`\phi_i`$ which take integers of that field to ordinary integers. For each coordinate, [RealTraces](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/RealTraces.lean#L13-L31) obtains a residue, a box and a virtual function. Reassemble the coordinates using

```math
f(z^n)=\sum_{i=1}^m \beta_i\phi_i(f(z^n)).
```

The source uses this formula where the value is known to belong to the field, for positive powers at the good primes. Only finitely many coordinate conditions are being intersected.

The [IsVirtual record](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Defs.lean#L28-L36) includes continuity, finite-dimensional translate span, almost-everywhere unramifiedness in the cofinite sense, a uniform integer bound for positive Frobenius powers and a bounded-degree Weil recurrence. Check these separately in [Box.isVirtual](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Traces.lean#L69-L89). In particular the unramified claim uses [a further geometric argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/RamifiedPlaces/Main.lean#L10-L15). Small errors at many primes by themselves do not prove it.

[The virtual-system proof](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/VirtualSystems/Main.lean#L73-L100) uses density and continuity for conjugation invariance, then an irreducible character span. It adjusts a function by a multiple of a subgroup indicator, choosing the subgroup and multiplicity to control the finite exceptional primes. In [mem_motives](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/VirtualSystems/Main.lean#L139-L154) the correction itself lies in the required span, so it can be subtracted. This uses a rationality input and results on character combinations. Those results are external to our finite proofs.

The conclusion so far is membership in a **complex linear span** of traces. To see how weak that can be, take $`C_2`$ with trivial character $`1`$ and sign character $`\epsilon`$. The function $`1-\epsilon`$ is integer-valued, with values $`0,2`$. A genuine representation with trace zero at the identity would have dimension zero, making the other value impossible. Adding the trivial character changes the dimension but still leaves a negative sign multiplicity.

## 15.3 Separate weights before choosing pieces

The original cover character is known to be genuine. By Chapter 11 its irreducible pieces occur among the pieces of the restriction of the doubled induced character. This is extra information that an arbitrary virtual trace lacks.

The [weight-separation argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/UnitaryCharacters.lean#L24-L50) starts with a finite relation

```math
\sum_{w\in W}\exp(w\,\operatorname{pos}(z)/2)\,\varphi_w(z)=0
```

along the required Frobenius filter, with coefficients in the source's periodic function space. Take the largest weight $`a`$ and divide through by its exponential. For each $`w<a`$ the remaining factor is $`\exp((w-a)\operatorname{pos}(z)/2)`$, tending to zero as position goes to infinity. For any desired target point, the source invokes an approximation result giving a filter along which the periodic coefficients approach their values at that point. Taking the limit kills all smaller weights and leaves $`\varphi_a`$ zero at the target. Remove it and repeat. The existence of those approximating filters is essential. Mere growth of position would say nothing about coefficient values at points never approached.

**A finite analogue.** Suppose $`b_j(n)`$ are periodic with common period $`L`$ and $`\sum_j 2^{jn}b_j(n)=0`$ for all sufficiently large integers $`n`$. Fix a residue class and let $`n`$ increase along it. The coefficients are constant along this subsequence. Divide by the largest exponential and pass to the limit. Repeating over residues and removing one exponent at a time proves that all the $`b_j`$ vanish. This calculation explains the role of the approximation input.

Next apply an irreducible coefficient functional. If an irreducible $`\psi`$ is absent from the weight-$`a`$ spanning set, its coefficient vanishes on that span. But its coefficient in a genuine character containing $`\psi`$ is a positive multiplicity. This contradicts the span identity. See [mem_of_mem_span](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/UnitaryCharacters.lean#L56-L65) and [exists_motive](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/UnitaryCharacters.lean#L88-L111).

**The key bookkeeping step.** The proof chooses a partner for each occurrence in the **original** character, rather than declaring the coefficients of the virtual expression positive. In [exists_matches](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/Main.lean#L10-L24) it maps the multiset of original pieces through that choice. [exists_sum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/Main.lean#L27-L43) obtains the dimension and preserves the one-piece case. This is where multiplicities discarded in the auxiliary annihilator become available again.

## 15.4 Continuity must be recovered

For a field isomorphism $`j:\overline{\mathbf Q}_\ell\simeq\mathbf C`$, sending complex matrix entries back through $`j^{-1}`$ preserves multiplication algebraically. Continuity requires separate work. In [continuous_of_adic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/AdicMotives.lean#L18-L24) the function belongs to an algebra generated by transported continuous functions and constants. After transport back, continuity follows by induction using sums and products.

Why would continuity of a trace give continuity of each entry? For a matrix $`A`$ one has $`\operatorname{tr}(A E_{ji})=A_{ij}`$. If the required matrix tests are in the span of action matrices, the corresponding functions are linear combinations of translates of the trace. For example, $`E_{ji}=\sum_m c_m\rho(g_m)`$ implies

```math
\rho(g)_{ij}=\sum_m c_m\operatorname{tr}\rho(gg_m).
```

The displayed sufficient condition on matrix units need not hold for an arbitrary reducible action. [exists_continuous](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/AdicMotives.lean#L25-L39) selects a realization with the source's `Tight` property and uses its translate criterion on the matrix-unit tests. It also returns semisimplicity and the kernel condition needed to control inertia. These extra arguments prevent a silent topological assumption on $`j`$.

## 15.5 Recover the complete characteristic polynomial

Fix a matrix of size $`d`$ and roots $`\alpha_i`$ counted with multiplicity. Set

```math
D(T)=\prod_i(1-\alpha_iT)=\sum_{k=0}^d c_kT^k,
 \qquad p_m=\sum_i\alpha_i^m .
```

In a formal power series ring $`D`$ is invertible because $`c_0=1`$. By differentiating the product and expanding the geometric series,

```math
-T D'(T)/D(T)=\sum_i\frac{\alpha_i T}{1-\alpha_i T}
 =\sum_{m\ge1}p_mT^m.
```

Comparing coefficients after multiplication by $`D`$ gives

```math
k c_k=-\sum_{m=1}^k p_m c_{k-m}.
```

The first $`d`$ traces thus recover the polynomial in characteristic zero when $`d`$ is known. Strictly upper triangular entries need no diagonalizability assumption for power traces. Triangularize over the algebraic closure and read the diagonal of each power.

| Roots $`2,2,3`$ | Computation | Coefficient |
| --- | --- | --- |
| $`p_1=7`$ | $`-7`$ | $`c_1=-7`$ |
| $`p_2=17`$ | $`-(17-49)/2`$ | $`c_2=16`$ |
| $`p_3=43`$ | $`-(43-119+112)/3`$ | $`c_3=-12`$ |

The output is $`X^3-7X^2+16X-12`$. An annihilator of distinct roots could have degree two. At finite precision division by $`k`$ can lose digits at primes dividing $`k`$. For example modulo 2 the lists $`(0,0)`$ and $`(1,1)`$ have identical positive power sums but distinct degree-two polynomials. The characteristic-zero conclusion cannot simply be reduced to that calculation.

[NewtonTraces.lean](../../lean/NewtonTraces.lean) proves the Newton identity and finite recovery for arbitrary integer lists, including repetitions. Its proof uses induction on adjoining one factor and a convolution identity. In the [upstream implementation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Main.lean#L42-L48), equality of traces at all powers gives equality of eigenvalue multisets, followed by equality of the two split monic polynomials. The finite argument here gives another way to finish that scalar step.

## 15.6 Close the loop to Chapter 7

The [two outputs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Main.lean#L12-L33) share a multiset of matching pieces. For the motive output they are put in one system and irreducibility reduces the multiset to a singleton when required. For the Galois output the continuous realization is used, then the kernel and polynomial identities. [The instance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/Purity/Companions.lean#L8-L19) exports these results to [HasCompanions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/MainStatements.lean#L24-L32). Finally [Join.compatible](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/CoverTheorems.lean#L79-L98) matches the return element above each place and cancels the coefficient embedding.

**Closed-book reconstruction.** Explain why each of the following shortcuts fails. Use only the characteristic polynomial of a return matrix as the translated annihilator. Use a different field for each coefficient prime. Infer positivity from the virtual span. Infer continuity from the field isomorphism. Infer the desired Euler factor at every bad prime.

**Checks.** A return requires expansion back to single steps and a common integral polynomial across the relevant conjugates. The field quantifier comes first. Virtual coefficients can be negative. Continuity uses the adic function algebra and translates. The final polynomial comparison is cofinite. [Chapter 8](Monodromy.md) explains the extra local input.

[Next · Why a single prime inherits the bound](PrimeCrossing.md) · [Guide and verification boundary](README.md)
