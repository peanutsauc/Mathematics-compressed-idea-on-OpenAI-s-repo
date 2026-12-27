# 1. What a tensor remembers

## 1.1 Three operations that look alike

Work over a field $`k`$. Let $`I`$ be a finite set with at least two elements. At each $`i`$ fix a finite-dimensional space $`V_i`$. A tensor $`T`$ is a vector of $`\bigotimes_{i\in I} V_i`$. The decoration by $`I`$ specifies who may act jointly. If two legs have the same site, their tensor product is a single local space. An absent leg contributes a copy of $`k`$ with distinguished vector $`1`$.

**Definition 1.1 (restriction).** Write $`X\preceq Y`$ if linear maps on the local spaces of $`Y`$, one at each site, carry $`Y`$ to $`X`$ under their tensor product. The maps may have kernels and may change dimensions. The relation is reflexive and transitive. Identify mutually restricting tensors when forming the ordered set of classes.

We will use three operations. Products $`XY`$ group together the two local factors at each site. Ordinary addition $`X+Y`$ requires common ambient spaces. A direct sum $`X\oplus_I Y`$ first puts each pair of local factors in distinct summands and then adds the embedded tensors. This distinguishes the two choices even at a site where both old spaces were one-dimensional.

**Lemma 1.2.** In common ambient spaces, $`X+Y\preceq X\oplus_I Y`$. Products and direct sums preserve restriction in each variable. Up to mutual restriction the two operations give a commutative semiring.

**Proof.** At site $`i`$ fold $`V_i\oplus V_i`$ onto $`V_i`$ by $`(x,y)\mapsto x+y`$. Expand the tensor product of these folds on each of the two embedded tensors separately. Each survives once. For compatibility, take tensor products or block sums of the local witness maps. Associativity and symmetry follow from the corresponding vector-space isomorphisms. The distributive isomorphism
```math
(U_i\oplus V_i)\otimes W_i\simeq
(U_i\otimes W_i)\oplus(V_i\otimes W_i)
```
at every site identifies the two distributive expressions on pure tensors and hence everywhere. Zero tensors are equivalent by zero maps. A zero block can be added and projected away. The product unit has every space $`k`$ and entry $`1`$.

**Test.** With $`Y=-X\ne0`$ the ordinary sum vanishes. Projecting onto the first block of the direct sum still gives $`X`$. Even in characteristic two the distinction survives.

## 1.2 The universal source of rank

For nonempty $`J\subseteq I`$ let $`D_J(d)`$ have $`k^d`$ at the sites of $`J`$ and let its tensor be $`\sum_{j=1}^d\bigotimes_{i\in J}e_j`$, with trivial factors elsewhere. Write $`D(d)=D_I(d)`$. The copies of one index agree. Independent indices range over a Cartesian product.

**Theorem 1.3 (operational meaning of rank).** The tensor rank $`R(T)`$, defined as the shortest length of a sum of pure tensors, is the least $`d`$ such that $`T\preceq D(d)`$. For nonzero $`T`$, one has $`D(1)\preceq T`$. Also
```math
D(a)D(b)\simeq D(ab),\quad D(a)\oplus_I D(b)\simeq D(a+b),
\quad D(d)T\simeq\bigoplus_{j=1}^{d}T .
```

**Proof.** In a decomposition $`T=\sum_{j=1}^d\bigotimes_i v_{ij}`$, send $`e_j`$ to $`v_{ij}`$ at site $`i`$. Conversely, read these vectors off the columns of any restricting maps. To obtain the unit from $`T`$, take one nonzero coefficient in product bases, apply the corresponding dual coordinate at every site and divide one of the maps by that coefficient. In the first displayed isomorphism relabel the pair $`(j,l)`$ by a single new label. In the second concatenate basis lists. For the third use $`k^d\otimes V_i\simeq\bigoplus_j V_i`$. Only the blocks whose labels all agree occur.

**Why the field matters.** Dividing a coordinate map by a nonzero coefficient need not be allowed over a valuation ring. For example $`p`$ cannot be sent to $`1`$ by multiplication by a $`p`$-integral scalar. This is the first precise point where the proof changes in arithmetic geometry.

**Definition 1.4 (cut).** Given $`I=A\sqcup B`$ with both parts nonempty, put $`V_A=\bigotimes_{i\in A}V_i`$. Contracting $`T`$ with a functional on $`V_A`$ gives a map $`V_A^*\to V_B`$. Its rank $`r_A(T)`$ is independent of bases. Under a restriction it is precomposed with a dual map and postcomposed with a linear map. Neither can increase the dimension of its image.

## 1.3 A complete computation for networks of labels

**Theorem 1.5.** Let $`Y=\prod_{\nu=1}^m D_{J_\nu}(d_\nu)`$ with all $`d_\nu>0`$. For every cut,
```math
r_A(Y)=\prod_{\nu:\,A\cap J_\nu\ne\varnothing,\ B\cap J_\nu\ne\varnothing}d_\nu .
```
Moreover, after removing zero rows and columns and permuting the rest, the matrix consists of $`u`$ by $`v`$ blocks, each the identity of this rank. Here $`u`$ and $`v`$ are the products of label sizes internal to the respective sides.

**Proof.** A row fixes a value for every copy of every index on $`A`$. If two copies on that side disagree, the row is zero. Otherwise the row is indexed by an internal tuple $`\alpha`$ and a crossing tuple $`\gamma`$. A surviving column has data $`(\beta,\gamma')`$. For this pair exactly one global assignment contributes if $`\gamma=\gamma'`$ and none otherwise. Thus the entry is $`\delta_{\gamma,\gamma'}`$. The row span has dimension at most the number $`r`$ of crossing tuples, since rows with the same crossing tuple are equal. One block gives the opposite inequality. This proof works in every characteristic, including when the field characteristic divides $`uv`$.

**Example.** Take labels of sizes $`2,3,5,7`$ on $`AB,BC,CD,AD`$. Across $`AB\mid CD`$ the crossing labels have sizes $`3`$ and $`7`$, so there are $`2\cdot5`$ copies of $`I_{21}`$. The surviving matrix is $`42`$ by $`105`$. Its squared Frobenius norm over the reals is $`210`$. Substituting the number of nonzero entries for the rank would overcharge the cut by a factor of ten.

**Corollary 1.6.** For any tensors, $`r_A(XY)=r_A(X)r_A(Y)`$ and $`r_A(X\oplus_I Y)=r_A(X)+r_A(Y)`$. Indeed the first flattening is a Kronecker product. Reduce each matrix to a rectangular identity by invertible row and column operations. The product then has the product rank. In the second flattening both sides have a block label and the mixed blocks vanish. Hence $`r_A(D(d))=d`$ and $`r_A(T)\le R(T)`$.

## 1.4 Stabilizing the comparison

A **spectral point** is a map $`\varphi`$ from the semiring to the nonnegative reals preserving zero, one, sums, products and order. Each cut rank is one. Hence $`1\le\varphi(T)\le R(T)`$ for $`T\ne0`$, by Theorem 1.3. Unmarked logarithms in Chapter 1 are base two. Chapter 2 specifies the base where it changes.

**Proposition 1.7.** The space of all spectral points is compact in the topology of pointwise convergence.

**Proof.** It suffices to take coordinate spaces $`k^{n_i}`$, so the tensor classes form a set. Start with the compact product $`\prod_T[0,R(T)]`$, using the product compactness theorem. Each defining equation involves finitely many evaluations and is closed by continuity. Each monotonicity condition is a closed half-space condition on two evaluations. Intersect all these closed sets. The cut ranks witness nonemptiness.

**Theorem 1.8.** For $`T\ne0`$ the asymptotic rank
```math
\widetilde R(T)=\lim_{n\to\infty} R(T^n)^{1/n}
```
exists and is at least $`\max_\varphi\varphi(T)`$.

**Proof.** Multiply decompositions to obtain $`R(XY)\le R(X)R(Y)`$. Write $`a_n=\log R(T^n)`$, including $`a_0=0`$. For fixed $`m`$, write $`n=km+j`$, $`0\le j<m`$. Then $`a_n\le ka_m+\max_{j<m}a_j`$. Divide by $`n`$ and take a limsup to get at most $`a_m/m`$. Taking the infimum over $`m`$ bounds the limsup by the infimum of all terms, hence also by the liminf. Every $`\varphi(T)^n=\varphi(T^n)`$ is at most $`R(T^n)`$. Compactness attains the maximum.

**Spectral comparison input.** In the tensor setting of the arithmetic tensor manuscript, strict inequality $`\varphi(X)<\varphi(Y)`$ at every point for nonzero $`X,Y`$ gives an integer $`C`$ independent of $`n`$ with $`X^n\preceq D(C)Y^n`$ for all $`n\ge1`$. This separation theorem belongs to asymptotic spectrum theory. Compactness above alone does not prove it. The next deduction makes the cost of importing it precise.

## 1.5 From strict separation to the exact exponent

**Theorem 1.9 (conditional on comparison).** The lower bound in Theorem 1.8 is an equality. More generally, for $`X,Y\ne0`$,
```math
\varphi(X)\le\varphi(Y)\ \text{for all }\varphi
\quad\Longleftrightarrow\quad
X^n\preceq D(c_n)Y^n\ \text{with }\log c_n=o(n)
```
for a sequence of positive integers $`c_n`$.

**Proof.** Let $`M=\max_\varphi\varphi(T)`$. For any integer $`k\ge1`$, take $`b_k=\lfloor M^k\rfloor+1`$. The strict comparison of $`T^k`$ with $`D(b_k)`$ gives $`R(T^{kn})\le C_k b_k^n`$. Take $`kn`$-th roots and first send $`n`$ to infinity. The constant $`C_k`$ may grow rapidly with $`k`$. Taking $`k`$ to infinity afterwards gives $`\widetilde R(T)\le M`$ because $`M^k<b_k\le 2M^k`$.

For the general assertion let $`c_n`$ be the least overhead that works. Such an overhead exists because $`Y^n`$ supplies the unit and $`D(R(X^n))`$ supplies $`X^n`$. Products give $`c_{m+n}\le c_m c_n`$. For each fixed $`k`$, apply strict comparison to $`X^k`$ and $`D(2)Y^k`$. This gives $`c_{kn}\le C_k2^n`$. The division argument of Theorem 1.8 now gives
```math
0\le\lim_{n\to\infty}\frac{\log c_n}{n}\le\frac{1}{k}
```
for every $`k`$, exactly the required conclusion. Conversely evaluate the proposed restrictions at each spectral point and take $`n`$-th roots. Positivity on nonzero tensors allows division.

**A useful distinction.** If all cut inequalities hold, the condition has been checked on a particular set of points. Separation needs every point. To use the theorem with cuts alone one needs a further result identifying the relevant extremizers. The computation of a product of shared indices provides no such result for arbitrary tensors.

## 1.6 How distance arises from moving a leg

Fix a spectral point and $`a>0`$. Put $`H(T)=a\log\varphi(T)`$ for nonzero $`T`$, and $`\delta(J)=H(D_J(2))`$. Write $`d(i,j)=\delta(\{i,j\})`$, including $`d(i,i)=0`$ since a vector at a single site is equivalent to the unit when nonzero.

**Lemma 1.10.** For every integer $`q\ge1`$, $`H(D_J(q))=\delta(J)\log q`$.

**Proof.** Dropping labels gives monotonicity in $`q`$. The product law for the same $`J`$ follows by relabeling pairs, so $`f(q)=H(D_J(q))`$ satisfies $`f(q^n)=nf(q)`$. Put $`m=\lfloor n\log q\rfloor`$. Comparison with $`2^m`$ and $`2^{m+1}`$ traps $`nf(q)`$ between $`m\delta(J)`$ and $`(m+1)\delta(J)`$. Divide by $`n`$ and pass to the limit. The proof also covers $`\delta(J)=0`$.

**Theorem 1.11.** The function $`d`$ is a pseudometric. If $`\mathcal T`$ is a tree on $`J`$ then
```math
\max_{i,j\in J} d(i,j)\le\delta(J)\le\sum_{ij\in\mathcal T}d(i,j).
```

**Proof.** To retain only a pair from one shared label, send every basis vector at the discarded sites to $`1`$. For the other inequality, put a binary wire on each tree edge. At each vertex send a tuple of incident labels to the common output label if all agree, and to zero otherwise. Connectedness leaves precisely two global assignments. The output is $`D_J(2)`$. A singleton requires no wires. The tree on three vertices with the desired intermediate point now gives the triangle inequality after the pair projection. Nonnegativity and symmetry were built into the definition.

**Transport bound.** To move a $`q`$-dimensional leg from $`i`$ to $`j`$, tensor with $`D_{\{i,j\}}(q)`$ and at $`i`$ contract the old leg with the new one by $`e_l\otimes e_m\mapsto\delta_{lm}`$. The remaining leg at $`j`$ has exactly the old coefficients. Moving back gives the reverse estimate. Repeating one leg at a time yields
```math
|H(T;x)-H(T;y)|\le \sum_l d(x_l,y_l)\log q_l .
```
At zero distance both moves are free in this measurement.

## 1.7 From a continuum of cuts to one number

Put a finite placement in the plane. Draw a standard Gaussian vector $`G`$, project each point onto $`G`$ and cut at level $`t`$. Discard levels outside the projected span. Give the pair $`(G,t)`$ the product of Gaussian probability and Lebesgue measure, multiplied by $`\sqrt{2\pi}/2`$. The resulting mass of cuts separating a subset $`J`$ is
```math
W(J)=\frac{\sqrt{2\pi}}{2}\mathbb E(\max_J G\cdot x-\min_J G\cdot x)
=\sqrt{2\pi}\mathbb E\max_J G\cdot x .
```
The second equality uses the symmetry of $`G`$. For a pair $`x,y`$, the range is distributed as $`\|x-y\||N(0,1)|`$. Integration of the normal density gives $`\mathbb E|N(0,1)|=\sqrt{2/\pi}`$, so the mass is exactly the distance.

**Proposition 1.12.** For a planar polygon with vertex set $`J`$, $`W(J)`$ is half the perimeter of the convex hull. For any product of shared labels $`Y`$, the integrated cut cost is
```math
K(Y)=\int\log r_C(Y)\,d\mu(C)=\sum_\nu W(J_\nu)\log d_\nu .
```

**Proof.** Traverse the convex hull once. For every direction except a null set, the projected coordinate increases from its minimum to its maximum along one boundary chain and decreases back along the other. To justify monotonicity, an intermediate perpendicular line meets the boundary of a convex polygon at exactly two points for generic levels. A reversal on either chain would force more intersections. The total variation therefore equals twice the range. Its expectation is also the sum over edges of $`\sqrt{2/\pi}`$ times edge length. Apply the normalization above. Degenerate segments count twice. The second identity follows by taking the logarithm of Theorem 1.5 and integrating the finite sum of indicators.

There are finitely many distinct partitions even though the thresholds form a continuum. Group equal cuts and write their masses as $`w_C>0`$ with total $`W=W(I)`$. This observation will let us prove an exact formula for the information lost by averaging.

## 1.8 The obstruction to adding blocks

Suppose $`W>0`$ and $`T_1,\ldots,T_m`$ are nonzero. Put $`\alpha_C=w_C/W`$ and $`r_{Cj}=r_C(T_j)`$. Define $`p_{Cj}=r_{Cj}/\sum_l r_{Cl}`$. For a probability vector $`q`$ write
```math
D(q\Vert p)=\sum_{j:q_j>0} q_j\log(q_j/p_j).
```
For positive $`p`$, this divergence is nonnegative, with equality exactly when $`p=q`$. Indeed $`\ln t\le t-1`$ applied to $`p_j/q_j`$ gives the bound after summing on the support of $`q`$. Missing mass on that support makes it strict.

**Theorem 1.13 (exact defect).** Put $`g_j=\prod_C r_{Cj}^{\alpha_C}`$ and $`q_j=g_j/\sum_l g_l`$. Then
```math
K(\bigoplus_I T_j)-W\log\sum_j 2^{K(T_j)/W}
=W\sum_C\alpha_C D(q\Vert p_C).
```
Equality of the two costs occurs precisely when all positive-mass cuts induce the same normalized block weights.

**Proof.** By Corollary 1.6, the cost of the direct sum is $`W\sum_C\alpha_C\log\sum_j r_{Cj}`$. The second cost is $`W\log\sum_j g_j`$. In the weighted divergence the terms containing $`\log q_j`$ and $`-\sum_C\alpha_C\log r_{Cj}`$ combine to $`-\log\sum_l g_l`$ for each $`j`$. The normalization terms give the first cost divided by $`W`$. Equality requires every $`p_C=q`$. Conversely if $`p_C=p`$ for all cuts, the $`g_j`$ are a common multiple of $`p_j`$, so $`q=p`$.

**Stronger conclusion.** Replace $`q`$ on the right by any probability vector $`s`$. The same expansion increases the expression by $`W D(s\Vert q)`$. Thus the defect is the least average divergence to the cut-specific distributions among all shared block distributions. This variational description is a deduction in this text. It explains the order of the optimization and the average.

## 1.9 The defect can grow without bound

Put $`A,B,C`$ at $`0,1,2`$ on a line. Only the two adjacent gaps give nontrivial cuts, each of mass one. Take $`X=D_{AB}(d)`$ and $`Y=D_{BC}(d)`$. The rank rows are $`(d,1)`$ and $`(1,d)`$, so $`K(X)=K(Y)=\log d`$. Theorem 1.13 gives
```math
K(X\oplus_I Y)-2\log(2\sqrt d)
=\log\frac{(d+1)^2}{4d}.
```
At $`d=4`$ the two costs are $`\log25`$ and $`\log16`$. As $`d`$ grows, the gap tends to infinity. The right side is twice the mean divergence of the fair distribution from the two opposing distributions. Each cut favors a different summand.

**Why this matters.** If one functional is $`H=W\log\varphi`$ on these sites, additivity of $`\varphi`$ forces exactly the second expression for sums whenever $`H`$ agrees with $`K`$ on the inputs. No bounded additive correction to the cut integral can restore that law uniformly on these examples. Indeed changing each input by at most $`B`$ changes $`W\log\sum_j2^{H_j/W}`$ by at most $`B`$, by factoring out $`2^{\pm B/W}`$. Allowing an additional $`B`$ at the output would bound the defect by $`2B`$.

**Two different existence questions.** We constructed $`d`$ from a given spectral point. Starting with prescribed Euclidean sites and finding a compatible functional on all placements reverses the quantifiers. The arithmetic manuscripts also require integral monotonicity and simultaneous estimates over places. The counterexample rules out a tempting shortcut to that construction. It gives no reason to reject existence itself.

## 1.10 Which averages can be spectral?

**Theorem 1.14.** Fix the sites and any positive weighted family of nontrivial cuts of total mass $`W>0`$. Identify a cut with its complement. Then $`K`$ is within bounded distance of $`W\log\varphi`$ for some spectral point on the full restriction semiring if and only if the weights are supported on one cut. In that case the distance can be zero.

**Proof.** A single flattening rank is a spectral point by monotonicity and Corollary 1.6. Conversely, distinct partitions disagree on whether some pair $`i,j`$ belongs to one block. Otherwise their equivalence relations, hence their partitions, would agree. The fraction $`\alpha`$ of the total mass separating that pair therefore lies strictly between zero and one.

Take $`X=D_{\{i,j\}}(d)`$ and $`Y=D_I(h)`$ with $`h=\lceil d^\alpha\rceil`$. The first rank equals $`d`$ on separating cuts and one elsewhere. The second is always $`h`$. Consequently
```math
\begin{aligned}
 K(X\oplus_I Y)/W
 &=\alpha\log(d+h)+(1-\alpha)\log(1+h)\\
 &\ge (2\alpha-\alpha^2)\log d,\\
 \log(2^{K(X)/W}+2^{K(Y)/W})
 &=\log(d^\alpha+h)\le\alpha\log d+\log 3.
\end{aligned}
```
The normalized defect is at least $`\alpha(1-\alpha)\log d-\log 3`$. This contradicts the uniform bound from Section 1.9. Choosing the size of the second block to balance the two input costs is essential. With $`h=1`$ the normalized defect tends only to $`1-\alpha`$.

**Geometric consequence.** For three or more distinct occupied positions in the plane, choose a direction giving distinct projections of these positions. A neighborhood of that direction preserves their strict order. Thresholds in the first and last gaps give different unordered cuts, both of positive mass. Thus the obstruction holds even for almost coincident sites. The rate can become very small as $`\alpha`$ approaches an endpoint. It remains positive at each fixed configuration.

**Problems for the board.** Recompute the defect when one block is simple and the other has ranks $`(4,1)`$. Then allow the two gaps to have unequal lengths and characterize the direction in which the optimal distribution moves. Solutions are in Chapter 6.
