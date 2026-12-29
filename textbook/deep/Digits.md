# 37. Recovering sections from one prime

## 37.1 Two ways to look at a radix block

A shift of cost $`d`$ carries a block of width $`b`$ into the block with the same left endpoint and width $`b+d`$ when the latter fits. Indeed, multiplication commutes with the scalar defining the left endpoint, and the cost bound controls the rest. There are two uses of this observation. At infinite width it separates distant supports. At fixed width it describes the kernel of a digit map.

For the first use, choose a circle of length $`20c`$ and split it into finitely many intervals. Repeat the pattern along a tape of width $`W`$, clipping at the last endpoint. Sum the radix-two projectors for the copies of each interval $`I`$. Their normalized ranks tend to $`|I|/(20c)`$ since the last incomplete period costs at most $`20c/W`$. Orthogonality, additivity under refinement and the sum-to-identity law are finite identities, hence pass to the register. Gate actions commute with each projector. Height-zero cuts split into the blocks by Section 36.4 and so are invariant. A map of cost $`d`$ has zero component from $`I`$ to $`J`$ if the closure of $`J`$ misses $`\overline I+[0,d]`$ on the circle. Only a bounded right boundary was lost. A power of two of cost $`c`$ translates the blocks by $`c`$. It differs from the chosen shift by a quotient in one direction of cost zero, invertible on each block by equality of lengths. The projectors act on the register. Their own images need not be admissible vertical cuts.

## 37.2 The short exact sequence of digits

Fix $`q`$. The first $`d`$ digits are $`D_q(d)=V[d]`$. From a shorter tape include by prefix. From a longer one project along $`z_dV[w-d]`$. In an exact module realization take the union over all prefixes. Radix identifies the quotient by $`z_d`$ of this union with the first $`d`$ digits. This proves compatibility of the projections and shows why scalars act on this object even if they cost positive width on sections. The action can be computed at finite width and projected back. In particular
```math
0\longrightarrow D_q(d)\xrightarrow{z_b}D_q(b+d)
 \longrightarrow D_q(b)\longrightarrow0
```
is exact. The image of the first arrow is the suffix, as is seen by splitting the middle tape at $`b`$.

Choose residues in a fixed integral basis of $`K`$ modulo $`q^{k(d)}`$. Their lifts have finite cost and any two choices differ by $`z_d`$ times a finite-cost scalar. The Chinese remainder idempotents therefore split $`D_q(d)`$ into $`D_v(d)`$ over $`v\mid q`$. To compare several depths take representatives at the largest depth. For several primes lift simultaneous projectors. The number of primes in this argument is finite.

For a generic $`R`$ take the join of its images from $`R[w]`$ at all widths. These images increase with $`w`$. The join is invariant under scalar action since an increased width is allowed. It splits into its projections $`\overline R_v(d)`$ by the idempotents. By the kernel calculation of Section 36.4 its horizontal length is
```math
\lim_{w\to\infty}\big(f_R(w)-f_R(w-d)\big)=d|R|.
```
This determines the sum. The next step determines the individual terms, which need not have equal size.

## 37.3 A sharp bound from a balanced generator

**Local rank lemma.** In horizontal units $`|\overline R_v(d)|=\alpha_v d|R|`$. In vertical units, obtained by dividing by $`\alpha_v`$, the length is $`d|R|`$.

**Proof.** Assume $`d>0`$. Write $`e_v,f_v`$ for ramification index and residue degree. The exponent of the prime ideal at $`v`$ in $`(z_d)`$ is $`e_vk(d)`$. Raise that exponent by a bounded amount until divisible by the class number. The resulting prime ideal power is principal. Choose a generator $`\pi`$. Dirichlet's unit theorem gives a lattice of logarithms of units of bounded covering radius in the hyperplane of weighted mean zero. Multiply by a unit to put every archimedean logarithm within a bounded distance of its mean. The norm formula gives the mean as
```math
\frac{e_vk(d)f_v\log q}{n_K}+O_K(1).
```
The two bounded errors disappear at scale $`n`$. Thus $`\pi`$ costs $`\alpha_v d`$ and annihilates the required $`v`$-digits. This uses the class group and unit theorems for a fixed field, transferred to the internal exponents. No estimate uniform in $`K`$ follows.

The kernel at that place contains $`\pi R[w-\alpha_v d]`$. By injectivity and the increment bound the image length is at most $`\alpha_v d|R|`$. These upper bounds sum to $`d|R|`$, already attained by the joint image. Thus all are equalities. Depth zero is immediate. Prefix maps of reductions are onto by their definition, and suffix inclusions follow from scalar stability. Equality of lengths proves exactness in the middle. The simultaneous projectors show that at any finite list of places the joint limiting image equals the sum of its projections.

**Example.** If the local degrees are $`1,1,2`$ in degree four, a cut of rank three at depth eight contributes horizontal lengths $`6,6,12`$. At each place it has vertical length $`24`$. Summing the latter without weights triples the answer. This example concerns the weight calculation for a general number field. In the Galois setting fixed here all local degrees above a given prime coincide.

## 37.4 Recovery and lower semicontinuity

At width $`w`$ put $`C_R(w)=\bigoplus_{v\mid q}\overline R_v(w)`$ inside the tape. For a generic cut it contains $`R[w]`$ and has length $`w|R|`$. The normalized discrepancy goes to zero. This remains a representative in the register for any discrepancy limit of generic cuts. Indeed the depth-$`w`$ directed gap bound is multiplied by $`w`$ and normalization divides by exactly $`w`$.

Now impose the reduction conditions at every depth above this one prime on the sections of each fixed width. They define a module by scalar stability. The condition at depth equal to the width puts its register cut inside $`R`$. For generic $`R`$ all saturated sections pass every test. Hence the new module represents $`R`$ and equals its saturation.

Suppose more generally $`R_i\to R`$ with heights at most $`\ell`$. At a fixed depth, the inverse image of the required reductions on width $`w`$ has length at least $`w|R|-\ell`$ by continuity, since the corresponding inverse images contain $`R_i[w]`$. The tests become stronger as depth increases. Their intersection has the same lower bound, using integer depths as a cofinal sequence. The resulting module has register rank at least $`|R|`$. The preceding containment now forces equality. Thus $`R`$ is generic and $`h(R)\le\ell`$. This proves lower semicontinuity even with the infinite value assigned in Chapter 36.

## 37.5 The missing term in separation

Take the discrepancy closure of finite-height generic cuts. Fixed formulas preserve it by Sections 34.2 and 36.5. Use the interval construction for its global category. The reductions extend by the depth bound, and the degree $`-h`$ is upper semicontinuous. It remains to check separation with its full rebate.

For a projection $`\pi:R\to I`$ with kernel $`J`$ and finite $`h(R)`$ the section quotient maps to a finite sum,
```math
I[w]/\pi R[w]\longrightarrow
 \bigoplus_v \overline I_v(d_v)/\pi\overline R_v(d_v).
```
The denominator on the left maps to zero because reductions respect projection into the indicated images. The numerators jointly exhaust the right side in the limit by the local rank lemma and simultaneous projectors. The limiting source length is the height excess of Section 36.4. It therefore bounds the sum of the vertical defects weighted by $`\alpha_v`$. If $`h(R)`$ is infinite the separation inequality is automatic. This completes the vertical weak curve construction conditional on the ambient category rules. See [periodic projectors](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7622-L7660), [joint images](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7661-L7794) and [recovery](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7795-L7883).

**Diagnostic.** The statement that the images exhaust the digits refers to a join over widths. It implies no surjectivity at a preassigned finite width. The next chapter finds exactly what additional hypothesis gives that conclusion.
