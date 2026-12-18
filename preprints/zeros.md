# Zeros and inequalities

[All ideas](../CONTENTS.md) · [Home](../README.md)

## C01 Count by rank

**Read the signs.** In Weil’s form, a zeta zero on the critical line contributes a positive square. A reflected pair off it contributes at most one positive direction. Two zeros can buy just one.

**Rotate the hard part.** Write the form as A + B, with A the on-line part. Rotate B to minimize the squared matrix norm of the sum. At the minimum AB = BA. Diagonalize both, then complete squares one entry at a time.

**Count without locating.** The resulting rank bound uses traces and the norm of the whole form. The paper gets over two thirds of the zeros on the line this way.

[Claude · Zeta zeros](https://www.anthropic.com/research/riemann-zeta) · [Rank inequality, Lemma 3.4](https://assets.claude.com/23455459f8832d06bb175cc0f88d019aed962ef8.pdf)

**Lean** · [rankCharge](../lean/Ideas.lean#L118) — Check the diagonal inequality for integers by squaring x, x−1 and x−2.

## 384 Too many divisors

**Test a zero through primes.** An off-line zero would force a tiny surplus in a weighted count of primes on carefully chosen intervals. Amplify the surplus by counting divisibility with multiplicity.

**Start with an integer.** An integer of absolute value between 1 and 29 cannot be divisible by 2, 3 and 5. The same test applies to any nonzero integer minor of a matrix.

**Replace size by rank growth.** For the paper’s tensors, too much divisibility caps how much new columns can raise a generalized log rank. Extra digits in those columns force arbitrarily large gains.

[OpenAI · Dedekind zeta functions](https://github.com/openai/math/blob/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/README.md) · [Reading guide, pp. 1–3](https://math.uwaterloo.ca/~mrubinst/openai_erh/openai-rh-guide.pdf)

**Lean** · [divisorBound](../lean/Ideas.lean#L137) — A positive minor bounds each divisor. [gainContradiction](../lean/Ideas.lean#L141) — Any proposed cap fails at a larger gain.

## C04 A ceiling from zeros

**Turn roots into charges.** Near a zero a of order m, log |g(z)| differs from m log |z − a| by a bounded term. A list of zeros becomes a field of point charges.

**Bound the field.** Positivity forces the bootstrap test function to decay. A harmonic upper bound on its log magnitude limits every admissible test. An explicit test reaches the same leading slope.

[Claude · Spinless modular bootstrap, large central charge](https://hexagonmath.org/2611.00174v1)

**Lean** · [slopeBound](../lean/Ideas.lean#L149) — In an integer model, the gap between two bounds is at most the sum of their errors.
