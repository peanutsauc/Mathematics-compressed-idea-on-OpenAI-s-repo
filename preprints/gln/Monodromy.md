# 8. The information missing at a ramified prime

[Chapter 7](Assembly.md) · [Guide](README.md) · [Chapter 9](RankTests.md)

What if an extension has the expected Frobenius polynomial at every good place, yet the wrong Euler factor at one bad place? This chapter follows the source through its treatment of that question. Martin Raum's [reading of the challenge, §4.4](https://hexagonmath.org/pdf/2612.12112v1) emphasizes the distinction between characteristic polynomials and inertia invariants. His paper analyzes statements. Here we also follow selected implementation lemmas and derive a quantitative formula for a two-step filtration.

## 8.1 A failure in dimension two

Fix $`q>1`$. In a basis $`e_1,e_2`$ let

```math
F=\begin{pmatrix}1&0\\0&q\end{pmatrix},\qquad
 N=\begin{pmatrix}0&1\\0&0\end{pmatrix}.
```

Then $`FNF^{-1}=q^{-1}N`$. Think of $`F`$ as geometric Frobenius and of $`I+uN`$ as a unipotent inertia action. Since $`N^2=0`$, these matrices multiply by adding $`u`$. Conjugation by $`F`$ replaces $`u`$ by $`u/q`$. Compare the two representations of this semidirect product obtained using $`N`$ and $`0`$. Every element has the form $`F^m(I+uN)`$ in the first model and $`F^m`$ in the second. Both have characteristic polynomial $`(X-1)(X-q^m)`$ for every integer $`m`$ and every $`u`$.

The space fixed by every $`I+uN`$ is $`\ker N`$. In this example the finite-inertia part is trivial, so the local Euler **denominator** is $`\det(I-TF\mid\ker N)`$. It is $`1-T`$ in the first model and $`(1-T)(1-qT)`$ in the second. In the general Weil–Deligne formula one takes the remaining inertia invariants in $`\ker N`$ as well. This is a local linear model. It makes no global realization assumption.

**Consequence.** Even knowing the full character on the group used here cannot recover this denominator. The loss is already present before omitting any places. In particular, an appeal to density alone cannot restore the missing extension data.

## 8.2 Why the source has two outputs

Take a geometric $`\rho`$ and a matching isobaric family $`\psi`$ as in [Automorphy](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L75-L81). At a finite place $`v`$, let $`W=\psi_v`$ and let $`V`$ be any attached Weil–Deligne object for $`\rho`$. The [record IsAutomorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L39-L58) distinguishes the following.

| Field | Mathematical task |
| --- | --- |
| `isobaric` | Realize the matching isobaric family and characterize its automorphic isomorphism class among matching isobaric realizations |
| `own` | Realize a family whose finite terms are the Frobenius semisimplifications of the attached objects and whose terms at infinity agree with those of the isobaric family up to equivalence |
| `series` and `exact` | Choose irreducible pieces and compare a simultaneous filtration with the sum of the local parameters of those pieces |
| `monodromy` | Compare ranks and give a criterion for agreement at each finite place |
| `agree` | Give sufficient conditions for agreement, including global semisimplicity or the specified two adjacent weights |

The word “semisimplify” occurs in two roles. A global composition series forgets extension classes when replaced by its graded sum. In contrast, in [IsoAfter and Semisimplifies](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L31920-L31927) the intertwiner must still satisfy $`N_U X=X\iota(N_V)`$. A unipotent correction affects the Weil action through the degree. Thus Frobenius semisimplification preserves every monodromy rank.

Write $`R_Z(k)=\operatorname{rank}(N_Z^k)`$, with $`R_Z(0)=\dim Z`$. The precise [monodromy clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L53-L56) supplies

```math
R_W(k)\le R_V(k)\quad(k\ge0),\qquad
 V^{\mathrm{F\text{-}ss}}\simeq W
 \quad\Longleftrightarrow\quad
 R_W(k)=R_V(k)\quad\text{for every }k.
```

The equivalence here is **within this comparison**. The reverse implication uses structure that arbitrary pairs of Weil–Deligne representations need not share. The same clause gives agreement when a corresponding local irreducible representation for $`W`$ is generic.

## 8.3 An exact formula for the rank excess

**Lemma 8.1.** Let a nilpotent endomorphism of an extension of $`C_0`$ by $`A_0`$ have matrix

```math
N=\begin{pmatrix}A&B\\0&C\end{pmatrix},
 \qquad
 B_k=\sum_{i=0}^{k-1} A^{k-1-i} B C^i .
```

For $`k\ge1`$ define $`\delta_k:\ker C^k\to A_0/\operatorname{im}A^k`$ by $`y\mapsto[B_ky]`$. Then

```math
R_N(k)-R_A(k)-R_C(k)=\operatorname{rank}\delta_k.
```

**Proof.** Block multiplication gives the formula for the upper-right block of $`N^k`$ by induction, with $`B_{k+1}=A^kB+B_k C`$. Projection of $`\operatorname{im}N^k`$ onto $`C_0`$ has image $`\operatorname{im}C^k`$. Its kernel consists of the vectors $`(A^kx+B_ky,0)`$ with $`y\in\ker C^k`$. Modulo $`\operatorname{im}A^k`$ the remaining dimension is precisely $`\operatorname{rank}\delta_k`$. Add the three dimensions. Equivalently, lift $`y`$ to the extension, apply $`N^k`$ and reduce modulo $`\operatorname{im}A^k`$. Two lifts differ by an element of $`A_0`$, so this last description proves independence of the chosen splitting. $`\square`$

Repeatedly apply the lemma to a filtration. Rank cannot go down when passing from the graded sum to the extension. If equality holds at a particular power, every intermediate rank excess there vanishes. This explains the **direction** of the source inequality. It does not by itself identify a Weil parameter.

**Example where the first power misses the extension.** Take two chains of length two with $`Ne_1=e_2`$, $`Ne_2=0`$, $`Nf_1=f_2`$, $`Nf_2=e_2`$. The subspace on the $`e`$'s and the quotient on the $`f`$'s each have type $`(2)`$. The extension has chains $`(f_1,f_2,e_2)`$ and $`(f_2-e_1)`$.

| Power | Graded ranks | Extension ranks | Excess |
| --- | --- | --- | --- |
| 0 | 4 | 4 | 0 |
| 1 | 2 | 2 | 0 |
| 2 | 0 | 1 | 1 |
| 3 | 0 | 0 | 0 |

Here $`Bf_2=e_2`$ dies modulo $`\operatorname{im}A`$, but $`B_2 f_1=e_2`$ survives modulo $`\operatorname{im} A^2=0`$. The first rank may agree even when the two operators have different nilpotence indices.

## 8.4 The extra ingredient is an order on labelled segments

Use one line of exponents $`y+\mathbf Z`$ for a fixed bounded irreducible Weil label $`\tau`$. A segment with centre $`s`$ and length $`d+1`$ occupies

```math
s+d/2,\ s+d/2-1,\ \ldots,\ s-d/2 .
```

In the source's [cut of order k](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Steps.lean#L24-L31), retain the first $`\max(d+1-k,0)`$ points in this descending list, with labels and multiplicities. Thus the cut retains the **upper** end. Its dimension weights each point by the positive degree of $`\tau`$. The relation `Below` requires the same full support with multiplicity and multiset inclusion of **every** cut in the indicated direction.

Why must we remember the labels and positions? On a single line compare

```math
X=\{[1,2],[0,0]\},\qquad Y=\{[0,1],[2,2]\}.
```

Both supports are $`0,1,2`$. Both rank profiles are $`3,1,0,\ldots`$. At cut one the survivors are $`2`$ and $`1`$ respectively. Each cut fails to be contained in the other. Equality of every scalar rank and of support has failed to determine the parameter. These two examples lie outside the required order.

For a comparable pair the difference of cuts is a multiset with **nonnegative** multiplicities. Its weighted dimension vanishes only when it is empty. This is the [positivity argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrder.lean#L12-L32). Equal dimensions therefore give equal labelled cuts at each power. On one line let $`C(i,j)`$ count segments containing $`[i,j]`$. This is the multiplicity of point $`j`$ in cut $`j-i`$. Subtract the segments extending to the left, then those extending to the right, and restore their intersection. The multiplicity of exactly $`[i,j]`$ is

```math
C(i,j)-C(i-1,j)-C(i,j+1)+C(i-1,j+1).
```

Apply this identity separately on every labelled line. This recovers all segments, explaining [cut_inj](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L68-L82) and linking this argument to the interval ranks of [Chapter 4](Bars.md). Our [SegmentCuts.lean](../../lean/SegmentCuts.lean) checks the inversion identity for arbitrary integer endpoints. No classification theorem is needed for this calculation.

## 8.5 Where comparability comes from

1. [Filtered and HasPieces](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L20-L27) demand one basis making all the required matrices block triangular. Choosing a different basis for each group element would lose the filtration. [Exactness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/WeilDeligneExactness.lean#L63-L92) treats the two cases above and away from the coefficient prime.
2. [isAutomorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/AutomorphicClauses.lean#L89-L106) chooses the irreducible pieces, applies semisimple reciprocity to each and identifies their local sum with $`W`$. Its local claim `low` has the crucial direction $`W\preceq V`$ in parameter coordinates.
3. [st_cut](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/MultisetCharacters.lean#L106-L119) evaluates the character of the image at the identity to identify rank with cut dimension. The filtered calculation gives extra multiset terms at positive powers. At power zero it gives equality of support.
4. [compare](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/LocalParameter.lean#L101-L112) uses the order theorem, the rank identities and classification. An unlinked starting family admits no first linking move. This explains the rigidity behind the generic case.
5. There is still a global existence problem. [The implementation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/AutomorphicClauses.lean#L125-L142) chooses a Frobenius semisimplification at each finite place. Cofinitely both monodromies vanish, so all ranks agree there, including dimension at power zero. It invokes [automorphic realization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/AutomorphicRealisation.lean#L20-L34), which uses the finite exceptional set and a constituent construction. The local calculation alone could never supply a global automorphic representation.

The [final constructor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Main.lean#L16-L21) brings these inputs together. The next two chapters ask a question of our own. Once the source has provided comparability, **how many scalar ranks must we actually compare?**

[Next · A sharp answer using block lengths](RankTests.md)
