# 27. Comparing two orders of modification

## 27.1 What reconstruction must preserve

Take a filtration and change a lattice. Do we get the same object if we first pass to the successive quotients and then change their lattices? The obstruction is visible already in two dimensions. In $`\mathbb Z^2`$ the lines spanned by $`(1,0)`$ and $`(1,p)`$ have zero intersection over $`\mathbb Q`$ but equal reductions modulo $`p`$. A cut can gain an intersection on the first piece and lose exactly as much rank on the second. We need an estimate that still works with arbitrarily many pieces.

We state the arithmetic input in enough detail to locate the dependence on the prior construction. Fix the structural data, including field, scale, auxiliary spaces and choices of local reductions. A **history** is a finite succession of local changes by cuts and depths. Write $`d_{\mathcal H}`$ for its degree. A **bin** $`[A,B]`$ has endpoints optimizing $`d_{\mathcal H}(W)+u|W|`$ at $`u=s,s+\delta`$ respectively, $`s,\delta\ge0`$. Use good finite-height boundaries and move cuts invariant under the retained gates and spectator actions. Give the piece $`A\le V\le B`$ degree
```math
d_{\mathcal H}(V)-d_{\mathcal H}(A)+s(|V|-|A|).
```
This is nonpositive by optimality of $`A`$. For the full bin the negative of this degree is at most $`\delta(|B|-|A|)`$ by optimality of $`B`$. Discard zero-mass bins.

**Reconstruction input.** We use the [reconstruction proposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9697-L9753) with a common free ultrafilter on the indices. Such a limit agrees with ordinary convergence and respects finite sums and inequalities. All limits of sequences of models below use this convention. Suppose the maximum bin width tends to zero, retained addresses tend in number to infinity, and all budget coordinates have finite limits. Divide bins into a fixed finite number of groups with positive limiting masses. Each group yields a new folded square. In each group sum ranks and degrees and divide by its mass. Use the following conclusions, derived in Chapters 34–42 under the stated category and tower hypotheses.

Good cuts of bounded aggregate height in the bins are realized isometrically in limiting discrepancy, respecting the lattice, gates and spectator operations. Their images are dense among good cuts. Their output degree is at least the limiting aggregate degree. This comparison still holds after a further modification on these cuts with fixed places and depths and fixed translations. Greatest optimizing cuts pass to those of the output at regular thresholds for such histories. The budgets of the output squares averaged with the limiting masses are at most the input limits, coordinate by coordinate. We will use the name **model** for a square only after checking its Gaussian family.

## 27.2 Compactness for observations

First take a sequence of models, the empty history and just the whole interval at width zero. We need to know which states can be followed to the output. Assume bounded heights and uniformly integrable squared scores along the chosen limit, meaning bounded second moments and
```math
\lim_{M\to\infty}\lim_i\int_{|x|>M}x^2\,d\rho_i=0.
```
Here $`\rho_i`$ is the score law. Mere boundedness is insufficient. A score of size $`\sqrt i`$ on mass $`1/i`$ and zero elsewhere converges in law to zero but has constant squared norm one.

Clip to a fixed large interval and sample levels on a fixed fine mesh by the average-height argument of Section 26.2. Each sampled cut has bounded height since each mesh interval has fixed positive width. These finite lists therefore pass through reconstruction, including all pair intersections. The pair laws of the resulting simple flags and their distances are exactly the limits. The height is at most the limiting height before approximation. Finer approximations give a Cauchy family, since the pair distances of any two approximations pass to the limit and the clipping and mesh errors tend to zero. Completeness gives the desired state and lower semicontinuity preserves the height bound. The construction is isometric on these families modulo distance tending to zero. It preserves dilations and segments by the metric formula and uniqueness of geodesics. Indeed sums have uniformly integrable squares, as
```math
(|x+y|-2M)_+\le(|x|-M)_++(|y|-M)_+,
```
and the squared tail beyond $`2M`$ of a scalar is bounded by four times its squared clipping error at $`M`$.

For simple inputs in a fixed score grid the optimized outputs have bounded scores by monotonicity and translation and bounded height by Section 26.6. Translate to nonpositive scores, retaining even empty score positions so that the histories have fixed depths. At thresholds regular for the output and continuous for the limiting score law the optimizer assertion identifies the two flags. Indeed their levels have bounded heights by the maximizing inequality, and the limiting score law exists on the bounded interval. Such thresholds are dense by the delay theorem. Left continuity finishes the identification. For general inputs use the distance bound of Section 26.5 on both sides. Uniform integrability of the optimized outputs follows too, by approximation in root mean square by uniformly bounded scores. Each fixed Gaussian vector has the same law and zero height at every sufficiently late index. Its defining metric and gate identities therefore pass to the limit. This gives the model compactness needed in Chapter 29. Compare the [limit argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10317-L10394).

## 27.3 Two choices of filtration

Work now with repeated copies of one full model, keeping cofinitely many addresses. The formulas use $`p`$ for the prime of the later modification.

**Slice.** Let $`U`$ be a height-zero state fixed by all gates on the retained addresses. It must be compatible with each surviving opposite Gaussian pair as in Section 25.2. Take a continuity threshold with $`0<|U_c|<1`$. The two bins are $`[0,U_c]`$ and $`[U_c,1]`$ with empty history, zero widths, and separate groups. All three boundaries are optimal at zero because their heights vanish. In the formulas below set $`D_i=D=0`$ and $`L_i=L=0`$.

**Twist.** Choose a tuple $`D`$ fixed by all surviving gates. At $`p`$ require height zero. At an auxiliary prime $`q\ne p`$ use a constant tuple with common value of finite height. Put $`L=\lambda_D`$ using the twisting prime. Assume that each surviving chamber pairs to zero with $`L`$ and with each $`D_v`$. Approximate $`D`$ by simple tuples $`D_i`$ sampled from its finite-height levels and the endpoints. Require the sampled levels at $`p`$ to have height zero. Subtract a common $`c_i`$ making all scores nonpositive and perform the resulting history. Use greatest optimizers at a grid of delays from zero through the entire range, with mesh tending to zero. Include the zero cut as initial boundary, since it also optimizes at zero. This includes any mass of delay zero. All bins form one group. Invariance follows from the greatest optimizer rule. The flag $`L_i`$ with bin score $`c_i-s`$ differs from $`\lambda_{D_i}`$ by at most the mesh in norm of the score difference. Thus $`L_i\to L`$.

**The comparison map.** In a bin send $`W`$ to $`((W\wedge B)\vee A)/A`$. Section 20.6 shows that grading preserves total rank and contracts discrepancy and flag distance. The total law of each score is unchanged. In the slice the upper-bin ranks are $`|W\wedge U_c|`$, so the two normalized laws are exactly the conditional laws given the two events in the pair law with $`U`$. In a twist the pairing with the bin scores is exact, since summing ranks up to each boundary recovers the intersection with that boundary. We now justify passage to the output.

## 27.4 The degree gain pays for every split

Use $`\beta_i`$ for total degree on the bins, including the shifts and using original masses. For a finite-height good cut $`W`$ put
```math
\gamma_i(W)=\beta_i(\operatorname{gr}_i W)-b_{D_i}(1_W)
+\langle L_i,1_W\rangle.
```
At a split by $`J`$, denoting the current degree by $`d`$, the new degree before shifts is $`d(W\wedge J)+d(W\vee J)-d(J)`$. Its increase is nonnegative by supermodularity. These increases telescope along the filtration. Subtracting $`c_i`$ initially and adding $`s`$ on each bin contributes exactly $`-\langle L_i,1_W\rangle`$. Thus $`\gamma_i(W)`$ is the sum of the increases. In particular
```math
0\ge\beta_i(\operatorname{gr}_i W)\ge
b_{D_i}(1_W)-\langle L_i,1_W\rangle .
```
The right side has finite limit. Reconstruction now applies to these graded cuts, also in a single group since the limiting masses are positive and the bin heights nonnegative. Extend the resulting map by discrepancy contraction and density to good cuts. It intertwines the retained actions. Applying it on levels gives a map $`G`$ on states. To see the law and distance assertions pass, first use finite chains of levels, then clip and round with errors measured in the original, unchanged marginal laws. In the product the squared metric and laws are weighted by the masses.

For a level $`W`$ of a height-zero $`X`$ orthogonal to $`L`$ and every $`D_v`$, Section 26.6 makes the right side tend to zero. Both $`\gamma_i(W)`$ and the bin heights therefore tend to zero. We get $`h(GX)=0`$ by the degree inequality for realized cuts. This holds for every height-zero $`X`$ in a slice. In a twist we shall apply it to surviving chambers and to the entries of the next tuple.

## 27.5 The second modification

Let $`C`$ be a height-zero tuple at $`p`$ with each entry orthogonal to $`L`$ and each $`D_v`$, vacuous for slicing. A prime denotes quantities in the reconstructed output, with weighted averages in the two-group case. At different primes $`C+D`$ denotes the union of the two tuples. Our goal is
```math
b'_{GC}(GX)\ge b_{C+D}(X)-\langle L,X\rangle .
```
This is the critical comparison. Grading can increase an intersection, so interchanging the two procedures by assertion would be invalid.

**One split.** In any fixed reduction window at $`v`$, compare the graded reduction of $`W`$ with reduction of its graded pieces. On the intersection piece the former contains the latter, with excess $`e`$. On the quotient it lies inside the latter by inclusion of the reduced join. Total lengths agree, so the deficiency there is exactly $`e`$. The local degree rule of Section 26.3 bounds $`\alpha_v e`$ by the supermodular gain at this split. For a succession of splits the interval reductions are consistent and later grading contracts directed gaps. The triangle inequality bounds either directed gap, multiplied by $`\alpha_v`$, by $`\gamma_i(W)`$. No multiplier counting the bins occurs.

**A fixed second history.** First use a simple $`H`$ with levels from $`C`$ and the endpoints. Modify by $`H`$ before grading. At the same prime the composition rule of Section 26.3 applies to $`H,D_i`$. At separate primes the local changes are independent. Repeat the supermodular calculation using these new lattices. The total shifted degree on the induced bin lattices is at least
```math
b_{H+D_i}(1_W)-\langle L_i,1_W\rangle.
```
This calculation only needs finite degrees on the old boundaries, not their optimality for the second history.

Let $`M`$ be the induced lattice and $`N`$ the one obtained by modifying on the bins with $`\operatorname{gr}_i H_v`$. In a fixed window containing zero and all scores of $`H_v`$, induction on the quotient is grading the lattice sum of Section 26.2. For each summand grading respects its subwindow by exactness. Grading a sum contains the sum of the gradings. Thus the directed gap $`D(N,M)`$ is at most the sum of the directed errors for these finitely many summands, by subadditivity under joins. Both index changes are $`\tau(H_v)`$, so the reverse gap is the same. We have proved
```math
\alpha_v\Delta(N,M)\le 2\sum_{t\ {\rm a\ score\ of}\ H_v}
 \gamma_i((H_v)_t)\longrightarrow0.
```
Here the zero-deficit conclusion applies to the levels of the modifying tuple, even though the test cut $`W`$ can have positive height. Index change on any cut differs by at most the discrepancy, by comparing through the intersection of the two lattices. Thus the indicated lower bound survives replacement of $`M`$ by $`N`$ in the limit.

**The order of limits.** With $`H`$ fixed, apply the further-history clause of reconstruction. Use continuity of the indices to get the desired inequality with $`H`$ at every finite-height indicator. For the full cut equality follows by the trace formula, so subtracting its contribution on negative levels is legitimate. Integrate on simple tests and then approximate finite-height tests with converging heights. Upper semicontinuity of the output degree gives the correct direction. Infinite input height is automatic. Finally let $`H\to C`$. At $`H=0`$ the inequality already gives finite height of $`GX`$ for finite-height $`X`$, and the remaining terms are continuous in the tuple. A growing number of scores before the bin limit would require a new bound for the sum of the errors.

**Check.** Suppose each of $`i`$ levels has gain $`1/i`$. Even the largest gain tends to zero, yet their sum stays one. Explain why fixing the second history prevents this failure. The number of levels in the last display is then constant, independently of the number of bins.

**Sources and verification.** Compare [grading and its gain](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10395-L10524) and [the second modification](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10526-L10669). [Vertical.lean](../../lean/Vertical.lean) checks the factor of two and the squeeze on the degree gain over rational numbers. Chapter 28 turns the inequality into the comparison used to select a model.
