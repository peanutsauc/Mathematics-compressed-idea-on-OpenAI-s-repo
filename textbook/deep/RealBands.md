# 59. Real bands and the direction of a degree inequality

## 59.1 An attractive invalid shortcut

Given a standard band $`I=(a,b)`$ of log width $`\lambda=\log(b/a)\le .54`$ and thickness $`t>0`$, let $`k=\lfloor nt\rfloor`$. The mesh will usually miss the requested parameters. Enclose the band by rounding $`\log a`$ down, $`\log b`$ up and $`t`$ up to the mesh. Call this the **wrapper**. The new log width is at most $`.54+2/B_0<.56`$, inside the $`.58`$ construction. The errors in log endpoints are at most $`1/B_0`$, and the thickness differs from $`k/n`$ by at most $`1/B_0+1/n`$. Nested data give nested wrappers.

The wrapper maps onto the true slot. A tempting argument would transfer its degree upper bound directly to the quotient. Even in the category of bundles on a projective line, $`\mathcal O(-m)\oplus\mathcal O(m)`$ has degree zero and a quotient of degree $`m`$. The arithmetic issue is just as precise. Length of the kernel alone need not bound its negative degree.

The [real parameter construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41296-L41540) keeps the **wrapper bundle label** and identifies its underlying object with the true slot in an exact quotient. Here we derive that construction using the relaxation theorem of Chapter 35 and the lower bound on slopes of quotients from the arithmetic toolkit.

## 59.2 One relaxation for all parameters

Retain sections at all limited nonnegative widths and wrapper labels at all limited signed widths. Their whole degrees are limited by semistability or the mesh bounds and affinity. If every quotient of $`A`$ has slope at least $`-M`$, then for $`X\subset A`$ we have
```math
\deg X=\deg A-\deg(A/X)\le\deg A+M|A/X|.
```
This supplies the upper control on subdegrees needed by relaxation. Keep the standard places, with the indicated local degree weights. Every finite list of them satisfies the rebate inequality by dropping the remaining nonnegative contributions. Take the preliminary standard-part data on limited objects and finite diagrams and use Chapter 35 on the constant sequence of these data. All the labels occur in one relaxation, so subsequent finite lists of bands need no new choice of the original interval.

The exact functors annihilate objects of infinitesimal length. Wrapper restriction is onto, and its kernel has infinitesimal length by the rounding estimate on $`t\lambda`$. Thus restriction becomes an isomorphism. Use this isomorphism to transport the retained label. Two adjacent true bands can have overlapping wrappers, for example when their common endpoint is strictly between mesh points. Verify the disjoint-branch identity on the true bands and use the commuting restriction squares. Applying disjoint interpolation directly to the two wrappers would assume a false premise.

## 59.3 Equality in a width constraint

Compare two widths with the same standard part. A prefix on sections becomes an isomorphism of underlying objects, integral between neutral labels, hence a bundle isomorphism. For a fixed wrapper the identity in the increasing direction is integral and its inverse pole is the difference in whole degrees, infinitesimal by affinity. This works for the same modification on both sides since its index is independent of width.

If a real increment equals a matrix cost exactly, the internal representative might miss its required width by a positive infinitesimal. Enlarge the target by that deficit, apply the actual matrix, and return by the isomorphism just proved. Along a finite path accumulate the excess at successive vertices. To compare paths use one common enlarged output. The literal matrix identities there imply the desired identities. Replacing maximum entry by maximum row sum costs at most $`\log(N)/n`$, also infinitesimal in the construction.

## 59.4 Bars at a standard place

The local maps from the wrapper to the slot of order $`k`$ on the true band are onto on each bounded bar by the station formulas. Their lengths agree in standard part, so the exact functor identifies the towers. On a shell of shift $`j`$, write $`\ell=\log p`$ and let $`\rho`$ be its rounded coordinate. For a bar of duration $`l`$ the digit-height condition
```math
(h-k)\ell p^{-j}\ge l n\rho
```
suffices to kill the order-$`k`$ station by $`p^h`$. In the station expansion each term either has at least $`k`$ tag factors or at least $`h-k`$ of the positive valuation factors. We can choose $`h/n`$ limited for the standard place and bands. Compare any two choices in a larger rectangle. A change of $`o(n)`$ digits does not alter the resulting object, by the length formula. This proves that the evaluation identifications are compatible with the common digit presentation. Inverse prefixes specialize by reversing the coordinates of their graphs.

On radial subdivision refine at both true and rounded endpoints. The additional pieces have zero limiting bar length. Bounded modification depth gives the same conclusion for modified lattices. Decreasing thickness gives inclusion of the prescribed modified lattices under restriction. Surjectivity between separated lattices of different thicknesses is unnecessary here. On a global image cut first take that cut and then reduce it. For instance multiplication by $`p`$ has image $`p\mathbb Z`$ on $`\mathbb Z`$, whose own reduction modulo $`p`$ is a line, while the reduced matrix is zero. This elementary example illustrates the risk of interchanging images and reduction.

## 59.5 The affine law and the comparison to carry forward

For two bounded modifications $`L,M`$ at finitely many standard places, and a cut $`X`$ of a wrapper $`A`$, the relaxation inequality in the limited case reads
```math
\deg^L(\pi A)-\deg^M(\pi X)
   \le \operatorname{st}\bigl(d_A^L(A)-d_A^M(X)\bigr).
```
Here $`\pi`$ denotes the exact functor to the real curve. Indices commute with this passage because they are computed by exact operations in bounded windows. The direction matters when the cut degree occurs with a minus sign.

To compute the width slope choose powers of two with normalized logarithm of standard part $`z\ge0`$. The twist identifies the bundle at $`w`$ with the modified bundle at $`w+z`$. The power index is $`z\nu`$, so
```math
\deg S_I[w]=\deg S_I[w+z]-z\nu,\qquad
 \nu=t(1/a-1/b).
```
Thus for all signed $`w`$ the degree is $`w\nu+\Delta`$. The wrapper bound at zero and integral evaluation from the neutral critical section at $`\mu=t\lambda`$ give
```math
-\mu\nu\le\Delta\le C_1 t\nu\log(2/\lambda).
```
The zero-thickness convention gives the zero slot separately. The neutral section cuts from Chapter 58 remain neutral. Their slot cuts correspond by inclusion and equality of lengths, and finite intersections and actions descend by exactness. This completes the simultaneous construction needed for ordinary slots. The remaining issue for Chapter 43 is a **local** comparison in which a division by $`f`$ can be very costly.
