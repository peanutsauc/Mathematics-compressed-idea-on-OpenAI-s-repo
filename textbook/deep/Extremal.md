# 29. Selecting a model that survives conditioning

## 29.1 Why minimizing one number can fail

Suppose two pieces have budget vectors $`(0,2)`$ and $`(2,0)`$. Their equal mixture has budget $`(1,1)`$. A bound on total cost survives, but a bound of one on the first coordinate fails for the second piece. Even exact preservation of the sum of the coordinates misses this failure. Our goal is to choose the initial point of comparison so that a split cannot hide changes in any coordinate.

The structural parameters remain fixed. A **budget** $`b`$ is the vector of countably many nonnegative bounds recorded for a model, including the costs of its prescribed auxiliary measurements. Coordinates can be padded by zeros. We use the [arithmetic budget coordinates](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8398-L8437) only through their order, their finiteness and the bounds of reconstruction. For each scale appearing in
```math
\mathcal G_m=\{\exp(-m-j/m):0\le j<m^2,\ j\in\mathbb Z\}
```
fix $`u_s`$, a finite nonnegative linear combination of coordinates. For a model of budget $`b`$, call $`s`$ good if $`u_s(b)\le21`$. Write $`A_m(b)`$ for the grid average of $`u_s(b)`$.

**Existence assumption.** At least one full model has budget $`b_0`$ with $`A_m(b_0)\le1`$ for every $`m`$. We assume the operations in Chapters 26–28 apply to the models with these structural parameters. We need to keep the same $`u_s`$ through all changes of model. The construction below allows infinitely many useful grids in the selected model. It does not require the original pointwise bounds to survive.

Let $`\mathcal B`$ consist of all finite vectors in the sense of coordinatewise finiteness that dominate some model budget. It is upward closed. It is closed in the product of countably many copies of $`[0,\infty)`$. Indeed if $`b_j\to b`$ coordinatewise, choose model budgets dominated by $`b_j`$. Each coordinate has a finite ultralimit at most the corresponding coordinate of $`b`$. Section 27.2 gives a model with budget at most the resulting vector. Sequential closure suffices because the product is metrizable.

One can work within a set of models. Start with the initial model, adjoin representatives witnessing the three operations for every instance from the current set, and iterate through all countable ordinals, taking unions at limit stages. Choose witnesses of least possible set-theoretic rank if necessary. Each operation uses at most countably many models. Their stages have countable supremum, so the union is closed under taking the required witnesses.

## 29.2 A probability measure that forces rigidity

Call $`b`$ extremal here if, for $`a,c\in\mathcal B`$ and $`0<t<1`$,
```math
b\ge ta+(1-t)c\quad\Longrightarrow\quad a=c=b .
```
Convexity of $`\mathcal B`$ has not been assumed. We will optimize over probability measures on it. This step also handles the lack of one common upper bound on all budgets.

Take its compact closure $`K`$ in $`[0,\infty]^{\mathbb N}`$ and consider probability measures $`\pi`$ on $`K`$ with $`\int b_j\,d\pi\le(b_0)_j`$ for every coordinate $`j`$. This condition is weakly closed by testing all continuous truncations $`\min(b_j,M)`$ and using monotone convergence. Every such measure is concentrated on finite-coordinate vectors by countability. Those vectors of $`K`$ belong to $`\mathcal B`$ by closedness. The point mass at $`b_0`$ is feasible. By weak compactness of probabilities on a compact metric space there is a maximizer of
```math
\int r(b)\,d\pi,\qquad r(b)=\sum_{j\ge1}2^{-j}e^{-b_j}.
```
The series converges uniformly on $`K`$ with $`e^{-\infty}=0`$. On finite coordinates it is strictly decreasing in each coordinate and strictly convex between distinct vectors, because a single differing coordinate already gives strict inequality.

**Why almost every budget is extremal.** Failure at $`b`$ supplies $`a,c,t`$ for which
```math
r(b)<t r(a)+(1-t)r(c).
```
If $`a\ne c`$ use strict convexity and monotonicity. If $`a=c\ne b`$ use strict decrease. For each integer $`k\ge2`$ consider all quadruples in $`K^3\times[1/k,1-1/k]`$ satisfying the domination and having gain at least $`1/k`$. This set is compact. Addition with these positive weights is continuous in the extended coordinates. Its projection onto the first coordinate is compact. The countably many projections cover all failures.

If a projection has positive measure, lift the restricted measure to the compact set of witnesses. To see that this is legitimate, partition the projection into finitely many Borel pieces of diameter at most $`1/n`$, concentrate each piece at one point and choose one witness there. A weak limit of a subsequence of these finite lifts projects to the prescribed measure, by uniform continuity of every continuous test. Since the first coordinate is finite almost surely, both other budgets are finite almost surely by domination.

Replace that part of the original measure by the mixture $`t\delta_a+(1-t)\delta_c`$ integrated against the lift. The total mass is unchanged, coordinate means cannot increase and the objective gains at least the replaced mass divided by $`k`$. This contradicts optimality. Thus every projection has measure zero.

Since $`u_s`$ has nonnegative coefficients, $`\int A_m\,d\pi\le1`$. By Fatou, $`\int\liminf_m A_m\,d\pi\le1`$. In particular $`\liminf_m A_m<2`$ on a set of positive measure. Choose an extremal $`b_*`$ there. It dominates a model budget, and taking that budget twice in the definition forces equality. Thus $`b_*`$ is realized. There are infinitely many $`m`$ with $`A_m(b_*)\le2`$.

Apply extremality to the conclusions of reconstruction. Compact limits and twists with cofinite surviving addresses from models at $`b_*`$ still have budget $`b_*`$. Both components of a genuine slice do too. We have obtained a nonempty class closed under exactly the changes we shall use.

## 29.3 An optimization order on expressions

A **presentation** specifies the gate and finite coordinate vector for each chamber at each place over $`p`$. Call $`\lambda_C`$ an atom with that presentation. A **term** is an atom, a nonnegative multiple of a term, or the sum of two terms with specified parentheses. Its support is the union of addresses in its presentations. There are countably many rational terms since coordinates, dilations and finite gates can all be enumerated. They are dense in the family of terms with real parameters, by the chamber isometry, continuity of addition and Section 26.5.

First maximize
```math
\mathcal E=\tfrac12\sum_j w_j\|\lambda_{C_j}\|^2
```
over models with budget $`b_*`$. List rational presentations, keeping distinct presentations even when their values agree in a particular model. Take $`w_j`$ proportional to $`2^{-j}/(1+R_{C_j}^2)`$, starting at $`j=1`$. Their normalizing factor is positive and independent of the model. These weights are strictly positive, sum to one and give uniformly summable tails by the vertical norm bound.

Among maximizers successively minimize squared distances between all pairs of rational terms and maximize integrals of a countable determining family of bounded continuous score tests on every rational term. Compactly supported piecewise linear functions with rational breakpoints and values suffice, by uniform approximation of continuous compactly supported tests. Interleave the two lists. Before using any sum, insert the distance test between its summands, first doing the same for the proper subexpressions of these summands. The recursion terminates because the expressions are finite.

For example, before testing the law of $`(a+b)+(2c+d)`$ we need distances for $`(a,b)`$, $`(2c,d)`$ and $`(a+b,2c+d)`$ in that order, allowing the first two to be exchanged. Optimizing just the distances of pairs of atoms leaves the last step unsupported. A map that preserves distances from the origin need not preserve arbitrary midpoints. On the real line $`G(x)=|x|`$ preserves norms and contracts distances but takes the midpoint of $`-1,1`$ to zero although both images equal one.

**Attainment.** At each finite stage choose models approaching the desired supremum or infimum. A fixed chamber has the same Gaussian law in all of them and height zero. By Section 27.2 its atom therefore passes to the limit, as do finite terms, distances and continuous bounded score tests. The uniform energy tail permits passing to the infinite sum by truncation. Previous optima survive, and the new optimum is attained. Finally take a limit of models realizing the first $`n`$ optima as $`n`$ tends to infinity. Every fixed test eventually has its prescribed value. Use this one selected model for all subsequent comparisons.

## 29.4 The transfer theorem

Fix a twist or a slice retaining cofinitely many addresses and identify the original list of addresses bijectively with the survivors. Use this same identification for all weights and tests. On any finite support the relabeling extends to a finite permutation. Consequently each individual observation, and hence the energy, retains its numerical value in the original model. We can evaluate exactly the same presentations in each output model, which has budget $`b_*`$.

Write $`G`$ for the contraction, using the weighted product for a slice. It fixes zero since it preserves norms. It commutes with nonnegative dilations. For $`0\le t\le1`$ the distances of $`G(tx)`$ to $`0,Gx`$ are bounded by $`t\|x\|,(1-t)\|x\|`$, whose sum equals the distance between the endpoints. Thus it lies at the specified point of the unique segment. For $`t>1`$ apply this result to $`tx`$ at $`1/t`$.

Use $`Y_C=\lambda'_{GC}`$ and $`r_C`$ from Section 28.6. Polarization and maximal energy give
```math
\begin{aligned}
\sum_C w_C\left(\tfrac12d(Y_C,G\lambda_C)^2+r_C\right)
&=\tfrac12\sum_C w_C(\|Y_C\|^2-\|\lambda_C\|^2)\\
&\le0 .
\end{aligned}
```
Both sides converge absolutely by $`\|Y_C\|,\|G\lambda_C\|\le R_C`$. For a slice the right side uses the weighted average of the two output energies.

**Theorem.** If $`\sum_C w_C r_C\ge0`$, $`G`$ carries every surviving term to the term with the same presentation in the target. In each output component, every distance between surviving terms and every single-term score law agrees with its original value.

**Proof.** The comparison forces each atom distance to vanish, since all weights are strictly positive. It also forces equality of energies. Each component individually achieves the maximum, since none can exceed it and every component weight is positive.

Induct along the ordered tests. At any step $`G`$ transports the terms in the test. This follows by structural induction. Atoms and dilations were handled above. At a sum the previously optimized distance between the summands is unchanged in each component, hence in the product. A contraction preserving this distance sends their midpoint to the midpoint by the triangle inequality and uniqueness. Dilation by two then transports the sum.

At a distance minimization each component has distance squared at least the old minimum because it satisfies all preceding optima. Their average is at most that minimum by contraction and transport of the terms. Equality follows separately. At a law maximization each component test is at most the old maximum and their average equals it by preservation of the total score law. Again equality follows separately. This completes the induction. The determining tests recover each score law. Approximation of the finitely many parameters extends the conclusion to real terms, using the pair law to bound the Wasserstein distance of the marginal scores by flag distance.

## 29.5 What the induction does and does not recover

The argument preserves distances and all single-term laws. It has not produced a simultaneous classical law for arbitrarily many terms. We will use the conditional law of one term at a time. Nor is it enough to have equality of energy after a change of model. The sign of the weighted pairing discrepancy is what rules out cancellation in the comparison.

[Terms.lean](../../lean/Terms.lean) separates the structural induction from the proof that earlier comparisons passed. `Ready` records a distance equality for every internal addition of a tree. The carriers can be different types. The sum rule is the geometric consequence just proved for a pair whose distance is preserved. This proof works for arbitrary finite depth.


```lean
theorem transfer (M : Model A X) (N : Model A Y) (G : X → Y)
    (atoms : ∀ a, G (M.atom a) = N.atom a)
    (radial : ∀ r x, 0 ≤ r → G (M.scale r x) = N.scale r (G x))
    (sum : ∀ x y, N.dist (G x) (G y) = M.dist x y →
        G (M.add x y) = N.add (G x) (G y))
    (t : Term A) (ok : Ready M N t) :
    G (eval M t) = eval N t := by
  induction t with
  | atom a => exact atoms a
  | scale r t ih =>
    obtain ⟨pos, h⟩ := ok
    rw [eval, eval, radial _ _ pos, ih h]
  | add u v hu hv =>
    obtain ⟨l, r, eq⟩ := ok
    have dist : N.dist (G (eval M u)) (G (eval M v)) =
        M.dist (eval M u) (eval M v) := by
      rw [hu l, hv r, eq]
```

**Exercise.** Suppose the two components have weights $`1-\epsilon,\epsilon`$ with $`0<\epsilon<1`$. Their objective values are at least a common minimum $`m`$ and the weighted average is at most $`m+\eta`$. How far above $`m`$ can the second lie? Subtract $`m`$ and drop the first nonnegative summand. The sharp bound is $`\eta/\epsilon`$, attained when the first value equals $`m`$. This explains the importance of exact equality for rare conditioning events.

**Sources.** Compare [budget selection](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43629-L43723), [the ordering of the optima](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43724-L43787) and [the comparison theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43788-L43860). The finite list lemma `atoms_exact` implements the positive-weight step. The countable sum in this chapter uses the additional tail argument above.
