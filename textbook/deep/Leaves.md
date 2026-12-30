# 58. Moving arrays of flags through the square

## 58.1 A letter and its preimage

Write $`B_i\subset A_i`$ for the selected endpoints. A **letter** is a legal family $`X_i\subset A_i/B_i`$ whose preimage in $`A_i`$ passes the synchronization tests. Define
```math
\ell(X)=\sum_i(\pi_i/L_i)\ell_i(X_i).
```
A **leaf** $`U`$ assigns a letter $`U_h`$ to each external lane $`1\le h\le N`$, legally in the two indices. Put $`\bar\ell(U)=N^{-1}\sum_h\ell(U_h)`$. The distinction between a cut in a quotient and its preimage is operational. The matrix tests are available on the original registers. Applying them to an abstract quotient without first lifting would require a new arithmetic theorem.

**Transport theorem.** Such a leaf gives section cuts of length $`w\bar\ell(U)`$ at width $`w`$ and degree zero, and slot cuts with fraction $`\bar\ell(U)`$ even on branch projections. A permutation $`\sigma`$ acts by $`U_h\mapsto U_{\sigma^{-1}h}`$ in output coordinates. For a second leaf $`V`$, the fraction occupied by the intersection with its permuted cut is
```math
\frac1N\sum_h\sum_i\frac{\pi_i}{L_i}
   \ell_i\left(U_{h,i}\cap V_{\sigma^{-1}h,i}\right).
```
Matrices on an additional spectator index preserve the cuts under the stipulated width rules if the assignment is constant on that index. These are the [three assertions for leaves](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41146-L41294).

## 58.2 Proving the formula

In component $`i`$ pack the preimages of $`U_{h,i}`$ between the repeated $`B_i,A_i`$ at $`T`$, multiplying the volume unit by $`N`$. The variable assignment part of Chapter 53 applies to operations acting within each copy. The prefix and radix construction determines the section cut there, and critical evaluation determines the slot cut. Regrouping the external and original lanes keeps these actions, with the assigned letter attached to the external index. The section preimage has length
```math
w\left(\ell_i(B_i)+N^{-1}\sum_h\ell_i(U_{h,i})\right).
```
Subtract the lower endpoint length and use $`c_i=\pi_i/L_i`$. The factors $`V_*`$ and $`f`$ cancel, leaving the claimed length. Both preimage and lower endpoint have height zero, hence the interval degree is zero. For slot projections substitute the projected mass for $`w`$.

To justify meets and joins, two passing cuts are invariant under every generator at $`T`$, so their meet and join are invariant. Height submodularity bounds the sum of their heights by zero and both heights are nonnegative. For the extension, repetition and intersection with a prefix preserve meets. For joins we initially know only inclusion of the join of the extensions into the extension of the join. The dimension formula on the source and target and the length formula for the two cuts and their meet imply equality of lengths, hence equality. This avoids assuming that the whole lattice is distributive. In a plane, intersecting a third line with the sum of two different lines can give more than the sum of the two intersections.

Critical evaluation is an isomorphism at the required width and carries these equalities to slots. Packing preserves the operations and commutes with reindexing. Finally the subobject correspondence descends both operations between fixed endpoints. Apply the length formula to the meet of the first leaf with the reindexed second leaf. This proves the displayed intersection formula at $`T`$, and the same legal comparisons survive restriction to $`S`$.

## 58.3 An orientation test

In a single component let $`P`$ be the whole letter and $`0`$ the zero letter. Use three lanes and set
```math
U=(P,0,0),\qquad V=(0,0,P),\qquad \sigma=(1\ 2\ 3).
```
Lane three moves to lane one, so the required fraction is $`1/3`$. Using $`\sigma h`$ in place of $`\sigma^{-1}h`$ would put the third input at output two and report zero. The uniform marginals of the two leaves give no evidence that this mistake has occurred. Testing only transpositions would miss it too, since they equal their inverses.

**Reconstruction task.** Replace $`P`$ in the second leaf by a letter having fractions $`1/2`$ and $`1/4`$ in two components with probabilities $`1/3,2/3`$. Keep the first letter full. The intersection fraction becomes $`(1/6+1/6)/3=1/9`$. Explain why using the original tape volumes here could change the answer even though the permutation does not change any volume.

## 58.4 When a matrix may mix lanes

Write $`h=(\omega,j)`$, where $`j`$ labels spectators and the letter depends on $`\omega`$ only. First pack the spectators at fixed $`\omega`$. This is identical repetition. Chapter 53 allows a matrix on the spectators repeated identically in the old lanes. Expansion in the fixed integral basis changes the normalized log row cost by $`O_K(1/n)`$ by the comparison over embeddings. This is negligible at $`T`$. Remove the excess width by the inverse prefix of Section 54.3. Repetition as diagonal blocks over $`\omega`$ does not increase the maximum row cost.

There is still a question of legality after repacking. At each binary join the graph of the diagonal block action satisfies the splitting equations for the two children, by the matrix identities for sections and the operator identities for slots. The common presentations give these equations jointly even for intermediate stacks. Uniqueness identifies this graph with the packed graph. Exactness now gives preservation of the cut. This argument only needs a tree of logarithmic depth and avoids a single unrebased sum of every distinct letter.

The hypothesis on spectators is essential. On two one-dimensional lanes with assigned cut $`P\oplus0`$, the shear $`(x,y)\mapsto(x,x+y)`$ takes $`(1,0)`$ outside the cut. On $`P\oplus P`$ it preserves the cut. A permutation acting on varying assignments may change the assignment. A spectator matrix is used to preserve the same assignment. This difference separates two distinct uses of the transport theorem.

## 58.5 A two-component calculation with unequal lengths

Here is a test that requires simultaneously using packing, intersection and normalization. In both components take a plane, give its whole interval the letter $`P`$, and denote three distinct lines by $`A,B,C`$. Use component lengths $`L_1=1/8,L_2=1/2`$ and final probabilities $`1/3,2/3`$. Each line has half its component length. In three external lanes set
```math
\begin{aligned}
 U_1&=(A,B,C),& V_1&=(A,B,C),\\
 U_2&=(P,0,A),& V_2&=(0,A,P).
 \end{aligned}
```
The subscripts here label components. Apply $`(1\ 2\ 3)`$ to the second leaf. The two output triples of that leaf are $`(C,A,B)`$ and $`(P,0,A)`$. In the first component every meet is zero. In the second the whole output coincides with the first leaf, with average length $`(1/2+0+1/4)/3=1/4`$ in the original unit. Both input leaves have fraction one half in each component.

The pre-normalization coefficients are $`8/3`$ and $`4/3`$. Thus the mixed meet has length $`(8/3)0+(4/3)(1/4)=1/3`$ on the unit interval. For binary scores the two off-diagonal cells together have mass
```math
\tfrac12+\tfrac12-2\cdot\tfrac13=\tfrac13 .
```
This is the squared flag distance. If we had averaged the two raw intersection lengths with the post-slice probabilities, the resulting meet would have been $`1/6`$. If we had multiplied the normalized marginals it would have been $`1/4`$. Neither computation uses the actual transported intersections in the right units.

**A useful invariant.** Replace $`L_1,L_2`$ by arbitrary positive lengths with permitted reciprocals, and scale each line length in its own component. Every normalized cell must remain unchanged. This test can reveal a missing $`L_i`$ even when a specially chosen example has all lengths equal. It also explains why the lengths of the original intervals must be retained until after combining the packed preimages.
