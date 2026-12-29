# 34. What an arithmetic square must do

## 34.1 Two theorems to reconstruct

Chapter 27 assumed that successive quotients could be assembled into a new square. Chapter 33 assumed one could build a first square with controlled degrees. We now work backwards through those assumptions. The same four observations will test both constructions. Can we read the rank from large widths, recover the degree as an intercept, recover the correct image at a fixed width and keep the same local digits?

**Reconstruction problem.** Given a sequence of folded squares with fixed structural data, cut each into finitely many intervals by optimizing a degree after local modification. Suppose their maximum delay widths go to zero. Preserve a fixed finite number of groups of positive limiting mass. Produce a folded square for each group, with the degree, cut, budget and further-modification conclusions in Section 27.1. Chapters 34–42 give the argument under the category and local arithmetic inputs specified there.

**Existence problem.** Begin instead with the preliminary arithmetic spaces carrying lengths, degrees, matrices and measurements. Construct a full model of the kind used in Chapter 33. Chapters 43–48 derive this implication with the simultaneous arithmetic construction and estimates listed there as inputs. One implication cannot replace the other. Reconstruction has to work on later quotients whose sizes are unknown when the first model is chosen.

## 34.2 Cuts, lengths and errors in equations

Work in an abelian category with a nonnegative real additive length. We use ordinary exact sequences and the correspondence between subobjects of $`B/A`$ and intermediate objects $`A\le U\le B`$. The word **cut** means a subobject. Length is **strict** if only the zero object has length zero. A useful first model is finite-dimensional vector spaces with dimension divided by a common positive scale. A tuple denotes a finite direct sum.

Write $`D(U,V)=|U|-|U\wedge V|`$ and $`\Delta(U,V)=D(U,V)+D(V,U)`$. The first number is the length lost by imposing membership in $`V`$ on $`U`$. By the isomorphism $`U/(U\cap V)\simeq(U+V)/V`$ the same number is the growth of $`V`$ on adjoining $`U`$. For a fixed map $`f`$ the quotient of $`fU`$ by $`fU\cap fV`$ is a quotient of $`U/(U\cap V)`$. For inverse images the corresponding quotient injects into $`U/(U\cap V)`$. Thus both operations contract $`D`$. As in Chapter 20 the triangle inequality follows by passing through a triple intersection. For meets the two changes can be charged one at a time,
```math
D(U\wedge V,U'\wedge V')\le D(U,U')+D(V,V').
```
Indeed the first error is bounded by the loss on imposing $`U'`$ and the second by the loss on imposing $`V'`$.

A **positive primitive formula** builds a system of linear equations with prescribed cut predicates, using conjunction and existential quantification. A graph can be a predicate. Pull back each predicate by the tuple of its arguments, intersect, then project away the quantified variables. The preceding estimates show by induction that leakage of the resulting cut is bounded by the sum of the input leakages counted with occurrences. The formula must be fixed. For example, changing $`U`$ to $`U'`$ in the predicate $`x\in U`$ and $`y\in U`$ changes the cut $`U\oplus U`$ by exactly twice the original leakage. A small error repeated an unbounded number of times can survive a limit.

**Application.** The image of a matrix on $`U`$ is defined by the existence of an input in $`U`$ whose pair with the output belongs to its graph. The condition that an output be the sum of two such images can be expressed using two inputs and one sum equation. Consequently it makes sense to transport these operations by a map first defined on a dense family, once we know it respects these particular graphs. [Degree.lean](../../lean/Degree.lean) proves the error bound for expression trees of arbitrary depth with contracting unary and additive-error binary operations.

## 34.3 The degree axiom and a reduction that gains rank

A bundle is a labelled global object. Its cut degree is upper semicontinuous for $`\Delta`$, bounded above, zero at zero and finite on the whole object. The value $`-\infty`$ is allowed on other cuts. Direct sums add degrees. Permuting coordinates and adding one coordinate to another with the same label preserve degrees. A finite-degree cut is a subbundle. Degrees on intervals are computed by subtraction.

At a place $`v`$ of weight $`m_v>0`$ a bundle has a **tower** of reductions on bars $`[a,b]`$. Think of a filtration by lattices $`F_a\supseteq F_b`$ with bar $`F_a/F_b`$. An intermediate depth gives an exact sequence of the two subbars, with the deeper part a subobject. Translations identify bars with their shifted versions under the specified local action. Reduction respects order, sums of tuples and the elementary coordinate operations. On a bar of duration $`d`$ the reduction of $`X`$ has length $`d|X|`$. This implies a $`d`$-Lipschitz bound on leakage, since reduction of the intersection lies in the intersection of the reductions.

The essential arithmetic inequality is **separation with rebate**. Project $`X\le A\oplus B`$ to $`B`$, with kernel $`K`$ and image $`Q`$. At any chosen bar the induced map $`\overline X/\overline K\to\overline Q`$ has equal-length source and target. Write $`e_v`$ for its cokernel length. For any finite choice of places and one bar at each,
```math
\deg X+\sum_v m_v e_v\le\deg K+\deg Q.
```
Apply this to $`U\oplus V`$ after the invertible shear $`(x,y)\mapsto(x,x+y)`$. The kernel identifies with $`U\cap V`$ and the image with $`U+V`$. Locally the kernel of addition has length $`|\overline U\cap\overline V|`$. Removing the true reduced kernel leaves precisely the excess intersection. Thus
```math
\begin{aligned}
&\deg(U\cap V)+\deg(U+V)-\deg U-\deg V\\
&\qquad\ge\sum_v m_v\big(|\overline U\cap\overline V|-|\overline{U\cap V}|\big).
\end{aligned}
```
All the terms on the right are nonnegative. In the two-line example of Section 27.1 the reduced kernel has gained one dimension, so an unweighted one-dimensional defect would cost at least one unit of degree in that normalization. Equality in the degree comparison forbids every such excess at every positive-weight place.


## 34.4 How a degree becomes an exactness test

Define the pole of a global arrow $`f:A\to B`$ by $`p(f)=\deg A-\deg\Gamma_f`$. Projection of the graph to $`A`$ gives $`p(f)\ge0`$, with infinite pole allowed. A rational arrow has finite pole. It is integral if its pole is zero. In that case separation with rebate makes the reduced graph a graph on every bar. This explains why a global isomorphism can fail to identify two bundles. The inverse must also have zero pole. For a bijection the graph of the inverse is the same cut after swapping coordinates. Thus integrality in one direction and equality of whole degrees suffice.

A bundle of degree zero is semistable if every cut has nonpositive degree. A neutral cut is a cut of degree zero in such a bundle. The direct sum of two semistable bundles of degree zero is again one, by projection. If $`X`$ is neutral in their sum, both terms on the right of separation must be zero. Every defect vanishes. In particular projection takes a neutral cut to a neutral cut and its reduction to the exact local image. Apply the shear argument to two neutral cuts. Their meet and join are neutral and reduce to the meet and join on every bar. Iterating proves the assertion for each fixed positive primitive formula with neutral graphs. Here is the sign calculation.


```lean
theorem rebate_vanishes (k q defect : Rat)
    (sep : defect ≤ k+q) (hk : k ≤ 0) (hq : q ≤ 0)
    (pos : 0 ≤ defect) : k = 0 ∧ q = 0 ∧ defect = 0 := by grind
```

We use the ambient constructions of [intervals and towers](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6429-L6606) and the [graph and lattice calculus](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6607-L7018) as background. In particular neutral objects admit exact calculations by kernels and images, and an exact faithful embedding into modules when needed. A bar calculation below uses finite subquotients. It makes no assertion that an arbitrary infinite inverse limit is exact.

## 34.5 The data to check in a basic square

Fix a finite Galois field $`K`$ over the rationals, of degree $`n_K`$. At $`q`$ the vertical weights are $`\alpha_v=[K_v:\mathbb Q_q]/n_K`$ and the horizontal weights are $`1/n_K`$ on embeddings $`u`$ into an algebraic closure of $`\mathbb Q_q`$. A branch is a Galois element $`\sigma`$. Precisely $`n_K\alpha_v`$ composites $`u\sigma`$ induce $`v`$. The unramified rational primes supply the active vertical places. Fix an infinite scale $`n`$, and an internal power of two $`N`$ of spectator coordinates with $`\log N=o(n)`$. Normalize logarithms of coefficient sizes by $`n`$ and take standard parts. The [operator rules](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7237-L7265) bound costs of sums by the larger cost and costs of products by the sum. A vertical operator acts uniformly over branches. The branch ring allows separate choices.

**Tape.** The horizontal semistable bundle $`V[w]`$ has degree zero and length $`w\ge0`$. An operator of cost $`c`$ acts integrally when width increases by at least $`c`$. The unit gives prefix inclusions. For a power $`z=q^k`$ of cost $`d`$ the map $`(x,y)\mapsto x+zy`$ identifies $`V[d]\oplus V[w]`$ with $`V[d+w]`$.

**Slot.** For a band $`0<a<b`$, thickness $`t>0`$ and $`\rho=\log(b/a)\le0.54`$, put $`\mu=t\rho`$ and $`\nu=t(1/a-1/b)`$. The target $`S`$ has length $`\mu`$, equally divided among the branches. A rectangular spectator matrix has image length on one branch equal to $`\mu/n_K`$ times its internal rank divided by $`N`$, taking standard part. Evaluation intertwines the actions. At width $`\mu`$ it is an isomorphism of underlying objects. The bundles $`S[w]`$ exist at every signed width with the same reductions. Evaluation is integral at matching widths. Transitive restrictions to thinner listed slots commute with evaluation and the branch action and specialize on bars. The countable slot list has unbounded lengths.

**Local structure.** The vertical action respects canonical lattices at allowed widths. Full separation permits the entire branch action by enlarging the lattice above ramified $`q`$ by depth at most $`2tR_q/a`$, where $`R_q`$ is the normalized discriminant contribution. Enlargements respect restrictions. Local matrices act on the separated towers. Matrices constant on each inertia block preserve the canonical lattice. In either system multiplication by $`z`$ identifies width $`w`$ with width $`w+d`$ after replacing the target lattice $`F`$ above $`q`$ by $`zF`$. Away from $`q`$ it gives a tower isomorphism. Above $`q`$ the requirements are
```math
F_{d/a+c_q}\subseteq zF\subseteq F_{d/b-c_q},\qquad
 c_q=t\log(q)/a,\qquad |F/zF|=d\nu.
```

These are the tests in [axioms A](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7266-L7396). A folded square must in addition tie vertical cuts to the slots as in [axioms B](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8297-L8324). The next five chapters explain how to test that tie. The example to keep in mind is division of a polynomial by a monic polynomial of degree $`\mu`$ in integral units. The remainder is unique at width $`\mu`$. Surjectivity on all polynomials does not determine the remainder lengths on a constrained family.
