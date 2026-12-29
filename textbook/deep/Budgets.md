# 41. Keeping a budget across arbitrarily many quotients

## 41.1 The rank of a matrix on one piece

Suppose a chain as in Chapter 40 runs from zero to the whole object of rank one. Fix one slot and write $`m`$ for an individual bin mass. The branch over that bin has length $`m\mu/n_K`$. To use it in a new square we need the full rank formula on every branch, including each very small bin.

Let $`P`$ select $`k`$ of the $`N`$ spectator coordinates on an invariant cut or interval $`X`$. If $`ek\le fN`$ for standard positive integers $`e,f`$, partial permutation matrices give a split injection of $`e`$ copies of $`PX`$ into $`f`$ copies of $`X`$. This implies $`e|PX|\le f|X|`$. The reversed size comparison gives the reverse length inequality. Approximate the standard part of $`k/N`$ by rationals from both sides. We obtain $`|PX|=\operatorname{st}(k/N)|X|`$. The argument works in any fixed tuple, with the total coordinate count adjusted accordingly.

For a rectangular matrix pad with zeros and take a minor of size equal to its internal field rank. Permute rows and columns to expose it, then extend that minor by an identity on the unused coordinates. This last matrix is bijective on the original branch by the field rank axiom. Invariance and strict length make it bijective on the two boundaries and hence on each interval. The selected input and output coordinate counts now give a lower bound on the rank of the original matrix in each bin. The image on a bin is contained in the associated graded piece of the original image. Summing gives an upper bound by the original rank. The lower bounds already sum to this number. All must be equalities. This avoids needing a bounded-cost inverse for the minor.

Power isomorphisms descend by the same boundary invariance. Their indices on intervals subtract, so the rate is $`m\nu`$ on the bin and $`\nu/\mu`$ times length on each good realized branch cut. Full separation and the depth inclusions descend by intersection and projection. On fixed bars, local coefficients can be lifted globally modulo a power annihilating the bar. These lifts preserve the cuts used in the history, and their actions commute with powers. At ramified places no active move changes the original lattices, so inertia compatibility descends as well. See [rank and local action on bins](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9968-L10023).

## 41.2 The sign of the whole change

At width $`\mu+\delta`$ the evaluation image has length
```math
g_{\rm whole}(\mu+\delta)-g_{\rm whole}(\delta)=m\mu.
```
Both terms are on the same final line. By integral surjectivity every quotient there has nonnegative degree. The transport proof of Section 39.2 now bounds each quotient degree at fixed width below by $`-C`$ times the quotient length, uniformly under an upper bound on $`\delta`$. This bound scales with $`m`$. An error of size $`C`$ per bin would be useless if the number of bins diverged.

Let $`T`$ be the loss of vertical degree on the whole register under the history. Horizontal loss on the slot is $`\nu T`$. Before shifting widths the interval degrees telescope. Shifting each bin from width $`\mu`$ to $`\mu+s`$ adds $`sm\nu`$. The net change in total horizontal degree is therefore
```math
H=\nu\left(-T+\sum_{\rm bins}sm\right)\le0.
```
The expression in parentheses is the sum of the vertical whole-bin degrees. Their signs were proved at the left endpoints in Chapter 40.

## 41.3 Suffixes and the cost of a probe

A probe $`P`$ uses disjoint spectator groups of sizes $`N_j`$, each with a suffix given by the kernel of restriction to thickness $`t_j`$. Apply a final invertible spectator matrix. The budget charges the whole degree minus the degree of $`P`$ with its prescribed ramified lattice conditions. The fraction of thickness retained is
```math
k=\sum_j\operatorname{st}(N_j/N)(1-t_j/t),\qquad 0\le k\le1 .
```
For every move cut or endpoint $`X`$ we have $`|P\cap X|=k|X|`$ on each branch. Undo the last matrix, which acts bijectively on $`X`$. Restriction to the thinner realization is onto by Section 39.3 and commutes with the coordinate projectors. Subtraction of the two projected lengths gives the fraction on each group.

The same fraction holds for local power rates. For a single suffix subtract the thinner rate from the full rate by exactness on the kernel. The ratio $`\nu/\mu`$ is independent of thickness. For several nested suffix conditions restrict to the largest interior mark first. The constrained solution space is the inverse image of the thinner constrained space under restriction on the unrestricted solutions, which is onto by realization and restriction. Its kernel is the full unrestricted difference. Repeat until all marks are endpoints. For a projected system subtract the rates of the solutions with zero output. This is the induction behind the [thickness formula](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9008-L9062).

On a move along $`X`$, the lattice on $`P\cap X`$ stays fixed. On $`P/(P\cap X)`$ the new lattice contains the old one multiplied by the move power. Its index loss is therefore at most the power loss on that quotient, namely $`k`$ times the whole loss on the quotient by $`X`$. The rates were independent of earlier lattice changes. Hence the probe loses at most $`k\nu T`$ in the history.

## 41.4 Grading and the sign of the deficit

A suffix on a bin agrees with the corresponding graded piece. Indeed if a section of the upper boundary restricts into the thinner lower boundary, subtract an element of the lower boundary restricting to the same value. This is possible by surjectivity on that boundary. The corrected representative lies in the suffix. The coordinate decompositions and final matrix commute with this passage. Thus the bin probe is $`(A+(P\cap B))/A`$, in slot notation.

At a ramified place the original shrunken lattice induces a lattice inside the prescribed bin lattice. Each original membership condition descends because its matrix preserves the filtration in full separation. The bin condition may permit more representatives, so its degree can only increase. For the induced lattice supermodularity gives
```math
\deg\big((A+(P\cap B))/A\big)\ge\deg(P\cap B)-\deg(P\cap A).
```
Sum along the chain. All interior intersection terms cancel. The changes of width then add $`k\nu\sum sm`$. Thus the probe degree changes by at least $`kH`$, and the **deficit** changes by at most $`(1-k)H\le0`$. The direction reverses because the probe degree is subtracted. Compare [the budget lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10024-L10138).

Every individual deficit is at least $`-Cm`$ by the quotient estimate, since shrinkage can only increase it. The same lower bound holds for each whole degree. Write $`b_0`$ for one input coordinate and $`b_G`$ for its unnormalized sum in a group of mass $`m_G`$. Subtract the lower bound on the complement to get
```math
-Cm_G\le b_G\le b_0+C(1-m_G).
```
For $`b_0=4,C=3,m_G=1/4`$ this allows $`b_G=19/4`$. Thus one group may exceed the original budget even before normalization. Only the sum over groups is controlled. [Bins.lean](../../lean/Bins.lean) proves the chain inequality by induction, as well as the sign and grouping arguments.


```lean
theorem deficit (old newP change k : Rat)
    (nonpos : change ≤ 0) (frac : k ≤ 1)
    (probe : k*change ≤ newP-old) :
    change-(newP-old) ≤ 0 := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-k by grind)
    (show 0 ≤ -change by grind)
  grind
```
