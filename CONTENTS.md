# Discussion and Lean

[Home](README.md) · [Complete Lean file](lean/Ideas.lean)

Open a discussion for intuition or a theorem for the precise claim. The last column gives the scope of the Lean proof. Some rows use a simpler model or assume a hard input from the paper.

| ID | Discussion | Lean theorem | What the proof establishes |
| --- | --- | --- | --- |
| 017 | [Distinct Taylor degrees](preprints/approximation.md#017-how-close-can-fractions-get-to-%CF%80) | [degreeCost](lean/Ideas.lean#L15) | The sum of r distinct natural numbers is at least r(r−1)/2 once sorted. |
| 017 | [Spacing near integers](preprints/approximation.md#017-from-%CF%80-to-a-series) | [gaps](lean/Ideas.lean#L33) | Subtract two approximations to get a gap. Integer model. |
| 028 | [Prime walks](preprints/combinatorics.md#028-can-a-prime-walk-go-on-forever) | [excludedStart](lean/Ideas.lean#L42) | One displacement rules out a residue class. |
| 156 | [Spreading a label](preprints/geometry.md#156-how-far-can-a-label-spread) | [thickeningBound](lean/Ideas.lean#L181) | Enlarging a set by radius r increases its diameter by at most 2r. Natural-valued distances. |
| 293 | [Moving tails](preprints/operators.md#293-moving-tails) | [noFallingLabels](lean/Ideas.lean#L85) | No label can fall everywhere if lower level sets admit no net inflow. |
| 379 | [Sunflowers](preprints/combinatorics.md#379-sunflowers-as-words) | [sunflowerColumn](lean/Ideas.lean#L50) | Three letters have equal pairwise matches exactly when all agree or all differ. |
| 380 | [Orthogonal witnesses](preprints/geometry.md#380-which-side-owns-a-coordinate) | [disjointWitnesses](lean/Ideas.lean#L155) | Positive coordinates cannot coincide in a zero dot product of nonnegative vectors. |
| 381 | [Four-spheres](preprints/geometry.md#381-count-surfaces-inside-a-sphere) | [separateByClass](lean/Ideas.lean#L163) | A preserved property missing on the target obstructs surjectivity. |
| 382 | [Sharing one index](preprints/geometry.md#382-how-far-does-one-bit-travel) | [triangleCost](lean/Ideas.lean#L173) | Three cut inequalities give twice the capacity ≥ 3n. |
| 384 | [Divisibility](preprints/zeros.md#384-too-many-divisors) | [divisorBound](lean/Ideas.lean#L137) | A positive minor is at least as large as each divisor. |
| 384 | [Rank growth](preprints/zeros.md#384-too-many-divisors) | [gainContradiction](lean/Ideas.lean#L141) | Arbitrarily large gains contradict a uniform cap. |
| 385 | [Prime multiplicity](preprints/powers.md#385-which-primes-matter) | [exactThree](lean/Ideas.lean#L66) | An exponent ≥ 3 dividing 3 must equal 3. |
| C01 | [Zeta zeros](preprints/zeros.md#c01-count-by-rank) | [rankCharge](lean/Ideas.lean#L118) | After diagonalization, prove the scalar inequality over integers. |
| C02 | [Fermat exponents](preprints/powers.md#c02-two-routes-through-fermat) | [liftExponent](lean/Ideas.lean#L77) | Rewrite a^(kd) as (a^k)^d to reduce the exponent. |
| C03 | [Invariant subspaces](preprints/operators.md#c03-coupled-blocks) | [orbitTest](lean/Ideas.lean#L101) | If a polynomial orbit escapes a subspace, invariance fails. |
| C04 | [Modular bootstrap](preprints/zeros.md#c04-a-ceiling-from-zeros) | [slopeBound](lean/Ideas.lean#L149) | Compare the two error terms in matching bounds. Integer model. |

Numbers follow [OpenAI’s families](https://github.com/openai/math). C01–C04 are local labels for work by Claude. Each discussion links to its sources.
