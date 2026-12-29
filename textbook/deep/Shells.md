# 44. Two ways to read a prime

## 44.1 The proposed realization

Keep the register sequence fixed while adjoining auxiliary slots. For every finite-height register cut $`A`$ in arity $`m`$ define
```math
A_S=\bigvee_{w\ge0}\operatorname{ev}_S(A[w]).
```
The joins are increasing by prefix compatibility. A scalar sends the image at one width into the image at an enlarged width, so the join is stable. Each image is a subbundle at every signed width by rationality of the change of width and boundedness of full separation. Thus we have a discrepancy limit of subbundles. We have yet to prove the correct length, or even compatibility with projection. Saturation commutes with intersections but a projected saturated family can be strictly smaller than the saturation of its projection.

Two measurements repair this. On a long horizontal bar evaluation can be read from a sufficiently large rectangle of digits. On a sufficiently short horizontal bar the digits can be read from evaluation over an entire period of frequencies. The two statements have different hypotheses and opposite factorization directions.

## 44.2 Long bars detect fixed formulas

**Detection lemma.** Fix one horizontal place of positive weight $`\omega`$. For a fixed positive primitive computation on discrepancy limits of subbundles, reduce its input predicates on a bar of length $`D`$ and execute the same computation there. Divide the resulting length by $`D`$. Its limit as $`D\to\infty`$ is the global result length.

**Proof.** First use subbundles, encoding rational arrows by their graph cuts. For one projection the image computed after reduction is contained in the reduction of the image. The difference has length at most $`(\deg K+\deg I-\deg X)/\omega`$ by separation. The same error bounds the excess kernel by additivity. This bound is independent of bar length. Direct sums and coordinate changes commute exactly. To intersect, take a kernel of the difference on a direct sum and project to a coordinate. Repeated applications of the occurrence estimate in Chapter 34 bound the total error by a fixed sum of the finitely many defects, counted with repetitions. Divide by $`D`$.

For general inputs, approximate by subbundles first. Reduction followed by division of lengths by $`D`$ contracts discrepancy. Therefore the approximation error for the formula is bounded independently of $`D`$ by the sum over occurrences. Let $`D`$ grow for fixed approximants, then send their discrepancy to zero. Taking approximants depending on $`D`$ without controlling their degrees could invalidate the first step.

**Supply of primes.** There are completely split rational primes outside any prescribed finite set. For a nonconstant minimal polynomial of an integral primitive element enlarge the set by the primes of the discriminant. Take a nonzero polynomial value and vary its argument by a multiple of the product of the excluded primes each raised to one more than its valuation in that value. The old valuations stay fixed. Absolute values of the polynomial become unbounded. A new prime must divide some value. It gives a simple root and hence a residue-degree-one place, and Galois symmetry makes every place above it degree one. This also works for a linear polynomial.

## 44.3 A fixed projector and a changing scalar

At a completely split prime the different branches over a fixed embedding correspond to distinct vertical places. For any chosen depth the Chinese remainder theorem realizes a branch projector on that bar by a vertical scalar. Use precision large enough to annihilate the bar by the power bound. The reduced cut is stable under the scalar, so adjoining its projected image adds zero length there. Apply detection to the join with the **fixed branch projector**. The scalar realizing it can vary with depth. The global formula stays fixed. We obtain a global decomposition into branches. On fully separated bars at every prime, the reduced summands lie in the corresponding branches and their lengths add to the full reduced length.

Let $`\pi`$ be a coordinate projection, $`I=\pi A`$, $`J=\ker(\pi|_A)`$. Write $`D_{q,d}(A)`$ for the joint digit reduction above $`q`$ in horizontal units. Define
```math
e_q=\sup_{d>0}|D_{q,d}(I)/\pi D_{q,d}(A)|.
```
By the vertical rebate of Section 37.5,
```math
\sum_q e_q\le h(A)-h(J)-h(I).
```
Indeed choose near-optimal depths independently at any finite set of primes, then take finite suprema. Thus $`e_q`$ tends to zero along any sequence of distinct completely split primes.

On a horizontal bar of length $`D`$ over such a $`q`$, choose $`d`$ with $`d/b-c_q\ge D`$. Evaluation kills the shifted radix block, so it factors through the reduced joint digits. Neutrality ensures that digit images commute with reduction. Hence the factor sends the reduced joint digits of $`A`$ into the reduced $`A_S`$, by taking increasing joins over widths. Adjoining the evaluation of the reduced $`I[w]`$ to the projection of the reduced $`A_S`$ adds at most $`D e_q`$. The bound is independent of the chosen $`d`$. Divide by $`D`$ and apply detection with $`q,w`$ fixed, then let $`q`$ vary through split primes. Every added global length is zero. Taking the join over $`w`$ gives $`I_S\subseteq\pi A_S`$. Saturation gives the reverse inclusion. This proves compatibility with projection without an assumption of finite-width surjectivity. Compare [long bars and projection](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42354-L42516).

## 44.4 A short bar and a full period

Partition a log-frequency interval of length $`P=\log q`$ into finitely many allowed bands, all of thickness $`t`$, at a split prime. We claim for each branch
```math
\sum_{S}|(A_S)_\sigma|\ge |A|tP/n_K .
```
Fix $`0<d<tP`$ and let $`f_{\max}`$ be the largest frequency endpoint. Pick
```math
0<D<(tP-d)/f_{\max}.
```
Here we use the local arithmetic diagrams imported in Section 43.1. For each shell parameter $`1<z<q`$ away from the endpoints, exactly one $`f=q^jz`$ belongs to the period. On this piece the initial bar truncates by a monomial of tilt valuation $`n(Dz+o(1))`$. The digit rectangle further imposes $`q^h=0`$, with $`\operatorname{st}(hP/n)=d`$. The station for the corresponding slot imposes $`(q-X)^k=0`$ with $`\operatorname{st}(k/n)=t`$ and the tilt valuation of the monomial $`X`$ equal to $`zP/f`$. These are inputs about the local coordinates. The following containment follows by elementary algebra.

Expand $`(q-X)^k`$. A term with $`q`$-exponent $`i\ge h`$ dies in the digit rectangle. Otherwise its $`X`$-exponent is at least $`k-h`$, giving valuation at least
```math
nz\big((tP-d)/f_{\max}+o(1)\big)>n(Dz+o(1)).
```
Thus the relation defining the station already holds in the rectangle. A quotient by the station relation maps **to** the digit rectangle. On each piece the two maps from a common taller rectangle agree by construction. The local diagram input and exact passage to real parameters give the same triangle on the entire bar. Consequently the digit map factors through simultaneous evaluation.

Project with one common scalar at enough precision to select the branch on all the bars and the corresponding place on digits. Apply it to the sections of $`A`$, allowing width to grow. The selected digit image length tends to $`D|A|d/n_K`$ by Chapter 37 and horizontal exactness. The target through which it factors has length at most $`D\sum_S |(A_S)_\sigma|`$. Cancel $`D>0`$ first, then let $`d`$ increase to $`tP`$. The allowed bar shrinks with the margin. Fixing $`D`$ while taking this last limit would lose the endpoint. See the [one-period estimate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42531-L42613).

**Numerical check.** If $`tP=6`$, $`d=5.9`$ and $`f_{\max}=10`$, one may take $`D=0.005`$. The same bar does not work for $`d=5.99`$. The strict inequality absorbs rounding of the monomial valuation. [Shells.lean](../../lean/Shells.lean) checks the exponent split and valuation inequalities, together with the finite equality argument of the next chapter.
