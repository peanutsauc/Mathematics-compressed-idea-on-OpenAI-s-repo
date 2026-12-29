# 42. Reconstructing a folded square

## 42.1 The precise claim and its two limits

We now prove the implication used in Section 27.1, under the ambient category and lattice hypotheses of Chapters 34–35. Take a sequence of folded squares with the same field, internal scales, lists of slots and probes. Use finite chains of good finite-height optimizing cuts for good active histories, invariant under the retained gates and spectators, with the same invariance and finiteness on the moves. Retain an increasing payload tending to all addresses. Suppose the largest bin width $`\epsilon_i`$ tends to zero. Divide the bins into a fixed finite number of groups of positive limiting masses. Assume each input budget coordinate has a finite limit. Limits in this chapter use one free ultrafilter unless an ordinary width limit is specified.

**Reconstruction theorem.** Each group gives a full folded square. Bounded aggregate height sequences of good interval cuts are realized isometrically for limiting discrepancy, preserving the specified actions and formulas. The image is dense among the output good cuts. Output degree is at least limiting aggregate degree, also after fixed further moves on realized cuts and fixed final translations. Greatest optimizers pass at regular thresholds for further active histories. For each budget coordinate the weighted sum of output coordinates is at most the limit of the input coordinate.

This is a statement about folded squares. To get the Gaussian family of a model one still needs the additional compatibility studied in Chapters 27–28. The two limits in this proof have a required order. First fix a finite width and take the sequence of squares to its limit. Only then take the width of a register to infinity.

## 42.2 The horizontal limit

In one group take the finite product of its bin categories. Sum lengths and degrees, dividing both by the group mass. The vertical whole now has rank one and each slot has length $`\mu`$. By Chapter 40 the tape length satisfies
```math
w-\epsilon_i\le g_i(w)\le w .
```
By Chapter 41 each normalized coordinate stays bounded because the group mass has positive limit. Affine width dependence bounds the whole degree of every fixed slot label. The uniform lower bound on quotients therefore bounds the degree of each subobject above. For tuples use separation repeatedly. The tapes are neutral. These are the boundedness hypotheses of relaxation in Chapter 35.

Retain the tapes and slots at every fixed width and the required finite diagrams of neutral objects. In strict length the tape now has exactly length $`w`$. The radix maps and critical evaluations were injective. Their source and target lengths now agree, so they are isomorphisms of underlying objects. Radix is also an isomorphism of bundles by neutrality. The rank statement on each slot branch passed exactly from Chapter 41. Each operator identity uses finitely many addresses, hence holds eventually. Every full-separation change and power comparison at fixed parameters occurs in a bounded window, and so passes by exactness and relaxation. This gives all basic-square rules.

The whole critical degree is at most its limiting value by the quotient estimate of Section 35.4. For a probe take the first lattice canonical and the second with precisely its prescribed shrinkages. The probe cut is defined by a fixed finite diagram and the shrinkages are imposed in fixed ramified windows. Apply the two-lattice inequality there. Each output coordinate is at most the limit of the corresponding normalized group coordinate. Multiply by the limiting masses and sum. Chapter 41 bounds the result by the limiting input. Finiteness of the number of groups permits this exchange with the limit.

## 42.3 Constructing a cut from the limits of its sections

Take good bin cuts $`R_i`$ in fixed arity with bounded aggregate height. Write $`r`$ for limiting rank and $`h_*`$ for limiting height. On each fixed tape take the limit of the neutral cuts of sections. They form a module $`T`$ by exactness and the operator rules. Their lengths satisfy
```math
wr-h_*\le g(w)=|T[w]|\le wr .
```
Divide by $`w`$ and now send $`w`$ to infinity. The generic cut $`R`$ has rank $`r`$. Saturation can enlarge the module, so $`h(R)\le h_*`$. This is the reason for a one-sided claim about degree.

Meets commute with formation of these sections. Their heights stay bounded by supermodularity and nonpositive degrees. Thus the realized meet has exactly the limiting rank of the meets. The same is true of the cuts themselves, so discrepancies are preserved. Joins follow by order and equality of lengths. Direct sums and shears are compatible already on sections. For a coordinate projection add the full kernel summand to the original cut and intersect with the target summand. This gives compatibility with projections. Boundedness of heights in this step follows by separation and the bound on whole degrees. A fixed matrix graph on $`j`$ inputs has height at most $`(c+\epsilon_i)j`$ after aggregation. Pairing inputs from shortened prefixes with their outputs gives inclusion of its true graph in the realization. The ranks agree, hence the graphs coincide.

We therefore have a family closed under the formulas of Chapter 34. Define the good cuts as its discrepancy closure. On the family the limits of the bin slot cuts supply realizations scaling lengths by $`\mu`$ and by $`\mu/n_K`$ on each branch. These are well-defined because the same discrepancy scaling holds before taking the limit. The maps and formula identities extend continuously. The power indices also pass on each bounded window.

## 42.4 The two digit cuts could have been different

The new tape defines its own vertical reductions by Chapter 37. Further histories in the bins were imposed using the old ones. Equality of their ranks alone cannot identify these subobjects. Here is the extra intersection argument.

Fix a prime and depth $`d>0`$. Retain the whole joint digit object of the bins, with its maps, as a bounded neutral label. In the limit the width-$`d`$ map to it has kernel zero and both sides have length $`d`$. This identifies the two ambient objects. At larger widths the shifted summand maps to zero. Since the limiting radix map is an isomorphism the map must be the canonical projection. At smaller widths prefix compatibility determines it. The same argument identifies scalar actions by intertwining. Chinese remainder projectors split the places, and coherent powers and prefixes identify suffixes and translations.

Inside this one joint digit object consider the reduction of the realized $`R`$ and the limit of the reductions of $`R_i`$. Each has horizontal length $`dr`$. The digits of $`T[w]`$ lie in both. By Chapter 40 their length for $`w\ge d`$ is
```math
g(w)-g(w-d)=dr+(g(w)-rw)-(g(w-d)-r(w-d)).
```
The two bracketed terms tend to the same finite limit. Indeed $`g(w)-rw`$ is convex as a fixed-width limit of convex functions and bounded between $`-h_*`$ and zero. A positive secant slope would contradict the upper bound at infinity. Thus it decreases to a finite limit. The intersection contains images of lengths approaching $`dr`$, so it has length $`dr`$. Strictness identifies the cuts, and each individual place follows by projection.

**Failure test.** Two lines in a plane have the same dimension. A third line contained in both forces equality. Here the third line is replaced by an increasing family of common images whose lengths exhaust the required length. The calculation would fail with an unbounded loss $`h_*`$ in the rank estimate of Section 42.3.

## 42.5 Closing the argument at regular thresholds

A fixed finite further history on realized cuts is now computed on identical digit windows in the two descriptions. Induced indices pass exactly, as do final translations. Adding the same indices to the already proved degree inequality proves the modified inequality. Membership in the new lattices is a finite test. Hence constrained sections in the output are exactly the limits of constrained sections on the bins.

For an active further history at $`w\ge0`$ the output maximum equals this constrained length by Chapter 38. The aggregate maxima have the very same limit by Section 40.4, since in the product the choices in different bins are independent. Their greatest optimizing cuts have aggregate heights at most $`w`$ times their ranks. They therefore realize a cut. Its rank passes exactly and its modified degree is at least the limiting degree. It attains the maximum because it cannot exceed it. At a regular threshold the least and greatest maximizing ranks agree. Thus the cut is the desired $`H_w`$. At negative thresholds zero is unique.

The evaluation kernels on the constrained sections pass by exactness. Their images lie in the realization of the optimizer just constructed, hence in each greater regular optimizer by nesting. The density criterion of Section 39.1 gives all remaining folded axioms. This proves the theorem. Compare the [statement](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9697-L9753), [horizontal and vertical limits](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10139-L10243) and [digit identification and optimizers](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10244-L10316).

**Where this enters the book.** Section 27.1 may now be invoked with exactly these hypotheses. Nothing in the argument supplied the first folded square. We turn to that construction next.

## 42.6 Three attempts to weaken the hypotheses

**Unbounded height.** Consider $`g_i(w)=(w-i)_+`$. Each profile has limiting slope one. At fixed $`w`$ its limit is zero, whose limiting slope is zero. Thus taking large width first and then taking the model limit gives the wrong rank. In Section 42.3 the bound $`wr-h_*`$ prevents precisely this escape of the entire section space.

**Vanishing group mass.** Give one group mass $`1/i`$ and unnormalized budget one. Give its complement budget zero. The sum is bounded by one at every stage and both satisfy any nonpositive lower bound. Yet the budget per unit mass of the first group tends to infinity. A lower bound proportional to each bin mass permits tiny bins inside a retained group. It gives no uniform upper bound after division by a vanishing group mass.

**An atom at the test width.** Alternate the two unit-mass profiles $`(w-1-1/i)_+`$ and $`(w-1+1/i)_+`$ along even and odd indices. They converge uniformly to $`(w-1)_+`$ on the whole half-line. At width one the right derivatives alternate between zero and one. Along an ultrafilter choosing the first subsequence, the optimizer of the limit at this width has strictly larger rank than the limiting optimizers. At a regular width the sandwich in Section 38.5 rules this out. This example also shows why the image assertion in Section 39.1 is tested at larger regular widths before decreasing to the given width.
