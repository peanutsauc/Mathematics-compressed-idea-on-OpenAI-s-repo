# 1. What turns a tensor price into geometry?

[Contents](README.md) · [Next · The Hecke equations](Hecke.md)

Give a prime of norm nine a circular orbit of length $`\log 9`$. Put a two-dimensional flat bundle on it whose return map exchanges the coordinates. Counting the orbit cannot distinguish that bundle from the trivial rank-two bundle. The first return has trace zero in one case and two in the other. On the second return the traces agree.

This elementary distinction explains why the construction in [the overview](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L88-L111) needs positions, arrows between positions and a flow. Which part supplies the periods, which retains representations, and which supplies multiplicities?

## 1.1 A price that survives taking powers

Start with indices at two fixed sites distance $`d>0`$ apart. Price a nonzero matrix by $`c(M)=d\log\operatorname{rank}M`$. Separate linear maps on the indices cannot increase this price if the output is nonzero. Tensoring two matrices and regrouping the factors by site adds prices. To see the latter, choose bases reducing each matrix to a rectangle with an identity block. The new identity block has size the product of the old sizes. This explains the logarithm and why the sites must stay fixed.

A flattening puts the indices of a higher tensor into two groups. It supplies one such matrix test. Many inequivalent flattenings are possible. Paper I uses an admissible Euclidean tensor price with rules for arbitrary sites. Here is the implication we need from [I, Theorem 2.2 as stated in the guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L215-L228). Existence and the admissibility test at 2 are substantive inputs.

**Simultaneous approximation bound.** Fix a nonzero $`F`$-tensor $`T`$, a finite set of places $`S`$, and positive rates $`a_v,\delta`$. Suppose that for arbitrarily large common integers $`k`$, each place admits an $`F`$-tensor approximating $`T^{\otimes k}`$ with relative error at most $`e^{-ka_v}`$ there and saving at least $`k\delta`$ in price. Then

```math
  \sum_{v\in S}\frac{[F_v:\mathbb Q_{v|\mathbb Q}]}{[F:\mathbb Q]}\,a_v
        \le h(T).
```

The height uses the Euclidean norm at infinity and the sup norm at finite places. Scaling all coordinates by a common scalar contributes its logarithmic absolute values, whose weighted sum is zero by the product formula. The bound therefore belongs to a projective object. The approximants can depend on the place. The rates are constrained together.

**Example.** For $`T=I_2`$ over the rationals every finite norm is one and the real norm is $`\sqrt 2`$. Rates $`1/5`$ at each of two places would cost $`2/5>\log(2)/2`$. Even a very small fixed positive price saving per copy is forbidden in that regime. The bound gives no existence statement at smaller rates. For this particular matrix local rank bounds can be stronger. Over the reals a rank $`r`$ approximation to $`I_N`$ has squared Frobenius error at least $`N-r`$, by restricting to an orthonormal basis of its kernel.

## 1.2 Keeping the arrows

The guide's [construction of the curve](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L230-L251) has several operations with different purposes.

1. Coordinate rings come from finitely many commuting operators, with a double commutant condition at evaluations allowing auxiliary tensor factors. For orientation, the commutant of the two diagonal coordinate projectors on a plane is the diagonal algebra, and so is its commutant. In the paper the evaluations vary. A calculation in one fiber cannot impose their compatibility.
2. One passes to the union over finite sets of factors, inverts reindexing arrows and identifies positions in the closure of the diagonal. This produces the presheaf of positions $`Y`$ on the specified affine tests with trivial Grothendieck topology.
3. A compact group $`K`$ mapping onto $`G_{\mathbb Q}`$ acts on these positions and commutes with time. Put $`K_F`$ equal to the preimage of $`G_F`$. The stack and the group of motions are $`\mathcal C_F=[K_F\backslash Y]`$ and $`Z_F=\mathbb R\times K_F`$.

On a test, an arrow from $`y`$ to $`ky`$ remembers $`k`$. If the endpoints agree there can still be many such arrows. The quotient of a single point by a group already illustrates the difference. Its set of orbits is a singleton, while a vector space on the quotient stack carries a representation of the whole group.

A unitary coefficient is a finite-dimensional continuous unitary representation of $`Z_F`$. Restriction to a marked stabilizer is meaningful precisely because the arrows were retained. [Paper III's marking result](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L506-L528) gives the local Weil group times $`\mathrm{SU}(2)`$ at finite places, with the inertia filtration, and the local Weil group at infinity. This is a theorem about the marking. It cannot be inferred from the period.

## 1.3 Read the explicit formula backwards

Time $`\log p`$ cycles the inertia orbits above $`p`$. A cycle of length $`f`$ closes after $`f\log p=\log q_v`$. Differentiating the scalar Euler factor in its absolutely convergent range gives

```math
  -\frac{d}{ds}\log(1-q_v^{-s})^{-1}
       =(\log q_v)\sum_{j\ge1}q_v^{-js}.
```

After centering at $`1/2`$ and testing the return times against a smooth compactly supported function $`h`$ away from zero, this gives the finite term

```math
    (\log q_v)\sum_{j\ge1}q_v^{-j/2}h(j\log q_v).
```

With matrix monodromy $`U`$, insert $`\operatorname{tr}(U^j)`$. This follows by expanding the log determinant eigenvalue by eigenvalue. For a test supported narrowly about $`\log 9`$, the swap and identity in the opening example differ by $`2(\log 9)h(\log 9)/3`$ in this single local contribution.

Why can't we stop here? A self-adjoint operator has real frequencies. Constructing some such operator does not show that its frequencies count the desired zeros. Even the perfect list of periods leaves the swap ambiguity.

## 1.4 Two independent counts

The [Hilbert space construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L348-L356) starts with a normalized difference of degrees, polarizes the quadratic height, quotients the null space and completes. The guide describes a second calculation via imposed orders of vanishing. Conditions a time $`\log p`$ apart can coincide at $`p`$. The resulting change in kernel degree measures a correlation.

For a bounded nonnegative Borel order function $`P(x,k)`$ of bounded time support on a compact Lie quotient, with initial rank above its integral, the spectral contribution to the negative normalized degree involves terms

```math
  \frac{m_\rho(t)}{2}
  \left\|\int e^{(1/2+it)x}P(x,k)\rho(k)^{-1}\,dx\,dk\right\|_{\rm HS}^2 .
```

Here Haar measure has mass one. There is also a term linear in the remaining rank. Positivity of a square alone would allow fractional masses. The [higher-power rank test](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L394-L418) gives more. If a positive nonintegral mass $`m`$ is tested by falling factorials, the first negative one occurs at length $`\lfloor m\rfloor+2`$. At $`3/2`$ the value is $`-3/8`$. The difficult geometric step is realizing such tests as limiting ranks. Degree bounds and the construction of independent copies then supply opposite inequalities for the actual multiplicities.

Keep track of the inputs to the other count. [The guide explicitly names](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L449-L482) earlier Dedekind RH and Artin holomorphy in the finite Galois case, degree formulas and elliptic measurements. It also distinguishes the archimedean terms and the time-zero discriminant. Reproducing the finite return sum alone would leave all of these unaccounted for.

**Seminar exercise.** Can a local comparison with a different arithmetic curve be deduced from equal $`\log p`$ periods? Give two independent obstructions.

**Solution.** One can change the stabilizer while preserving the period, or keep the stabilizer and change its representation as in the swap example. A comparison would need maps respecting such data. The guide [leaves a specific local comparison open](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L253-L260). This is also why we compare the anonymous [prime crossing](../gln/PrimeCrossing.md) and the new construction by the equations they deliver, without identifying their underlying spaces.
