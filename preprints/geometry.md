# Geometry and optimization

[All ideas](../CONTENTS.md) · [Home](../README.md)

## 380 Which side owns a coordinate?

**Find a witness.** A nonnegative vector in a subspace and one in its orthogonal complement cannot both be positive in the same coordinate. Their dot product would be positive. Farkas’ lemma ensures one side wins.

**Change the scale.** Multiply a coordinate on one side by t > 0 and divide it on the other side by t. Orthogonality survives. A tiny but essential entry can now become visible.

**Skip the edges.** A polytope may force even its shortest edge path to be very long. Recovering a certificate directly from the inequalities avoids that constraint.

[OpenAI · Linear programming overview](https://github.com/openai/math/blob/main/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/overview.tex) · [Polytope diameter](https://github.com/openai/math/blob/main/preprints/Superpolynomial-graph-diameter-of-simple-polytopes-November-24-2026/README.md)

**Lean** · [disjointWitnesses](../lean/Ideas.lean#L155) — Isolate one term in the dot product. If xy + rest = 0 with nonnegative integers and x > 0, then y = 0.

## 381 Count surfaces inside a sphere

**Use opposite orientations.** Pair a torus with a parallel copy facing the other way. Ordinary homology cancels the pair. A finer invariant, the skein lasagna module, can still detect it.

**Repeat the pair.** On the standard four-sphere the empty surface spans the module. In the paper’s examples, different numbers of pairs give independent classes. One extra class would already distinguish the smooth structures.

[OpenAI · Exotic four-spheres](https://github.com/openai/math/blob/main/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/README.md)

**Lean** · [separateByClass](../lean/Ideas.lean#L163) — Abstract the span as a property. One counterexample in the target rules out a surjection preserving it.

## 382 How far does one bit travel?

**Count each crossing twice.** Share n bits among the corners of a unit equilateral triangle. Each corner needs n bits across its cut. Each edge helps two corners. Total capacity must reach 3n/2 in this simple model.

**Measure the boundary.** The paper assigns a shared index the cost ½ × convex hull perimeter × bits. Its lower bound survives both small Euclidean errors and specified divisibility errors in the tensor model.

[OpenAI · Arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex)

**Lean** · [triangleCost](../lean/Ideas.lean#L173) — Add the three cut inequalities in the integer model.
