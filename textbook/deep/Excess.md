# 62. Why excess intersections cancel

## 62.1 The wrong exactness claim

Use the filtration by zero, the two endpoints of the chosen interval and the whole object. We want to keep one grade and discard the others. A row change available on the full local module may mix a subobject with its complement. Instead compare the **number** $`\Phi`$ at a split into a lower and an upper child, always in the parent units.

Reduction can create intersections. In $`\mathbb Z_p^2`$ take the lines spanned by $`(1,0)`$ and $`(1,p)`$. Their intersection is zero, while their images modulo $`p`$ coincide. On reduction modulo $`p^h`$ the intersection consists of multiples of $`(p^{h-1},0)`$ and still has length one. A proof that replaces the reduction of an intersection by the intersection of reductions loses this term at every depth.

Use the [filtration properties of slicing](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41862-L41892). Branch operators and restrictions preserve the filtration. The lattice on a lower grade is induced by intersection, on an upper grade by projection. Restriction to lesser order is onto on the cuts, and on their canonical reductions on bars, by sufficiently tall evaluation followed by restriction. Consequently the grades of a suffix are exactly the suffixes on the children. For the canonical lattice the reduced suffix is the actual restriction kernel by equality of lengths. These are special facts about this cut.

## 62.2 First prove the sign

Partition coordinates by equal thresholds in increasing order. Both lattices split under these block projectors. Projecting the simultaneous image modulo the canonical lattice onto its first block yields $`g(\mathbf GM)\ge g(G_0M)`$. To compare with $`g(M)`$ let $`A_h`$ be the image modulo the canonical lattice of input blocks numbered $`h`$ and above under $`G_0`$, with $`A_{m+1}=0`$ for $`m`$ blocks. Projection to block $`h`$ kills $`A_{h+1}`$ and reaches the image from the diagonal block by lower triangularity.

On that diagonal block $`G_0`$ and its inverse intertwine the equal-order restriction and are invertible in full separation. Hence the reduced suffix there maps onto itself. Its image modulo the canonical lattice has length exactly the contribution $`g_h`$ from this block of $`M`$. We deduce
```math
|A_h|-|A_{h+1}|\ge g_h,\qquad
 g(\mathbf GM)\ge |A_1|\ge\sum_h g_h=g(M).
```
There are moderately many legal blocks, so a maximal representative error remains negligible after summation. This argument works on each child. A general assertion that a separated automorphism preserves every canonical lattice would have been false.

## 62.3 The mixed window lemma

Let $`Y`$ be the intermediate cut and $`U`$ a cut in the parent. In the output use the corresponding direct sum of filtration cuts. Set
```math
D(U)=g(U)-g(U\cap Y)-g((U+Y)/Y).
```
For a lattice $`\mathcal F`$ and bar $`I`$, let $`e_{\mathcal F}(U,I)`$ denote the length of the intersection of the reductions of $`U,Y`$ minus the length of the reduction of $`U\cap Y`$. It is nonnegative by inclusion. We will show that for each $`I`$ some larger $`I'`$ satisfies
```math
D(U)\le e_{\mathcal L}(U,I')-e_{\mathcal B}(U,I).
```

**Proof.** Consider the map of towers induced by quotienting by $`Y`$,
```math
X=U/(U\cap Y)\longrightarrow Z=(U+Y)/Y .
```
On a bar the kernel is the intersection of the reductions modulo the reduction of the intersection. It has length $`e_{\mathcal F}(U,I)`$. Source and target have equal length on this bar since their generic lengths agree. Thus the cokernel has that same length.

Use $`F,G`$ for the lattices induced on either tower by $`\mathcal L,\mathcal B`$. For $`I=[a_0,b_0]`$, enlarge to $`I'=[c,d]`$ far enough to have $`F_c\supseteq G_{a_0}`$ and $`F_d\subseteq G_{b_0}`$ in both towers. This is possible by bounded depth. The map on $`G_{a_0}/F_d`$ is a restriction of the map on $`F_c/F_d`$, so its kernel injects into the latter kernel. Its cokernel maps onto the cokernel on $`G_{a_0}/G_{b_0}`$ by projection. Its source length minus target length is the index on $`X`$ minus the index on $`Z`$, since the two old lengths on $`[a_0,d]`$ cancel. By additivity of induced indices this difference is $`D(U)`$. Rank and nullity compute the same difference as kernel length minus cokernel length. This proves the inequality.

Interchanging the lattices changes the orientation of the index and proves the reverse comparison with $`-D(U)`$. For clarity, with the larger lattice first one can again choose $`c,d`$ sufficiently far out by the same bounded displacement. The old endpoint length and the signed change of the initial endpoint still add to the mixed length.

## 62.4 Make the two windows coincide

Pad $`M`$ with zeros and let $`P=\mathbf GM`$. In full separation the filtered automorphism
```math
(x,y_1,\ldots,y_r)\longmapsto
 (G_0x,y_1+G_1x,\ldots,y_r+G_rx)
```
specializes in both directions. Its inverse first recovers $`x`$ by $`G_0^{-1}`$ and subtracts the other contributions. Thus $`e_{\mathcal B}(P,I)=e_{\mathcal B}(M,I)`$ on every bar. At the canonical lattice, $`e_{\mathcal L}(M,I)=0`$ because the intersection of a restriction kernel with the lower cut is precisely the restriction kernel on that cut. No vanishing of $`e_{\mathcal L}(P,I)`$ is assumed.

Begin with an arbitrary canonical window $`I_0`$. First apply the reverse comparison to $`P`$, obtaining a separated window $`I_1`$. **Use that same window** as the starting bar for the forward comparison on $`M`$, obtaining a possibly larger $`I_2`$. We get
```math
\begin{aligned}
 -D(P)&\le e_{\mathcal B}(P,I_1)-e_{\mathcal L}(P,I_0),\\
 D(M)&\le e_{\mathcal L}(M,I_2)-e_{\mathcal B}(M,I_1).
 \end{aligned}
```
The separated terms cancel and the positive canonical input term vanishes. Therefore $`D(P)-D(M)\ge e_{\mathcal L}(P,I_0)\ge0`$. The cancellation in [Excess.lean](../../lean/Excess.lean) records the stronger inequality, with `bo` and `bi` the separated excesses.

```lean
theorem match_window (out inp e bo bi : Rat) (he : 0 ≤ e)
    (back : -out ≤ bo-e) (fwd : inp ≤ -bi) (same : bo = bi) :
    e ≤ out-inp ∧ inp ≤ out := by grind
```

Expanding the two defects, using the grade identification on both input and output, gives the [superadditivity inequality](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41893-L41991)
```math
\Phi_{\rm parent}\ge\Phi_{\rm lower}+\Phi_{\rm upper}.
```
Split at the upper endpoint and then split its lower child at the lower endpoint. All discarded terms are nonnegative by Section 62.2, so the desired middle term is at most the full product term. This remains a comparison **before** dividing by $`f`$. A factor of $`1/f`$ would still spoil the final estimate if we stopped here.

**Check.** Suppose one had independently found two windows with separated excesses five and two respectively. With zero canonical excesses the displayed inequalities would permit $`D(P)=-5`$ and $`D(M)=-2`$. This is the wrong sign. Equality of the separated excesses at the same window is the step that precludes this counterexample to the reasoning.
