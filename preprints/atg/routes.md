# Where arithmetic tensor geometry meets other fields

**A guide to the proof mechanisms · December 2026**  
[Start here](README.md) · [Companion paper](height.md) · [Checks](checks.py)

A tensor with two indices is a matrix. From that starting point there are two independent ways to ask more of rank. Give the indices **positions** and ask how expensive it is to move a shared label. Give the coefficients **absolute values** and ask how expensive it is to lose information at different primes. Arithmetic tensor geometry (ATG) requires these measurements to work together.

The distinction between a theorem used in a manuscript and a resemblance to another subject matters. Part I follows explicit dependencies in the source. Part II derives small correspondences directly. Part III gives questions with tests that could disprove them. No part assumes that all the announced number-theoretic results have been independently verified.

## I. Through the manuscripts

### 1. Algebraic complexity supplies the rules

A restriction of a tensor applies one linear map per site. A spectral point is a numerical invariant monotone under restriction, multiplicative on tensor products and additive on direct sums. Thus a construction of $`T`$ from $`U`$ implies $`F(T)\le F(U)`$. Repeating the construction $`n`$ times and taking logarithms makes the comparison linear in $`n`$. This is the principle behind Strassen's asymptotic spectrum. For background see [Christandl, Vrana and Zuiddam](https://arxiv.org/abs/1709.07851) and [Wigderson and Zuiddam](https://doi.org/10.1090/bull/1880).

Place the three factors of $`\sum_{i,j,k}a_{ij}b_{jk}c_{ki}`$ at $`A,B,C`$. It has three pairwise labels. If each ranges over $`d`$ values its planar price in bits is

```math
 (|AB|+|BC|+|CA|)\log_2 d .
```

The price of one label seen at all three sites is half this quantity. Their ratio is two for every nondegenerate triangle. Thus changing the shape of a planar triangle alone cannot explain an exponent greater than two in this ratio. The [matrix multiplication manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/paper.pdf) uses a different geometry in its lower bound. See [the explicit warning about the tripod](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L206-L215). The [sunflower application](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exponential-bound-for-sunflowers-November-24-2026/paper.pdf) also belongs to the Euclidean predecessor. These complexity and set-system results motivate the machinery. They do not require the later adelic theorem in this reading order.

Independent perspectives include [Zhou, Asymptotic Spectral Geometry and the Complexity of Tensors](https://arxiv.org/abs/2611.38525), on auxiliary legs and optimization, and [Bryant and Tupper, Euclidean Tensor Geometry and Diversity Theory](https://arxiv.org/abs/2612.34058), on costs assigned to entire sets. In particular, their spectral semidiversity formulation explains why computing a ratio on one class of placements does not evaluate the supremum over all allowed geometries.

### 2. Why there is geometry

For a finite set $`I`$, the cost of its shared bit is the half-perimeter $`W(I)`$. As a function of sets it retains the effect of a third, fourth or hundredth reader. If $`x`$ is added to the endpoints $`A,B`$, the extra price is

```math
 W(\{A,B,x\})-|AB|=\tfrac12\left(|Ax|+|xB|-|AB|\right).
```

Its level sets are ellipses with foci $`A,B`$. The zero level is the segment. Moving $`x`$ by distance $`h`$ changes the extra cost by at most $`h`$ by the triangle inequality. There is also a tensor proof of a general continuity bound. A dimension $`d`$ wire moves one leg to the new point by contracting locally. Move it back for the reverse inequality. The change in price is at most $`h\log d`$. This is a concrete link between metric geometry and a discrete protocol. See [shared labels and transmission](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L279-L297).

For a polygon, the projected width in a direction is the range of the scalar projections. The half-perimeter is half the integral of that range over angles from $`0`$ to $`\pi`$. This is where integral geometry enters. For a cut, form a matrix with all legs on the left as its row index. For products of shared labels the integral of log rank gives the exact price. A direct sum breaks this recipe because different cuts can favor different summands. [Equation (6) of the companion paper](height.md#5-what-goes-wrong-with-averaging-cuts) computes the excess.

### 3. Why arithmetic enters

Consider $`Y^{\otimes n}=Z_n+G_n+L_n`$ for a fixed product $`Y`$ of shared indices. The three terms have different roles.

| Term | Constraint in the planar argument | Why it matters |
| --- | --- | --- |
| $`Z_n`$ | A sum of $`2^{o(n)}`$ restrictions of wire products, with entries in $`2^{-b_n}\mathbb Z`$ | A putatively cheap description with controlled denominators |
| $`G_n`$ | Every entry belongs to $`2^{q_n}\mathbb Z`$, $`q_n\ge1`$ | An error invisible at a specified congruence precision, possibly huge in ordinary norm |
| $`L_n`$ | $`\lVert L_n\rVert_F/\lVert Y\rVert_F^n\to0`$ | An error small in ordinary norm with no imposed high divisibility |

For $`b_n/q_n\to0`$, [the planar theorem and corollary](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L253-L287) put the largest wire cost at least $`n w(Y)-o(n)`$. A minor explains the interaction. If an $`s`$ by $`s`$ minor of $`Z+G`$ is nonzero and $`Z`$ has rank $`R\le s`$, expand by rows. At most $`R`$ rows can come from $`Z`$, giving the lower bound $`2^{q(s-R)-bR}`$ for the absolute value of that minor. Singular values bound it above. This [single-cut calculation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L475-L518) is one component of the argument. The source develops a stronger comparison because a field trace adds terms.

### 4. From one prime to all places

A place specifies a way to measure absolute value. Over $`\mathbb Q`$, an integer $`a\ne0`$ satisfies $`\log|a|=\sum_p v_p(a)\log p`$. For a matrix, several independent divisibility orders occur. The example $`\mathrm{diag}(1,p^m)`$ changes continuously with the **measurement scale** $`\lambda`$, even though $`m`$ is an integer. Its unit-distance loss is $`\log(2/(1+p^{-m\lambda}))`$.

The December 11 [adelic comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L186-L213) controls expected local gaps by the height over a totally imaginary number field. The December 14 [simultaneous theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L215-L255) gives a common law at each prime for all tensors and positive scales. Here the order of the quantifiers is essential. Even if each of two tests succeeds somewhere, there need be no location where both succeed. With a common law, the inequality $`\mathbb E(X+Y)=\mathbb EX+\mathbb EY`$ refers to the losses of the same experiment. In (3) of our paper the term $`D(\pi\Vert\nu_p)`$ requires the whole vector of block values in one realization.

### 5. From filtrations to periods and Galois groups

A decreasing filtration is a nested family of subspaces. If $`e`$ enters at level $`p`$ and $`f`$ at $`q`$, the shear $`e\mapsto e+f`$ preserves the filtration for $`q\ge p`$. For $`q<p`$ the single-flag metric of the [Hodge comparison paper](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L205-L218) assigns squared displacement $`2(p-q)`$ in its normalization. At $`p=3,q=1`$ the distance is two. The ordered integers have become a metric. This normalization is specific to that construction.

The [period paper](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L326-L341) uses comparison at two embeddings for a finite list of tests. Differentiating a function drops its order of vanishing by at most one. Griffiths transversality gives a corresponding one-step constraint on Hodge filtrations. Extending a comparison between these two settings takes additional specialization arguments. The following are different uses of that work.

| Destination | Object carrying the information | Where to check |
| --- | --- | --- |
| Complex transcendence | Write $`z=\int_1^{e^z}du/u`$ along $`u=e^{sz}`$. The path keeps the choice of logarithm. Relations constrain a family of periods. | [Schanuel, 167–181](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L167-L181) |
| Representation theory | The columns of conjugation on an endomorphism algebra encode a common Galois action. Rational descent of its span is used to recover a group. | [Mumford–Tate, 180–195](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/build/main.tex#L180-L195) |
| Special values and motives | An equation at a period point is propagated along a group orbit. Inverting the matrix switches a left orbit to a right one. | [Odd zeta values, 263–279](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L263-L279) |
| Local analytic geometry | Metric comparison of transverse filtrations and a change of radix use different inputs from ATG. | [p-adic Schanuel, 727–744](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex#L727-L744) |
| Mixed Shimura varieties | Moving algebraic loci require height estimates for Hodge tensors. A germ detects when a tensor ceases to stay Hodge. | [Zilber–Pink, 501–510](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L501-L510) |

### 6. From forbidden relations to forbidden savings

These examples use the same general logic. Assume the unwanted arithmetic object exists, turn it into a linear construction, then compare the saving with an independent lower bound. The objects that must be estimated differ substantially.

| Direction | Place where the arithmetic hypothesis changes the linear construction |
| --- | --- |
| [Leopoldt and Gross–Kuz’min](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L276-L293) | A putative relation among $`p`$-adic logarithms produces a matrix chain. The target copies bits and also records them at intermediate sites. |
| [The abc argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L589-L612) | Marking a distinguished position must cost something. The construction measures the change when an index is recorded at another site. |
| [Vojta and Bombieri–Lang](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L649-L666) | A different linear combination of blocks may be used at each prime. Grouping the auxiliary index at one site makes this a local operation. |
| [Dedekind zeta functions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L499-L516) | Choosing digits trades multiplicity at one prime against freedom at another. An excessive prime sum would contradict growth in the tensor measurement. |
| [Powerful progressions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/build/main.tex#L542-L552) | A window restricts which frequency and spatial sector a test measures. The product formula compares local measurements to a common reference. |
| [Heights on the projective line](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L550-L567) | Pairings of filtration levels and limited measurement depth turn the window comparison into an approximation bound. |
| [Beal and primes of order three](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex#L273-L290) | On the projective line, tests at frequencies $`z`$ and $`pz`$ share input. Restricting the second to the first kernel can force extra divisibility. |
| [Tate classes over finite fields](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L291-L313) | A hypothetical obstruction supplies Brauer classes of large order. The resulting rank saving in a differential is amplified into a communication protocol. |

### 7. Return to the Birch and Swinnerton-Dyer project

The following chain locates the point of contact with our two earlier papers. It also indicates what a proof of the rank equality would still have to supply.

1. The [analytic companion, arithmetic tensor product formula](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L9633-L9656) chooses geometric and local values for prescribed embeddings and scales $`1/t`$. Its notion of average is a positive normalized linear functional. Independence of random samples is unnecessary for that definition.
2. The [Tate–Shafarevich manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L400-L426) assigns congruence conditions to sections, hence filtrations to multiples of a class. A packing argument finds a close pair despite the possibility of different coincidences at different places. Its [implementation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L21960-L21966) uses more general geometry, including tripods.
3. The [BSD manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L5723-L5746) explicitly calls for the same choices of functionals across the tensors in its comparison. Later it defines [pressure with penalties](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L45963-L45987) as an optimization over algebraic cuts. These cuts are subobjects in a bundle. They differ from the lines cutting a planar point set in §2.
4. Only after further geometric and arithmetic arguments does the [spectral concentration estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52894-L52901) for real Gram matrices enter. [Our first note](../bsd/paper.md) studies the probability that a fixed block is a basis. [Our second](../bsd/sampling.md) studies finding a basis anywhere in a sample. Neither matrix result supplies the earlier comparison or the final passage to rational points.

## II. Other fields through small calculations

### 8. Coding, matroids, Fourier analysis and quantum information

Take a subgroup $`C\le A_L\times A_R`$ of two finite abelian groups and form the zero-one matrix $`M(x,y)=\mathbf1_C(x,y)`$. Put $`K_L=\{x:(x,0)\in C\}`$ and define $`K_R`$ similarly. Each occupied row is the indicator of a coset of $`K_R`$. Two occupied rows coincide precisely when their labels differ by $`K_L`$. Different rows after merging duplicates have disjoint supports. Consequently

```math
 r=\frac{|\pi_L C|}{|K_L|}
   =\frac{|\pi_L C|\,|\pi_R C|}{|C|}.
```

This identity identifies four measurements.

* **Coding theory.** The coset identifies which continuations are possible across the cut. There are $`r`$ distinct nonempty continuation sets, the states required at that cut.
* **Information theory.** A uniform codeword has uniform projections. Its mutual information between the halves is $`\log|\pi_L C|+\log|\pi_R C|-\log|C|=\log r`$.
* **Matroid theory.** For a linear code over $`\mathbb F_q`$, $`\log_q r`$ is $`\mathrm{rank}(G_L)+\mathrm{rank}(G_R)-\mathrm{rank}(G)`$ for a generator matrix $`G`$. This is the connectivity function with no added constant.
* **Quantum information.** Normalize the vector of coefficients by $`\sqrt{|C|}`$. Independent row and column permutations put the flattening into $`r`$ identical all-ones rectangles on disjoint blocks. The nonzero squared Schmidt coefficients are all $`1/r`$. The entanglement entropy is $`\log r`$. For context see [Fattal et al.](https://arxiv.org/abs/quant-ph/0406168).

For a binary example use $`C=\{(x,y,x,x+y):x,y\in\mathbb F_2\}`$. Across coordinates 1 and 3 versus 2 and 4 the rank is two. Across 1 and 2 versus 3 and 4 it is four. The same tensor yields one bit or two depending on the cut. Each nonzero Smith factor is one because the rectangles contain a permutation minor. Hence the matrix losses at all finite primes vanish for either flattening. This alone does not determine the unflattened local price.

**Fourier analysis.** The unitary Fourier transform on each factor maps a normalized subgroup indicator to the normalized indicator of its annihilator. Indeed the sum of a character over a finite group is zero unless trivial, when it equals the group order. Applying these invertible local maps cannot change cut ranks over $`\mathbb C`$. The denominators in a unitary normalization can matter at finite places. This is one place where the complex and integral operations separate. See [the code formula and Fourier example](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L6991-L7058) for the stronger spectral assertion.

### 9. Graphs, convex optimization and integral geometry

Let a hyperedge $`I`$ carry $`b_I\ge0`$ units of a label. The weight of a cut $`A`$ is $`f(A)=\sum_I b_I\mathbf1_{\{I\text{ meets both sides}\}}`$. For scalar coordinates $`u_i`$,

```math
 \int_{\mathbb R} f(\{i:u_i>t\})\,dt
 =\sum_I b_I(\max_{i\in I}u_i-\min_{i\in I}u_i).
```

Each edge contributes exactly over its interval of projected values. The right side is convex as a sum of maxima of linear differences. It is the Lovász extension of this symmetric hypergraph cut function. For ordinary edges it is graph total variation. Substitute $`u_i=n_\theta\cdot x_i`$ and integrate over the angle with weight $`1/2`$ to recover $`\sum_I b_I W(I)`$. This proves convexity of the placement cost for shared labels. See [Bach on level sets and submodularity](https://arxiv.org/abs/1012.1501).

**A transport problem.** Fix readers $`x_i`$ and move a common endpoint $`y`$. Minimizing $`\sum_i b_i\|x_i-y\|`$ is the weighted geometric median problem. At a minimizer away from the readers, differentiating gives $`\sum_i b_i(y-x_i)/\|y-x_i\|=0`$. For three equal weights the unit directions there make angles of $`120^\circ`$. This optimizes a star of wires. A multiway label has its own price. In a unit equilateral triangle the optimal star costs $`\sqrt3`$ by symmetry and convexity, whereas the shared bit costs $`3/2`$.

**Linear programming.** With fixed candidate wires and costs $`c_e`$, the requirement $`\sum_{e\text{ crosses }A}x_e\ge f(A)`$ for every cut is a covering LP with $`x_e\ge0`$. Nonnegative weights on cuts with total load at each wire at most $`c_e`$ give a lower bound by summing the constraints. For unit costs on a triangle, weight $`1/2`$ on each singleton cut gives $`3/2`$. For Euclidean costs the line measure gives exactly the distance load on each wire. This is a dual certificate for a relaxation. It gives no construction of a tensor restriction from fractional capacities.

### 10. Statistical mechanics, statistics and learning

The local weights in [equation (5)](height.md#4-equality-stability-and-the-role-of-the-primes) are Gibbs probabilities with base measure $`\pi`$, energy $`v_p(a_i)\log p`$ and inverse temperature $`\lambda/W`$. The second derivative is a negative variance. If all orders agree, the response is linear. Two different orders give strictly negative curvature at every finite scale.

In statistics the same calculation occurs in an exponential family. Write $`\nu_i(t)\propto\pi_i e^{-tb_i}`$. The score $`\partial_t\log\nu_i`$ is $`\mathbb E_\nu b-b_i`$, so the Fisher information is $`\mathrm{Var}_\nu b`$. The curvature in (5) measures how sensitively a local test can distinguish nearby scales. This is a mathematical identity in a finite family.

There is a related learning problem. A model must predict a single distribution over blocks before the cut is revealed. The objective $`\mathbb E_C D(\gamma\Vert q(C))`$ selects the normalized geometric mean of the cut distributions, as in (6). Reversing the divergence gives the arithmetic mean, since $`\mathbb E D(q\Vert\gamma)=\mathbb E D(q\Vert\bar q)+D(\bar q\Vert\gamma)`$ for $`\bar q=\mathbb E q`$. This distinction matters whenever relative ranks vary by cut. It does not imply a performance improvement for a trained model.

### 11. Functional analysis, flags and piecewise linear geometry

For subspaces $`U,V`$ in a common finite-dimensional space, assign a one to each vector in an adapted basis belonging to a subspace and zero otherwise. A basis of the intersection extends to bases of $`U`$ and $`V`$, and their union extends to a common basis. The squared Euclidean distance between the two lists is $`\dim U+\dim V-2\dim(U\cap V)`$. This is a two-level example of a filtration metric. The same basis need not work for three subspaces. Three distinct lines in a plane already rule it out.

In a coordinate model let a chosen subset of directions $`J`$ earn $`\sum_{i\in J}(a_i+t)`$, where $`a_i`$ includes a fixed penalty for missing a target. Optimizing gives

```math
 P(t)=\max_J\sum_{i\in J}(a_i+t)=\sum_i\max(0,a_i+t).
```

This convex function is a support function restricted to a line. Its slope jumps at $`-a_i`$ by the multiplicity of $`a_i`$. For levels $`-2,0,3`$ its breakpoints are $`-3,0,2`$. Thus the distributional second derivative recovers the levels with multiplicities. This is an elementary version of extracting a distribution from a variational problem, with a parallel in tropical geometry. The general bundle pressure has compatibility constraints absent from the coordinate calculation.

### 12. Topology and homological algebra

An integer boundary matrix has Smith factors. For a circle subdivided into three edges the nonzero factors of the incidence matrix are $`1,1`$. For the cellular boundary $`C_2\to C_1`$ of the real projective plane the matrix is $`[2]`$. Its rational rank is one, and its loss at two is $`\lambda\log 2`$ at unit distance. It detects the order of the torsion in $`H_1`$ in this example.

More generally a complex of finite free abelian groups gives an exact sequence

```math
0\longrightarrow H_k\longrightarrow
 C_k/\mathrm{im}\,\partial_{k+1}\longrightarrow
 \mathrm{im}\,\partial_k\longrightarrow0 .
```

The last group is free. Hence the torsion subgroup of the middle term equals that of $`H_k`$. The product of the nonzero Smith factors is its order. Differentiating the sum of prime losses for $`\partial_{k+1}`$ at zero gives $`\log|\mathrm{Tor}\,H_k|/r`$ for positive rational boundary rank $`r`$. The unnormalized quantity obtained by multiplying by $`r`$ is invariant under subdivision, while $`r`$ itself may change. This connection needs only the two-site rule.

## III. Questions for further research

| Question | A first test | What would settle the proposed extension negatively |
| --- | --- | --- |
| Does the corrected inequality in [the paper](height.md) extend beyond the closure class? | Analyze a signed code under the actual local maps at a prime dividing the alphabet size. | A forced loss exceeding the corrected height for every admissible simultaneous system. A large loss for one arbitrary cut is insufficient. |
| Which families of block tensors keep exact agreement between the cut integral and spectral values under all direct sums? | For each pair compare their cut-rank ratios. Equation (6) settles finite lists whose individual values already agree. | A single nonconstant ratio on positive-measure cuts rules out closure of that family. |
| Can all finite scales recover the distribution of prime orders? | For one integer diagonal and one prime, exponentiating the negative loss recovers a polynomial in $`p^{-\lambda/W}`$ with the normalized multiplicities as coefficients. | In this diagonal case the answer is yes by polynomial uniqueness. For more general blocks, distinct order assignments with identical weighted histograms already defeat recovery of the block labels. |
| Does a flag comparison reduce to one common coordinate model? | Try three lines in a plane before introducing any geometry of numbers. | Pairwise adapted bases do not imply a simultaneous one. Any proposed reduction needs hypotheses ensuring a common splitting. |

### Reading the citations

Links to TeX identify source lines at [OpenAI commit 25d68c0](https://github.com/openai/math/commit/25d68c071b4859f800ddbe07a3d51f37830104d2). For a large manuscript GitHub may truncate the source view. Its raw file retains the numbered lines. The [upstream catalogue](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/CONTENTS.md#family-382) links the PDFs. The [formalization scope](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/382.md) distinguishes individual target statements from the general tensor and Hodge comparisons. These reading notes do not certify the preprints.
