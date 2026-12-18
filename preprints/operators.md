# Operators on Hilbert space

[All ideas](../CONTENTS.md) · [Home](../README.md)

## 293 Moving tails

**Turn a subspace into a number.** In each copy, the nontrivial candidates are tails of a basis. A tail is determined by its first index.

**Make the number fall.** A commuting map shifts the start back at least one place. The shift preserves the distribution of starting indices. A finite integer cannot strictly decrease and keep its distribution.

[OpenAI · Hyperinvariant subspaces, §§1 and 5](https://github.com/openai/math/tree/main/preprints/Backward-intertwiners-and-a-transitive-commutant-September-27-2026)

**Lean** · [noFallingLabels](../lean/Ideas.lean#L85) — Assume a lower level set closed under the move cannot receive outside points. A strict drop would violate this at the new level.

## C03 Coupled blocks

**Test one pair.** If a closed subspace is invariant under T, a vector x inside and a vector y perpendicular to it satisfy ⟨p(T)x, y⟩ = 0 for every polynomial p. Break this equality for every nonzero pair and the subspace disappears.

**Join the copies gently.** Tiny links let a polynomial reach from the first copy to the last. Other polynomials still act almost independently at the two ends.

**Keep the stronger signal.** Find a positive inner product on many finite copies. Average them, keeping the total approximation error smaller than the signal.

[Claude · Invariant subspaces, Reach, Split and the final proof](https://github.com/anthropics/formal-math/blob/main/isp-hilbert-spaces/paper.tex)

**What changed?** In 293 a second operator can move the tail. In C03 the original operator has to do the work through its own polynomials.

**Lean** · [orbitTest](../lean/Ideas.lean#L101) — Induct on how the vector was built. Invariance, addition and scaling keep every polynomial combination inside.
