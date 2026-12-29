# 45. Two periods determine every branch

## 45.1 The family defined by an upper bound

In each arity let $`\mathcal G_0`$ consist of finite-height cuts $`A`$ with $`|A_S|\le\mu|A|`$ for every slot, including all auxiliary ones. The definition asks for an upper bound on the entire slot. It makes no assertion about each branch. We will get equality on each branch and closure under equations and projection in one argument.

**Simultaneous equality lemma.** For a finite list $`A_1,\ldots,A_l`$ of finite-height cuts, possibly of different arities, suppose on every slot
```math
\sum_i |(A_i)_S|\le \mu\sum_i|A_i|.
```
Then for each $`i`$, each branch $`\sigma`$ and every slot,
```math
|((A_i)_S)_\sigma|=\mu|A_i|/n_K.
```

The strength is in the list formulation. An upper bound on the image of a projection and one on its kernel may initially be available only in sum.

## 45.2 First use of equality, over a period

Take any completely split $`q`$. Fix $`t`$ and a partition of an arbitrary log interval of length $`P=\log q`$ into allowed bands. The sum of the slot lengths is $`tP`$. Sum the assumed bounds over the partition. For each cut and branch Chapter 44 gives a lower bound of $`tP|A_i|/n_K`$ for its total contribution. The sum over the branches and cuts equals the previous upper bound. Every gap is nonnegative, so every gap vanishes. This argument holds for every such partition, including new ones obtained by subdividing just one band.

For a fixed cut, branch and thickness write $`F(x,y)`$ for its branch length on the band with endpoints $`e^x,e^y`$. Suppose $`0<y-x\le0.54`$. Such an interval can be completed to a full period because $`0.54<\log 2\le\log q`$. Compare the partition containing that band with the one subdividing it at $`z`$. All other terms are identical, so
```math
F(x,z)+F(z,y)=F(x,y).
```
By taking common refinements this defines an additive interval function on arbitrary finite intervals. The zero interval gets zero. On a band, length is bounded by arity times the entire slot length, hence $`F(x,y)\le mt(y-x)`$. The same bound holds on larger intervals by subdivision. Moving either endpoint changes $`F`$ by at most $`mt`$ times its displacement, by additivity. Thus the two-variable function is continuous.

## 45.3 Why one period leaves room for error

Put the band at the start of a partition of $`[x,x+P]`$. Keep the middle pieces fixed and use the translated band at the end of a partition of $`[y,y+P]`$. The totals are equal by Section 45.2. Cancelling the common terms yields
```math
F(x,y)=F(x+P,y+P).
```
One period permits a nonconstant density. For example, integrating $`1+\tfrac12\cos(2\pi u/P)`$ on intervals gives a nonnegative additive function with integral $`P`$ over every period, yet its value on a short interval varies with its starting point.

Now take distinct completely split primes $`q_1,q_2`$. If their logarithm ratio were a positive rational $`a/b`$, then $`q_1^b=q_2^a`$, contradicting unique factorization. Integer combinations of their logarithms are dense in the line. To see this, divide the first period into $`M`$ equal pieces and reduce the first $`M+1`$ multiples of the second period modulo the first. Two fall in one piece. Subtracting gives a nonzero combination of absolute value less than the first period divided by $`M`$. Multiples of this small number approximate any real displacement. Continuity now gives invariance under every translation.

It follows that $`F(x,y)=f(y-x)`$ for a continuous additive function on nonnegative lengths. First extend the value at one by integer multiplication and division to positive rationals, then by continuity to all positive reals. Thus $`f(u)=cu`$. The period value fixes $`c=t|A_i|/n_K`$. This proves the simultaneous equality lemma. Notice that no interchange of a supremum and an infinite sum over bands has occurred.

## 45.4 Second use of equality, on a kernel and an image

The endpoints meet the upper bound by critical evaluation. For a vertical operator graph, saturated pairs satisfy the equation at a large enough width by Chapter 36. Their evaluations lie in the corresponding slot graph. That graph has length $`\mu`$ times the input arity, so the register graph belongs to $`\mathcal G_0`$. Equality in the lemma now identifies its realization with the entire slot graph.

Let $`A\in\mathcal G_0`$ and project onto some coordinates, with kernel $`J`$ and image $`I`$. Heights are finite by separation. Insertion of zeros puts $`J_S`$ inside the slot kernel. Section 44.3 identifies the image with $`I_S`$. Consequently
```math
|J_S|+|I_S|\le |A_S|=\mu|A|=\mu(|J|+|I|).
```
Use the equality lemma for the list $`(J,I)`$. Both cuts are in $`\mathcal G_0`$ and the kernel inclusion is equality by length. Saturation already handles independent sums, permutations and shears. Use kernels after a difference to impose equality of variables, and project to eliminate quantified variables. This gives closure and compatibility for every fixed positive primitive formula. In particular the maps preserve meets and joins. On each branch they multiply discrepancy by $`\mu/n_K>0`$ and thus are lattice embeddings.

## 45.5 The reciprocal frequency is forced

Subdivide a band radially. By compatibility of evaluation the realized cut maps into the direct sum of its realizations on the pieces. Length additivity gives surjectivity, also on each branch. In full separation the ambient subdivision specializes to an isomorphism on bars. The reduction of the realized cut is carried into the sum of the reductions by approximation by subbundles, and the lengths again agree. Local power losses may thus be added piece by piece.

For a piece with endpoints $`a_i,b_i`$ and realized length $`l_i`$, the rate is between $`l_i/b_i`$ and $`l_i/a_i`$ by Section 39.2. The length weights are proportional to $`\log(b_i/a_i)`$. For a nonzero realized branch cut, divide by its length and refine. The two bounds are the lower and upper sums for a continuous function in the logarithmic coordinate. They converge to
```math
\frac{1}{\log(b/a)}\int_a^b\frac1x\,\frac{dx}{x}
 =\frac{1/a-1/b}{\log(b/a)}=\frac{\nu}{\mu}.
```
The zero cut has zero rate directly. This proves the power index assertion on the family. See [realization of finite-height cuts](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42614-L42694).

**What remains.** We have the algebraic and numerical assertions on $`\mathcal G_0`$. For histories along that family we still need the kernel identity at every width and membership of the regular optimizing cuts in the family. The first is a statement about how much disappears under evaluation. The second needs to locate what disappeared. Chapters 46 and 47 use the same area bound twice to answer these two questions.
