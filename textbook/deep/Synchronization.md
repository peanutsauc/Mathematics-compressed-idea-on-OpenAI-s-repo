# 53. Extending a passing cut to every slot

## 53.1 What is being synchronized?

The witness so far lives on one tape. Its two endpoints and its flag cuts have negligible height and negligible leakage for a prescribed list of generators. A square needs subobjects on sections of variable width and on every station, compatible with restrictions, evaluations and changes of basis. Why should a few tests on the tape determine this much data?

We use three earlier arithmetic inputs from the [register and station construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L39679-L39899). Packing permits a legal array of blocks to be combined and recovered with the volume unit multiplied by the number of blocks. Dense gives preservation of repeated radix cuts by the permitted integer matrices from the generator tests. Ambient interpolation gives injectivity at critical width for the allowed branch profiles, together with the ambient rank and restriction rules. The deduction below spells out where each input enters. It applies at precision $`G`$ in the stipulated range, in particular at the strict stage $`T`$.

Pack a list of passing cuts on sections of one width by a balanced binary tree. At a join of two sublists of sizes $`a,b`$, rebase the heights by $`a+b`$. Additivity gives the proportions $`a/(a+b),b/(a+b)`$, and the same calculation applies to the leakage of an operator acting separately on all blocks. The depth is moderate in the error accounting at High. Inducting up the tree gives the corresponding means for lengths and for intersections formed block by block. Different cuts are allowed in this calculation. A matrix mixing these blocks will require a separate argument.

## 53.2 Splitting at the wrong boundary

Repeat a **single** passing cut. Combine the visible lanes and use width-one radix $`2^b`$. Write $`X(w)`$ for the cut on $`w`$ consecutive digits. At integer widths Dense applies. The normalized logarithm of the row-sum norm of a matrix with $`s`$ input coordinates has upper bound
```math
(a'-a)b\log(2)/n+(C+\log s)/n
```
in the notation of the width rule. The error in the permitted range is negligible at High. Tensoring a literal matrix with the identity on old lanes and permuting coordinates does not enlarge its row-sum norm. This proves the action on the repeated cut. The height of a cyclic image is bounded by the height before mapping by the separation inequality applied to a shear. Thus digit height zero gives height zero on $`X(w)`$. Intersect with an arbitrary prefix inside an integer enlargement. Grouping digits gives independence of enlargement. Supermodularity of negative height and nonnegativity of both resulting heights give height zero on this intersection. A vertical action respecting the width rule descends by enlarging both integer widths, applying Dense and intersecting with the target prefix.

The delicate operation is projection onto a number of bits that need not be a whole number of digits. Split a word after $`i`$ bits and write it as $`u+2^iv`$. In twice the width use
```math
2^{wb-i}(u+2^iv)=2^{wb-i}u+2^{wb}v .
```
The first contribution fits in the first $`wb`$ bits. Projection to the second whole block therefore extracts $`v`$. This is an allowed shift followed by a projection. Subtracting the inserted high part extracts $`u`$. Conversely the two prefix insertions preserve the cut. These are identities of maps on the two summands supplied by the radix law. One should not assume an abstract truncation of integers to be additive.

For instance, with $`wb=8`$ and $`i=3`$, multiplying by $`32`$ sends a low word at most seven to at most $`224`$. A high word starts at $`256`$ in the result. Multiplication by $`16`$ instead can leave the first high bit in the low block. The exact shift is what makes the argument a pair of matrix identities.

## 53.3 From splitting to proportionality

Let $`r`$ be the cut length at width one. The split gives monotone, additive length in bit widths. For each moderate denominator $`m`$ subdivide a unit into $`m`$ equal widths up to the bit spacing. The accumulated bit error is negligible. Legal telescoping gives length $`r/m`$ on one part and $`pr/m`$ on $`p`$ parts. Bracket any allowed width $`a`$ by neighboring multiples of $`1/m`$. The discrepancy in length is bounded by $`r/m`$ up to negligible errors. For every standard $`j`$ we may take a moderate $`m`$ large enough that this is below $`G^{-j}`$. Thus the length is $`ar`$ at $`G`$. Approximation only by standard denominators could prove the wrong equivalence relation.

A mixed-radix insertion takes the sum of the smaller cuts into the larger one. The ambient map is injective and the lengths agree by proportionality, so strictness makes this an isomorphism. The same applies after passing to a nested interval.

## 53.4 The complementary injection

On the fine station grid define the cut by the critical image. The padded tests recover the operator entries by projection and inclusion. Evaluation from other widths follows by enlarging to a multiple of the critical width, splitting into digits and using the corresponding tested radix powers. For positive slot length the inverse critical width is moderate. At zero length there is nothing to prove. Binary address projectors isolate a branch by multiplication of its bit tests. A branch action is a sum of these projectors followed by the corresponding vertical maps.

Off this fine grid round endpoints **inward** and thickness down. The errors of order $`1/e_{18}`$ and $`1/n`$ are negligible at the precision in question. Restriction is then an isomorphism by its ambient surjectivity and equality of lengths. Evaluation commutes with restriction and identifies the critical cuts. Chapter 59 will use a different rounding on a much coarser mesh.

For disjoint bands choose fractions $`c_i`$ of the branches. Ambient injectivity restricts to an injection from a cut of length $`r\sum_i c_i\mu_i`$ into the selected target. Repeat for the complement. The source lengths add to the sum of all target lengths, since the projectors split the latter. The following small lemma from [Witness.lean](../../lean/Witness.lean) is the decisive comparison.

```lean
theorem two_injections (x y a b : Rat) (p : x ≤ a) (q : y ≤ b)
    (sum : x+y = a+b) : x = a ∧ y = b := by grind
```

Both injections are onto. For overlapping bands with disjoint selected branches on overlaps, ambient interpolation still gives injectivity. The separate length calculations now give surjectivity. A lesser profile receives its whole cut by restriction. Lift at the lesser critical width, include into the greater width and evaluate there. This proves the required surjection on cuts, which does not follow from preservation alone.

## 53.5 Ranks and the need for lifts

On a record with $`M`$ interchangeable lanes, a mask of $`j`$ lanes has length depending only on $`j`$, by permutations and their inverses. Additivity and the register discrepancy estimate give fraction $`j/M`$. For a general matrix choose pivot columns and pivot rows. The composite from those columns to those rows is an ambient isomorphism, preserves the cuts and has matching cut lengths by the mask formula. It is onto on the cut. Hence every image element in a smaller cut can be lifted in that smaller cut. This last strictness permits subtraction of the two image ranks to obtain the rank on a quotient interval.

**Failure test.** For the identity on a line take source lower cut zero and target lower cut the whole line. Both upper cuts are full. The induced map on quotients is zero, whereas subtracting the lower image rank from the upper image rank gives one. The missing condition is the lift inside the smaller source. The [full synchronization argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L39897-L40137) supplies it, and applies to identical repetitions when exchanging the old and new lane indices. With varying cuts the permitted exchanges reindex the assignment itself.
