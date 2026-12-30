# 43. From simultaneous arithmetic data to a basic square

## 43.1 What still has to be imported

Chapter 42 began with folded squares. To start the process we need a first one. Our target is the [initial square theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10957-L11039) used in Section 33.1, including the bounds on the first budgets and the entropy estimate for a controlled change of reading. Chapters 43–48 reconstruct its last stage. They are conditional on the following earlier arithmetic results in the pinned manuscript. We spell out the dependencies because folding an arbitrary basic square by this argument would be a stronger assertion.

**Common arithmetic data.** Use the [simultaneous interval theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40817-L40895) in its arithmetic setting, including selection of common multipliers and local data before the slot and probe lists, and the [transport of leaves](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41165-L41221). The certificate includes estimates on intersections of transported cuts. Their exact use is in Chapter 48. Chapters 50–58 reconstruct the simultaneous choice and transport from the individual witness and uniform arithmetic inputs of Sections 50.4 and 51.2.

**Real diagrams.** Use [passage to real parameters](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41318-L41424), with the local quotient diagrams for digits, stations and disjoint radial pieces. In particular we have a horizontal weak curve with neutral tapes, prefixes, evaluation and radix, the slot and power lattices, and their compatible specializations. On any finite collection of disjoint frequency bands simultaneous evaluation is a global isomorphism at the sum of their lengths. We may adjoin countably many auxiliary slots to the same construction. In Chapters 44 and 46 we state explicitly the local equations we need from these diagrams. The construction of the underlying local rings and the exactness of the arithmetic diagrams are inputs.

**Numerical estimates.** Use the [absolute degree estimate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41594-L41636), [simultaneous index estimate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41699-L41788) and [local coefficient lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42125-L42190) with their original hypotheses. In particular, at arbitrary signed width we retain
```math
\deg S[w]\le w\nu+C_1t\nu\log(2/\rho).
```
Uniformity of $`C_1`$ over the auxiliary slots in one realization will suffice in Chapter 46. The absolute constants in the two special critical estimates below come from the stronger arithmetic bounds. For the derivation, return to Chapters 59–66 after reading this chapter. Section 64.4 gives a separate refinement of the threshold estimate.

## 43.2 The order of choices and the size of the arrays

Fix the field, integral basis, unramified prime and internal precision scales of the [arithmetic convention](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10916-L10956). In particular let $`W_0`$ be an infinite power of two, $`\ell_0=(\log W_0)^{1000000}`$ and $`Q_0(x)=\exp(\ell_0^x)`$. The integer $`d_0`$ is nearest to $`\exp(\exp(\ell_0\sqrt{\log\ell_0}/100))`$. The precision $`n`$ is the nearest power of two to $`\exp((\log d_0)^{100})`$. The spectator size $`N`$ is a power of two with $`\log N\le d_0^{0.00002+o(1)}`$.

The label set $`\Omega`$ uses $`\lceil d_0^{0.000003}\rceil`$ items. An item has $`\lceil Q_0(1.17)\rceil`$ packets of $`\lceil Q_0(1.16)\rceil`$ bits and an inert bit. Its bit count is $`d_0^{o(1)}`$ since $`\ell_0^{1.17}+\ell_0^{1.16}=o(\log d_0)`$. Thus
```math
\log|\Omega|=d_0^{0.000003+o(1)},\qquad
 \log(|\Omega|N)\le d_0^{0.00002+o(1)} .
```
The visible coordinates are the pairs of a label and a spectator index. The field constants are standard finite and only finitely many primes ramify. These checks permit the arithmetic selection with this coordinate set. Choose the extension and common arithmetic data first. Then take the countable lists in the extension and apply the simultaneous construction, varying the permitted endpoints and stacks while keeping its multipliers fixed. The point of this order is that a probe on internal coordinates may depend on the extension. Rechoosing the construction for each probe would not justify Chapter 33.

## 43.3 From the arithmetic indexing to the axioms

Over $`q`$, replace the tower of $`v`$ by $`[K_v:\mathbb Q_q]`$ copies. Each gets weight $`1/n_K`$. In a finite rebate test choose one copy per original place uniformly and give an untested copy contribution zero. Average the original inequality. This proves separation with the new weights even when different copies use different depths. The arithmetic identification transports the local coordinates by the automorphism relating embeddings of the same completion. It preserves the valuations, Frobenius and the indicated inertia blocks.

A gate permutes every packet in the same way, leaving inert bits fixed. It commutes with the spectator action. For $`r`$ fixed gate terms, passage from the maximum absolute coefficient to the maximum row sum adds at most $`\log(rN)/n=o(1)`$ to normalized cost. For a finite composition enlarge intermediate widths by the infinitesimals needed internally. Two tapes with the same real width are then identified by prefix, since the inclusion is neutral and the missing length is zero. On the slots the identity specializes and the difference of degrees has zero standard part, so the inverse has zero pole too. This proves the width rule at equality of costs.

For a rectangular spectator matrix choose a standard power of two $`h`$ large enough to pad the array to $`h`$ by $`h`$ with zeros. Inert bits partition the labels into $`h`$ equal classes. On each class gather the $`h`$ coordinates of that class by a permutation of lanes. The single-matrix arithmetic rank rule gives image length on that class equal to the branch length times $`\operatorname{st}(\operatorname{rank}_K M/(hN))`$. Summing $`h`$ copies cancels the padding. For instance, padding a two-by-three block array to four-by-four divides each class contribution by four. There are four such contributions.

For any bounded bar choose one precision killing the enclosing bar and lift all entries in an integral basis by simultaneous residues. Common lifts check each finite relation. Choose lifts constant on inertia blocks when required, on a bar containing both lattices. The local coefficient input then gives the canonical preservation condition. This completes the basic-square checks using [the real square construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42194-L42353).

## 43.4 Two different degree estimates

For $`0.09\le\rho\le0.11`$ the absolute estimate gives $`D_S(\mu)\le Ct\nu`$. To state the other estimate write $`k=\lfloor nt\rfloor`$ and decompose the spectator coordinates as $`J`$ rows times a residual set, with $`J\ge2k`$ and $`J/k`$ limited. On branch $`\sigma`$ use the consecutive blocks $`G_0,\ldots,G_r`$ of $`J`$ rows of the matrix
```math
\left((\sigma^{-1}\theta)^i\binom{i}{j}\right)_{0\le i<(r+1)J,\ 0\le j<J}.
```
Here $`r`$ is a standard nonnegative integer, and the unit $`\theta`$ has conjugates of modulus at most $`e`$. The first block is triangular with unit diagonal entries in the sense of invertible scalars. For nondecreasing thresholds $`0\le l_j\le k`$ with finitely many standard blocks, assume for $`0\le\alpha\le1`$
```math
l_{j'}-l_j\le j'-j+\alpha k\quad(j\le j'),\qquad
 j+k-l_j\le J+\alpha k\quad(r>0).
```
Include thinner slots at all interior marks $`\operatorname{st}(l_j/n)`$. Apply $`G_0`$ to the coordinate suffixes to form $`\Pi`$. At ramified horizontal places retain in the canonical lattice $`F`$ those $`x`$ with $`G_iG_0^{-1}x\in F`$ for every $`1\le i\le r`$, testing in full separation. Denote the resulting lattices by $`F'`$.

Use one enclosing mesh band and round positive thresholds and order up, keeping zero at zero and full at the rounded order $`k'`$. The mesh bounds give $`k'/k\sim1`$, $`k'\le J`$ and maximum threshold displacement $`o(k)`$. Both inequalities survive with slack $`\min(1,\alpha+o(1))`$. If the slack reaches one, the inequalities follow directly from the threshold range and $`j<J`$. Equal real thickness gives equal cuts by surjectivity and equality of lengths. The finitely many blocks and bounded lattice intersections pass on common bars. The two-degree comparison of Section 35.4, in the real-parameter input, now bounds the deficit by the standard part of the enclosing deficit. The logarithmic error is absorbed since $`\rho\ge0.09`$ and $`J/k\ge2`$. We obtain
```math
D_S(\mu)-\deg_{F'}\Pi
 \le C\big(\operatorname{st}(J/k)+\operatorname{st}(\alpha)R_K\big)t\nu .
```
Independence of $`C`$ from the field and number of extra blocks belongs to the simultaneous index input. Chapters 44–47 must now produce the good cuts in this same square, with these same budgets.
