# 51. What a single interval must witness

## 51.1 Two scores with different jobs

Fix one distribution $`\rho`$ on the mesh. An option consists of a primitive stack and a permitted number of copies. Its tape is a width-one object. A cut $`X`$ carries a height $`h(X)\ge0`$. For a generator $`f`$ the length $`|(X+fX)/X|`$ is the rank of the composite $`X\to A\to A/X`$, where the first arrow is the restriction of $`f`$. Thus this number vanishes exactly when $`f`$ preserves $`X`$ in strict length. Define the first score
```math
B(X)=-e_{24}h(X)-e_{21}\sum_f |(X+fX)/X|.
```
The second score measures the expense of transporting $`X`$ to slots. To prevent a collision of letters let $`p_j/r_j`$ denote the critical width of slot $`j`$ in the relevant residue field. The numerator here is a digit count. The station order later called $`k`$ is different. Regroup the $`p_jr_j`$ digits of width $`1/r_j`$ in $`p_j`$ copies of the input into $`r_j`$ consecutive critical sections. Let $`W_j(X)`$ be the degree of their evaluated cut in the canonical slot tuple. Put
```math
D(X)=\frac1{1000}\sum_j\rho_j\frac{W_j(X)}{r_jH_j}.
```
The first score detects a failure of invariance even if evaluation happens to be cheap. The second prevents a short interval from consuming most of the global degree. At this stage even positivity of the degree increment on an arbitrary cut should not be assumed.

The [two-score theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L35519-L35608) supplies supermodularity, additivity on external sums and the compatible choices of near maximizers of
```math
B(X)+B(Y)+D(Y)+(1-t)|X|-(1+t)|Y|,\qquad X\le Y .
```
Here $`0\le t\le 0.1`$ is a penalty parameter. For example, increasing $`t`$ by $`\delta`$ subtracts $`\delta(|X|+|Y|)`$, so the total rank of exact maximizing pairs is nonincreasing. To prove this, write the optimality inequalities at two parameters for the two pairs, then add and cancel the fixed scores. This scalar observation alone gives no lower bound on the width of an interval carrying flags.

## 51.2 Which geometric statement is being used?

The [witness definition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L32195-L32244) asks for two nested cuts $`A\le Z`$ of one option with $`L=|Z/A|\ge 1/e_7`$, $`D(Z)-D(A)\le3L`$, and $`|B|\le e_{10}`$ at the endpoints and every lifted certificate cut. The interval $`Z/A`$ must carry the ray certificate of Section 48.1. Its score statistics use the lengths divided by $`L`$ before passage to $`e_5`$.

Here is the interface with the geometry. A cut of an arrow $`u:E\to F`$ is a pair $`(X,Y)`$ with $`uX\le Y`$. For nested pairs $`(X,Y)\le(X',Y')`$, the induced arrow $`X'/X\to Y'/Y`$ has image
```math
(uX'+Y)/Y .
```
In particular, if the lower pair stays fixed, the image intervals have a common lower endpoint. Increasing the upper pair gives nested images by ordinary inclusion. The flux theorem selects a class of tight pairs mapping onto the coarse lattice. The length of their coarse interval is its flux. A crucial extra conclusion bounds this flux above by the normalized length of the actual image. A lattice map onto another lattice by itself gives no such quantitative comparison.

Use the common graph family of Gaussian extraction. The obstruction theorem with the primitive representation and vertical flux supplies a graph and legal flags for which the mean squared distance of independent vertices exceeds one hundred times the edge mean squared distance by at least $`d^{-C}`$ for some standard $`C`$. The additional hypotheses include the rank identities for masks and activated maps, and the ability to execute the specified comparisons and unary relations on tight lifts. The violation alone is insufficient. Under those hypotheses the [extraction theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L29505-L29579) produces, for a permitted number of copies, a tight interval of flux at least $`d^{-C'}`$ whose **actual** vertical image carries the certificate. This is where we invoke extraction. No minimax argument below will create a Gaussian law from just a degree bound.

## 51.3 Undoing a change of units

The vertical realization changes units by dividing actual lengths by a positive number at least $`1/e_6`$. Thus returning to the actual unit costs at most a factor $`e_6`$ in the lower bound. Allow a factor two to pass from the positive coarse inequality to representatives. For a standard exponent $`c`$ supplied by extraction,
```math
L\ge (2e_6d^c)^{-1}\ge e_7^{-1}.
```
The last inequality follows by comparing logarithms. The leading term $`(\log d)^7`$ dominates $`(\log d)^6+c\log d+\log2`$. In the changed unit both the interval length and its reciprocal are moderate at $`e_5`$, using the inverse-power lower bound and twice the copy count, which is at most $`2e_{0.1}`$. Thus division of intersection lengths by this length commutes with taking the coarse residue. The choice of units cancels in each ratio.

By the [positive flux conclusion](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L27801-L27836) the actual $`D`$-increment is at most $`2L`$, which leaves room for the witness bound $`3L`$. Both endpoints and the lifted intermediate tops have coarse-moderate $`B`$ and so obey $`|B|\le e_{10}`$. Lift the certificate cuts by the subobject correspondence in $`Z/A`$. A fixed lower endpoint preserves nesting within each flag. Different flags may have incomparable cuts. Transport it along the prescribed identification of a sum of copies with a tape option. In Chapter 54 we explain the compatibility needed for **both** scores on this identification. This completes the deduction of [individual existence](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L33449-L33540) from the geometric inputs.

## 51.4 The price paid for every generator

The two penalties in $`-B`$ have the same sign. Every selected cut therefore satisfies
```math
h\le e_{10}/e_{24},\qquad
 \sum_f |(X+fX)/X|\le e_{10}/e_{21}.
```
Even after division by $`L`$ these are negligible at $`T`$. For example, to see the second assertion, for every standard $`j>0`$ compare
```math
(\log d)^{21}\quad\text{with}\quad
 (\log d)^{10}+(\log d)^7+j(\log d)^{17}.
```
The left side is larger. This argument bounds the entire leakage sum. A pointwise small leakage for each generator would require additional control on the number of tests. These inequalities explain the separation of the penalty scales and the strict scale.

**Check on a proposed substitution.** If we replaced $`e_{21}`$ by $`e_{17}`$, the same estimate for normalized leakage would read $`e_{10}e_7/T`$. It goes to zero in ordinary standard part but is larger than $`T^{-1}`$. This bound cannot prove strict invariance at $`T`$. Using the real limit prematurely loses an entire later stage of the construction.

At this point the distribution $`\rho`$ was fixed before the interval was chosen. In the next chapter we prove why those individually obtained choices can be assembled in one internal family before applying finite minimax.
