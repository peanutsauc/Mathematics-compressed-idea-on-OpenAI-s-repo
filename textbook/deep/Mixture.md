# 56. Building the interval with the right weights

## 56.1 Solve the inverse problem first

Row $`i`$ has original tape volume $`v_i`$, retained length $`L_i`$ and desired **final** probability $`\pi_i`$. To combine the unnormalized diagrams with coefficients $`c_i`$ we need
```math
\frac{c_iL_i}{\sum_h c_hL_h}=\pi_i .
```
All solutions with positive coefficients on the retained support are positive multiples of $`c_i=\pi_i/L_i`$. Choose that multiple to be one. Put
```math
V_*=\sum_i c_iv_i,\qquad f=\frac{\sum_i c_iL_i}{V_*}=\frac1{V_*}.
```
The division uses High representatives of the lengths. Each coefficient and reciprocal is moderate at $`S`$, since $`1/e_7\le L_i\le v_i`$ and the probabilities have the lower bound of Chapter 55. The list has moderate size. As $`V_*\ge 1`$ and is moderate, we have $`0<f\le1`$ with moderate reciprocal. No requirement that $`f`$ have positive ordinary standard part has been introduced.

In Section 50.1 take both original volumes one. Then $`c_1=100/3`$, $`c_2=4/3`$, $`V_*=104/3`$ and $`f=3/104`$. Before slicing the masses are $`25/26,1/26`$. Multiplying these by $`1/100,1/2`$ and dividing by $`3/104`$ gives exactly $`1/3,2/3`$. Both costs equal four. There is a reason such a large part of the initial space was assigned to the thinner interval.

## 56.2 Why the product is a diagram

Use the common matched weak curve at $`S`$ with the stipulated amplified volume units. This common realization is a hypothesis. Take as objects and arrows legal families on the retained component list. A parameterized family in this product must be legal on the **combined** parameter and component list. Defining legality one component at a time would provide no representatives for the sums about to be used.

Use componentwise exactness and weighted length. To construct a legal sum, append the component index to the base, take the indicated sum componentwise, and reindex by maps acting trivially on the appended index. The componentwise maps induced by the biproduct satisfy both universal properties in the legal family by the joint sum rule. The length of any one component is at most the product length divided by its weight. This proves local faithfulness. Conversely if every component length disappears on global coarsening, take the maximizing component on representatives. Its length disappears too. Multiplication by the moderate number of components and the largest moderate weight still gives zero in the ordinary residue. Thus restriction of product length agrees with componentwise restriction from $`T`$.

Choose presentations of each operation jointly. Compatibility with a fixed parameter follows from the component comparison theorem, with the same comparison data across the list. For labels use weighted degrees and componentwise reductions. Check exactness, shear and reduction first on componentwise sums, then transport along the legal comparison for another presentation. Weighted addition preserves the place rebate since on representatives the sum over components commutes with the integral over places. A common upper bound for subdegrees prevents compensation by an unbounded positive term. A component of degree minus infinity forces degree minus infinity in the product because its weight has moderate reciprocal.

These are the essential checks in the [product construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40923-L40990). They use the same labels and reductions on both sides of the Base and Full comparison. The exact realizations use one module in every component. Its digits and specialization maps act componentwise, and so do the lattice modifications. Indices, like lengths, then add with coefficients $`c_i`$.

## 56.3 The two normalizations cancel

Divide every length and degree by $`V_*`$. This gives unit width-one volume and pre-slice probabilities $`c_iv_i/V_*`$. The pre-slice bound follows by averaging the full bounds with these probabilities. The passing endpoints form a natural pair by Chapter 53. Their difference of proportions is $`f`$. Apply the [slicing theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L37283-L37409) with its module hypotheses and primes through $`d`$. It restricts the labels to the interval and divides by $`f`$, restoring the original weighted unit because $`fV_*=1`$.

**Theorem.** Under the inputs in Chapter 50, the resulting square has the stated one-sided conditions at $`S`$, strict global length at $`T`$, and a simultaneous critical bound. For every mesh slot we have
```math
\deg_j(\mu_j)=\sum_i c_i(d_{ij}^+-d_{ij}^-)
   = H_j\sum_i\pi_i u_{ij}\le 26000H_j .
```
Indeed $`d_{ij}^+-d_{ij}^-=L_iH_j u_{ij}`$ by Chapter 54. Canceling $`c_iL_i=\pi_i`$ is now justified. Compare the two scalar identities from [Mixture.lean](../../lean/Mixture.lean).

```lean
theorem slice (length c pi u gain : Rat)
    (mass : c*length = pi) (value : gain = length*u) :
    c*gain = pi*u := by grind

theorem volume (v f pi c length : Rat) (norm : v*f = 1)
    (h : c*length = pi) : (v*f)*pi = c*length := by grind
```

The degree is affine in width with slope $`\nu_j`$. Subtract $`\mu_j\nu_j`$ to bound its constant term. Since $`\lambda_j\le .56`$, we have $`\log(2/\lambda_j)>1`$ and $`\mu_j\nu_j\le .56t_j\nu_j\log(2/\lambda_j)`$. For example $`26000(C_0+1)`$ is a valid constant in the resulting ordinary upper estimate. The [normalization argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40986-L41056) does not incur an additional factor $`1/f`$ in this bound.

## 56.4 The Full subobject test

The conclusion must hold when a subobject is available only in Full. Let $`B\subset A`$ be the passing endpoints on a section. Both have degree zero in Full. For a Full subobject $`U\subset A/B`$ let $`P\subset A`$ be its preimage. Semistability of the original section gives $`\deg P\le0`$. By the interval definition
```math
\deg U=\deg P-\deg B\le0.
```
This deduction needs no descent of $`U`$ to Base. For cuts constructed by exact operations in Base the matched towers compute the same modifications, indices and fine lengths in Full. The distinction will matter when an estimate about a modification is tested against arbitrary subobjects.

**Test of understanding.** With $`v_1=2,v_2=3`$, $`L_1=1,L_2=1/2`$ and $`\pi=(1/4,3/4)`$, compute the original probabilities. One gets $`V_*=5`$, $`f=1/5`$ and probabilities $`1/10,9/10`$. Check that the weighted retained length is one in the restored unit. A computation yielding $`1/7,6/7`$ has normalized the coefficients before accounting for tape volumes.
