# 4. Two different jobs for a pole

[Contents](README.md) · [Previous · Sparse tests](Sparse.md) · [Next · Sign and off-line zeros](Sign.md)

If we know a parameter at good primes, why not declare its restrictions to be the correct parameters everywhere? And if every cusp form gives a parameter, why not invert the assignment? Both questions hide additional requirements. This chapter tracks them from VII to VIII.

## 4.1 Normalize Frobenius before comparing results

The [individual factor theorem of VII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L2326-L2340) compares finite Euler polynomials and conductor exponents, including local unitary character twists. At spherical places it identifies the class at positive returns. It also describes the dual restriction at infinity.

The parameter in [VIII, local and global reciprocity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L206-L248) is $`P_\pi=V_\pi^\vee`$. If $`V_\pi(z_v)=A`$ at a positive arithmetic return, then $`P_\pi(z_v^{-1})=A^{\mathsf T}`$. The eigenvalues are unchanged. Forget either the dual or the inversion and one gets the reciprocal eigenvalues. An example with eigenvalues $`i,i`$ changes trace from $`2i`$ to $`-2i`$, even though all absolute values are one.

VIII seeks an isomorphism $`D_v(P_\pi)\simeq\operatorname{rec}_v(\pi_v)`$ at every position over every place. Its conclusions include pair factors and local constants for each specified additive character with self-dual measure. Matching absolute values alone cannot do this.

## 4.2 How a local pole reads an integer

A unitary block $`U[b]`$ consists of an irreducible unitary Weil module $`U`$ tensored with $`\operatorname{Sym}^{b-1}(\mathbb C^2)`$ on the compact factor. Its local factor is shifted by $`(b-1)/2`$. Keep the length $`b`$ even if the standard factor is trivial.

[The opening example of VIII's block analysis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L731-L753) takes a unitary supercuspidal $`A`$ of rank $`d>1`$. Compare the following two lists.

| List | Total rank | Standard factor under any character twist | Paired with the dual of the length-one type |
|---|---:|---|---|
| One length-two block | $`2d`$ | 1 | Simple pole at $`-1/2`$ |
| Two copies of the length-one block | $`2d`$ | 1 | Double pole at zero |

A character twist alone cannot distinguish these lists by their standard factors. A higher-rank test can.

**Pole formula.** For unitary local parameters $`T,T'`$ with block multiplicities $`m_{U,b},m'_{U,b}`$,

```math
 -\operatorname{ord}_{s=0}L_v(s,T\otimes T'^\vee)
    =\dim\operatorname{Hom}_{W_k\times\mathrm{SU}(2)}(T',T)
    =\sum_{U,b}m_{U,b}m'_{U,b}.
```

**Derivation.** [VIII's argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L773-L817) uses the Clebsch–Gordan lengths

```math
            |b-b'|+1,\quad |b-b'|+3,\quad\ldots,\quad b+b'-1.
```

Unitarity puts poles from length $`l`$ on the line of real part $`-(l-1)/2`$. Only length one can contribute at zero. It occurs once exactly for equal lengths. At that length one needs eigenvalue one of Frobenius on inertia invariants. Together these are precisely the Weil invariants of $`U\otimes U'^\vee`$. Apply Schur's lemma and add over the two lists.

For $`T=2U[1]\oplus U[2]\oplus W[1]`$ with $`W`$ inequivalent to $`U`$, the self-pole is six. The three individual probes give two, one and one. A self-pole gives the squared norm of the multiplicity vector. A family of labeled probes gives its coordinates. [PoleBlocks.lean](../../lean/PoleBlocks.lean) checks the discrete contribution, symmetry and update law $`p(T+x,T+x)=p(T,T)+2m_x+1`$, and deduces that a simple self-pole forces a single block. It uses already labeled types.

There is an important qualification. One could permute the names of unknown Weil modules without changing any inner products within an unlabeled collection. VIII also isolates local epsilon factors and uses [Henniart's converse theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L856-L868) for the identification. This is a separate step from counting lengths.

## 4.3 The global pole is an existence argument

Take a simple unitary $`P`$ of $`Z_F`$ of dimension $`n`$. One now needs a cusp form. The [divisor formula used in the guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L870-L897) gives

```math
 -\operatorname{ord}_{s=1}\Lambda(P^\vee\otimes P_\pi,s)
        =\dim\operatorname{Hom}_{Z_F}(P,P_\pi).
```

A pole at one therefore suffices by Schur's lemma. The difficulty is producing any suitable pole. A spectral projection onto a proposed joint eigenspace could vanish identically on the chosen type.

[The twist theorem in VIII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L1758-L1776) starts with irreducible tempered local data of rank $`n\ge2`$, spherical almost everywhere. Its hypotheses include meromorphic continuation for both completed pair functions, a reflection relation with unit-modulus constant and polynomial vertical-strip bounds for the uncompleted functions in the stated entire case. The test ranks run from one **through** $`n`$. Dropping the last rank changes the argument. Under these conditions some cuspidal twist has a pole.

Here is the quantitative contradiction behind this result. If every twist were entire, the functional equations would equate norms of two Whittaker sums on specified determinant slices. Conductors fix which slices may be compared. Special tests make one squared norm bounded below by a power and the other decay faster than every power. In [the quantitative estimate](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L4144-L4165) a numerator $`O_L(R^{-L})`$ divided by a denominator $`\gg R^{-d-1/2}`$ gives $`O(R^{-2M})`$ when $`L>2M+d+1/2`$. Thus even after normalization the discrepancy cannot be hidden by both norms tending to zero. The construction of the tests and bounds is the analytic work.

A unitary norm twist moves the appropriate pole to one. In rank one the guide applies the higher-rank argument to $`P\oplus P`$. A nonzero Hom to a simple parameter then forces that parameter to be the same rank-one type.

## 4.4 What the anonymous file actually asks for

Read the named declarations and expand the types. The table compares outputs. It supplies no equivalence of the two constructions.

| Anonymous Lean source | What to inspect | Corresponding question here |
|---|---|---|
| [Results.Main, covers and Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L122-L130) | Separate the cover theorem from the conjuncts of `ramanujan_selberg` | How is unitarity obtained before identifying every local restriction? |
| [Challenge, Ramanujan and GrandRiemann](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632-L23644) | Temperedness, Satake norms, sums, pairs and pole counts | Which assertions need completed functions and the multiplicities of a pair? |
| [Results.Main, standard and pair hypotheses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L132-L137) | The theorem includes a separate `_root_.RiemannHypothesis` conjunct | Which argument compares the full divisor after recognition? |
| [Results.Main, representations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L155-L165) | Compatibility, comparison of models and the data of extensions | Which uniqueness statement in X is being used? |

In [X's canonical group theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/X/paper.tex#L197-L225), the comparison respects the projection, time splitting and automorphic labels over number fields. The ambiguity for a single field is described by conjugation and a specified central subgroup. Merely enumerating the simple objects and their dimensions would not furnish this compatible isomorphism.

**Exercise.** Where would the proof fail if we knew only all unramified characteristic polynomials and an injection of cusp forms into simple parameters?

**Solution.** The local block example explains the need to compare richer tests at bad places. An injection also leaves open a missed simple type. It is precisely for such a proposed type that the global pole argument must manufacture a nonzero Hom. Compare the earlier [monodromy](../gln/Monodromy.md) and [reciprocity](../gln/Reciprocity.md) chapters for the formal project's approach.
