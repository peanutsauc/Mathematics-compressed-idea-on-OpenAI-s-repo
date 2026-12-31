# 5. A prime as a return map

[Guide](README.md) · [Previous — Barcodes](Bars.md) · [CycleReturn.lean](../../lean/CycleReturn.lean) · [Exact tests](checks.py)

In an ordinary permutation action an orbit of length $`d`$ contributes a factor $`1-T^d`$ to a determinant. In a cover each step may also move vectors. The first return has its own spectrum, and the local factor becomes $`\det(I-T^dR)`$. We derive that formula and use it to read one precise conjunct of the anonymous submission.

## 5.1 Locate the statement

An [Eigenform](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/Statement.lean#L9-L18) over $`E`$ has a cusp form on the adelic general linear group, a finite exceptional set $`S`$ and parameters $`\alpha_{v,1},\ldots,\alpha_{v,n}`$ with the stated Satake condition outside $`S`$. We keep the source's normalization. Its Euler factor at a good finite place has denominator
```math
\prod_{j=1}^n(1-\alpha_{v,j}q_v^{-s}).
```
The multiset convention matters at repeated roots. A set of distinct roots would forget the rank.

The first conjunct of [Results.cusp_forms_are_covers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L122-L125) asserts `IsCover f` for all such forms in all positive ranks over number fields. The [challenge definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L15347-L15351) and the [solution definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FormsAsCovers/Statement.lean#L12-L21) expose the same sequence of quantifiers.

1. Take **any** world $`L`$ with `Integers.Large`, a theta family $`\Theta`$, a flow $`Z`$ and a cover $`N`$ as defined below. Assume `Equipped L` and `IsAbsolute N`.
2. There must be at least one labelling $`\Lambda`$ for $`E`$. For **every** such labelling there must be a continuous homomorphism $`\rho:\Lambda.\mathrm{group}\to U(n)`$.
3. For all but finitely many $`v`$, there must be a Frobenius witness $`u`$ and **every** witness must give the prescribed multiset of characteristic roots of $`\rho(u)`$.
4. The only complex subspaces invariant under all the matrices $`\rho(g)`$ must be zero and the whole space.

Compare [Labels.Represents](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/PrimeLabels/Defs.lean#L26-L38). It allows a choice of dimension, and its matching clause quantifies over witnesses without asserting their existence. It also omits irreducibility. A formal implication from that predicate back to `IsCover` needs extra arguments.

**How the result is assembled.** The proof term projects a result of [partial_all_number_fields_of_transfers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/NumberFields/Statements/AllNumberFields/PartialFromTransfers.lean#L4-L6) applied to [Collection.Top.transfers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/RankTwo/CombinedTheorems.lean#L15-L19). The former uses a potential result and `result₀`, while the latter points to `ReciprocityAllWeights.transfers`. Two other terms supply the remaining conjuncts about every place and sums. Reading only the first projection does not justify changing “cofinitely many” to “every”.

## 5.2 What is being covered?

The [integer theta structure](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Statement/Codes.lean#L33-L42) specializes the idea of [Chapter 2](Codes.md) to a family on $`\mathbb R`$. The prime shift is $`t\mapsto t+j\log p`$ with the uniform bound at depth $`he^t\log p`$ for all positive powers. Its generated subfield is denoted $`\Theta.\mathrm{field}`$ in the formalism.

The structures [Above and Cover](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Statement/Codes.lean#L44-L52) supply a larger subfield and an action with
```math
g\cdot A(t)=A(t+\operatorname{pos}g).
```
Elements of position zero act faithfully on the larger field, and a subobject of that field fixed by all those elements descends to the theta field. The predicate [IsAbsolute](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/Defs.lean#L10-L14) requires the specified closure relation between the fields. These are subobject-based definitions, so the phrase “cover” alone is insufficient to identify them with classical topological covering spaces.

The [largeness assumption](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/LargeExtensions/Defs.lean#L16-L21) includes neutral swaps and a copying property for countably many data across suitable extensions. [Equipped](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/Models/Defs.lean#L9-L12) requests a common scale for a system of field matrices, readings and a separation property. To check that the outer universal implication can be used, consult [exists_equipped](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/Models/MatrixModel.lean#L20-L24) for a world with theta, then [exists_absolute](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/CountableCovers/Main.lean#L140-L159) for a cover. Both are upstream mathematical inputs.

## 5.3 Reading a labelling as a cycle decomposition

At a rational prime $`p`$, a [Frobenius element](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/Defs.lean#L12-L14) $`\theta\in Z`$ has position $`\log p`$ and belongs to a period group of a cover point of [length](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Zeros/Defs.lean#L11-L14) $`\log p`$. The length condition says the positive generator of its group of positions is $`\log p`$.

A [labelling](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/PrimeLabels/Defs.lean#L12-L24) gives an open subgroup $`H`$ of index $`[E:\mathbb Q]`$ and a continuous class map to the indicated idèle-class quotient. For cofinitely many rational primes and every such $`\theta`$, it supplies representatives $`g_v`$ indexed by places over $`p`$. Put $`q_v=p^{d_v}`$. The map
```math
\bigsqcup_{v\mid p}\{0,\ldots,d_v-1\}\ \longrightarrow\ Z/H,\qquad
(v,i)\longmapsto\theta^i g_vH
```
is bijective and $`u_v=g_v^{-1}\theta^{d_v}g_v`$ belongs to $`H`$ with class the prescribed prime class. Three consequences can be read off directly.

* Counting cosets yields $`\sum_{v\mid p}d_v=[E:\mathbb Q]`$ at a prime with this decomposition.
* The return time is **exactly** $`d_v`$. An earlier positive return would violate injectivity within that summand.
* The [IsFrob predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/PrimeLabels/Defs.lean#L29-L31) asks for an actual power. The conjugate $`\theta'=g_v^{-1}\theta g_v`$ is again Frobenius by [conjugation invariance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/Group/FrobeniusClasses.lean#L20-L32). Now $`u_v=(\theta')^{d_v}`$ and its position is $`\log q_v`$. Compare [the source's position and cycle lemmas](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/LanglandsGroup/PrimeLabels/FrobeniusCycles.lean#L127-L144).

**Check the choice of coordinates.** Replacing $`g_v`$ by $`g_v h`$ for $`h\in H`$ changes the return to $`h^{-1}u_vh`$. The characteristic polynomial is unchanged under this operation. This elementary invariance is weaker than agreement for every admissible witness, which is explicitly required in §5.1.

## 5.4 A finite calculation with an induced action

Here is a derivation using only group actions and linear algebra. Take a finite-index subgroup $`H\le Z`$ and $`\rho:H\to U(n)`$. For each left coset $`x`$ choose $`g_x`$. On the direct sum of one copy of $`\mathbb C^n`$ per coset, let $`\theta`$ send the $`x`$-summand to the $`\theta x`$-summand by
```math
B_x=\rho(g_{\theta x}^{-1}\theta g_x).
```
The argument belongs to $`H`$. For a second group element the two intermediate representatives cancel, proving the group action law. A change $`g_x\mapsto g_x h_x`$ gives block diagonal conjugation of the whole operator.

**Proposition 1.** Write $`U`$ for the operator and $`R_v`$ for the ordered product of the $`B_x`$ around a cycle of length $`d_v`$ based at $`g_vH`$. Then
```math
R_v=\rho(g_v^{-1}\theta^{d_v}g_v),\qquad
\det(I-TU)=\prod_v\det(I-T^{d_v}R_v).
```

**Proof.** The intermediate representatives cancel around a cycle. Choose representatives $`\theta^i g_v`$ along it. Every step except the last now has identity block. In $`I-TU`$ the equations off the first row have the form $`x_i-Tx_{i-1}`$. The lower triangular block on $`x_1,\ldots,x_{d_v-1}`$ has determinant one. Eliminating these variables substitutes $`x_{d_v-1}=T^{d_v-1}x_0`$ into the top equation $`x_0-TR_vx_{d_v-1}`$. This gives the claimed factor. A fixed coset already has this factor with $`d_v=1`$. Multiply over cycles. ∎

Under the successful matching in §5.1, set $`T=p^{-s}`$. Each factor becomes $`\prod_j(1-\alpha_{v,j}q_v^{-s})`$. This derives a local identity where the labelling, Frobenius element and matching conditions hold. No analytic continuation follows just from it.

**One consequence of the unitary target.** If $`Rx=\lambda x`$ and $`x\ne0`$, then $`\|x\|=\|Rx\|=|\lambda|\|x\|`$. Thus the `IsCover` conclusion forces modulus one for every matched parameter at the cofinite set of places. The argument needs existence of the required world, cover, labels and a witness. It supplies no estimate at the omitted places and no archimedean assertion. This explains the extra content in [the separately bundled Ramanujan–Selberg claim](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L127-L130).

## 5.5 Can we recover the cycles from the spectrum?

For $`m\ge1`$ a cycle contributes to the trace of $`U^m`$ only when it returns to its starting summand. The $`d_v`$ diagonal blocks are then conjugate. Consequently
```math
\operatorname{tr}U^m=\sum_{d_v\mid m}d_v\operatorname{tr}(R_v^{m/d_v}).
```
Take rank one with three cycles of lengths $`1,2,3`$ and return signs $`+1,-1,+1`$. Then the determinant is $`(1-T)(1+T^2)(1-T^3)`$, and the first six traces are $`1,-1,4,3,1,2`$. In particular the length-two cycle contributes $`-2`$ at step two and $`+2`$ at step four.

For unsigned permutation matrices let $`c_d`$ count length-$`d`$ cycles. The identity becomes triangular.
```math
c_m=\frac{1}{m}\left(\operatorname{tr}U^m-\sum_{d\mid m,\ d<m}d c_d\right).
```
By induction the first $`M`$ power traces determine $`c_1,\ldots,c_M`$. A negative or nonintegral answer rules out an unsigned permutation model. [CycleReturn.lean](../../lean/CycleReturn.lean) proves uniqueness at every finite cutoff.

**Failure with weights.** One transposition with return $`+1`$ has determinant $`1-T^2`$. Two fixed lines with returns $`+1,-1`$ have determinant $`(1-T)(1+T)`$. For every $`m\ge1`$ their traces agree, since $`2\mathbf1_{2\mid m}=1+(-1)^m`$. This collision is also proved in Lean. Knowing even all the power traces does not recover the orbit decomposition from the weighted operator alone. The coset labelling carries independent information.

**Exercise.** In rank $`n`$, can two conjugate return matrices yield different local factors? Could equality of local factors force conjugacy if unitarity is dropped?

**Solution.** Determinants are invariant under conjugation. Without unitarity, a nontrivial two-by-two Jordan block at eigenvalue 1 and the identity both have factor $`(1-T)^2`$, yet only one fixes every vector. For unitary matrices an orthonormal eigenbasis exists, so equality of the characteristic root multisets does give conjugacy at that single place. A single global intertwiner for the representations is a further question.

[Next · What has to match in Langlands reciprocity?](Reciprocity.md) · [Return to the source map and verification instructions](README.md)
