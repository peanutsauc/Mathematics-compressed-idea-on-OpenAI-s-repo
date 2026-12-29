# 40. Taking a quotient at two optimizing widths

## 40.1 Why the origin of width moves

Fix a folded square and a finite good active history $`\mathcal H`$. Choose optimizing boundaries $`A\le B`$ at delays $`s,s+\delta`$ with $`s,\delta\ge0`$. Require finite height and invariance under the operators we intend to retain, also for the move cuts. Put $`m=|B/A|>0`$. A cut of the bin $`[A,B]`$ is an intermediate $`U`$, considered modulo $`A`$. Its degree is
```math
d(U/A)=d_{\mathcal H}(U)-d_{\mathcal H}(A)+s|U/A|.
```
The translation by $`s`$ makes the left optimizer the new origin. Optimality at the two ends gives
```math
d(U/A)\le0,\qquad d(B/A)-d(U/A)\ge-\delta |B/U|.
```
For tuples, project a competitor to one coordinate and take its kernel. Separation bounds the objective by the sum of objectives in smaller arities. Induction and equality for direct sums show that the repeated endpoints still optimize. Apply the same two comparisons there.

In the quotient a formula on cosets becomes a formula on representatives. Require each variable to belong to the numerator and replace each equality by membership of the difference in the denominator. Quantified variables lift because the quotient map is onto. Invariance makes the operations independent of those lifts. Thus good interval cuts are closed under the retained positive primitive formulas and their slot realizations respect those formulas on every branch.

## 40.2 A quotient of sections and an interval of values

Suppress the repeated history in arity $`j`$. For a good finite-height $`R\le(B/A)^j`$ write $`\widehat R`$ for its preimage. Use
```math
R^{\rm bin}[w]=\widehat R_{\mathcal H}[s+w]/(A_{\mathcal H}[s+w])^j,\qquad
 g_R(w)=|R^{\rm bin}[w]|.
```
For $`w<0`$ use zero. The whole bin in arity one gives its tape. On the slot first make the horizontal modifications of Section 39.4, then take the interval between the two realized endpoints at width $`s+w`$. Use the same shift even at signed widths. Evaluation of sections lands in the realized cut by Section 39.3 and is integral there by Section 39.4.

The preimage has finite original height because the degree shifts and the fixed finite list of lattice changes are bounded. Its profile is convex. The denominator profile is affine from $`s`$ on, and at $`s`$ already accounts for all sections by optimality. Their difference on the shifted half-line therefore starts at zero, is nonnegative and convex, and extends convexly by zero. Subtract the two final lines. This gives
```math
g_R(w)-w|R|\ \downarrow\ d(R).
```
For the whole tape equality holds for $`w\ge\delta`$ by optimality of $`B`$. Thus
```math
(w-\delta)m\le g_{\rm whole}(w)\le wm .
```
The upper bound follows from the increment bound, or from convexity and the limiting slope. A bin need not yet have a tape of length $`wm`$.

**Example.** Give a unit rank two equal masses with delays $`s+1`$ and $`s+3`$, with $`A`$ excluding both and $`B`$ including both. The bin profile is $`\tfrac12(w-1)_++\tfrac12(w-3)_+`$. For $`\mu=2`$ its value at the critical width is only $`1/2`$. At width five its increment over width three is $`2`$. This is why Chapter 41 uses surjectivity at $`\mu+\delta`$ before taking a limit.

## 40.3 A kernel calculation that needs a lift

At $`w\ge\mu`$ take a numerator section evaluating into the realized denominator. The denominator has attained its line by $`s`$, so its evaluation is onto that realization at $`s+w`$. Subtract a denominator section with the same value. The resulting representative has evaluation zero. Two corrected representatives differ by a denominator section in the original kernel. Thus the bin kernel is the quotient of the two kernels. Its length is
```math
|\widehat R_{\mathcal H}[s+w-\mu]|-j|A_{\mathcal H}[s+w-\mu]|=g_R(w-\mu).
```
If $`w<\mu`$, insert the shorter prefix into width $`\mu`$. Prefix inclusion remains injective modulo the denominator. Indeed the numerator already satisfies the history, so membership in the denominator reduces to membership in the saturated $`A^j`$ sections. Apply the division lemma with the unit. Since the kernel at $`\mu`$ has length zero, this proves the formula below $`\mu`$ too.

Repeat with joint digits of depth $`d`$ and $`w\ge d`$. The denominator supplies every required digit by width $`s+d`$. Subtract a lift of those digits and divide by $`z_d`$ using constrained division. The kernel is exactly $`z_d R^{\rm bin}[w-d]`$. Multiplication by $`z_d`$ is injective modulo the denominator, again by saturation. In a radix sum the first $`d`$ digits therefore identify the first input, since the second contributes zero. Injectivity on the second input proves injectivity of the sum.

For a matrix of cost $`c`$ on $`j`$ inputs the graph contains pairs from the whole input tape at width $`w-c`$. The input and graph have equal rank $`jm`$. Taking intercepts gives graph height at most $`(c+\delta)jm`$. This estimate will be summed across bins of unknown sizes. See [sections on an interval](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9754-L9899).

## 40.4 A second history on the quotient

Take additional active moves on good finite-height interval cuts, in fixed arity $`j`$. Append moves on their preimages in the original square. They leave the lattice on $`A^j`$ unchanged because every preimage contains it. To check the induced move on $`B^j`$, write $`L`$ for the induced lattice on the preimage. Then
```math
B^j_v\cap(L+zM)=L+ (B^j_v\cap zM)
```
since $`L\subseteq B^j_v`$. Subtract a term in $`L`$ to prove the difficult inclusion. Dividing by the unchanged lattice of $`A^j`$ gives exactly the intended interval move. A lifted section passes the new test independently of its representative.

Write $`D`$ for the sum of the additional weighted depths. The lower endpoint still optimizes at $`s`$ since its degree is unchanged and no degree increased. The upper endpoint optimizes at $`s+\delta+D`$. To prove this, compare with a smaller cut. The new loss on the intervening quotient is at most $`D`$ times its length, paid by the increased coefficient. For a larger cut every move is pure translation above $`B^j`$, so that loss is exact. For an incomparable competitor apply supermodularity to it and $`B^j`$, using the two comparable inequalities for their meet and join.

For $`0\le w<\delta+D`$ the greatest optimizer at $`s+w`$ lies between the endpoints, including the left endpoint case by greatestness. Its sections exhaust all available sections there. Subtract the denominator line from the maximal value. For $`w\ge\delta+D`$ the upper endpoint is greatest within the interval and both endpoint profiles are affine. In either case the constrained bin length is exactly
```math
\max_{R\le(B/A)^j}\big(d_{\rm further}(R)+w|R|\big).
```
The greatest maximizing interval cut is good. Comparing with zero and using $`d_{\rm further}\le d`$ bounds its original bin height by $`w`$ times its rank. Its realization contains the evaluation image, and the kernel subtraction in Section 40.3 still works for this longer history. This proves the [further history lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9900-L9967). The formula is exact for each bin, including those whose total rank tends to zero.
