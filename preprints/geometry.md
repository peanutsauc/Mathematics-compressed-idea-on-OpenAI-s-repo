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

## 156 How far can a label spread?

Give each set a label. A point inherits that label if it lies within $r$ of a point carrying it.

**Two endpoints, two costs.** If the original set has diameter at most $D$, any two points with the expanded label satisfy

$$d(x,y)\le d(x,a)+d(a,b)+d(b,y)\le r+D+r.$$

**Sharp.** On $\{0,1,3,4\}$, label only $1$ and $3$. Radius $1$ reaches both $0$ and $4$. Diameter doubles from $2$ to $4$.

**Borsuk.** For unit vectors, $\|uu^\top-vv^\top\|_F^2=2-2(u^\top v)^2$. Orthogonal lines are farthest apart. With $D+2r<\sqrt{2}$, they still share no label. This leaves room to smooth the labels.

[OpenAI · §2, The strict-gap reduction](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/A-nine-dimensional-counterexample-to-Borsuks-covering-assertion-September-23-2026/build/sections/geometry.tex) · [Lean · thickeningBound](../lean/Ideas.lean#L181) proves the distance bound for natural-valued distances.
