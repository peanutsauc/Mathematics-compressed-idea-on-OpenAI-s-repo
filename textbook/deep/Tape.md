# 36. Reading a vertical degree from horizontal sections

## 36.1 An experiment on two lines

Take $`\mathcal O\oplus\mathcal O(-2)`$ on the projective line. Twisting by $`j\ge0`$ gives polynomials of degrees at most $`j`$ and $`j-2`$, with the second space zero for $`j<2`$. At width $`w=j+1`$ the count is
```math
f(w)=w+(w-2)_+,\qquad x_+=\max(x,0).
```
Linear interpolation gives a slope of one before width two and two afterwards. The limiting slope records rank two. The eventual intercept is $`-2`$, the degree. Where the slope jumps records more information than either of those two numbers. For $`\mathcal O(-1)\oplus\mathcal O(-1)`$ the count is $`2(w-1)_+`$. Both bundles have the same rank and degree. At width one the first has a section and the second has none.

We now recover the analogous invariants from a basic square. The proof cannot assume a splitting into lines. It uses three different spaces. A horizontal tape has finite width. A section module is a compatible family on all tapes. The register sees only the leading asymptotic rank. Recovering the best possible finite widths from the last object is the key step.

## 36.2 Coherent shifts and the register

Every nonzero scalar acts injectively between allowed widths. Choose a slot whose critical width exceeds both. Evaluation at either width factors as a prefix followed by critical evaluation, hence is injective. On the slot the scalar has full rank by the spectator rule. Commutativity proves the claim.

For a prime $`q`$ choose powers $`z_d=q^{k(d)}`$ of cost $`d`$ with $`z_{d+e}=z_dz_e`$. Rounding $`nd/\log q`$ separately can violate this equation. Choose a basis of $`\mathbb R`$ over $`\mathbb Q`$. Round on basis vectors to multiples of an infinite factorial $`L=o(n)`$, then extend rationally. Such a factorial exists by taking the largest factorial at most $`\sqrt n`$. Each fixed rational combination uses finitely many standard denominators dividing $`L`$, so the result is an internal integer. After multiplying by $`\log q/n`$ the standard part is $`d`$. In particular the exponent is positive for positive $`d`$. No measurability of this choice is used.

Take a sequence of critical widths $`W\to\infty`$. Identify the spaces $`V[W]`$ with their slots, divide lengths by $`W`$ and take the strict rank ultraproduct. This is the register. In arity $`m`$ a section module $`T`$ consists of neutral subobjects $`T[w]\le V[w]^m`$ carried into one another by every scalar at all allowed increases. Write $`f_T(w)=|T[w]|`$. By radix, two consecutive shifted copies have disjoint support. Thus
```math
f_T(w+d)\ge f_T(w)+f_T(d),\qquad
 \lfloor w/d\rfloor f_T(d)\le f_T(w)\le mw.
```
Divide by $`w`$ and take the lower limit, first for each $`d>0`$ and then the supremum over $`d`$. The upper limit cannot exceed that supremum. We have proved
```math
\lim_{w\to\infty} f_T(w)/w=\sup_{d>0} f_T(d)/d.
```
A register cut represented by $`T[W]`$ is generic. The displayed limit is its rank. Pointwise finite meets, joins, sums, projections and coordinate operations induce their register counterparts by exactness. The order in which we used the widths matters. No estimate uniform in a changing $`T`$ was required.

## 36.3 Saturation and the division lemma

**Theorem.** A generic cut $`R`$ of rank $`r`$ has a greatest representative $`R[w]`$. Saturation preserves order, intersections, sums in separate coordinates and elementary coordinate changes. For every nonzero scalar $`a`$ of cost at most $`c`$,
```math
\{x\in V[w]^m:ax\in R[w+c]\}=R[w].
```

**Proof.** Take the pointwise join of all representatives. Scalar stability holds by taking sums. Every finite join represents $`R`$ and therefore has length at most $`rw`$ at width $`w`$. The bound holds for the full join by completeness and approximation by finite joins. Its register cut contains $`R`$ and has rank at most $`r`$, hence equals $`R`$. To see order preservation, adjoin a representative of a smaller cut to this largest one. The generic cut stays fixed. For intersections use order in one direction and the pointwise intersection of representatives in the other. Project the saturation of a direct sum to its two factors to prove compatibility with sums. Coordinate automorphisms transport the whole collection of representatives both ways.

For division, the inverse images on the left form a section module because scalars commute. They contain $`R[w]`$ by stability. Their lengths are at most $`r(w+c)`$ by scalar injectivity. Division by $`w`$ shows that their generic rank cannot increase. Maximality gives equality at every width. In particular this holds for the unit with any surplus width. Thus the intersection of saturated sections with a shorter prefix is exactly the shorter saturation.

## 36.4 An exact defect at infinity

Project $`R[w+d]`$ to the first $`d`$ digits. The kernel is $`z_dR[w]`$ by division. As $`w`$ increases, the images increase inside a single $`V[d]^m`$. Therefore
```math
0\le f_R(w+d)-f_R(w)\ \text{is nondecreasing in } w .
```
This implies midpoint convexity and hence convexity by local boundedness. For each fixed starting point consecutive increments have limiting average $`rd`$ by the rank formula. A nondecreasing sequence with that average limit tends to $`rd`$ from below. Consequently $`rw-f_R(w)`$ is nondecreasing. Its supremum is the **height** $`h(R)`$, possibly infinite. Assign infinite height to nongeneric cuts.

Project $`R`$ onto $`I`$ with kernel $`J`$. The kernel on sections is exactly $`J[w]`$ by the meet rule. The image may be smaller than $`I[w]`$. Subtract the three rank terms using $`r=|I|+|J|`$. What remains gives
```math
h(R)-h(J)-h(I)=\lim_{w\to\infty}|I[w]/\pi R[w]|
```
when $`h(R)`$ is finite. Indeed at finite width the deficit of $`R`$ is the sum of the two nonnegative deficits and that quotient length. This first proves finiteness of the other heights. It also explains the sign convention $`\deg=-h`$. Projection satisfies separation in this sign, and a shear now gives supermodularity. When $`h=0`$ every deficit vanishes. Two radix blocks therefore fill the saturated sections by equality of lengths.

## 36.5 Recovering operations without a preferred register

Let $`M`$ have cost $`c`$ and input arity $`m`$. The pairs $`(x,Mx)`$ with $`x`$ in the prefix of width $`(w-c)_+`$ form a module representing its graph. They have length at least $`mw-mc`$. Hence graph height is at most $`mc`$. For $`MR\le S`$ the family $`MR[w-c]`$, zero at negative width, represents $`MR`$ because shortening the input by $`c`$ loses at most $`c|R|`$ length. It is therefore contained in $`S[w]`$. Apply this observation to $`Mx-y`$ on the graph. Saturated pairs solve the equation in width $`w+c`$. Conversely those solutions form a module, project injectively to the inputs and contain the shorter-prefix pairs. The two rank bounds agree, proving equality with saturation.

Conjunction preserves finite height by supermodularity and projection by separation. Every fixed positive primitive calculation can thus be run on representative modules at every width. Its normalized lengths have ordinary limits by Section 36.2. Two modules represent the same cut exactly when both limiting lengths equal that of their intersection. This criterion has no preferred sequence of critical widths. It extends to discrepancy closures by Section 34.2. Compare the [construction and rank argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7397-L7513) and the [height and graph lemmas](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7514-L7620).

**Exercise.** For the two bundles in Section 36.1 evaluate $`f(w+1)-f(w)`$ at $`w=0,1,2`$. The lists are $`(1,1,2)`$ and $`(0,2,2)`$. A method which retains only their common limiting increment loses the distinction already at the first step.
