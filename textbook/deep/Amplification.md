# 54. Why repetition preserves the degree

## 54.1 Two different statements about direct sums

A copy of the tape can be presented as one register or as a concatenation. A cut on it might be a diagonal. If the two coordinate lines of a plane are the summands and the cut is the line $`x=y`$, then both intersections with the summands vanish. Adding the charges of the intersections would discard the whole cut.

For a mesh station let $`Z`$ be the full preimage of the transported cut under the relevant presenting quotient and $`D_0`$ its kernel. The score used in Chapter 51 is
```math
W=-h(Z)+h(D_0).
```
Two statements about this formula have different proofs.

**Changing presentation.** The wire permutation identifying a copied tape with a concatenation identifies the ambient quotient relations, since the radix, station and branch operations split. Thus it carries a full preimage and denominator to the corresponding full preimage and denominator. Heights agree under the permutation. The generator actions correspond as well, giving equality of $`B`$ and of the scores in $`D`$. This works even for the diagonal. It justifies the [last comparison in individual existence](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40516-L40565).

**Averaging.** If the cut itself is a sum on the repeated blocks, then the preimage and denominator split into sums of the respective preimages and denominators. Additivity now computes a numerical average in rebased units. This second assertion will be used only for an actual repetition.

## 54.2 A tree calculation that saves a power

Choose $`N`$ copies of the initial stack with normalized volume $`v`$ and multiply the original volume unit by $`N`$. Give each node of the packing tree the unit multiplied by its descendant count $`s`$. At a node with children of counts $`a,b`$, the score is the sum of the two child scores with weights $`a/s,b/s`$. Even if a node has no separate named stack in the saturation theorem, the defining relation still gives its full preimage. Take the preimage of zero for $`D_0`$. Thus every node used in this calculation has a formula, while the root and leaves have the designated scores.

Let $`\eta`$ bound the absolute error in every averaging equality in the node's own unit. An internal maximizing node shows $`\eta`$ negligible at High. After padding shorter paths by identities the weights at any level sum to one. A depth $`h`$ tree therefore costs at most $`h\eta`$ in the root unit. A balanced tree has moderate depth in the allowed range, even when summing one such error for each leaf would be inadmissible.

Here is a second derivation. In the original leaf unit a node costs at most its size times $`\eta`$. If $`E(t)`$ is the sum of the sizes of internal nodes, the worst total error is $`E(t)\eta`$. [Witness.lean](../../lean/Witness.lean) proves the estimate for every shape. In this code the loss of a leaf is zero, and the loss of a fork is the sum of the child losses plus the sum of their sizes.

```lean
theorem loss_le (t : Tree) : t.loss ≤ t.size*t.depth := by
  induction t with
  | leaf => decide
  | fork l r lh rh =>
    have a := Nat.mul_le_mul_left l.size (Nat.le_max_left l.depth r.depth)
    have b := Nat.mul_le_mul_left r.size (Nat.le_max_right l.depth r.depth)
    rw [Tree.loss, Tree.size, Tree.depth, Nat.mul_add, Nat.add_mul, Nat.mul_one]
    omega
```

For three identical leaves combined as a pair and a singleton the root weights are $`2/3,1/3`$. The two local errors cost at most $`(1+2/3)\eta`$. This is bounded by $`2\eta`$. Equal weights at each join would give the singleton twice the mass of each leaf of the pair.

## 54.3 Two lane indices and one graph

The visible and repetition indices both have size $`N`$. At $`T`$ the permutation exchanging them preserves the repeated passing cut by Chapter 53. We may compute $`W`$ along the index where its presentation splits and read the result along the index used for the module diagram. Equality of the section wires and the transported cut is enough. Symmetry of the entire saturation presentation would be an unnecessary assertion.

Two points about the [module comparison](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40566-L40724) deserve attention. First, a width inequality holding only after restriction to $`T`$ must be realized by actual matrices. Let $`\epsilon`$ be the maximum positive deficit of the two maps and their composite. Enlarge the middle widths by $`\epsilon`$ and output widths by $`2\epsilon`$. The extra copy accommodates the enlarged input to step two. The literal composition identity holds at these widths. Prefixes of negligible additional length are isomorphisms by strictness, and are bundle isomorphisms at $`S`$ by integrality and equality of whole degrees. Comparing two enlargements in a common third one proves independence. An enlargement of the output only would leave the first matrix undefined.

Second, in the local realization, the repeated rectangles are exact module sums with the same tower and digit identifications. To specialize a restriction or a basis action, take a digit tall enough to evaluate onto the source locally. Pair evaluation with evaluation into the target, inserting the basis map on sections when needed. Globally the pair lands in the required graph. Projection containment puts the specialized image in the reduced graph. The specialized pair contains the graph of the intended local map by surjectivity of its first coordinate. The lengths of those two graphs agree by their source projections, so they coincide. This argument uses the station rectangle and specialization theorems. Applying reduction to a global image as if images always commuted with reduction would bypass the issue.

## 54.4 The normalization calculation

In this paragraph $`k`$ denotes the numerator $`p_j`$ of Section 51.1, distinct from the later station order. Write the mesh critical width as $`k/r`$ in the prescribed representative convention. Split $`k`$ width-one copies into $`kr`$ digits of width $`1/r`$. Group into $`r`$ blocks of $`k`$ digits. For example $`k=3,r=2`$ gives three pairs of half-digits and then two triples. Synchronization gives the cut in both descriptions. Evaluation creates $`r`$ copies of the critical cut on the slot. The weak curve sum rule therefore identifies the endpoint scores with $`r d_j^\pm`$ at $`S`$, in the unit before dividing by $`v`$. Each endpoint subdegree is finite and nonnegative by integral evaluation from a neutral critical cut. To infer a nonnegative **difference**, apply critical evaluation on the interval itself. Two nonnegative numbers alone need not be ordered.

Let $`H_j=C_0t_j\nu_j\log(2/\lambda_j)+\mu_j\nu_j`$ and $`u_j=(d_j^+-d_j^-)/(L H_j)`$. The normalized diagram divides both $`d_j^+-d_j^-`$ and $`L`$ by $`v`$. Their ratio is unchanged. The [score identity](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40725-L40807) reduces to
```math
\Delta D=.001\sum_j\rho_j\frac{r_j(d_j^+-d_j^-)}{r_jH_j}
         =.001L\sum_j\rho_j u_j\le 3L .
```
All denominators and their reciprocals are moderate at the scale of the comparison. By positivity of $`L`$ this bounds the mean by $`3000`$. The final cancellation is checked separately.

```lean
theorem mean_limit (L u d : Rat) (pos : 0 < L)
    (id : L*u = 1000*d) (cap : d ≤ 3*L) : u ≤ 3000 := by
  apply Rat.le_of_mul_le_mul_left _ pos
  grind
```

The ingredients up to this point produced one row for each menu distribution. We still have to make a choice independent of the column to be tested.
