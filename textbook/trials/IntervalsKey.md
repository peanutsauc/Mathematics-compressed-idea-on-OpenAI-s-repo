# One interval for every test, worked key

Mark the first attempt before revising it. Each solution has four two-mark steps. Give one mark for a correct direction missing its justification. A numerical answer without a proof earns only the computational part. The problems are in [Intervals.md](Intervals.md).

## 1. A game with three columns (8 marks)

**Game.** If row one has mass $`x`$, the costs are $`10(1-x),15x,3`$. The first two intersect at $`x=2/5`$ and have common value six. The third cost is smaller.

**Dual certificate.** Columns with weights $`(3/5,2/5,0)`$ charge six to either row. Hence every row mixture has worst cost at least six.

**Units.** Divide the desired final probabilities by the retained lengths, giving $`c=(8,6/5)`$. The weighted original volume is $`8+12/5=52/5`$. Thus the original probabilities are $`(10/13,3/13)`$ and $`f=5/52`$.

**Wrong order.** If the original probabilities were $`(2/5,3/5)`$ the retained amounts would be $`(1/50,3/20)`$, since the second retained fraction is $`1/4`$. The resulting mixture is $`(2/17,15/17)`$. The first cost is $`150/17`$, the second $`30/17`$ and the third three.

## 2. A quantifier that cannot be dropped (8 marks)

**Budget.** The log count of the concatenation is at most $`d^{.00031}+d^{.00048}\le d^{.00052}`$ for infinite $`d`$. An empty list requires no logarithm.

**Reduct.** Choose a single realizing point for the concatenation. A proposed answer at each valid position must equal evaluation at this fixed point. That assertion for the entire internal list uses only the reduct language and the point as parameter. In particular the ultraproduct truth rule applies to it.

**New index.** If the good internal sets for a finite prefix do not admit a finite cover, an external ultrafilter can contain their complements. The selected index is the germ of the identity map, which need not be constant. The individual theorem must apply there with compatible Weak answers. An assertion restricted to constant germs cannot be substituted.

**Final choice.** Patch each finite cover by taking the first covering set. The resulting function may change with the prefix. Countable saturation in the language with the answer predicate, including a requirement of agreement on all proposed entries, gives one function meeting every prefix.

## 3. Recovering a correlation (8 marks)

**Direction.** Output lane $`h`$ reads $`V_{\sigma^{-1}h}`$, giving $`(A,B,A)`$. Two lines match. The intersection fraction is $`(1/2+1/2+0)/3=1/3`$.

**Cells.** Each marginal at one is $`1/2`$. Thus $`p_{11}=p_{00}=1/3`$ and $`p_{01}=p_{10}=1/6`$. The squared distance is the off-diagonal probability $`1/3`$, so the distance is $`1/\sqrt3`$.

**Reversal.** The reverse gate gives $`(A,A,B)`$ with one match. Then $`p_{11}=p_{00}=1/6`$ and the other two masses are each $`1/3`$. The distance is $`\sqrt{2/3}`$.

**Identifiability.** Both experiments have the same two Bernoulli marginals. They demand different answers. The missing datum is the mixed difference of normalized intersections, or equivalently here the common upper-tail mass.

## 4. A quotient with a good underlying object (8 marks)

**Counterexample.** In a semisimple category of pairs of finite-dimensional spaces, give the first simple object length $`1/n`$ and degree $`-n`$, the second length one and degree $`n`$, extending additively. Projection of their sum to the second has total degree zero, kernel length $`1/n`$ and quotient degree $`n`$. This refutes the inference from length and additivity alone.

**Exact identification.** A surjection whose kernel is killed becomes an isomorphism on underlying objects. Transport the enclosing label along that isomorphism. There is no general assertion identifying its degree with that of an independently chosen quotient label.

**Degree.** For $`X\subset A`$, the slope bound gives $`\deg X\le\deg A+M|A/X|`$. The relaxation comparison keeps the difference of the modified whole degree and the second modified cut degree bounded above by the standard part of its previous value in the limited case.

**Endpoint.** Enlarge the internal target width by the positive part of its deficit. Its standard part is unchanged. The inverse prefix is integral between neutral sections, or the inverse pole is infinitesimal for affine slot degrees. Compose with the inverse and compare two choices in a common enlargement.

## 5. A diagonal operation that must be common (8 marks)

**Common operation.** Multiply row $`i`$ by $`v^{-i}`$, giving $`x_\sigma/v=1+\eta_\sigma`$ with $`\eta_\sigma\in(\beta_\sigma)`$. Apply the inverse Pascal matrix on the entire output. Both operations have inverses over the common module, so the image of the common lattice is preserved.

**Formula.** For $`h\ge j`$ the transformed coefficient is
```math
\sum_{i=j}^h(-1)^{h-i}\binom hi\binom ij (1+\eta_\sigma)^i
 =\binom hj(1+\eta_\sigma)^j\eta_\sigma^{h-j}.
```
Factor $`\binom hj`$ and expand the remaining binomial. For $`h<j`$ the sum is empty.

**Orders.** An input of order $`l'_j`$ contributes order at least $`l'_j+h-j`$. Survival forces the cap to be inactive, so $`h<j+k-l_j-q\le J`$. Thus all additional blocks vanish.

**Filtration.** A common-module automorphism may move a filtration cut. For example exchanging the two basis vectors moves the first coordinate line. One has to descend a numerical inequality by the excess comparison unless preservation of the filtration is proved.

## 6. Compare two windows (8 marks)

**Excess.** In the old coordinates the intersection kernel solves $`p^2x=0`$ modulo $`p^h`$, so its length is $`\min(2,h)`$. In the new basis the equation uses $`p^5`$, giving $`\min(5,h)`$. The actual intersection is zero. The two pairs of old and new excesses are $`(1,1)`$ and $`(2,4)`$.

**Defect.** The first coordinate fixes the lattice on $`U`$, so its gain is zero. The projection of $`U`$ as a rational subspace fills the quotient by $`Y`$, which gains three. Thus $`D(U)=-3`$.

**Bar choice.** Compare the new excess at length four to the old at one. Their difference is $`4-1=3=-D(U)`$. Comparing both at one would give zero.

**Cancellation.** Start with the reverse comparison for the simultaneous image, choosing a separated bar. Start the forward comparison for the input with that very bar. A filtered separated automorphism identifies the padded input and output excesses there. The canonical input excess is zero by restriction kernels. The canonical output excess has the favorable sign.

## 7. Two optimal corrections (8 marks)

**Uniform lower bound.** The jump from the second to third entry has size four. At most one unit can remain, so the two absolute changes add to at least three. The maximum change is at least two by integrality.

**Total lower bound.** In addition the first and fourth entries differ by four across only three steps. They require at least one further unit. These endpoint pairs are disjoint. The total is at least four.

**Attainment.** The path $`(1,2,3,4,4,4)`$ is admissible, with absolute changes $`(1,2,1,0,0,0)`$. It attains both lower bounds. There need not be such a common optimizer for arbitrary tables.

**Recurrence.** Set $`F_0(z)=|l_0-z|`$. Then $`F_{j+1}(z)=|l_{j+1}-z|+\min(F_j(z),F_j((z-1)_+))`$ by the two allowed predecessors. The constraint $`j+4-x_j\le6`$ is tightest at the last index since the left side is nondecreasing. Check $`3\le z\le4`$ at that endpoint.

## 8. The disappearing fraction (8 marks)

**Choice.** Use $`q=\lceil kf/W\rceil=W^2`$. There are at most $`1+W^3`$ levels. The amplified error is $`1/W`$.

**Failure.** With $`q=\lceil k/W\rceil=W^4`$ the quotient $`q/(kf)=W`$ diverges. Fewer blocks by itself is a poor criterion.

**Cost.** The full estimate followed by the filtration comparison costs at most $`q/(kf)`$ in normalized units. The return to the original cut costs at most $`1/20+q/k`$ by the two gains and the common smaller cut. Hence the total is bounded by $`1/20+W^{-3}+W^{-1}`$, with limiting upper bound $`1/20`$.

**Scale.** In the general argument $`1/k`$ is negligible at $`W`$ because $`k=nt`$ and $`t`$ has positive finite standard part. Consequently $`1/(kf)`$ is infinitesimal for every allowed moderate reciprocal of $`f`$. The finite polynomial example ensures it only for the stated choice of $`f`$.

## 9. A rank jump depending on the characteristic (8 marks)

**Input.** The three differences fill $`R^3`$ of dimension six. The same is true of the first block of outputs since the first-branch triangular map is invertible.

**Transformed extra rows.** Apply the inverse Pascal operation on all rows of each branch. With $`y^2=0`$ a surviving extra row can only be $`h=3`$ from $`j=2`$, and it contributes $`-3y b_2`$ to the difference, where $`b_2`$ is the last second-branch input.

**Independence.** Fix arbitrary second-branch inputs. The invertible first-branch block solves for all first-branch inputs giving any desired first three differences. Thus the extra direction contributes one dimension whenever $`3`$ is nonzero in the residue field.

**Conclusion.** The simultaneous gains are six for $`p=3`$ and seven for $`p=5`$. The last edge inequality fails in both. It suffices uniformly but need not be necessary at an individual residue characteristic.

## 10. Rebuild the degree estimate (8 marks)

**Quotient.** At thickness $`s\le t`$ the upper bound at the original critical width is at most $`Cs\nu_s\log(2/\rho)+\mu\nu_s`$, where $`\nu_s=(s/t)\nu`$. Add the restriction pole. The weighted sum of block bounds costs $`O(t\nu\log(2/\rho))`$ because the coordinate fractions sum to at most one.

**Width.** The first-block row norm is at most $`(2e)^i`$, so the forward width increment $`2J/n`$ suffices in full separation. Return to the original width at price at most $`(2J/n)\nu=2(J/k)t\nu`$. Higher blocks occur only in the graph condition.

**Gain.** The simultaneous image is a graph over the first output. The separated degree difference must therefore be corrected by the output gain minus the input gain. The place weights sum to one above each prime. The local estimate gives at most $`2\alpha t(\mu/a)R_K`$, and $`(\mu/a)/\nu=\rho/(1-e^{-\rho})\le1+\rho`$.

**Conclusion.** Adding the costs gives $`O((\log(2/\rho)+J/k+\alpha R_K)t\nu)`$. Nonnegative critical quotient degrees and inclusion of the constrained lattice in the canonical lattice give the lower bound zero. Examples of separate outstanding duties are deriving the primitive absolute station constant and identifying the integral determinant line with the analytic leading term. The present calculation supplies neither of those duties.
