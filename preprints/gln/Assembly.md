# 7. From a finite cover to a single global intertwiner

[Chapter 6](Reciprocity.md) · [Guide](README.md) · [Chapter 8](Monodromy.md)

A Satake tuple is small. It consists of as many numbers as the rank. What would it take to obtain a continuous action of an infinite Galois group from one tuple at each good prime? The difficult point is coherence across primes. Choosing a diagonal matrix independently at every prime provides no rule for multiplying elements of the group.

This chapter separates three jobs performed by the implementation. It obtains a compatible system, normalizes an irreducible pair, and combines the irreducible pairs. We work out the linear algebra of the last step. Finite-cover reciprocity, transfer, descent, Frobenius density and strong multiplicity one are substantial inputs from the source.

## 7.1 Locate the existence argument

Start with [CombinedTheorems.reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/RankTwo/CombinedTheorems.lean#L24-L26). It applies the second projection of a [conjunction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/Assembly/MainTheorems/Reciprocity.lean#L5-L7) to an argument. Its logical form is

```math
(T\ \land\ (C\Rightarrow D)),\quad (T\Rightarrow C)
 \quad\Longrightarrow\quad D .
```

Here $`T`$ is transfer data, $`C`$ an infinitesimal-character comparison claim and $`D`$ a package including reciprocity. Follow [the argument supplied](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/SecondPart.lean#L10-L12) to the [construction from transfers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/NumberFields/GaloisRepresentations/Reciprocity/Existence.lean#L1-L4). The [bridge](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/BridgeGalois/Implications.lean#L6-L9) converts algebraic existence data to the claim. In the reverse direction, [the conditional assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/Assembly/MainTheorems/ConditionalReciprocity.lean#L12-L17), [its preceding theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/Assembly/MainTheorems/ReciprocityFromHypothesisClasses.lean#L15-L16) and [reciprocity_of_claim](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/ReciprocityOfExistence.lean#L6-L9) turn the claim into usable existence data.

Why is this more than passing the same proposition around? The key is to follow the branch supplying $`T\Rightarrow C`$ **past** the conversions. It calls [GeneralLinearForms.Reciprocity.existence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Existence.lean#L14-L30). Here is a reading order for the part that supplies actual arithmetic information.

```mermaid
flowchart TD
    A["Transfer data"] --> B["Partial theorem over number fields"]
    B --> C["Cover dictionary"]
    D["Finite cover reciprocity"] --> E["Weil and compatible system"]
    C --> E
    F["Unitary form and weight"] --> G["Algebraic system of rank n"]
    G --> E
    E --> H["Specialize at the chosen prime"]
    H --> I["Choose the coefficient embedding"]
    I --> J["Dual representation"]
    J --> K["Arithmetic existence input"]
```

1. [algebraic_one](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/NumberFields/GaloisRepresentations/Reciprocity/AlgebraicToUnitary.lean#L73-L75) inserts the form as a one-summand isobaric family with zero shift. It keeps the common weight at infinity.
2. In [weak_of_result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/NumberFields/GaloisRepresentations/Reciprocity/AlmostAllPlaces.lean#L10-L20), the partial theorem supplies group data and a cover. The equivalence called $`W`$ converts algebraic systems to objects on that cover. Composing it with finite-cover reciprocity yields **Weil data and compatibility simultaneously**. For the required direction of `onePrime` the proof simply evaluates the resulting family at $`\ell`$. Its converse requires a different input. Confusing the two arrows makes this step look circular.
3. Read the two directions of [finite-cover reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/Reciprocity.lean#L113-L128). The forward branch invokes `weil` and `compatible`. The reverse branch can specialize at $`2`$ because its hypothesis gives every prime. The one-prime converse uses `exists_matches`, a carried character, a dimension check and relabelling. The [matching construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/FiniteCovers/Assembly/Reciprocity.lean#L32-L44) already needs a number field model and comparison of Frobenius actions. The linear algebra of [Chapter 5](Covers.md) alone does not construct this dictionary.
4. The output [existence statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/ExistenceStatement.lean#L7-L20) has a **single** number field $`E`$, embedding $`j:E\to\overline{\mathbf Q}_\ell`$, weight $`w`$, finite exceptional set $`S`$, representation $`\rho`$, and polynomials $`P_v\in E[X]`$. Off $`S`$ inertia acts trivially, the characteristic polynomial at inverse Frobenius is $`j(P_v)`$, its coefficients are integral, and every root under every complex embedding has modulus $`q_v^{w/2}`$. Dividing the roots for $`\iota j`$ by $`q_v^{w/2}`$ gives the Satake entries.

**Work through the two cancellations.** When $`E`$ is already given as a subfield of $`\mathbf C`$, take $`j=\iota^{-1}|_E`$. The composite $`\iota j`$ is inclusion. For the action $`r`$ provided with the other Frobenius convention, put $`\rho(g)=r(g^{-1})^{\mathsf T}`$. Inversion and transposition reverse multiplication twice. Evaluating $`\rho`$ at $`g^{-1}`$ gives $`r(g)^{\mathsf T}`$, whose characteristic polynomial is exactly that of $`r(g)`$. See [the dual and inertia calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Existence.lean#L9-L30) and [the coefficient and scale calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Existence.lean#L31-L56).

For instance $`X^2-2X+5`$ has roots $`1\pm2i`$. At $`q=5,w=1`$ the normalized entries multiply to one. This calculation checks one normalization. A compatible system needs the same $`E`$ and the required representations across the entire cofinite set. The passage from the cover to this much stronger conclusion is a major input to scrutinize.

**Read the inner argument.** [Chapters 11–15](Companions.md) follow the forward compatibility branch through the geometric estimates, the exact recurrence and the construction of the continuous companion.

## 7.2 Irreducible existence in each direction

**Galois to automorphic.** In [exists_form](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Main.lean#L27-L44) the code uses induction and transfer to obtain the descent laws. A cyclotomic twist gives an arithmetic object to which descent attaches a unitary cusp. Descent initially produces some rank $`n`$. At one place satisfying both the unitarity and matching conditions, evaluate the trace at the identity and count the matched entries. This forces $`n=r`$. Only then is the cusp recast in the required dimension. The exponential shift in [Chapter 6](Reciprocity.md) gives L-algebraicity. Exact comparisons are invoked separately for places above and away from $`\ell`$.

**Automorphic to Galois.** In [exists_representation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Main.lean#L58-L69), separate the real absolute-value twist to get a unitary cusp. Apply the geometric existence lemma with the arithmetic existence input and the de Rham theorem. Infer an integral correction from a single parameter at infinity. Twist the output back. The [record constructor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Main.lean#L71-L79) assigns these operations to the fields `automorphic` and `galois` and separately supplies uniqueness and compatibility. Simply producing a continuous representation in §7.1 would leave geometricity and irreducibility unproved.

## 7.3 Addition on one side, multiplication on the other

Let $`U=\bigoplus_i U_i`$ with injections $`s_i`$ and projections $`p_i`$. Thus $`p_i s_i=I`$, $`p_i s_j=0`$ for distinct indices, and $`\sum_i s_i p_i=I_U`$. Each action has the form $`\rho(g)=\sum_i s_i\rho_i(g)p_i`$. Multiplication cancels every cross term. In a concatenated basis,

```math
\det(XI-\rho(g))=\prod_i\det(XI-\rho_i(g)),\qquad
 \operatorname{tr}\rho(g)=\sum_i\operatorname{tr}\rho_i(g).
```

Let $`\boxplus_i P_i`$ denote the unordered family with repetitions. The root multiset of the product is the sum of the root multisets. Remove the finite union of the exceptional sets for the pieces. This leaves a cofinite set where one can use every match simultaneously. This is the argument in [matches_fam](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/AlmostEverywhereMatching.lean#L65-L73). Monicity guarantees that none of the factors is zero.

For a rank-one factor $`X-3`$ and two copies of $`X^2-2X+5`$, the answer has degree five, trace seven and determinant $`75`$. Dropping a duplicate produces degree three, trace five and determinant $`15`$. Recording the number of **distinct** irreducibles would also give the wrong criterion for cuspidality. In the [semisimple package](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean#L12-L23) the criterion is cardinality one counted with multiplicity.

The [assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Assembly.lean#L84-L104) runs the calculation in both directions. A geometric semisimple action splits into irreducibles, geometricity descends, and the individual cusps form a multiset. From an algebraic multiset, index its occurrences, obtain a representation for each occurrence and take a direct sum. The code invokes separate facts about geometricity, semisimplicity and characteristic polynomials. No canonical order on the constituents is needed.

## 7.4 Why uniqueness yields one matrix

Two uniqueness arguments use different information.

* **Same action, two automorphic families.** Compare their Satake multisets on the intersection of the two good sets. [form_unique](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/AlmostEverywhereMatching.lean#L47-L63) obtains a reindexing from isobaric strong multiplicity one. The last step forgets the ordering.
* **Same family, two actions.** Equality of the roots gives equality of traces at inverse Frobenius. [trace_eq](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/AlmostEverywhereMatching.lean#L75-L80) uses a Frobenius density theorem on continuous trace functions to extend the equality to every group element. In characteristic zero, independence of irreducible characters then identifies the multiplicities of **all** constituents of the two semisimple representations.

Here is the last construction in detail. Write the second splitting as $`V=\bigoplus_j V_j`$ with injections $`s'_j`$ and projections $`p'_j`$. Let $`e`$ be the permutation of occurrences and $`B_i:U_i\to V_{e(i)}`$ invertible with $`B_i\rho_i(g)=\tau_{e(i)}(g)B_i`$ for every $`g`$. Define

```math
T=\sum_i s'_{e(i)}B_i p_i,\qquad
 S=\sum_i s_i B_i^{-1} p'_{e(i)}.
```

In $`ST`$ the factor $`p'_{e(i)}s'_{e(j)}`$ vanishes unless $`i=j`$. The surviving terms sum to $`\sum_i s_i p_i=I`$. In $`TS`$ they sum to $`\sum_i s'_{e(i)}p'_{e(i)}=I`$ by surjectivity of $`e`$. Finally,

```math
T\rho(g)s_i=s'_{e(i)}B_i\rho_i(g)
 =s'_{e(i)}\tau_{e(i)}(g)B_i=\tau(g)Ts_i.
```

The images of the $`s_i`$ span, so this proves the claim for every $`g`$ with the same $`T`$. See the source's [matrix construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/BrauerNesbitt.lean#L132-L162). Our [SumTransport.lean](../../lean/SumTransport.lean) proves the reindexing and intertwining calculation for arbitrary coordinate types. Its inputs are a splitting, a bijection on indices and compatible bijections on the fibres. The matrix argument above supplies linearity when the maps are linear. The Lean lemma assumes the constituent matches, leaving character independence and density to the arithmetic argument.

## 7.5 How independence of the coefficient prime enters

Suppose geometric semisimple realizations at $`\ell`$ and $`\ell'`$ match one and the same isobaric family. Compare at a fixed finite $`v`$, possibly over one of the coefficient primes. Each exact local theorem identifies the parameter with the same target. The two Weil–Deligne objects transported to complex coefficients are Frobenius semisimple. Injectivity of classification on that class gives isomorphism. This is the three-step [independence argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Assembly.lean#L119-L124), with the [inputs assembled here](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Main.lean#L13-L19).

**Reconstruction exercise.** Cross out semisimplicity in §7.4. Which displayed formula fails first? The polynomial product and trace sum still hold for block triangular matrices. What fails is the availability of equivariant complementary inclusions for all graded pieces. Without them the formula for $`T`$ has no justification. [Chapter 8](Monodromy.md) measures the part of this failure visible in monodromy.
