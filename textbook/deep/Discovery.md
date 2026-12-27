# 10. Discovering a relative route to strong BSD

## 10.1 Start with the problem, without the comparison

For this chapter treat strong BSD as a problem to investigate. This is a reconstruction exercise. It makes no assumption about the historical order of discovery. For a blind trial read the candidate sheet alone before opening this chapter.

Take an elliptic curve $`E/\mathbb Q`$ with a global minimal equation. Let $`r_E`$ be the rank of its group of rational points. Use the real period over all real components, the regulator and torsion conventions of Section 5.1, and the finite Tamagawa numbers $`c_p`$. Define
```math
B_E=\frac{\Omega_E\,\operatorname{Reg}_E
               \prod_p c_p\,\#\mathrm{Sha}(E/\mathbb Q)}
              {\# E(\mathbb Q)_{\rm tors}^2}.
```
The expression requires finiteness of the Tate–Shafarevich group. Write $`L_E(1+z)=z^{a_E}u_E(z)`$ near zero with $`u_E(0)\ne0`$. For rational elliptic curves analytic continuation follows from modularity. Use the uncompleted analytic function with all finite factors restored. The desired conclusions are finiteness, $`a_E=r_E`$ and $`u_E(0)=B_E`$. If the rank equality holds then $`u_E(0)=L_E^{(r_E)}(1)/r_E!`$. An equality for a derivative missing its factorial has changed the question.

**The first problem.** Suppose you knew how to compare some quotients of analytic functions at the center but no individual value. What operations would let you remove the unknown common factors? Before reading Section 10.2, write down a class of pairs you would try to compare. For each proposed cancellation, name the object that has to be shared for it to be valid.

**Ground rules.** We can derive constraints on a successful proof without assuming that a successful proof exists. When we form $`B_E`$, assume finiteness on the curves being used and mark it as an independent obligation. When we reason about a proposed comparison, we will vary the input data and try to break the conclusion. These variations are tests of an inference. They do not construct other elliptic curves with prescribed special values.

## 10.2 Take the germ apart before taking its value

A direct limit at the center gives zero whenever $`a_E>0`$. Ratios can have the indeterminate form zero over zero. We need a way to remember how a function vanishes.

**Lemma 10.1.** The group of nonzero meromorphic germs at zero, modulo holomorphic units with value one at zero, is isomorphic to $`\mathbb Z\times\mathbb C^\times`$ with addition in the first coordinate and multiplication in the second.

**Proof.** A Laurent expansion has a unique smallest exponent $`a`$ and unique leading coefficient $`u\ne0`$. The first term of a product is the product of the first terms. The map $`f\mapsto(a,u)`$ is onto, witnessed by $`uz^a`$. Its kernel consists of germs whose first term is exactly one. Two germs with the same pair have quotient in this kernel. This gives the stated isomorphism.

For a curve whose $`B_E`$ is defined, keep the **three discrepancies**
```math
h_E=a_E-r_E,\qquad
 d_E=\ln|u_E(0)|-\ln B_E,\qquad
 \zeta_E=u_E(0)/|u_E(0)|.
```
The first two are additive on lists of factors, and the third is multiplicative. Our comparison data will be lists, so multiplication is just concatenation. No general product formula for an unspecified variety is needed to define these sums.

**What a real potential can read.** For $`z\ne0`$,
```math
\ln|L_E(1+z)|-r_E\ln|z|-\ln B_E
 =h_E\ln|z|+d_E+o(1).
```
Boundedness near zero detects the integer discrepancy. Its limit, when it exists, detects the magnitude discrepancy. Multiplication by a constant of absolute value one is invisible to this experiment. A proof from real harmonic functions therefore needs a separate argument for the phase.

**A first failed proof.** Multiplying every leading magnitude by $`e^{br_E}`$, for an arbitrary real $`b`$, preserves every ratio of products of equal total rank. It also preserves every rank-zero value. Thus even a complete table of those observations cannot by itself determine one positive-rank value. This counterexample to identifiability tells us to look for at least one observation transverse to the rank constraint. Later we will prove exactly how many observations are necessary.

## 10.3 Why one looks for determinant lines

Ignore the Euler product for a moment. Try to write the right side of the conjecture in a form that could survive a change of coordinates. It contains both the orders of finite groups and a real volume derived from rational points. Why would one formalism account for both?

**A finite group as a volume.** If $`F`$ is a finite abelian group, choose generators, giving a surjection $`\mathbb Z^m\to F`$. The kernel $`L`$ is a full sublattice. In bases the inclusion has an integer matrix $`D`$. Smith reduction gives
```math
\# F=[\mathbb Z^m:L]=|\det D|.
```
Integral basis changes have determinant $`\pm1`$. A different presentation gives the same absolute value because both compute $`\#F`$. Over $`\mathbb Z_{(p)}`$ the corresponding length is $`v_p(\det D)`$, by summing the lengths of the cyclic Smith quotients. Order and length are multiplicative and additive versions of the same observation.

**A free group with a pairing.** If $`M,N`$ are free of rank $`r`$ and $`b`$ is a nondegenerate real pairing of their realifications, then multilinearity and alternation give
```math
\det M\otimes\det N\longrightarrow\mathbb R,\quad
 (m_1\wedge\cdots\wedge m_r)\otimes(n_1\wedge\cdots\wedge n_r)
 \longmapsto \det(b(m_i,n_j)).
```
Here $`\det M=\bigwedge^r M`$ with $`\det0=\mathbb Z`$. Independent basis changes $`U,V`$ multiply the coordinate by $`\det U\det V`$. A principal polarization lets us pair a lattice with itself under the convention of Section 5.1. Replacing its basis by the same index-$`j`$ sublattice on both sides costs $`j^2`$. This is the regulator transformation law. The square root of a Gram determinant would give a different law.

**A period.** For a real invariant differential $`\omega`$, the integral of $`|\omega|`$ over the real group is homogeneous of degree one in the absolute value of a real scaling. It measures a real line with a distinguished integral generator supplied by the minimal differential. Replacing that generator by a rational multiple at the real place alone changes the period. Coordinates at finite places must be tracked as well.

**What is forced and what is not.** Taking tensor products of lines multiplies their volume coordinates. Dualizing inverts a coordinate. Given the exponents in the conjecture we can build a formal line carrying their product. The desired arithmetic theorem must construct those factors from independent arithmetic objects and identify that line with the analytic one. Defining a line and naming its coordinate $`B_E`$ proves no such comparison.

## 10.4 A laboratory for integral information

Let $`R`$ be a discrete valuation ring with uniformizer $`\pi`$, field of fractions $`F`$ and valuation normalized by $`v(\pi)=1`$. Consider a two-term complex of free $`R`$-modules with differential $`A:R^m\to R^n`$ of rank $`s`$ over $`F`$. The following calculation tells us precisely what a special-fiber dimension forgets.

**Proposition 10.2.** Write the nonzero Smith entries as $`\pi^{a_1},\ldots,\pi^{a_s}`$ after absorbing units. The valuation of the ideal of all $`s`$-minors, the length of the torsion in the cokernel and the sum of the successive counts $`\#\{i:a_i\ge j\}`$ over $`j\ge1`$ coincide. The excess kernel dimension after reduction is only $`\#\{i:a_i\ge1\}`$.

**Proof.** Elementary operations preserve the ideal of minors by multilinearity and their inverses. On the diagonal its nonzero generator is $`\pi^{\sum a_i}`$. The cokernel splits into a free part and the cyclic quotients $`R/\pi^{a_i}R`$, each with a filtration of length $`a_i`$. Counting the pairs $`(i,j)`$ with $`1\le j\le a_i`$ in two orders proves the third equality. On reduction each positive exponent kills one formerly nonzero diagonal map. Free zero directions remain in the kernel over both fields.

**A worked reconstruction.** Suppose a computation gives rank three over $`F`$ and rank one after reduction. Both $`\operatorname{diag}(1,\pi,\pi)`$ and $`\operatorname{diag}(1,\pi,\pi^{20})`$ pass. The first torsion length is two and the second is twenty-one. Adding more accurate computations over the residue field cannot distinguish the two reduced maps. The missing experiment changes the coefficient ring.

For any $`j\ge1`$ put $`q_j=\operatorname{length}(\operatorname{coker} A\,/\,\pi^j\operatorname{coker} A)`$ and $`q_0=0`$. The Smith formula yields
```math
q_j=(n-s)j+\sum_i\min(j,a_i),\qquad
 q_j-q_{j-1}-(n-s)=\#\{i:a_i\ge j\}.
```
This is a way to discover the missing invariant without being told in advance to take a determinant. The first differences stabilize at the free rank. The accumulated excess is the valuation of the determinant ideal.

**Why a reciprocal sometimes occurs.** For the surjective generic differential $`(0\mid A)`$ with $`A`$ square and invertible over $`F`$, lift a target basis using columns of $`A^{-1}`$. The exterior coordinate of the remaining cycles is $`1/\det A`$ as in Lemma 3.1. Its pole order is exactly the torsion length. The dual convention interchanges a pole and a zero. A regularity test must specify the line in which it is made.

**A bridge with a precise endpoint.** For an integral matrix of rank $`s>0`$ on a unit segment, Section 8.9 identifies that same local torsion length with $`sD_{A,p}/\ln p`$. Chapter 9 controls weighted sums of analogous losses. For a Selmer complex it remains necessary to construct a presentation realizing the actual local conditions, prove compatibility of its maps and identify the real period. The matrix equality does not identify a Selmer complex with a tensor.

## 10.5 What could cancel in a product?

Suppose two lists have matching geometric isogeny classes factor by factor after permutation. Their lengths agree automatically. This removes one copy per factor of any common additive function of the analytic variable, however complicated that function is. The differential comparison is a second issue. Geometric isogeny provides maps of Lie spaces, while mere equality of lengths does not. Tracking determinants of those maps and their conjugates is a real arithmetic requirement.

The real height pairing involves $`r_E`$ independent lattice directions. In the extension construction used in the source, these directions contribute a split torus of dimension $`r_E`$. A universal correction per direction cancels for lists with equal total rank. This suggests testing the following relation. It is a proposed input to a deduction, and a theorem to seek when working backwards.

**Relative comparison task.** For lists $`X,Y`$ with matching geometric labels and equal total algebraic rank, show that the quotient of their uncompleted analytic germs has order zero and its leading magnitude equals
```math
\frac{\prod_{E\in X} B_E}{\prod_{E\in Y} B_E}.
```
Equivalently both discrepancies $`h`$ and $`d`$ have the same total on $`X`$ and $`Y`$. The equivalence follows by Lemma 10.1 and cancellation of the algebraic ranks. We have deliberately omitted the phase.

**Two ways this task can be too weak.** Restricting to a single geometric class at a time may allow a different unknown rank correction in each class. Restricting to products of a fixed small size may leave a high-rank factor completely isolated. For example suppose the only available ranks in one class are $`0,1,7`$. Lists of length two have possible totals $`0,1,2,7,8,14`$, each realized by just one unordered pair. All two-factor comparisons within that class are automatic, for any alleged values. We need to know exactly which products are allowed.

## 10.6 Deriving the missing products

Forget curves for a few minutes. Let $`E`$ range over objects with a label $`\tau(E)`$ in a set $`I`$ and a nonnegative integer $`r_E`$. A list is finite and repetitions are allowed. Its shape is the multiset of labels. A score $`f`$ is **balanced** if lists of the same shape and total rank always have the same score sum.

**Investigation.** There is one rank-zero object $`T_i`$ of each label $`i`$. At one label $`j`$ there is also a rank-one object $`O`$. Take a rank-seven object $`X`$ of some other label. How can you compare it with $`T_{\tau(X)}`$ while satisfying both constraints? Construct the lists before continuing.

Replacing $`X`$ by $`T_{\tau(X)}`$ removes seven rank units but changes no label. Replacing $`T_j`$ by $`O`$ adds one unit without changing a label. Perform the second replacement seven times on the lower-rank side and add the corresponding seven copies of $`T_j`$ to the other side. This constructs a legal comparison. The number seven was irrelevant.

**Theorem 10.3 (complete ambiguity).** Under these hypotheses a real score is balanced if and only if it has the form
```math
f(E)=c_{\tau(E)}+b r_E .
```
The constants $`c_i`$ and $`b`$ are unique. There is no finiteness requirement on the set of labels.

**Proof.** Scores of the displayed form give equal sums because both the multiplicity of every label and the total rank agree. Conversely put $`Z=T_j`$. For an arbitrary $`E`$ of rank $`r`$ use the lists
```math
E,\ \underbrace{Z,\ldots,Z}_{r}
 \qquad\hbox{and}\qquad
 T_{\tau(E)},\ \underbrace{O,\ldots,O}_{r}.
```
Balance gives $`f(E)+rf(Z)=f(T_{\tau(E)})+rf(O)`$. Take $`c_i=f(T_i)`$ and $`b=f(O)-f(Z)`$. Evaluation at the rank-zero objects and the reference pair proves uniqueness. The argument covers $`r=0`$ since the repeated lists are then empty.

**What this proof bought.** All balanced comparisons can be recovered from one comparison per non-reference object and the displayed form of the solution. For an individual target it suffices to have its own rank-zero representative and the reference pair. One does not need to construct a rank-one twist in the target's class. The source gives this one-twist variant for elliptic curves. The classification explains why the construction works and identifies what the relative equations alone cannot detect.

**Corollary 10.4 (minimal scalar data).** If there are $`g`$ labels, the space of balanced scores has dimension $`g+1`$. A list of scalar linear observations can fix all scores exactly when its restriction to these $`g+1`$ parameters is injective. In particular $`g`$ rank-zero values and a single rank-one difference suffice.

**Proof.** Theorem 10.3 gives a linear bijection from $`\mathbb R^{g+1}`$ to the solution space. Two candidates have the same observations exactly when their difference lies in the kernel of the restricted linear map. The $`g`$ values and one difference are precisely the coordinates of the bijection. With fewer than $`g+1`$ scalar linear observations rank-nullity leaves a nonzero kernel.

The count refers to one real score and this abstract system of comparisons. A single arithmetic theorem might determine infinitely many of the $`c_i`$ at once. The count places no lower bound on the number of mathematical ideas a proof must use.

## 10.7 Find every integral relation

A real dimension count could hide an index, exactly the hazard seen in Section 5.1. We can strengthen the preceding proof to a statement about integer combinations of product comparisons.

Let $`\mathbb Z^{(\mathcal E)}`$ denote finitely supported formal integer sums of the available objects. Map a basis symbol $`[E]`$ to $`(e_{\tau(E)},r_E)`$ in $`\mathbb Z^{(I)}\oplus\mathbb Z`$. A vector in the kernel is a legal comparison after splitting it into positive and negative parts. For every $`E`$ other than the chosen $`T_i`$ and $`O`$, put
```math
R_E=[E]-[T_{\tau(E)}]-r_E([O]-[Z]).
```

**Proposition 10.5.** The $`R_E`$ form a basis over $`\mathbb Z`$ of this kernel.

**Proof.** Every $`R_E`$ maps to zero. For any kernel vector subtract its coefficient at each non-reference object times the corresponding $`R_E`$. Only finitely many subtractions occur. The remainder is supported on the $`T_i`$ and $`O`$. Its rank coordinate forces the coefficient of $`O`$ to vanish. Its label coordinates force every remaining coefficient to vanish. Independence follows because the coefficient of a non-reference $`[E]`$ occurs in precisely one generator and is one there.

The leading coefficient one is vital. A proof clearing a denominator and then dividing through might work over the reals and lose a sign over a multiplicative group. The argument above requires no division in a target group. It works for additive errors, multiplicative ratios and phases if the corresponding balance law is actually available.

**Worked example from the book.** Denote the three objects of Chapter 4 by $`F_0,F_1,E`$ with ranks $`0,1,2`$. For a second label use $`Z,O`$ of ranks zero and one. Using the second label for reference, the two independent comparisons are
```math
R_{F_1}=[F_1]-[F_0]-[O]+[Z],\qquad
 R_E=[E]-[F_0]-2[O]+2[Z].
```
Subtract twice the first from the second. The result is $`[E]+[F_0]-2[F_1]`$. This recovers the quotient in Chapter 5 by eliminating the reference label. The displayed two relations also recover $`R_E`$ from that quotient and $`R_{F_1}`$. Both transformations are integral.

**A stress test.** Suppose the only reference ranks are zero and $`k>1`$, and each label still has a zero representative. Compare $`k`$ copies of $`E`$ plus $`r`$ copies of the reference zero with $`k`$ copies of $`T_{\tau(E)}`$ plus $`r`$ copies of the reference rank-$`k`$ object. Over $`\mathbb R`$ this gives a slope after division by $`k`$. Over the unit circle, knowing a $`k`$-th power permits $`k`$ possible roots. For $`k=2`$, the phase assignment $`(-1)^{r_E}`$ respects every balanced comparison and equals one at ranks zero and two. It differs from the constant phase on odd ranks. This is an explicit ambiguity when only even ranks are calibrated.

## 10.8 How a harmonic comparison could produce the relation

We now reverse direction. The abstract reduction tells us precisely which analytic assertion is worth proving. For a legal pair use signed multiplicities $`n_i`$ and define
```math
U(z)=\prod_i L_{E_i}(1+z)^{n_i},\quad
 b=\sum_i n_i\ln B_{E_i}.
```
If the center is the only possible zero or pole in a small disk, then $`\ln|U|`$ is harmonic on the punctured disk. The task is to extend this function with prescribed central value $`b`$.

**Lemma 10.6 (a circle test).** Suppose $`U`$ is a nonzero meromorphic germ. Let $`A(\rho)`$ be the average of $`\ln|U|`$ on the circle of radius $`\rho`$. For every sufficiently small positive $`\rho`$,
```math
A(\rho)=a\ln\rho+\ln|v(0)|,\qquad U(z)=z^a v(z),
```
where $`v`$ is a nonvanishing holomorphic unit. Thus $`A(\rho)\to b`$ if and only if the relative comparison task is fulfilled for this pair.

**Proof.** The logarithm of the modulus of a nonvanishing holomorphic function is harmonic locally. The mean-value property gives the constant term exactly, and the logarithm of the modulus of $`z^a`$ is constant on the circle. A finite limit forces $`a=0`$. Conversely that condition and the correct magnitude give the limit.

**What must actually be built?** One possible sufficient package consists of two logically separate assertions. On a punctured disk there are locally integrable potentials $`P_E`$ with
```math
\ln|L_E(1+z)|-P_E(z)=G(z)
```
almost everywhere for a common $`G`$. For each required comparison, $`\sum_i n_iP_{E_i}`$ has a harmonic representative on the full disk whose value at zero is $`b`$. The first assertion compares analytic and geometric measurements. The second evaluates a geometric measurement arithmetically. Equal list lengths remove $`G`$ in the first assertion. On the punctured disk the two harmonic representatives then agree everywhere because a nonzero continuous difference would be nonzero on a set of positive area. Lemma 10.6 applies.

This explains why the first assertion can tolerate an unknown common function. Section 3.9 supplies a relative version under its listed hypotheses. The second assertion is the central volume input of Section 5.2. Even perfect control of the first gives no formula for the extension at zero without the second. Taking $`P_E=\ln|L_E|`$ would make the first identity tautological and leave the entire problem in the second.

**Can one use just averages?** For meromorphic germs the circle test shows that convergence of the correct averages would suffice. Global harmonic continuation is one route to them. The mere existence of a height bound or of a harmonic function with value $`b`$ does not identify these averages with it. To propose an alternative proof, specify the identity that performs this transfer and which singularities it permits.

## 10.9 The exact conditional deduction

Let $`E`$ be the target and $`r`$ its algebraic rank. Take a rank-zero geometric partner $`T`$. Fix a rank-zero curve $`Z`$ and a geometrically isogenous rank-one curve $`O`$. Assume finiteness of the required groups. Write $`u_X`$ for the first nonzero coefficient at the center for each curve.

**Conditional Theorem 10.7.** Suppose that the circle test of Lemma 10.6 succeeds with the correct arithmetic value for the single product quotient
```math
U(z)=\frac{L_E(1+z)L_Z(1+z)^r}
           {L_T(1+z)L_O(1+z)^r}.
```
Suppose $`a_T=a_Z=0`$, $`a_O=1`$, $`|u_T|=B_T`$ and $`|u_O|/B_O=|u_Z|/B_Z`$. Then $`a_E=r`$ and $`|u_E|=B_E`$. If $`L_E(1+x)>0`$ for sufficiently small positive real $`x`$, then $`u_E=B_E`$.

**Proof.** At the center the order of the quotient is $`a_E+ra_Z-a_T-ra_O=a_E-r`$. The circle test gives order zero. Its constant term in the logarithm is equivalent to
```math
\frac{|u_E|}{B_E}
   =\frac{|u_T|}{B_T}
      \left(\frac{|u_O|/B_O}{|u_Z|/B_Z}\right)^r .
```
The right side is one. Dividing $`L_E(1+x)`$ by the positive quantity $`x^r`$ and taking the nonzero limit fixes the sign. No division by $`r`$ occurred. For $`r=0`$ the pair cancels before any comparison.

**Check for circularity.** This logical implication did not assume rank equality for the target as a separate hypothesis. That observation does not supply an independent proof of the rank conjecture. The construction of the relative comparison used in the manuscripts has its own dependencies, and the source invokes rank equality in the choice of twists. A derivation importing such results must record them. In particular, calling the circle test a lemma cannot discharge its hypotheses.

**The example $`r=2`$.** With $`T=F_0`$ we can use the independent reference pair of Chapter 5. Alternatively take $`Z=F_0`$ and $`O=F_1`$. A common factor cancels and the quotient becomes $`L_E L_{F_0}/L_{F_1}^2`$. The individual analytic order of $`E`$ and the factor $`1/2!`$ in the leading coefficient now follow under the hypotheses just stated. Chapter 4 supplies the algebraic ranks and the two-primary computation. It does not supply the other hypotheses.

## 10.10 A counterfeit that survives the first tests

Consider a proposed proof with four ingredients. It checks all relative quotients between lists of equal shape and total rank. It obtains the correct rank-zero values. It uses convergence to one on the far right and rationality of the positive-integer samples after normalization. Finally it compares absolute values on the positive real ray. The proposed conclusion is the full leading coefficient.

**Stop here.** Construct a nontrivial modification of the analytic data that survives these tests and changes the proposed answer at positive rank. Try to preserve the orders of vanishing as well. If your construction fails a test, identify exactly which one.

**A construction.** Multiply each germ and its continuation on the right by the factor
```math
F_E(z)=(1+2^{-z})^{r_E},\qquad
 2^{-z}=\exp(-z\ln2).
```
This is a test of the listed evidence. It is not the Hasse–Weil function of another specified curve. The multiplier tends to one on the positive real ray and is positive there. Its order at zero is zero and its leading value is $`2^{r_E}`$. It is identically one in rank zero and cancels identically on all equal-total-rank products. Each factor at a positive integer is a positive rational number. Multiplying a rational sample by it preserves rationality.

**What catches it?** The very first check of the actual Euler factor at two can reject the change. A correctly normalized rank-one value rejects it at the center. There is also a third test visible only after looking at entire progressions. The standalone multiplier at integer $`n\ge1`$ is
```math
(2^n+1)^{r_E}/2^{nr_E}.
```
The numerator is odd. For positive rank the two-adic valuation tends to minus infinity along every unbounded progression. Even allowing two as an exceptional prime does not give a common denominator on a subprogression. If the original samples are exactly one on such a progression, the modified ones fail the common-denominator test there. Chapter 3 needed local control at the exceptional primes as well as integrality outside them.

**A different blind spot.** Replacing a real leading coefficient by its negative leaves all logarithms of absolute values unchanged. If one changes signs according to $`(-1)^{r_E}`$, even the equal-rank signed quotients agree. Positivity on a specified ray rejects this ambiguity. That sign change also alters the normalization far to the right. These two experiments test different subsets of the hypotheses.

## 10.11 From local divisibility to equality

We can now specify more precisely why one-sided height estimates are useful but insufficient. Let $`R`$ be a positive rational number extracted as a ratio of normalized volumes. Factor it in lowest terms. If $`v_p(R)\ge0`$ for every prime, then $`R`$ is a positive integer. The conclusion $`R=1`$ would follow from $`R<2`$, or from the same integrality result for $`R^{-1}`$. Neither follows from integrality of $`R`$ alone.

**The finite-exception version.** If $`v_p(R)\ge-m_p`$ for nonnegative integers $`m_p`$ of finite support, then $`bR`$ is an integer for $`b=\prod p^{m_p}`$. A strict enclosure $`|R-1|<1/b`$ forces $`R=1`$. For a changing family the denominator and the real error must be compared at the same index. The numerical sequence $`R_n=(2^n+1)/2^n`$ reaches the threshold with equality at every $`n`$, so replacing the strict inequality by a weak one fails.

**An integral matrix experiment.** Let $`D_1,D_2`$ be square integer matrices of the same size with nonzero determinants and let $`R=|\det D_1/\det D_2|`$. For an integral matrix $`J`$ satisfying $`D_1=D_2J`$, the map on column lattices gives $`R=[D_2\mathbb Z^s:D_1\mathbb Z^s]`$. If there is also an integral $`J'`$ with $`D_2=D_1J'`$, the lattices agree and $`R=1`$. An inverse over $`\mathbb Q`$ alone would be automatic. For $`D_1=\operatorname{diag}(1,3)`$ and $`D_2=I`$ the inverse exists over $`\mathbb Q`$, but $`R=3`$.

An identity of local lengths at all primes is enough for this determinant comparison. It need not imply equality of the lattices. For example $`\operatorname{diag}(2,1)`$ and $`\operatorname{diag}(1,2)`$ have the same determinant and different column lattices. This separates three possible targets for a construction, namely a rational isomorphism, equality of volume coordinates and an integral isomorphism in prescribed coordinates.

**A concrete research question.** Which comparison maps in a proposed realization are actually integral, where are their inverses integral, and where is only the determinant known to be a unit? For each prime where neither direction is controlled, write the lost power of the prime as a length. Then identify a separate argument bounding the total discrepancy or forcing it to vanish. For arbitrary elliptic curves there is no proof of those comparison statements in this matrix experiment.

## 10.12 How to audit an attempted solution

**Question A.** Suppose an author has constructed a scalar potential for each curve and proved equality of its Laplacian with that of the logarithm of the absolute Euler product on a domain. Does the leading coefficient follow?

**Resolution.** Even if the difference is harmonic, adding a real constant to a potential preserves its Laplacian and changes its value at the center. Adding $`br_E`$ also preserves equal-rank comparisons. To fix the harmonic ambiguity one needs normalization or uniqueness information. To evaluate the resulting potential one still needs the arithmetic identification. Sections 3.6 and 5.2 address these two tasks separately.

**Question B.** A proof establishes equality of valuations of two leading-term quotients at every prime, then says their positive real values agree. What must be checked first?

**Resolution.** Specify an arithmetic field and the elements whose valuations are being compared. For positive rational numbers the assertion follows by factorization. For algebraic numbers equality at all finite places permits nontrivial units. In $`\mathbb Q(\sqrt2)`$ the positive real number $`3+2\sqrt2`$ and its inverse $`3-2\sqrt2`$ are both algebraic integers. Every finite valuation of the first is zero, yet it differs from one. A period with no algebraic normalization has no such prescribed finite valuations to begin with.

**Question C.** A numerical table computes the regulator on independent rational points. A descent proves their index odd. How large can the discrepancy still be?

**Resolution.** The regulator is multiplied by the square of the index. In an abstract free lattice generated by $`e_1,e_2`$, the points $`me_1,e_2`$ for any odd $`m`$ remain independent modulo two while the regulator is multiplied by $`m^2`$. Two-descent alone cannot give a uniform bound by this reasoning. A claimed formula for a specific curve must address the index separately.

**Question D.** An argument fixes all rank-zero scores and knows the score of one rank-three object. Is a rank-one value logically necessary?

**Resolution.** In the real additive model of Theorem 10.3 a rank-three value and its rank-zero representative fix the slope by division by three. In fact the repeated-object comparison of Section 10.7 works even without a rank-one reference. A positive multiplicative discrepancy has a unique positive cube root. A complex phase need not have a unique cube root. The arithmetic availability of a certified rank-three value is another matter.

**Question E.** Can the conclusion about the leading coefficient certify finiteness of the Tate–Shafarevich group if its order was already written into the input?

**Resolution.** No. The symbol $`B_E`$ in this chapter was defined using a finite order. One would need either an independent finiteness theorem or a construction that is meaningful before finiteness and proves it. A two-primary calculation for three curves is logically weaker. A manuscript audit should locate the first occurrence of a finite cardinality, not merely the last theorem mentioning it.

## 10.13 A formal test of the reduction

The module [Discovery.lean](../../lean/Discovery.lean) uses an arbitrary type of objects, a type of labels, a natural-valued rank and a rational-valued score. A list product is encoded by its list of factors. The permutation condition keeps the multiplicity of every label. The [converse argument](../../lean/Discovery.lean#L23-L54) shows that an affine score is invisible to all balanced comparisons. The [one-twist theorem](../../lean/Discovery.lean#L78-L95) builds the lists with the required number of reference objects. Their shapes and total ranks are checked before invoking balance.

```lean
theorem classification (tag : E → I) (r : E → Nat)
    (base : I → E) (shape : ∀ i, tag (base i) = i)
    (zero : ∀ i, r (base i) = 0) (o : E) (one : r o = 1)
    (f : E → Rat) :
    Balanced tag r f ↔ ∃ c b, f = affine tag r c b := by
  constructor
  · intro h
    refine ⟨fun i => f (base i), f o-f (base (tag o)), ?_⟩
    funext x
    exact oneTwist tag r f h x (base (tag x)) (base (tag o)) o
      (shape _).symm (shape _) (zero _) (zero _) one
  · rintro ⟨c,b,rfl⟩
    exact invisible tag r c b
```

**How to read the forward implication.** The function `base` chooses a rank-zero representative. The constructed intercept is its value under `f`. The constructed slope is the difference between `f o` and the value on the representative of its label. Function extensionality reduces equality of scores to evaluation at one arbitrary object. That is where the explicit product comparison is used.

**How to test the theorem.** Replace the proposed conclusion by the claim that every balanced score vanishes. Take the constant score one, which is invisible because equal shapes imply equal lengths. Add rank-zero normalization and try again. Now the rank function itself is the counterexample. Only after adding information on a nonzero rank can one exclude that last direction. The formal statement for an individual target needs only the following data.

```lean
theorem calibrated (tag : E → I) (r : E → Nat) (f : E → Rat)
    (balanced : Balanced tag r f) (x t z o : E)
    (tw : tag x = tag t) (same : tag z = tag o)
    (ht : r t = 0) (hz : r z = 0) (ho : r o = 1)
    (base : f t = 0) (pair : f o = f z) : f x = 0 := by
  rw [oneTwist tag r f balanced x t z o tw same ht hz ho, base, pair]
  grind
```

The last two hypotheses carry the absolute information. Removing `base` or `pair` changes the theorem. The Lean development verifies the algebraic reduction on rational scores. It does not construct analytic germs, assert balance for actual curves or postulate BSD.

## 10.14 What an independent proof must still produce

Here is a way to review a research proposal. For each object below, insist on its construction, the theorem supplying its properties and an example where weakening one property changes the conclusion.

**Arithmetic side.** Define local conditions and the global lattice, control finite indices including at small and bad primes, justify the pairing convention, and establish finiteness wherever a group order is used. A matrix presentation is useful only with a comparison to the actual arithmetic groups.

**Analytic side.** Produce one compatible family of realizations and estimates. Explain why normalized samples are arithmetic, why they admit a sufficiently uniform denominator and why their agreement implies the necessary analytic identity. If a different argument is used, name the exact statement that replaces the circle test.

**Comparison side.** Exhibit the maps on the two lists. Prove the cancellation of the common function, the rank contributions, every omitted Euler factor and the global coordinate changes. Compute the remaining central volume. Give the nonvanishing and normalization results for the reference objects and explain which inputs already use a rank theorem.

**Where the chapters meet.** Chapter 9 teaches how to use one global tensor when local estimates favor different presentations. Chapter 10 shows which exact comparisons a successful BSD argument must recover along this route. The identification between these constructions requires additional arithmetic cohomology and comparison theorems. There is no implication here from the Newton-cut inequality alone to the circle test.

## 10.15 A transfer problem with no rank-zero partner

**Challenge.** In a new label the only calibrated object $`Y`$ has rank five. The target $`X`$ has rank two. In a different label there is a calibrated pair $`Z,O`$ of ranks zero and one. Suppose the required relative comparison holds. Recover the target without introducing an object of rank zero in its label. Then remove the calibration of $`Y`$ and decide what survives.

**Solution.** Three rank units are missing on the target side. Compare $`X`$ with three copies of $`O`$ against $`Y`$ with three copies of $`Z`$. Each side has rank five and the same four labels with multiplicity. For an additive score this gives
```math
f(X)=f(Y)-3(f(O)-f(Z)).
```
In general choose any representative $`Y_i`$ of each available label. If $`r_X\ge r_{Y_i}`$, add $`r_X-r_{Y_i}`$ zeros to the target side and the same number of ones to the representative side. If the difference is negative, reverse their roles. It follows that
```math
f(X)=f(Y_i)+(r_X-r_{Y_i})(f(O)-f(Z)).
```
Thus the abstract intercept need not itself be the value of an available object. Losing $`f(Y)`$ leaves the common offset on its label free. Adding an arbitrary constant to every score on that label preserves the comparison data and both reference values. The difference $`f(X)-f(Y)`$ is still determined.

**Arithmetic caution.** A derivation that uses a calibrated rank-five curve in place of a rank-zero twist has moved the burden to that calibration. Existence of the comparison maps may also require auxiliary rank-zero curves. The algebraic identity can reduce the list of values one needs to know. It cannot remove a geometric hypothesis of the theorem being applied.

**Primary passages.** For the elliptic manuscript see [the central comparison and its normalization](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L12862-L12947), [the reference pair](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L12948-L13164) and [the choice of twists and the one-twist variant](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L13165-L13238). The product construction in Section 10.6 uses that variant. The integral relation basis, the alternative measurements and the counterfactual tests explain the algebra of the reduction. They are not claims of a new proof of strong BSD.
