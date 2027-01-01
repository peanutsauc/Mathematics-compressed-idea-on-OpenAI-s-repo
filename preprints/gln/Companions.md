# 11. How one cover is meant to supply every coefficient prime

[Chapter 10](Linked.md) · [Guide](README.md) · [Chapter 12](Boxes.md)

In [Chapter 7](Assembly.md) we spent one line on the word “compatible”. That line concealed an existence theorem. Why should a unitary representation on a finite cover supply a continuous Galois representation for each prime $`\ell`$? How can one retain the same polynomials while changing the field in which the matrices live?

We follow the **forward** direction of the anonymous submission's finite-cover argument. Throughout Chapters 11–15, references to the source describe the implementation at one pinned revision. Some substantial inputs are identified and used without proof. We supply separate proofs for the finite calculations, including two extensions in Chapters 13 and 14. A reader with linear algebra can start at §11.3. Familiarity with valuations is useful from Chapter 12 onward.

## 11.1 Three primes and two sorts of polynomial

Write $`v`$ for a prime of a number field $`F`$, $`p`$ for its rational residue characteristic, and $`\ell`$ for a coefficient prime. Put $`q_v=p^{f_v}`$. The submission uses a class over $`p`$ on an ambient group and a return power for a prime above it. Keeping $`p`$ and $`v`$ separate prevents a factor of $`f_v`$ from disappearing in the weight.

At the input there are a labelled subgroup $`H`$, a unitary representation $`\rho`$ of dimension $`d`$, a natural weight $`a`$ and multisets $`\alpha_v`$ of unitary eigenvalues. Read [HasWeight and HasEigenvalues](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/AlgebraicCovers.lean#L20-L25). At infinity the weight condition asks for exponents $`0\le h_i\le a`$ so that the rescaled trace on the specified conjugate copy of the infinite subgroup is

```math
|u|^a\operatorname{tr}\rho(x)=\sum_i u^{h_i}\bar u^{a-h_i}.
```

The tuple may depend on the conjugating element and must work for all nonzero $`u`$. At almost all $`v`$, every eligible Frobenius element on the cover gives the prescribed roots. The [rescaled polynomial](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/GaloisEigenvalues.lean#L29-L36) is

```math
P_v^{\mathbf C}(X)=\prod_{\lambda\in\alpha_v}
 \left(X-q_v^{a/2}\lambda\right).
```

It counts **multiplicity**. A second polynomial $`Q_p`$ will annihilate translation by a class over $`p`$. Its roots are **distinct** and its degree has a uniform bound. Its role is to enforce a recurrence. Confusing these two polynomials would discard multiplicities before building the representation.

**Example.** If a return has length two over $`p=5`$ and $`a=1`$, then $`q_v=25`$. A normalized root $`i`$ becomes $`5i`$, of modulus $`5`$. The two square roots of $`5i`$ have modulus $`\sqrt5`$. A polynomial describing the original step naturally contains square roots of the return eigenvalues. This is the scale change used below.

## 11.2 Read the quantifiers as a construction order

The source's [reciprocity statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/AlgebraicCovers.lean#L84-L91) equates the existence of such a weighted cover realization with two requirements.

* **Weil.** There is a number field containing the coefficients at almost all places. The roots there are algebraic integers whose conjugates all have the specified absolute value.
* **Compatible.** There is one number field $`E\subset\mathbf C`$ and one family $`P_v\in E[X]`$ mapping to the displayed polynomials cofinitely. For every prime $`\ell`$ and every embedding $`\mu:E\to\overline{\mathbf Q}_\ell`$, there is a continuous $`r_{\ell,\mu}:G_F\to\mathrm{GL}_d(\overline{\mathbf Q}_\ell)`$ satisfying the required polynomial condition cofinitely.

The [definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/GaloisEigenvalues.lean#L41-L43) places $`E,P`$ **before** $`\ell,\mu`$. It places the final cofinite filter **after** the representation. Thus the exceptional set at this point can depend on $`\ell,\mu`$. For instance, statements valid for $`p\ne\ell`$ for every fixed $`\ell`$ are each cofinite but have empty intersection over all $`\ell`$. For any *finite* set of coefficient choices we can still intersect the good sets.

The [polynomial condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/GaloisEigenvalues.lean#L21-L23) tests inertia and uses the lift acting by the residue-cardinality power. [Chapter 6](Reciprocity.md) uses an inverse lift in a later formulation. [Dualization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Existence.lean#L9-L30) performs that conversion. Keep the direct convention here.

The one-prime converse starts from Weil data and the [single-prime condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Statement/AlgebraicCovers.lean#L36-L38), which itself ranges over embeddings at that prime. In [Join.reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/Reciprocity.lean#L113-L128), the reverse direction chooses 2 because compatibility already supplies every prime. In the forward direction we must actually produce the family.

## 11.3 Why a real trace suffices as a starting point

Let $`Z`$ be the ambient group and $`\chi`$ the character on the finite-index subgroup $`H`$. The source [induces and adds the conjugate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L18-L28). Write $`s_a(z)=\exp(a\,\operatorname{pos}(z)/2)`$. Suppressing extension by zero outside $`H`$, one obtains the real function

```math
f(z)=s_a(z)\left(\operatorname{Ind}_H^Z\chi(z)
      +\overline{\operatorname{Ind}_H^Z\chi(z)}\right)
     =\sum_{g\in Z/H}2\operatorname{Re}\operatorname{tr}
       \Theta(g^{-1}zg).
```

Here $`\Theta`$ is the weighted action on returning terms. The [trace formula](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L56-L68) is especially useful when the coefficients lie in a complex number field. Adding a conjugate preserves algebraic integrality. Taking the real part alone can introduce a denominator, as with a primitive cube root of unity whose real part is $`-1/2`$.

**What has been lost?** A character and its conjugate give the same double. The construction cannot invert doubling uniquely. Instead it ensures every desired constituent occurs after restriction. For finite groups one sees this by decomposing an induced representation into coset summands. On restriction to $`H`$ the identity coset is invariant and carries the original representation. Adding a conjugate preserves that constituent. Later the proof uses the *original list* of constituents when selecting partners, as [Chapter 15](Realization.md) will explain.

## 11.4 Build a polynomial that kills every translate

For a function $`f`$ on a group and $`Q(X)=\sum_{i=0}^r c_iX^i`$ the source's [Obeys](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Defs.lean#L14-L24) means

```math
\sum_{i=0}^r c_i f(xz^i)=0\quad\text{for every }x .
```

This is the operator equation $`Q(R_z)f=0`$ with $`R_zf(x)=f(xz)`$. The extra $`x`$ is essential. For example let $`G=C_2\times C_2`$, let $`z`$ generate the first factor and let $`f`$ be the indicator of a single point outside $`\langle z\rangle`$. The sequence on the identity coset is zero. On the other coset it alternates. Substituting only $`x=1`$ accepts the false relation $`Q=X-1`$.

**Construction.** Choose $`m`$ to be the index of the normal core of $`H`$. Each conjugate of $`z^m`$ belongs to $`H`$ since the quotient by the core has order $`m`$. For every coset representative collect the eigenvalues of $`\Theta((g^{-1}zg)^m)`$. For their union $`S`$, form

```math
B(X)=\prod_{M\in\{\operatorname{minpoly}_{\mathbf Q}(\beta):\beta\in S\}}M(X),
 \qquad Q_p(X)=B(X^m).
```

Use each distinct minimal polynomial once. The [construction in Lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/WeilNumbers.lean#L47-L73) uses integral minimal polynomials and compares them over the rationals.

1. Algebraic integrality gives monic integer factors. Distinct minimal polynomials are coprime over $`\mathbf Q`$ and each is separable.
2. Every conjugate of a return eigenvalue has modulus $`p^{am/2}`$. The substitution $`X^m`$ restores modulus $`p^{a/2}`$. Roots are nonzero. The derivative $`mX^{m-1}B'(X^m)`$ cannot vanish at a root, so separability survives.
3. Put $`b=[Z:H]`$. There are at most $`bd`$ return eigenvalues. The [degree calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L117-L138) bounds each minimal-polynomial degree by $`[E:\mathbf Q]d`$, using the return power traces to place characteristic coefficients in $`E`$. Thus $`\deg Q_p\le bd^2[E:\mathbf Q]m`$, independently of $`p`$.
4. Each weighted return matrix $`A`$ is normal, being a scalar multiple of a unitary matrix. Diagonalization gives $`B(A)=0`$. For an arbitrary returning multiplier $`D`$, taking $`\operatorname{tr}(D B(A))`$ gives the translated relation. For nonreturning multipliers every term vanishes by the subgroup test. Sum over cosets and take twice the real part. The coefficients are real integers. [Obeys for traces](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L88-L99) and [expansion in multiples of m](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L139-L145) implement this step.

Normality matters. A Jordan block with eigenvalue 1 and a nonzero superdiagonal has the right root set for $`B=X-1`$, yet $`B(A)\ne0`$. A multiplier selecting the off-diagonal entry exposes the failure.

**Worked calculation.** With $`p=5`$, $`a=1`$, $`m=2`$ and return eigenvalues $`5i,-5i,5i`$, the return characteristic polynomial over $`\mathbf C`$ is $`(X-5i)^2(X+5i)`$. The distinct minimal-polynomial product is $`B=X^2+25`$, hence $`Q_p=X^4+25`$. Every translated sequence obeys $`u_{n+4}=-25u_n`$. The coefficient prime 5 behaves differently from every other prime in this recurrence. Keep this calculation for Chapter 14.

## 11.5 Map of the remaining proof

The [real Weil function theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Companions/Representations/InducedTrace.lean#L158-L168) packages continuity, conjugation symmetry, scaling, finite translate dimension, bounds on conjugates and recurrences. In [Join.compatible](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/CoverTheorems.lean#L79-L98), the call to `HasCompanions.galois` is the central dependency. Its [instance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/Purity/Companions.lean#L8-L19) passes through a quotient and invokes the construction studied next.

```mermaid
flowchart TD
    F["Real Weil function"] --> R["Approximate residue"]
    Q["Translated recurrence"] --> O["Same recurrence on the adic side"]
    R --> B["Two finite coordinate models"]
    B --> O
    B --> A["Accuracy on long powers"]
    O --> X["Exact sequence comparison"]
    A --> X
    X --> V["Virtual trace"]
    V --> S["Span of motive characters"]
    S --> I["Select constituents of the right weight"]
    I --> G["Continuous companion"]
    I --> M["Motive in the submitted system"]
```

**Exercise.** Why can the forward implication use the same coefficient field even if the realizing matrices vary with $`\ell`$? The field is obtained first from the common complex polynomials by [the Weil branch](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/CoverTheorems.lean#L74-L83). Once $`\mu`$ is fixed, the proof chooses $`j:\overline{\mathbf Q}_\ell\simeq\mathbf C`$ with $`j\mu`$ equal to inclusion. Injectivity of $`j`$ then returns the target polynomial over $`\overline{\mathbf Q}_\ell`$. The still missing input is an action whose characteristic polynomial maps to that complex polynomial.

[Next · How flags carry the two sets of coordinates](Boxes.md)
