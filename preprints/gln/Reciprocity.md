# 6. What has to match in Langlands reciprocity?

[Chapter 5](Covers.md) · [Guide](README.md) · [Chapter 7](Assembly.md)

Suppose someone hands you an infinite list of monic polynomials, one for almost every prime of a number field. You learn that the list comes from Galois actions. Can you produce an automorphic object with those eigenvalues? If two actions give the same list, what precisely must be equal? At a prime missing from the list, what would entitle you to predict a local Euler factor?

These are three different problems. The first needs a construction, the second a uniqueness argument, the third a local comparison. We follow the anonymous submission through all three. **Reading convention.** A statement attributed to the source reports a formal target or a step in its implementation. We work out selected arguments independently and mark the large arithmetic inputs. This chapter assumes familiarity with representations, number fields and completions. Chapters 8–10 can also be read starting from linear algebra.

## 6.1 The experiment at one place

Fix a number field $`F`$, a rational prime $`\ell`$, a rank $`r>0`$, an algebraic closure and a field isomorphism $`\iota:\overline{\mathbf Q}_\ell\to\mathbf C`$. This last choice is algebraic. Continuity of a Galois representation is imposed in the $`\ell`$-adic topology before applying $`\iota`$. Write $`G_F`$ for the absolute Galois group.

**Definition 6.1.** In the [irreducible formulation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L27) a geometric representation $`\rho:G_F\to\mathrm{GL}_r(\overline{\mathbf Q}_\ell)`$ is continuous, ramifies at only finitely many primes and satisfies the specified de Rham condition at $`\ell`$. Irreducibility asserts that every invariant linear subspace is zero or the whole space. In this formulation a cusp form $`P`$ is L-algebraic when every member of its infinitesimal-character multiset at every embedding is an integer.

For a finite place $`v`$ let $`q_v`$ be its residue cardinality. Pick a prime $`\mathfrak P`$ above $`v`$ and a lift $`g`$ acting by $`x\mapsto x^{q_v}`$ on the residue field. The observable is

```math
B_v(\rho,g)=\operatorname{Roots}\left(\iota\left(\det(XI-\rho(g^{-1}))\right)\right).
```

Roots form a multiset. The inverse is deliberate. The predicate `Matches` requires that, off a finite set of $`v`$, **there exists** an allowed local Hecke tuple $`\alpha_v`$ for which **every** such choice of $`\mathfrak P,g`$ gives $`B_v(\rho,g)=\operatorname{ms}(\alpha_v)`$. One tuple must work before the lift is chosen. At an unramified prime two lifts over the same prime differ by inertia, which acts trivially. Changing the prime above $`v`$ conjugates the relevant actions.

**Calculation.** For eigenvalues $`2,2,3`$ of $`\rho(g)`$, the three entries to compare are $`1/2,1/2,1/3`$. Their product is $`1/12`$ and their sum is $`4/3`$. Using $`g`$ instead changes the product to $`12`$. Turning the multiset into a set changes the rank to two. If you prefer the polynomial in the Euler variable $`T`$, then

```math
\det(I-T\rho(g^{-1}))=T^r\det(T^{-1}I-\rho(g^{-1})).
```

This conversion changes the variable convention. It does not license a second inversion of the matrix. These are illustrative matrices, with no claim of global arithmetic origin.

## 6.2 Three levels of the assertion

Read the [local data](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8273-L8290) before expanding [Results.words](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L120). The latter includes `LLC`, which supplies local correspondence data. The global theorems quantify over admissible choices of Artin maps, local constants and reciprocity maps. In a proof using these results, instantiate the local data once and keep that choice fixed across the global clauses.

| Level | Input on the Galois side | Output to look for | Equivalence relation |
| --- | --- | --- | --- |
| [Irreducible](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L39-L53) | Irreducible geometric, positive rank | L-algebraic cusp, with a converse existence clause | One change of basis on the Galois side, equality of cusp objects in this model |
| [Semisimple](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean#L10-L24) | Geometric with invariant complements | Isobaric multiset of cusps, with multiplicities | Permutation of summands, one global intertwiner |
| [General geometric](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean#L66-L67) | Geometric, possibly a nonsplit extension | Unique matching algebraic isobaric family up to isomorphism, purity if irreducible | Uniqueness here concerns the matching **family** |

A trap in the first row is worth remembering. The reference representation is irreducible geometric, but its rival in `representation_unique` is only assumed continuous. If its semisimplification is the irreducible reference, it has a composition series of length one. In the second row *both* representations in the uniqueness clause are assumed semisimple. Chapter 8 shows exactly what can fail after dropping that condition.

A second trap lies in the theorem names. [Results.automorphic_to_galois](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L190-L196) contains `AdicReciprocity`, with **both** directions. [Results.galois_to_automorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L174-L176) also includes compatibility and a separate treatment of extensions. The constructors in their bodies select components of larger results. Looking only at these final lines hides the mathematical work.

## 6.3 The change of model

The implementation first works with a specified model of a number field and an identification of algebraic closures. The public statement permits an abstract number field. In its [definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicDefs.lean#L10-L21) and [statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L16-L35), `Algebraic` reads the parameter at infinity via $`u+l/2\in\mathbf Z`$ at every occupied weight. `Matching` first chooses a system $`b_v`$ of [Frobenius eigenvalues for the family](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9400-L9404), then requires cofinite equality of the Galois observations with $`b_v`$. The comparison of these predicates with the preceding model is part of `models`.

**Transport calculation.** Let $`\sigma:k\simeq F`$ and let $`\theta:G_k\simeq G_F`$ be induced by an extension to the closures. Suppose the model theorem furnishes $`T`$ with

```math
\rho'(\theta h)=T\rho(\theta h)T^{-1}\qquad(h\in G_k).
```

For arbitrary $`g\in G_F`$ put $`h=\theta^{-1}g`$. The same $`T`$ works on $`G_F`$. The key word is “same”. If the premise allowed a different matrix for each $`h`$, this substitution could never yield a global intertwiner. This is the elementary step inside the [transport proof](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicReciprocity.lean#L59-L97). Transporting the local places, geometric predicate and parameter families requires the additional comparison lemmas there.

## 6.4 A normalization you can reconstruct

The source's [compatibility predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L29-L37) introduces an auxiliary representation $`\rho'`$, a unitary $`\pi_0`$ and natural numbers $`m,w`$. Suppressing change of field and bases, the relations read

```math
\rho'=\chi_\ell^{-m}\rho,\qquad
 P=\pi_0\otimes|\det|^{m-w/2}.
```

Here $`\chi_\ell`$ is cyclotomic. For the exponent calculation take a unitary infinitesimal coordinate $`z=(w-2a)/2`$. Its shifted value is $`m-a`$, automatically integral. Conversely, if $`z+x=b`$ is integral, then $`x=(a+b)-w/2`$. One occupied coordinate fixes the common shift. Positive rank provides such a coordinate. The [reverse argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Main.lean#L46-L69) uses an **integer** $`m=a+b`$ at this stage.

Take $`w=5`$, $`a=1,4`$ and $`m=2`$. The original pair is $`3/2,-3/2`$, the shift is $`-1/2`$, and the output is $`1,-2`$. Starting from either shifted entry gives back $`m=2`$. The parity obstruction in $`w/2`$ disappears only after combining it with the unitary coordinate.

The [untwisted formulation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/PadicHodgeTheory/LocalGlobalCompatibility/Statement.lean#L13-L34) changes the weight convention. It gives a tempered unitary twist, comparison away from $`\ell`$, a Fontaine comparison above $`\ell`$, and a weight formula with coordinates $`(w-2a,-w/2)`$. If converting the preceding twist back to unitary form, its exponent is $`(w-2m)/2`$. Reusing the old symbol $`w`$ unchanged would shift the answer by $`m`$. The two finite-place clauses each require existence of a local object and comparison for **every** attached object. Read those quantifiers before inferring a result at a bad place from the cofinite experiment.

## 6.5 Exercises with checks

1. Two lifts act by upper triangular matrices whose diagonal entries agree and whose off-diagonal entries vary. Show their characteristic polynomials agree for every power, including inverse powers. Can the fixed space of the subgroup they generate change?
2. Reverse the twist with $`w=7`$, $`z=-3/2`$, $`z+x=-4`$. Why would requiring $`m`$ to be natural at this intermediate step be unsafe?
3. If two cofinite systems of root multisets agree, what is needed to compare them at a specified prime?

**Checks.** Triangular multiplication multiplies diagonal entries, and triangular inversion inverts them. The identity and a nontrivial unipotent matrix in dimension two illustrate the change of fixed space. In the second problem $`a=5`$, $`b=-4`$, $`m=1`$ for the numbers as stated. Lowering the target to $`-6`$ gives $`m=-1`$. In the third, a specified prime may be exceptional for both systems. You need another theorem or extra data there.

[Next · How a representation is built and glued](Assembly.md)
