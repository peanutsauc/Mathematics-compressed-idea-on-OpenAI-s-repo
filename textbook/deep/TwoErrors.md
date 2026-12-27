# 2. Rank under two kinds of error

## 2.1 The estimate to be proved

A small Euclidean error cannot hide many directions of the identity. A matrix divisible by a large power of a prime can have every direction. How can one estimate the rank of an approximation when both errors occur at once?

**Theorem 2.1 (two errors).** Let $`Y`$ be a product of shared labels in its distinguished bases. Suppose entrywise
```math
Y=Z+G+E,\qquad Z\in p^{-b}\mathbb Z,\qquad
G\in p^q\mathbb Z,\qquad \|E\|_F\le\epsilon\|Y\|_F,
```
where $`p\ge2`$ is an integer, $`b\ge0,q\ge1`$ are integers, $`0\le\epsilon<1`$, and $`\|A\|_F^2=\sum_{ij}|A_{ij}|^2`$ after any flattening. Fix a cut and let $`r=r_C(Y), R=r_C(Z)`$. Ranks in this chapter are over the reals. Put $`\eta=1-\epsilon^2`$. Then
```math
R\ \ge\ \eta r\,\frac{q-\log_p(1+\epsilon/\sqrt\eta)}{q+b}.
```

For $`p=2`$ this is the rank theorem of the arithmetic tensor manuscript. We prove it for all integer bases because the divisibility argument needs nested powers only. The base of the displayed logarithm is part of the assertion.

**First attempts.** If $`G=0`$, a kernel estimate should work. If $`E=0`$ then $`Z=Y-G`$ is automatically integral and reduction modulo any prime dividing $`p`$ preserves the selected identity block. Either idea in isolation fails for the mixed case. An arbitrary $`E`$ has no well-defined reduction, and the Frobenius norm of $`G`$ can be arbitrarily large.

**The useful object.** We will find one nonzero minor of $`Z+G`$. Its real size is limited because the sum is close to an identity. Its possible arithmetic sizes are spaced far apart if $`Z`$ has small rank. Neither bound requires an estimate for $`\|G\|_F`$.

## 2.2 Selecting a block without a loss in constants

By Theorem 1.5 the surviving part of the target is a grid of $`N`$ disjoint copies of $`I_r`$, where $`N`$ is the number of internal row and column assignment pairs. All deleted entries of $`Y`$ are zero. Thus $`\|Y\|_F^2=Nr`$. Write $`E_j`$ for the restriction of $`E`$ to the $`j`$th block. The deleted entries of $`E`$ need not vanish, so the valid assertion is
```math
\sum_{j=1}^N\|E_j\|_F^2\le \|E\|_F^2\le N\epsilon^2 r .
```
At least one block has squared error at most $`\epsilon^2r`$. Fix that block and use a subscript zero on its restrictions. There is no need for the same block to work at every cut.

**Lemma 2.2 (lost directions).** For $`B=I_r-E_0`$ of rank $`s`$, one has $`r-s\le\|E_0\|_F^2`$.

**Proof.** Take an orthonormal basis $`u_1,\dots,u_{r-s}`$ of $`\ker B`$ and extend it to one of the entire space. On the first vectors, $`E_0u_i=u_i`$. For any orthonormal basis the sum $`\sum_i\|E_0u_i\|^2`$ equals $`\operatorname{tr}(E_0^*E_0)`$ by conjugating by the change of basis. Keeping the first $`r-s`$ terms proves the claim. Orthogonal projection onto a fixed $`(r-s)`$-plane gives equality for $`E_0`$.

Consequently $`s\ge\eta r>0`$. Since $`B=Z_0+G_0`$, this matrix is rational. A nonzero $`s`$ by $`s`$ minor exists by Gaussian elimination. Fix one and write $`D`$ for its **signed determinant**. Its row set and column set need not coincide. Replacing this step by a search for a principal minor would fail for a general nonsymmetric matrix.

## 2.3 The arithmetic lower bound

**Lemma 2.3 (weighted row expansion).** Let $`U,V`$ be integral $`s`$ by $`s`$ matrices, with $`\operatorname{rank}U\le R\le s`$. For an integer $`m`$ one has
```math
m^{s-R}\mid\det(U+mV).
```

**Proof.** By multilinearity choose a subset $`J`$ of rows from $`U`$, and take the complement from $`V`$. The coefficient is $`m^{s-|J|}`$. If $`|J|>R`$, the chosen rows of $`U`$ are dependent, so the signed determinant of that entire mixed matrix is zero. Each surviving term has exponent at least $`s-R`$. The same divisibility holds after addition, irrespective of cancellation. This can also be seen as an order of vanishing of the polynomial $`\det(U+tV)`$ at $`t=0`$.

Apply the lemma to the chosen submatrix, writing $`U=p^b Z_0|_{D}`$ and $`V=p^{-q}G_0|_{D}`$, where the vertical bar means restriction to the rows and columns defining $`D`$. Its cleared determinant is
```math
p^{bs} D=\det(U+p^{q+b}V).
```
Since selecting rows and columns cannot raise the rank of $`Z`$, the lemma gives
```math
p^{(q+b)(s-R)}\mid p^{bs}D,\qquad
|D|\ge p^{qs-(q+b)R}.
```
The last implication uses $`D\ne0`$. The exponent on the right may be negative. The divisibility statement has only nonnegative exponents because we cleared denominators **before** expanding.

**A check on the exponent.** Take $`s=3,R=1`$, $`U=\operatorname{diag}(1,0,0)`$ and $`V=\operatorname{diag}(0,1,1)`$. Then $`\det(U+mV)=m^2`$. Even perfect knowledge of the rank of $`U`$ cannot raise the exponent universally. This is sharpness of Lemma 2.3 alone.

## 2.4 The analytic upper bound

Let $`C`$ denote the selected square submatrix of $`B`$. Its determinant is $`D`$. Let $`\sigma_1,\ldots,\sigma_s`$ be its singular values. Diagonalizing $`C^*C`$ gives
```math
|D|^2=\prod_i\sigma_i^2,\qquad \sum_i\sigma_i^2=\|C\|_F^2 .
```
The arithmetic-geometric mean inequality applied to the squares gives $`|D|\le(\|C\|_F/\sqrt s)^s`$. For the target portion of $`C`$, each row of a submatrix of the identity contains at most one entry equal to one. Its norm is at most $`\sqrt s`$, even for different row and column sets. The error portion has norm at most $`\epsilon\sqrt r`$. Therefore
```math
p^{qs-(q+b)R}\le |D|\le (1+\epsilon\sqrt{r/s})^s .
```

**Proof of Theorem 2.1.** For $`R\le s`$, take $`\log_p`$ and rearrange to obtain
```math
(q+b)R\ge s(q-\log_p(1+\epsilon\sqrt{r/s})).
```
Since $`s\ge\eta r`$, the bracket is at least $`A=q-\log_p(1+\epsilon/\sqrt\eta)`$. If $`A>0`$, we have $`sA\ge\eta r A`$. If $`A\le0`$ the desired bound follows from $`R\ge0`$. Multiplying a negative lower bound by the smaller $`\eta r`$ without this check would reverse the useful inequality. If $`R>s`$ the conclusion follows directly from $`A\le q\le q+b`$ and $`s\ge\eta r`$.

**Example with two nonzero errors.** Take $`Y=I_4`$, $`p=2`$, $`q=4`$, $`b=1`$. Put $`G=16I_4`$ and $`E=\operatorname{diag}(1/2,0,0,0)`$. Then $`Z`$ is diagonal with first entry $`-31/2`$ and the others $`-15`$. Here $`\epsilon=1/4`$ and $`s=4`$. The theorem gives
```math
R\ge \frac{15}{4}\frac{4-\log_2(1+1/\sqrt{15})}{5}>2.7 .
```
So it certifies rank at least three. Inspection gives four. A lower bound and an exact formula serve different purposes.

## 2.5 Recovering rank in the arithmetic limit

**Proposition 2.4.** The sharper bound
```math
R\ge \frac{q s-\log_p M}{q+b}
```
holds if every nonzero $`s`$-minor of the selected perturbed block has magnitude at most $`M\ge1`$. In fact one such minor suffices. For $`R>s`$ use $`M\ge1`$. Otherwise apply Lemma 2.3 to that minor. When the bound on a particular minor is better than the norm estimate, the theorem can be sharpened without changing the rank argument.

**An exact endpoint.** If $`E=0`$, choose a prime $`l\mid p`$. On a surviving block $`Z=I_r-G`$ has integral entries and determinant congruent to $`1`$ modulo $`l`$. Thus $`R\ge r`$ for every $`b`$. The loss $`q/(q+b)`$ in Theorem 2.1 is avoidable here because perfect equality forces the approximation to be integral. In the mixed case denominators really can remain, as in the preceding example.

**Asymptotic use.** If $`q\to\infty`$, $`b/q\to\beta<\infty`$ and $`\epsilon\to e<1`$, the fraction of rank certified tends to $`(1-e^2)/(1+\beta)`$. The conclusion is uniform in the rank and number of blocks. With $`e=\beta=0`$ it is asymptotically lossless. If $`b/q\to\infty`$ the displayed estimate need not certify a positive fraction.

**From rank to integrated log rank.** Under Theorem 2.1 one has $`Z\ne0`$. Otherwise every unit entry of $`Y`$ has error at least one since its approximant is an integer multiple of $`p^q\ge2`$. For a positive certified fraction $`\gamma\le1`$, each nontrivial cut satisfies
```math
\log r_C(Z)\ge \log r_C(Y)+\log\gamma .
```
Integrating gives $`K(Z)\ge K(Y)+W(I)\log\gamma`$. The penalty depends on the diameter data of the placement, not on the number of crossing labels. For tensor powers on the same placement with uniform $`\gamma`$, dividing by the power removes this penalty. Section 1.9 explains why this argument still does not control arbitrary direct sums by their largest integrated cost.

## 2.6 A finite-place calculation from the same minors

Now take a nonzero integer matrix $`A`$ of rank $`r`$ with positive Smith factors $`d_1\mid\cdots\mid d_r`$. In this section use natural logarithms. For $`\lambda>0`$ define
```math
L_p=\log r-\log\sum_{i=1}^r p^{-\lambda v_p(d_i)} .
```
Only finitely many primes contribute. The product $`g=\prod_i d_i`$ is the gcd of all maximal minors. To see this, elementary integral row and column operations write each new minor as an integral combination of old minors, by multilinearity. Applying the inverse operations gives equality of the generated ideals. On the Smith diagonal the claim follows at once.

**Theorem 2.5 (three sources of slack).** Put $`v=\prod_i\sigma_i`$ for the positive singular values of $`A`$, and $`x_{pi}=p^{-\lambda v_p(d_i)}`$. Write $`\operatorname{AM}`$ and $`\operatorname{GM}`$ for the arithmetic and geometric means over $`i`$. Then
```math
\begin{aligned}
\lambda\ln(\|A\|_F/\sqrt r)-\sum_p L_p
={}&\sum_p\ln\frac{\operatorname{AM}(x_p)}{\operatorname{GM}(x_p)}
+\frac{\lambda}{r}\ln\frac{v}{g}\\
&+\frac{\lambda}{2}\ln\frac{\operatorname{AM}(\sigma^2)}{\operatorname{GM}(\sigma^2)} .
\end{aligned}
```
All three contributions are nonnegative. Section 2.13 will recover this particular loss directly from the axioms of a tensor functional.

**Proof.** Since $`L_p=-\ln\operatorname{AM}(x_p)`$, summing the geometric logarithms gives $`-\lambda\ln g/r`$. The last ratio contributes $`\lambda\ln(\|A\|_F/\sqrt r)-\lambda\ln v/r`$. The other terms cancel. To see $`v\ge g`$, the exterior power $`\bigwedge^r A`$ has matrix entries the maximal minors in the exterior bases. A singular value decomposition shows it has rank one and unique nonzero singular value $`v`$. Its squared norm is therefore both $`v^2`$ and the sum of squared minors. Each nonzero summand is at least $`g^2`$, and there is at least one.

## 2.7 Rigidity at equality

**Corollary 2.6.** Equality in the height bound $`\sum_p L_p\le\lambda\ln(\|A\|_F/\sqrt r)`$ holds precisely when, up to signed row and column permutations, $`A`$ is a positive integer multiple of an identity block with zeros elsewhere.

**Proof.** At equality each logarithmic mean gap vanishes. The local terms force all $`v_p(d_i)`$ at every fixed prime to agree. Unique factorization makes all Smith factors a common integer $`d`$. In particular every entry of $`A`$ is divisible by $`d`$. The middle term forces $`v=g`$, so exactly one maximal minor is nonzero, of magnitude $`g`$. Permute its rows and columns to the top left and write the corresponding invertible block as $`M`$.

Every outside row restricted to these columns is a linear combination of the rows of $`M`$. Cramer's rule expresses each coefficient as a row-replacement determinant divided by $`\det M`$. These replacement determinants vanish, so the row restricts to zero. Since the selected columns span the column space, the row is zero everywhere. The transposed argument removes outside columns.

Now $`M=dU`$ with $`U`$ integral and $`|\det U|=1`$. The last mean gap forces all singular values of $`U`$ to be equal. Their product is one, so all equal one and $`U^\top U=I`$. An integer vector of squared norm one has precisely one nonzero coordinate, equal to $`1`$ or $`-1`$. Orthogonality puts these coordinates in distinct rows. The converse follows by direct substitution.

**Separating the three effects.** The row $`(3,4)`$ witnesses the middle gap alone. The unimodular shear with rows $`(1,1),(0,1)`$ has local equality, one nonzero maximal minor and unequal singular values. The matrix with rows $`(3,-4),(4,3)`$ has equal singular values five and only one maximal minor, yet its Smith factors are $`1,25`$. Here all slack occurs at the prime five. These examples rule out recovering any one of the three equalities from the other two.

## 2.8 Why simultaneous comparison needs a law

The height calculation above concerns one matrix. A more powerful assertion asks for one system of measurements on all tensors. In Sections 2.8 through 2.12 we use natural logarithms, matching the comparison paper. In these units the value of a binary label on a segment of length $`a`$ is $`a\ln 2`$. The length itself is unchanged.

**Definition 2.7.** Place tensor legs at points of the Euclidean plane. A tensor functional $`P`$ takes finite real values on nonzero tensors and value $`-\infty`$ on zero. Values add under tensor products. An integral linear map at a site cannot increase the value, and a nonzero scalar has value $`\ln|c|_v`$ at a normalized finite place. On a direct sum at sites $`S`$ the rule is
```math
P(\oplus_S T_j)=s_{W(S)}((P(T_j))_j),\qquad
 s_w(a)=w\ln\sum_j e^{a_j/w},\qquad s_0(a)=\max_j a_j
```
where the middle expression is used for $`w>0`$. Use the width from Section 1.7. For a geometric functional $`H`$ use the trivial absolute value and require degree-one homogeneity under positive dilation of the positions. A finite place over $`p`$ has $`|p|_v=p^{-1}`$, and integral locally means absolute value at most one. The displayed rule defines scale one.

Fix a number field $`K`$ and put $`n_v=[K_v:\mathbb Q_{v_0}]/[K:\mathbb Q]`$ for $`v`$ over $`v_0`$. Write
```math
h_\infty(T)=\frac1{[K:\mathbb Q]}\sum_{\sigma:K\hookrightarrow\mathbb C}
                  \ln\|\sigma T\|_F .
```
The desired bound on a nonzero tensor with algebraic integer coefficients is
```math
\sum_p \int (H(T)-P(T))\,d\mu_p(v,P)\le h_\infty(T).
```
Each $`\mu_p`$ has place marginal $`n_v`$ above $`p`$. Its support must satisfy $`P(T)\le H(T)`$ for every such $`T`$. The integral asks only for a mean. The preceding domination asks for an inequality at every point of the support. Confusing these two requirements changes the theorem.

**A two-test experiment.** Give two possible observations losses $`(0,2)`$ and $`(2,0)`$, one coordinate for each test. Both budgets are one. Neither observation works alone. Mixing with probability $`t`$ on the first gives $`(2-2t,2t)`$, so only $`t=1/2`$ works. With budgets $`3/4`$ each test still has a perfect observation but no common law exists. The equal-weight sum detects the failure.

## 2.9 A criterion for one law to pass all tests

The following abstract lemma isolates a piece of the argument that does not use arithmetic. It explains why a proof for one test at a time may suffice when the tests admit products.

**Theorem 2.8 (weighted tests).** Let $`C`$ be a nonempty compact convex set of candidate laws. For each test $`i`$ let $`f_i`$ be a real continuous affine function on $`C`$, interpreted as expected loss minus budget. A single $`\mu\in C`$ satisfies $`f_i(\mu)\le0`$ for every $`i`$ if and only if for every finite list $`i_1,\ldots,i_m`$ and all nonnegative integer weights $`a_j`$ there exists $`\nu\in C`$ with
```math
\sum_j a_j f_{i_j}(\nu)\le0.
```
The law $`\nu`$ may depend on the entire weighted list.

**Proof.** The forward direction uses $`\nu=\mu`$. For the converse, if no common law exists, the closed constraints have empty intersection. Compactness gives a finite subfamily with empty intersection. Its residual vectors form a compact convex set $`B\subset\mathbb R^m`$ disjoint from the closed negative orthant.

Choose $`z\in B`$ minimizing $`g(z)=\tfrac12\sum_j\max(z_j,0)^2`$. Write $`u_j=\max(z_j,0)`$. We have $`u\ne0`$, and $`g`$ is differentiable even on coordinate hyperplanes. For $`y\in B`$, the right derivative along the segment from $`z`$ to $`y`$ is nonnegative, so
```math
u\cdot y\ge u\cdot z=\|u\|_2^2>0.
```
Set $`M=\max_{y\in B}\|y\|_2>0`$. Choose a nonnegative rational vector $`b`$ within $`\|u\|_2^2/(2M)`$ of $`u`$. Cauchy–Schwarz gives $`b\cdot y>0`$ uniformly on $`B`$. Clearing denominators produces an integer list contradicting the hypothesis. There was no need to enumerate the tests.

**Corollary 2.9 (product test).** Fix $`H`$. At each prime take a nonempty compact metrizable space $`X_p`$ of admissible pairs satisfying domination for all integral tensors. Suppose the candidate laws with required place marginals form a nonempty weakly closed convex set at each prime. If each nonzero integral placed tensor separately admits such laws with total expected loss at most its budget $`h_\infty`$, then common laws work for all tensors.

**Proof.** Use the product over primes of the candidate sets. Probability laws on a compact metric space are weakly compact by the Riesz representation theorem and weak-star compactness of the dual unit ball. Positivity and mass one are closed conditions. A prescribed mass for a clopen set is closed because its indicator is continuous. This explains the marginal condition when places are discrete. The product is compact by Tychonoff's theorem.

Use a test $`(T,F)`$ for each tensor and each finite set of primes. Its residual is the sum of the expected losses over $`F`$ minus $`h_\infty(T)`$. Assume evaluation is continuous in the pair, as it is in the pointwise topology. These residuals are continuous affine functions. For a weighted list form the single tensor
```math
U=\bigotimes_j T_j^{\otimes a_j}
```
keeping the given positions and grouping legs at coincident sites. Product bases show $`\|A\otimes B\|_F=\|A\|_F\|B\|_F`$ at every embedding, hence the budget is additive. Both functionals add, so the loss on $`U`$ at any pair is the weighted sum of losses. Choose laws for $`U`$. Dropping primes separately for each $`T_j`$ can only decrease that sum by domination. Theorem 2.8 now applies. Take the supremum over $`F`$ to recover the infinite sum.

**Boundary of the argument.** The proof fixes $`H`$ before making any tests. It also fixes the spaces of locally admissible observations. Letting either depend on $`U`$ would remove the common convex set. Averaging geometric functionals need not preserve the direct-sum rule, as Section 1.10 shows. The corollary alone does not construct these spaces or select $`H`$.

## 2.10 Comparison over one number field

We now give a separate deduction using the global input of the comparison manuscript. The weighted-test criterion above clarifies the logic but is unnecessary once the following stronger input is available.

**Input A.** For each totally imaginary number field $`K`$, take the homogeneous $`H_K`$ and place laws supplied by the adelic theorem quoted in the source guide. Only two estimates are used. With $`F_v`$ the entry maximum norm at finite places and the Frobenius norm at infinity, assume on the support and in expectation respectively
```math
P_v(T)\le H_K(T)+\ln F_v(T),\qquad
 \sum_v n_v(\mathbb E P_v(T)-H_K(T))\ge0.
```
We use the finite-place maps restricted to tensors over $`K`$. At infinity only the estimates are needed.

For integral $`T`$ every finite $`F_v(T)\le1`$, giving domination. Move those terms to the other side in the global estimate. The remaining terms are bounded using the archimedean pointwise estimate. Thus
```math
\sum_{v\nmid\infty} n_v(H_K(T)-\mathbb E P_v(T))
 \le\sum_{v\mid\infty} n_v\ln F_v(T)=h_\infty(T).
```
Complex conjugate embeddings give equal Frobenius norms. Choosing $`v`$ above $`p`$ with probabilities $`n_v`$ and then drawing the corresponding functional gives exactly the expectation in Section 2.8.

**Check the sign.** A nonzero integral scalar $`c`$ has geometric value zero. Its expected finite loss at $`p`$ is $`\sum_{v\mid p}-n_v\ln|c|_v`$. Summing over $`p`$ gives precisely $`h_\infty(c)`$ by the product formula. For $`c=12`$ over $`\mathbb Q`$ the contributions are $`2\ln2`$ and $`\ln3`$. Using the negative of the prescribed loss would instead give a negative total for this example.

## 2.11 The field tower and the support

The laws obtained over two different fields need not restrict to one another. We must keep enough information when passing to a limit to get actual measurements over $`\overline{\mathbb Q}`$.

**Theorem 2.10 (conditional passage to the limit).** Assume Input A with functionals as in Definition 2.7. Use the topology of pointwise evaluation and give the finite set of places over a fixed prime the discrete topology. Then there exist a single homogeneous geometric functional over $`\overline{\mathbb Q}`$ and a law for each prime giving domination on the support and the height inequality at scale one for every nonzero integral placed tensor.

**Where compactness enters.** In the source, bounds on evaluations give compact coordinate intervals. For example, a nonzero coefficient can be extracted by integral coordinate maps, giving a lower bound $`\ln|c|_v`$. For an upper bound use a direct sum of all nonzero coefficients, sending the label at each site to the appropriate basis vector. The direct-sum rule bounds the result independently of the functional. Scalars can be treated separately. For fixed place the axioms are closed constraints in this product, and there are only finitely many places above $`p`$. Restriction to a smaller field simply forgets coordinates and restricts the place, so is continuous.

Here is the missing estimate for the positions. To move a leg of dimension $`d`$ from $`x`$ to $`y`$ multiply by a shared label $`D_{\{x,y\}}(d)`$. At $`x`$ contract the leg and the new label by the integral map $`e_i\otimes e_j\mapsto\delta_{ij}`$. The remaining leg at $`y`$ has exactly the old coefficients. For distinct points the label costs $`\|x-y\|\ln d`$ by the direct-sum rule applied to $`d`$ unit scalars. Coincident points require no operation. The reverse move has the same bound. Thus for either type of functional
```math
|P(T;\mathbf x)-P(T;\mathbf y)|
 \le\sum_i\|x_i-y_i\|\ln d_i .
```
Move one leg at a time, keeping the others fixed even when they share a site. Rational placements now separate functionals. Over a number field this leaves countably many coordinates determining a point, so compactness gives a homeomorphism to a compact metrizable image.

**Proof.** Enumerate the algebraic numbers. Begin with $`\mathbb Q(\sqrt{-1})`$ and adjoin them successively to get an increasing tower $`K_j`$ of totally imaginary fields. At each fixed level $`i`$, the restrictions of $`H_{K_j}`$ for $`j\ge i`$ live in one compact metric space. Diagonal subsequence extraction gives limits at all levels. Continuity of restriction makes them compatible. Every individual axiom involves only finitely many algebraic coefficients, so these limits define one $`H`$.

At prime $`p`$ take the countable product of the local pair spaces over the levels. Push the law at level $`j`$ into this product by taking all its restrictions through $`j`$ and filling later coordinates with arbitrary fixed pairs. The product is compact metrizable. Its space of probability measures is compact metrizable in the weak topology, using separability of the continuous functions. Pass to a further diagonal subsequence giving a weak limit at every prime.

Fix two levels. Compatibility of their coordinates is a closed condition with probability one eventually. By the closed-set inequality for weak convergence its limiting probability is one. Every closed set of full measure contains the support, since its open complement has measure zero. The support therefore consists of coherent families. They give places and functionals on the union by evaluation at any sufficiently high level. The average defining $`h_\infty`$ is unchanged under extension because every embedding has equally many extensions. For $`L/K`$ the place weights satisfy
```math
\sum_{v\mid w}\frac{[L_v:\mathbb Q_p]}{[L:\mathbb Q]}
 =\frac{[K_w:\mathbb Q_p]}{[K:\mathbb Q]}
```
by $`\sum_{v\mid w}[L_v:K_w]=[L:K]`$. The indicator of each finite-level place is continuous, so the limiting distribution has the claimed marginals even on subfields.

Now fix a placed $`T`$ and $`\epsilon>0`$. At its level the closed constraint $`P(T)\le H(T)+\epsilon`$ holds almost surely for all sufficiently late laws. It therefore holds on the limiting support. Let $`\epsilon`$ decrease to zero. This reasoning takes an arbitrary support point and an arbitrary test. It never intersects uncountably many sets of probability one. Such an intersection could be empty, as happens for all sets $`[0,1]\setminus\{x\}`$ with Lebesgue measure.

Finally retain only finitely many primes. Each relevant evaluation is a bounded continuous function on its own fixed level. Pass to the limit in the finite sum and then take the supremum over finite sets by nonnegativity. This proves the theorem. Passing straight to a limit of infinite sums would require a separate justification.

## 2.12 All scales on the same sample

Take one pair $`(v,P_1)`$ in the support. For $`\lambda>0`$ define
```math
P_\lambda(T;\mathbf x)=\lambda P_1(T;\mathbf x/\lambda).
```
Products, restrictions and scalar values have the required rules, the last with valuation $`-\lambda\ln|\cdot|_v`$. Since $`W(S/\lambda)=W(S)/\lambda`$, the identity $`\lambda s_{w/\lambda}(a)=s_w(\lambda a)`$ proves the sum rule, including $`w=0`$ by the maximum convention. The placement continuity estimate makes the function of scale continuous. Homogeneity gives the pointwise equality
```math
H(T;\mathbf x)-P_\lambda(T;\mathbf x)
 =\lambda\big(H(T;\mathbf x/\lambda)-P_1(T;\mathbf x/\lambda)\big).
```
Every placement already satisfies scale-one domination on the same support. Take expectations and sum. The result is bounded by $`\lambda h_\infty(T)`$ since changing positions does not change the coefficients. This derives the simultaneous scale assertion without selecting new laws. The scale change is invertible with continuous inverse on the corresponding spaces of pairs, so the new support is exactly the image of the old support.

## 2.13 A measurement with no randomness

Place the rows and columns of the integer matrix of Section 2.6 one unit apart. Every geometric functional gives $`H(A)=\ln r`$. Indeed rational invertible maps reduce $`A`$ to a rank block, and a rank block is a direct sum of $`r`$ ones, up to harmless zero rows and columns. Projections and inclusions remove the padding in both directions.

For the local functional use Smith reduction instead. Unimodular matrices and their inverses are integral at every prime. The nonzero diagonal is a direct sum of scalars. Consequently every admissible observation at $`p`$ gives
```math
P_\lambda(A)=\ln\sum_{i=1}^r e^{-\lambda b_i},
 \qquad b_i=v_p(d_i)\ln p .
```
Thus the loss is exactly $`L_p`$ of Section 2.6, independently of the law. Theorem 2.5 even saves $`\lambda\ln\sqrt r`$ from the general height budget $`\lambda\ln\|A\|_F`$.

**Reading a derivative.** Put $`q_i=e^{-\lambda b_i}/\sum_j e^{-\lambda b_j}`$. Differentiating gives $`L_p'=\sum_iq_ib_i`$ and $`q_i'=q_i(L_p'-b_i)`$, hence
```math
L_p''=-\sum_i q_i(b_i-L_p')^2,\qquad
 \sum_p L_p'(0^+)=\frac{\ln g}{r}.
```
Only primes dividing $`g`$ contribute, so no uniformity issue arises in differentiating the sum. At zero the weights are uniform. At large scale only the least valuation survives in the slope. For $`\operatorname{diag}(1,p^2)`$ the initial slope at $`p`$ is $`\ln p`$, the limiting slope is zero and the loss tends to $`\ln2`$. The initial slope retains information lost in the limit. The zero-curvature case recovers exactly the local equality condition of Section 2.7.

**Connection to the next proof.** In the product test, a common measurement survives because one can ask a single question about a product. In Chapter 3 a common denominator must survive along an infinite progression. Test the analogy by identifying the precise operation there that would be invalid if each sample had its own uncontrolled denominator.
