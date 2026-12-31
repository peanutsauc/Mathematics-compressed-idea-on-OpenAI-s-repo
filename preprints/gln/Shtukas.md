# 3. Three meanings of shtuka in the release

[Guide](README.md) · [Previous — Prime codes](Codes.md) · [Next — Reconstructing bars](Bars.md) · [ProfileRank.lean](../../lean/ProfileRank.lean)

A search for a familiar word returns several distinct mathematical objects. To tell which is needed, start with the type of the result and work backwards. This chapter compares three signatures in the repository. It makes no claim that the last two are equivalent to the first.

| Source name | Input that varies | What counts as agreement? | Place in this study |
| --- | --- | --- | --- |
| [ShtukaOf](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Statement/RepresentationHasShtuka.lean#L30-L54) | A representation, scales, indices and fibres | Small distance after reduction, in a specified order of limits | Part of the representation assertion in the exported package |
| [MainClauses.Defs.Shtuka](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean#L35-L51) | A linear form and a profile | Meets, joins and complements in modular lattices | A separate definition useful for a rank calculation |
| [ShtukaCondition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L221-L230) | Jet filtrations on positive real scales | A prescribed relative position under small dilations | A separate definition useful for a finite realization problem |

## 3.1 What the published statement asks for

[Results.shtukas_definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Definitions.lean#L59-L63) contains `AbelianMotives.Shtukas` together with a specification for a crossing measure and a nontriviality condition on a filter. In [the actual definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/ClassicalResults/Assembly/MainTheorems/Shtukas.lean#L7-L14) one existential choice of a base, sites and a heighted place system $`W`$ is shared among scaling, a representation statement, a Lang-type theorem and positivity. If each conclusion allowed a different $`W`$, this conjunction would be weaker.

We follow the [representation statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Statement/RepresentationHasShtuka.lean#L49-L54). Fix a prime $`\ell`$, a number field $`K`$ and a nontrivial finite-dimensional $`\mathbb Q_\ell`$-space $`V`$. In addition to the source's Galois representation hypotheses, assume semisimplicity, $`\theta\ge0`$ and, for all but finitely many places $`v`$ and all associated Frobenius elements $`\sigma`$,
```math
\operatorname{tr}(\rho(\sigma))=a_{v,\sigma}\in\mathbb Z,\qquad
|a_{v,\sigma}|\le C\,q_v^\theta .
```
The equality takes place after mapping the integer into the coefficient field. [SmallTrace](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/Weights/Statement.lean#L20-L26) asks for an ordinary real bound on that integer. Replacing it by a bound on the $`\ell`$-adic absolute value would discard the growth information.

Let $`A=\mathbb Z_\ell[\rho(G_K)]\subseteq\operatorname{End}_{\mathbb Q_\ell}(V)`$, the [generated algebra](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Statement/RepresentationHasShtuka.lean#L11-L28). The required output is a linear trace $`A\to\mathbb Z_\ell`$ agreeing with the given trace and **one family** $`Z(s)`$ of boxes. A [box family](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L25-L30) supplies flags indexed by a modulus and a second integer parameter. The choices of trace and $`Z`$ precede the universal quantifiers over indices $`I`$ and positive scales $`s_i`$.

### How little can a scale change and still count as small?

The [index](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Index.lean#L8-L34) has an ultrafilter $`\mathcal U`$ and $`U_i\ge1`$ tending to infinity along it. Write
```math
\mathrm{SizeLE}(m,a)\iff \forall b>a,\quad |m_i|\le e^{bU_i}\quad
\text{eventually along }\mathcal U .
```
The predicate `HasSize` also asks for eventual positivity and an actual limit $`\log m_i/U_i\to a`$. A modulus $`n_i`$ is bounded above by a constant times $`U_i`$ eventually. For instance $`e^{\sqrt{U_i}}`$ has size zero even though it diverges. By contrast $`e^{-U_i}`$ satisfies `SizeLE` at zero and has size $`-1`$. The scale law uses `HasSize` at zero.

For two flag families, [Same](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L63-L70) requires for every $`\epsilon>0`$, eventually as $`c\downarrow0`$, eventually in $`i`$,
```math
d(\mathrm{red}_{c,i}Y_i,\mathrm{red}_{c,i}Y'_i)\le\epsilon\sqrt{U_i}.
```
Pointwise equality is stronger. The quantifiers cannot be reversed freely. To see this take a free ultrafilter on positive integers and a normalized discrepancy $`\mathbf1_{ci\le1}`$. For fixed $`c>0`$ this eventually vanishes, while for fixed $`i`$ its limit as $`c\downarrow0`$ is one.

### A morphism is tested by a shear

For $`f:X\to Y`$, the [shear on the direct sum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L10-L14) takes $`(x,y)`$ to $`(x,y+f(x))`$. The [Mor test](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L66-L70) compares the transported sum of flags with the original sum using `Same`. A familiar exact prototype is a pair of additive subgroups $`P,Q`$. The shear preserves $`P\oplus Q`$ precisely when $`f(P)\subseteq Q`$. Test $`(x,0)`$ for necessity and use the inverse shear for sufficiency. The source replaces equality by the reduced flag test.

The [boundedness predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L89-L102) applies that test at all admissible resolutions $`t,t'\le n`$ for which the ratio $`L^{t_i}/L^{t'_i}`$ satisfies `SizeLE` at $`-a`$, where $`L`$ is the adic base. A vector is tested by the map from the standard scalar object sending $`1`$ to that vector. This explains the direction of the exponent. Increasing $`a`$ restricts the tests and makes boundedness easier.

## 3.2 Seven duties of the same family

Unpack [ShtukaOf](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Statement/RepresentationHasShtuka.lean#L30-L47).

1. The generic lattice is [low](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Fibre/Defs.lean#L126-L134). For every size-zero divisor of the scale, suitable equivalent representatives have the required height bound.
2. Multiplying $`s_i`$ by a factor of size zero preserves the generic flags in the sense of `Same`.
3. At a permitted Frobenius sequence the lattice condition holds in the specified fibres for every shift $`\Delta`$.
4. Set $`s'_i=p_i^{j_i}s_i`$ with $`p_i`$ the characteristic at the place. Conjugation by $`\rho(F_i^{j_i})`$ from the primed scale to the original one and the inverse conjugation in the reverse direction have bound zero.
5. At primes of size at most $`a`$, the vector $`\rho(F_i)`$ has bound $`\theta a`$ in the sense of `AtPrimes`. This predicate quantifies over good prime sequences, then over places with the source's `nearly` filter and compatible Frobenius lifts.
6. A competing low lattice satisfying the same shortness test must agree generically at all permitted resolutions. This is uniqueness in the reduced sense.
7. At those primes the unit has bound zero, vector bounds add under multiplication, and the vector test on $`x`$ at $`a`$ is equivalent to the bound $`a`$ on $`y\mapsto\operatorname{tr}(yx)`$.

**Why the two last clauses matter.** Given only a list of short elements, many incompatible assignments of size are possible. Multiplication propagates bounds to words. Trace duality supplies scalar tests. Generic uniqueness says which competitors these tests can distinguish. In the exact matrix model $`A=M_d(\mathbb Q)`$, $`\operatorname{tr}(E_{ji}X)=X_{ij}`$. Thus requiring $`\operatorname{tr}(YX)\in\mathbb Z`$ for every integral $`Y`$ recovers exactly the integral matrices. The implication back follows by expanding the trace. In contrast the two diagonal entries of $`\operatorname{diag}(1/2,-1/2)`$ evade the single test $`Y=I`$. This finite calculation explains the variable argument in the trace functional.

**Proof map.** The [order construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Shtuka/RepresentationHasShtuka.lean#L22-L47) identifies the range of an order with $`A`$ by containment in both directions and transports its free finite module data. [Theorem D](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Shtuka/RepresentationHasShtuka.lean#L51-L77) explicitly requests `StateTheory`, `ElementFunctorNoiseTheory`, `HeightAverageLaws` and `W.HasShtukas`. It constructs a representation and trace, matches good primes and then transfers the lattice and Frobenius laws. [The final lines](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Shtuka/RepresentationHasShtuka.lean#L78-L97) use a finite exceptional set for the trace estimate, `Z_out` for comparison and `Z_tfae` for the algebra tests. This is a guide to the dependency on those inputs. Deriving them all would be a substantially larger task.

## 3.3 A separate profile calculus

A [profile](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean#L7-L12) is nonnegative, bounded above, compactly supported and continuous almost everywhere for the indicated measure. For the integration arguments below assume integrability, as holds on a finite discrete space. Let $`P`$ supply [tensor powers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean#L13-L33) with complete modular lattices $`L_m`$ and functorial extensions along coordinate embeddings. On $`L_1`$ a monotone exhaustive flag $`T(w)`$ has rank $`w_+=\max(w,0)`$. Rank takes extended nonnegative values and is modular.

Extending $`T`$ to coordinate $`i`$ gives $`T_i`$. The total filtration is
```math
T_{\rm tot}(w)=\bigvee_{\sum_i v_i\le w}\ \bigwedge_i T_i(v_i).
```
Notice the order of operations. Intersect the coordinate requirements for a chosen allocation, then join over all allocations. Rank was specified on the first lattice only.

The [kernel axioms](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean#L35-L46) attach $`K(l,\phi)`$ to a linear form and a profile. Rescaling the form by nonzero $`a`$ pulls the profile back by $`x\mapsto ax`$. A nonzero coefficient at $`i`$ makes the kernel complementary to $`T_i(\int\phi)`$. The degree clause bounds the total filtration by the join of its truncation at that coordinate with the kernel. The preservation clause gives a related inclusion for a second form that ignores coordinate $`i`$.

Two rules explain the connection with max-plus operations.

* For the same nonzero form, pointwise maximum becomes meet, $`K(l,\phi\vee\psi)=K(l,\phi)\wedge K(l,\psi)`$. In particular increasing a profile decreases the kernel.
* When $`l_i\ne0`$, $`l'_i=0`$ and $`l'\ne0`$, let $`\psi(u+u')\ge\phi(u)+\phi'(u')`$ whenever both summands are nonzero. For admissible profiles the rule gives
```math
K(l+l',\psi)\wedge K(l',\chi)
\ \le\ K(l,\phi)\vee K(l',\phi'+\chi).
```
For finite supports, take the maximum over the allowed decompositions to find the smallest nonnegative candidate for $`\psi`$. The support restriction matters. Taking a maximum over **all** decompositions could force a positive constraint even where no allowed pair exists.

## 3.4 A rank formula without subtracting infinity

**Proposition.** Put $`l=1`$ in one coordinate and $`m=\int\phi`$. Then
```math
r(T(w)\wedge K(1,\phi))=(w-m)_+ .
```
For $`w\le m`$, monotonicity puts the meet below $`T(m)\wedge K=\bot`$. For $`w\ge m`$, modularity with $`T(m)\le T(w)`$ gives
```math
T(w)=T(w)\wedge(T(m)\vee K)=T(m)\vee(T(w)\wedge K).
```
This join is disjoint. All its terms have rank bounded by the finite rank of $`T(w)`$. Applying modular rank gives $`w=m+r(T(w)\wedge K)`$. This avoids ever forming $`r(\top)-r(K)`$. The source's [St_shtuka_rank](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean#L48-L51) defines a proposition. The argument here derives the formula, including the below-threshold case.

**What can two profiles reveal?** Let $`R_\phi(w)`$ be that rank, and $`R_{\phi,\psi}(w)`$ the rank with both kernels imposed. The maximum rule makes the joint threshold $`\int\max(\phi,\psi)`$. For $`w`$ at or above that threshold,
```math
R_\phi(w)+R_\psi(w)-2R_{\phi,\psi}(w)
=2\int\max(\phi,\psi)-\int\phi-\int\psi
=\int|\phi-\psi|.
```
This recovers an $`L^1`$ distance from three lattice readings. The zero of a single joint reading can be ambiguous. On two atoms of unit mass take $`\phi=(2,0)`$ and compare $`\psi=(0,2)`$ with $`\psi'=(1,1)`$. All individual masses are 2. At $`w=3`$ both joint readings vanish, while the distances are 4 and 2. At $`w=4`$ the readings separate. Without knowing the joint threshold one may safely choose $`w=\int\phi+\int\psi`$.

[ProfileRank.lean](../../lean/ProfileRank.lean) formalizes the finite scalar identities and this ambiguity. Compare [the delay flag](../../textbook/deep/Delays.md) and [joint laws](../../textbook/deep/FlagLaws.md) for related inverse problems. An analogy between rank readings gives no identification of the underlying arithmetic objects.

[Next — From order-one bands to an exact dimension formula](Bars.md)
