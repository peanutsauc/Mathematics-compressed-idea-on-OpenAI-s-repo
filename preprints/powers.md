# Perfect powers

[All ideas](../CONTENTS.md) · [Home](../README.md)

## 385 Which primes matter?

**Weaken the condition.** Call an integer 3-full if every prime factor occurs at least three times. Every cube qualifies. So does 432 = 2⁴ · 3³, which is no cube.

**Keep only exact threes.** For a pairwise coprime sum A + B = C of positive 3-full integers, the paper bounds the largest term using primes ≥ 5 appearing exactly three times. A prime appearing a hundred times drops out.

**Force two cubes.** If two exponents in a proposed primitive Beal counterexample exceed three, those two terms are 4-full. The bound puts every term below 2⁵⁷. Only the case with at least two cubes can escape this finite check.

[OpenAI · Beal’s conjecture, §1, Prime orders](https://github.com/openai/math/blob/main/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex)

**Lean** · [exactThree](../lean/Ideas.lean#L66) — If a prime occurs k times in the base, it occurs ek times in the e-th power. For e ≥ 3, ek = 3 forces e = 3.

## C02 Two routes through Fermat

**Use a zero-dimensional space.** From a hypothetical solution at prime exponent p ≥ 5, form the curve y² = x(x − aᵖ)(x + bᵖ). Modularity and level lowering force a nonzero weight-two cusp form at level 2. That space has dimension zero.

**Switch primes.** If the curve is hard to handle modulo 3, find another sharing its 5-torsion that works modulo 3. Prove modularity there, transfer mod 5, then lift back.

[Claude · Lean formalization of the classical proof, steps 2–6](https://github.com/anthropics/fermats-last-theorem/blob/main/PROOF-PATH.md)

**Another route.** Equal exponents ≥ 3 are already a case of Beal’s statement. Dividing out the common factor would give exactly the primitive triple it forbids.

**Lean** · [liftExponent](../lean/Ideas.lean#L77) — Reduce exponent kd to d by replacing each base a with a^k. This is the exponent reduction before the curve argument.
