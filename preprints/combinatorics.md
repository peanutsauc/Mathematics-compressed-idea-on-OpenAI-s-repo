# Walks and set systems

[All ideas](../CONTENTS.md) · [Home](../README.md)

## 028 Can a prime walk go on forever?

**Enlarge the map.** Allow all Gaussian integers that survive a finite list of divisibility tests. This periodic set contains all but finitely many Gaussian primes. Blocking every infinite bounded-step path here also blocks one through the primes.

**Read a path backwards.** A walk starting at x with partial displacements s must avoid x + s ≡ 0 modulo each chosen prime. Each observed s rules out a starting residue, namely −s.

**Charge the steps.** Sample along a hypothetical path of distinct points. Each new batch of primes forces the steps to reveal more information about the start. Those costs diverge. A bounded step has finitely many choices.

[OpenAI · Gaussian moat, §1](https://github.com/openai/math/blob/main/preprints/Bounded-Step-Walks-on-Gaussian-Primes-September-26-2026/build/main.tex)

**Lean** · [excludedStart](../lean/Ideas.lean#L42) — If x + s never equals kp, then x cannot equal kp − s.

## 379 Sunflowers as words

**Color the ground set.** Give each element one of k colors at random. A k-set sees all colors with probability k!/kᵏ. Some coloring therefore keeps at least that fraction of the family.

**Read by color.** Write each surviving set as a word, one element per color. In a sunflower, every column is constant or all distinct. Conversely, those columns force a common core and disjoint petals.

**Try it.** The words `AXL`, `AYM` and `AZN` share only A. Change AZN to AXN. Now X belongs to exactly two sets, so the test fails.

[OpenAI · Exponential sunflower bound](https://github.com/openai/math/blob/main/preprints/An-exponential-bound-for-sunflowers-November-24-2026/README.md) · The coloring explains the reduction. The hard part is a bound independent of alphabet size.

**Lean** · [sunflowerColumn](../lean/Ideas.lean#L50) — For arbitrary letters, the three pairwise equality tests agree exactly when all letters match or all differ.
