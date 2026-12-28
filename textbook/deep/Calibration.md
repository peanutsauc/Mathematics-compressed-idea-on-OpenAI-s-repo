# 5. Fixing the absolute coefficient

## 5.1 What one equation cannot tell us

Let $`L^*(C)`$ denote the first nonzero Taylor coefficient of $`L(C,s)`$ at one. Use the ordinary finite Euler product with every finite factor, omitting the completion. On a global minimal equation with invariant differential $`\omega_C`$, put
```math
\mathcal B(C)=
\frac{\Omega_C\,\mathrm{Reg}_C\,\#\mathrm{Sha}(C/\mathbb Q)
\prod_p c_p(C)}{\#C(\mathbb Q)_{\rm tors}^2},
\quad
\Omega_C=\int_{C(\mathbb R)}|\omega_C| .
```
The real integral counts all components. Here $`c_p=[C(\mathbb Q_p):C_0(\mathbb Q_p)]`$ and $`C_0`$ consists of points with nonsingular reduction. The regulator is the determinant on an integral basis modulo torsion of the pairing whose diagonal is the canonical height for $`2[0]`$. It is one in rank zero. Finiteness of the entire Tate–Shafarevich group is an external input.

**Why the lattice is part of the statement.** Replacing a basis of a free group by columns of an integer matrix $`S`$ of nonzero determinant replaces the height matrix $`H`$ by $`S^\top H S`$. Its determinant is multiplied by the square of the sublattice index. Section 4.8 gives an odd index for two points. Substituting their height determinant without controlling that index could still introduce a factor of nine.

Assume the analytic rank comparison and positivity of the leading units. Set $`d_C=\ln(L^*(C)/\mathcal B(C))`$. For the three curves, an exact relative evaluation would give $`d_E+d_0-2d_1=0`$. All triples
```math
(d_E,d_0,d_1)=(2t-s,s,t)
```
satisfy this relation. The two free parameters are genuine. We shall account for both. The first task is to justify the relation itself.

## 5.2 Two distinct ways of reading the same quotient

Let $`A`$ and $`B`$ be products of rational elliptic curves that are geometrically isogenous and of equal rational rank. Write $`n_i`$ for multiplicities in $`A`$ minus multiplicities in $`B`$. Equal dimensions imply $`\sum_i n_i=0`$. Define
```math
U(s)=\prod_i L(E_i,s)^{n_i},\qquad P(z)=\sum_i n_i P_{E_i}(z).
```
Theorem 3.8 identifies $`\ln|U(1+z)|`$ with $`P`$ in local $`L^1`$ under its stated inputs.

**Central volume input.** In the common realization containing the isogeny data and suitable multiples of the inverses, the arithmetic volume comparison gives a harmonic extension of $`P`$ about zero with
```math
P(0)=\sum_i n_i\ln\mathcal B(E_i).
```
This is the principal geometric input here. It supplies a value of the potential, not an identification of that potential with an Euler product. Chapter 3 was necessary for the latter identification.

**Why the hypotheses differ.** Each rank direction introduces a split multiplicative group in the extension used to represent heights. If the products have equal rank, the torus contributions have opposite total exponents and cancel. Similarly the auxiliary scaling of a rank-$`r`$ period calculation by $`(2m)^r`$ must be offset by the corresponding lattice index. Geometric isogeny supplies a comparison of Lie coordinates. Matching ranks alone gives no map of Lie coordinates. These are separate uses of the assumptions in the cited comparison.

**Proposition 5.1.** Under the preceding inputs and nonvanishing of the real factors on $`s>1`$, the quotient is regular and nonzero at one and
```math
U(1)=\prod_i\mathcal B(E_i)^{n_i}.
```

**Proof.** Meromorphicity near one follows from modularity. Write $`U(1+z)=z^k u(z)`$ with integer $`k`$ and $`u`$ holomorphic and nonzero near zero. On a sufficiently small punctured disk both representatives are harmonic. A continuous difference zero almost everywhere is zero everywhere. Boundedness of $`P`$ at the center forces $`k=0`$, since $`k\ln|z|`$ would otherwise diverge. Taking the limit gives $`|u(0)|=e^{P(0)}`$. Real coefficients give reality on the ray. Far to the right the Euler products are positive. The assumed nonvanishing propagates positivity down the connected ray, and $`u(0)\ne0`$ fixes the sign.

## 5.3 A local audit at two and three

Take $`A=E\times F_0`$ and $`B=F_1^2`$ from Chapter 4. They become isomorphic over the algebraic closure by the twist formulas. Their ranks are both two. To see why the volume comparison cannot be proved by simply matching one local Euler number with one local volume shift, inspect three.

For good reduction set $`a_p=p+1-\#C(\mathbb F_p)`$. The local reciprocal polynomial is $`1-a_p t+pt^2`$ at $`t=p^{-s}`$. At $`s=1`$ this is $`\#C(\mathbb F_p)/p`$. Counting ordinates for $`x=0,1,2`$ at three gives
```math
\begin{array}{c|ccc|c}
&0&1&2&\text{total including infinity}\\ \hline
 E&2&2&1&6\\
 F_0&2&2&1&6\\
 F_1&0&1&0&2
\end{array}
```
Thus $`a_3`$ is $`-2,-2,2`$ respectively, and with $`t=3^{-1-z}`$ the local quotient to restore is
```math
\left(\frac{1-2t+3t^2}{1+2t+3t^2}\right)^2.
```
It tends to one at large positive $`z`$ and is $`1/9`$ at zero. Dropping this factor would multiply the inferred central value by nine.

At two the original curve has two ordinates at each of $`x=0,1`$, hence five points with infinity. Its local factor at one is $`2/5`$. The twists use ramified quadratic characters at two. As an input use the good-reduction unramified criterion for the original curve on its $`3`$-adic Tate module and the Euler polynomial defined on inertia invariants. Twisting an unramified representation by a ramified quadratic character leaves no invariants, since one inertia element acts by minus the identity. Both twist factors are therefore one. Counting points on the singular reductions as though they were good would be invalid.

## 5.4 The differential calculation is different

Over a splitting field consider the maps to $`F_1`$,
```math
(x,y)\mapsto(-4x,-8i(y+1/2)),\qquad
(x,y)\mapsto(2x,2\sqrt2\,y)
```
from $`E`$ and $`F_0`$ respectively. Substitution verifies the equations. For the first map the left side of the target equation becomes $`-64(y+1/2)^2`$ and the right side $`-64 f(x)`$. For the second both sides become eight times the source expression.

Pull back $`dX/(2Y)`$ along the two maps. The multipliers relative to the displayed invariant differentials are $`1/(2i)`$ and $`1/\sqrt2`$. The product map has diagonal matrix $`J`$ with these entries. Thus
```math
J^2=\operatorname{diag}(-1/4,1/2),\qquad \det(J^2)=-1/8.
```
In the negative-volume convention of the source, the local correction for this map is half the logarithm of the local absolute value of this rational determinant. The identification with the arithmetic volume line uses the source comparison. The numerical check is immediate. At three it is zero. At two it is $`\tfrac32\ln2`$. At infinity it is $`-\tfrac32\ln2`$. All others vanish. Their sum is zero by the rational product formula.

**Why take two copies?** On doubling the diagram, the determinant multiplier becomes rational. A rational basis change on one common coordinate supplies the same local shift as the doubled Lie change. Traversing the second side in the reverse direction cancels it. Dividing the resulting equality of logarithmic volumes by two yields the comparison with the original multiplicities. The arithmetic existence of compatible arrows is crucial to this interpretation.

At three, the volume shift is zero while the local Euler quotient equals $`1/9`$. This gives a concrete counterexample to an attempted place-by-place identification. It explains why globally restoring omitted factors and globally cancelling volume changes must be separate operations.

## 5.5 The first absolute anchor

Write $`T_0`$ for a rank-zero twist, in particular $`F_0`$, and $`E_*`$ for $`y^2=x^3-x`$. Use the rank comparison to ensure that the rank-zero values are nonzero. Chapter 13 expands the argument. The goal is to transport the normalization for $`E_*`$, even when $`T_0`$ and $`E_*`$ are in different geometric isogeny classes.

**Inputs at weight zero.** Fix a prime $`p`$. The determinant section $`\mathfrak z_{p,k}(C)`$ is regular and nonzero at weight $`k=0`$ for the curves under consideration. Its valuation means the valuation of its coordinate in a basis of the integral line. The weight-zero period and finite-condition calculations of paper V give, for an oriented real period $`\Omega_y`$,
```math
\Omega_y\prod_l l^{m_l}=\mathcal B(C)D_{C,S}(0),\qquad
v_p(\mathfrak z_{p,0}(C))+m_p
=v_p\left(\frac{L_C^S(1)}{\Omega_y}\right).
```
The indices have finite support. The ratios whose valuations occur are rational. Taking a valuation of an arbitrary real period would make no sense. The modular-symbol rationality theorem applies to the normalized central value, and the first equality supplies rationality of the arithmetic ratio.

**Deduction.** Divide the first equality by $`\Omega_y`$. Its right side has valuation $`m_p`$, since the other primes are $`p`$-adic units. Subtract from the second equality. The factors $`D_{C,S}(0)`$ cancel because $`L_C^S(1)=D_{C,S}(0)L_C(1)`$. Thus
```math
v_p(\mathfrak z_{p,0}(C))=v_p(L_C(1)/\mathcal B(C)).
```
This identity is the passage from the determinant section to the actual quantity needed for calibration.

**Why equality at large weights reaches zero.** For a fixed $`p`$ and weight $`n\ge2`$, the determinant comparison identifies the difference of the two section valuations with $`v_p(R_{T_0}(n))`$ of Section 3.3. Choose a progression of large integer weights staying in a neighborhood of zero on the trivial branch. For odd $`p`$ use a step divisible by $`(p-1)p^j`$, and at two take an even step divisible by $`2^j`$, for sufficiently large $`j`$. Apply Lemma 3.2 inside that progression. By grid isolation there is an exact sample. Local constancy then transports equality of the two valuations to weight zero.

## 5.6 From one anchor to every rank

Repeat the preceding argument separately for every prime. Two positive rational numbers with the same valuation at every prime coincide, since their quotient has reduced numerator and denominator divisible by no prime. This gives
```math
\frac{L(T_0,1)}{\mathcal B(T_0)}
=\frac{L(E_*,1)}{\mathcal B(E_*)}=1.
```
Theorem 11.1 supplies the last equality for the conductor-32 curve. Positivity is necessary. Valuations alone allow a sign. There is no claim that one sample lies simultaneously near weight zero at every prime.

**The second anchor.** Let $`E_*^{(5)}`$ be the quadratic twist by five. Theorem 12.1 proves its rank and derivative formula using CM inputs. For any pair $`T_0,T_1`$ of geometrically isogenous rational elliptic curves of ranks zero and one, compare
```math
T_1\times E_*,\qquad T_0\times E_*^{(5)} .
```
Their dimensions and ranks agree and the products are geometrically isogenous. Proposition 5.1 gives $`d_{T_1}+d_{E_*}=d_{T_0}+d_{E_*^{(5)}}`$. All terms except the first are zero. Hence $`d_{T_1}=0`$.

**Conductor 389.** Now $`F_0`$ and $`F_1`$ are both calibrated. Theorem 4.1 and the rank input give
```math
U(1)=\lim_{z\to0}\frac{L(E,1+z)L(F_0,1+z)}{L(F_1,1+z)^2}
=\frac{(L''(E,1)/2)L(F_0,1)}{L'(F_1,1)^2}.
```
Insert Proposition 5.1 for $`U(1)`$ and the calibrated values. Cancelling the nonzero twist terms gives $`L''(E,1)/2=\mathcal B(E)`$. The two is the factorial of the order of vanishing.

**General rank.** Given a rank-$`r`$ curve $`C`$ and twists $`T_0,T_1`$ of the indicated ranks, compare $`C\times T_0^{r-1}`$ with $`T_1^r`$ for $`r\ge2`$. Their common dimension and rank are $`r`$. The resulting equation is $`d_C+(r-1)d_{T_0}=r d_{T_1}`$, hence $`d_C=0`$. For $`r=0,1`$ compare directly with the respective twist. Producing the required twists for an arbitrary $`C`$ is another research input.

## 5.7 Why the number-field argument needs a new idea

The elliptic calibration works by finding familiar members of a geometric class after forming products. A geometrically simple abelian surface need not have an elliptic factor. Assigning an arbitrary real weight to its geometric simple isogeny orbit and extending by multiplicity is compatible with every equality that merely compares equal products of simple factors. For instance a relation that equates two copies of the same surface with two conjugate copies is satisfied for every common weight.

**Input C4.** For $`A/K`$ the comparison produces on an arriving branch a nonzero leading unit $`u(0)`$ and an additive conjugation-invariant discrepancy
```math
\delta(\bar A)=\frac{1}{[K:\mathbb Q]}\ln\frac{|u(0)|}{\mathcal B(A/K)} .
```
Over $`\mathbb Q`$ it is a sum of local Lie-coordinate shifts. The descent theorem gives one isomorphism in the arithmetic category realizing the comparison at every place, with its inverse also an arithmetic arrow. The product formula in C2 for such a comparison annihilates the sum of the shifts. The descent theorem is substantially stronger than invertibility of unrelated local matrices.

**Deduction.** For $`B=\operatorname{Res}_{K/\mathbb Q}A`$ base change to the algebraic closure gives one conjugate factor per embedding, because $`K\otimes_{\mathbb Q}\overline{\mathbb Q}`$ is the product of copies of $`\overline{\mathbb Q}`$ indexed by embeddings. Additivity then yields
```math
0=\delta(\bar B)=[K:\mathbb Q]\,\delta(\bar A).
```
Thus the modulus is the desired arithmetic value. This final equality is the scalar step modeled by `Seminar.descend`. The construction of the isomorphism doing the work over $`\mathbb Q`$ is external to that proof.

**The phase.** Paper VII supplies a holomorphic logarithm on $`\Re s>1`$ that is real on the positive real approach to one. Hence $`L(1+z)/z^r`$ is positive on small positive $`z`$. Its continuous nonzero limit is positive. This determines $`u(0)`$ from its modulus on the specified branch. The conclusion is local at the center. A global functional equation does not follow from this reasoning.

## 5.8 The proof audit

A reader should be able to reconstruct each of the following implications without confusing their inputs.

**Arithmetic of the example.** The cubic field, class number, norm condition and two local tests give the three Selmer dimensions. The rational witnesses saturate the bounds. This proves the rank statement of Chapter 4 independently of the analytic comparison.

**Arithmetic of the samples.** Two independent marks do not necessarily fill a fiber. The regular reciprocal determinant in Lemma 3.1 excludes excess kernel. Local constancy and nonnegative valuations outside a common exceptional set give a common denominator. Decay then forces exact sample values. Producing the marks, good-prime divisibility and the weight-zero specialization remain external.

**Analysis of the samples.** The values on a progression become uniqueness data by reflection, differentiation, growth control and the disk zero criterion. Almost-everywhere equality becomes pointwise equality on the regular locus. Existence and growth of the specific section potentials remain external.

**Arithmetic of the center.** Equal dimension removes a common discrepancy. Equal rank removes a distinct contribution from split tori. The geometric comparison determines the central volume. The two calibrated curves fix the remaining absolute scale. In the general case arithmetic descent of Lie coordinates replaces this calibration.

**What would constitute a closed proof?** Starting from standard graduate prerequisites, one would still have to construct the simultaneous functional, the arithmetic category and its realizations, the compatible section potentials, period comparisons, integral determinant sections, global divisibility and descent maps, and establish the rank, finiteness and analytic inputs or explicitly choose earlier theorems as prerequisites. This book proves the designated intermediate results and traces these dependencies. It is not an independent proof of the complete research claim.
