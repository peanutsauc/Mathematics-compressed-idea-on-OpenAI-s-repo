# 14. Can you transfer the proof to another curve?

## 14.1 An examination with a definite endpoint

Assume the results proved for $`E_d:y^2=x^3-d^2x`$ in Chapters 11 and 12, with $`d=1,5`$. You may also use the descent calculations in those chapters. Consider
```math
A'_1:\ Y^2=X^3+4X,\qquad A'_5:\ Y^2=X^3+100X.
```
For each curve prove the strong Birch–Swinnerton-Dyer formula over $`\mathbb Q`$, including finiteness of the Tate–Shafarevich group and equality of analytic and algebraic ranks. Use the full real period of the minimal differential, all finite Euler factors and the regulator convention of Chapter 5. For any positive rank give a generator modulo torsion and justify its index.

Show by calculation how each factor of the predicted coefficient changes. You may use standard results on local reduction, isogenies of Tate modules, Galois cohomology and canonical heights. For this exercise do not invoke invariance of the entire BSD formula under isogeny, a table of curve invariants or an already established BSD theorem for either target.

Submit a proof with the local argument at two, an independent argument for every primary part of the Tate–Shafarevich group, and the exact period and height comparisons. If an implication is missing, name the hypothesis that would supply it.

**Stop here for the examination.** The intended preparation is Chapters 11 and 12. The problem can be assigned without Chapter 13. The argument below does not assume any of the conditional arithmetic constructions of Chapter 13.

**Reading the solution.** First check your real component count. Next compare your local calculation at two against the one at five. Finally identify which direction of the isogeny acts on the free generators. Reversing that direction will invert the regulator correction.

## 14.2 What passes across the isogeny for free?

Write $`A'_d:Y^2=X^3+4d^2X`$. The forward and backward isogenies of Section 11.4 are
```math
\begin{aligned}
 \phi(x,y)&=(x-d^2/x,\ y(1+d^2/x^2)),\\
 \psi(X,Y)&=((X+4d^2/X)/4,\ Y(1-4d^2/X^2)/8).
\end{aligned}
```
Their composites are multiplication by two. Hence the rational points tensored with $`\mathbb Q`$ have the same dimension on the two sides. The ranks of $`A'_1,A'_5`$ are zero and one.

Likewise at any prime $`\ell`$, the rational Tate modules are isomorphic as Galois representations. An inverse to $`\phi`$ is $`\psi/2`$, even for the rational 2-adic module. For each finite prime of reduction choose $`\ell`$ different from that prime. Taking inertia invariants and the characteristic polynomial of Frobenius commutes with this isomorphism. Thus the local Euler factors, including those at bad primes, agree. The functions agree on the right by their Euler products and everywhere by continuation. This proves the analytic orders. It also gives agreement of the conductors.

**The group of locally trivial classes.** The isogeny $`\psi`$ induces a map from $`\mathrm{Sha}(A'_d/\mathbb Q)`$ to $`\mathrm{Sha}(E_d/\mathbb Q)`$ by functoriality of the restriction maps. The latter group is zero. Hence every class on the new curve is killed by $`\psi`$. Section 11.5 proved that the Selmer group for precisely this isogeny is exhausted by point classes on $`E_d`$. The exact sequence of Section 11.4 therefore shows that the kernel is zero. This proves full triviality, without any finiteness assumption on the group of the new curve.

There is also a useful way to separate the primes. Since the two composites equal multiplication by two, odd-primary classes would inject into the old group. The kernel on the new curve could only be two-primary. That is exactly where the isogeny Selmer calculation adds information.

## 14.3 Minimality, torsion and periods

The discriminant of $`A'_d`$ is $`-2^{12}d^6`$. Away from two the valuation is less than twelve. At two a smaller integral equation would have discriminant valuation zero, hence good reduction. But the rational Tate modules are isomorphic, and $`E_d`$ has bad reduction at two. By the Néron–Ogg–Shafarevich criterion so does $`A'_d`$. The displayed model is minimal. A check using only the size of the displayed valuation would have been inconclusive.

The good reductions at three and seven again have orders four and eight. The same argument as in Section 11.3 bounds rational torsion by four. Only $`T=(0,0)`$ is nonzero rational two-torsion, since $`X^2+4d^2`$ has no real root. A point doubling to $`T`$ must satisfy $`X^2=4d^2`$ by the duplication numerator $`(X^2-4d^2)^2`$. Necessarily $`X=2d`$ by the real equation, which gives $`Y^2=16d^3`$. At $`d=1`$ we get $`Q=(2,4)`$ of order four. At $`d=5`$ there is no rational half. Hence the torsion orders are four and two.

**Two ways to compute the real change.** The real cubic defining $`A'_d`$ has one root, so its real locus is connected. The old curve has two components. The kernel of $`\phi`$ has its nonidentity point on the bounded component of $`E_d`$. The restriction of $`\phi`$ to the identity component is therefore injective. Its image is an open subgroup by the nonzero differential and is all of the connected target. Direct differentiation gives
```math
\phi^*(dX/(2Y))=(1+d^2/x^2)dx/(2y(1+d^2/x^2))=\omega_d .
```
The period on the target equals the period on one old component. Alternatively the entire real map has two preimages over every point, so change of variables gives the same identity $`\Omega'_d=\Omega_d/2`$. The complex degree is two, but the justification on real points required determining its image.

## 14.4 The calculation at two

On $`A'_d`$ the singular point modulo two is $`(0,0)`$. Translation by $`T`$ sends $`X`$ to $`4d^2/X`$. Thus if $`v_2(X)\ge2`$ the point lies in the coset of $`T`$, since its translate has odd or nonintegral coordinate. The point $`T`$ itself translates to infinity. The only undecided case is $`X=2u`$ with $`u`$ odd.

Substitution yields
```math
(Y/4)^2=u(u^2+d^2)/2 .
```
The right side is an odd unit, so it has to be one modulo eight. To divide by two correctly we work modulo sixteen first. For $`u`$ congruent to $`1,3,5,7,9,11,13,15`$ modulo sixteen the respective lists of residues modulo eight are
```math
\begin{aligned}
 d=1&:\quad 1,7,1,7,1,7,1,7,\\
 d=5&:\quad 5,3,5,3,5,3,5,3.
\end{aligned}
```
For $`d=5`$ this excludes the undecided case. The identity and $`T`$ already give distinct cosets. Thus $`c_2(A'_5)=2`$.

For $`d=1`$ we must have $`u\equiv1\bmod4`$. Hence $`8\mid X-2`$ in $`\mathbb Z_2`$. If $`X=2`$ then the point is $`Q`$ or $`-Q`$. Otherwise consider the slopes of the two lines to $`Q`$ and $`-Q`$. Their numerators $`Y-4,Y+4`$ differ by eight, so at least one has valuation at most three. Its denominator $`X-2`$ has valuation at least three. For this choice the slope has valuation at most zero. The new coordinate is the slope squared minus $`X+2`$. It is odd or nonintegral since $`X+2`$ is even. The point thus belongs to one of the cosets represented by $`Q,-Q`$.

The four torsion points represent distinct cosets. Every nonidentity difference is a nonidentity torsion point, hence reduces to the singular point. The four cosets we found exhaust all cases, giving $`c_2(A'_1)=4`$.


## 14.5 The calculation at five

Only $`A'_5`$ is bad at five. The rational root zero is not the only root available in $`\mathbb Q_5`$. A square root $`i`$ of $`-1`$ exists there by lifting $`2\bmod5`$ with Hensel's lemma. The roots of the cubic are
```math
0,\quad 10 i,\quad -10 i.
```
All three are zero modulo five and their pairwise differences have valuation one. Hence the three corresponding nonidentity two-torsion points are singular modulo five and represent distinct nontrivial cosets.

If a point reduces to the singularity, its abscissa $`X`$ is divisible by five. All three differences from the roots have positive valuation. If each valuation were one, their product could not be a square. Thus for some root $`e`$ the difference $`X-e`$ has valuation at least two. The derivative of the cubic at $`e`$ has valuation exactly two, being the product of the two remaining root differences. The translation formula of Section 11.2 gives a smooth point after adding $`(e,0)`$. This proves $`c_5(A'_5)=4`$.

**What the two calculations teach.** The rational torsion order of $`A'_5`$ is two, whereas over $`\mathbb Q_5`$ the full two-torsion is visible and supplies four component classes. Counting only rational points would have missed half of them. At two the decisive question was instead whether a point of coordinate valuation one could exist at all.

## 14.6 A generator on the companion curve

Consider $`R=(5,25)`$ on $`A'_5`$. Direct substitution in the reverse isogeny gives
```math
\psi R=(25/4,-75/8)=-P_0+(0,0)
```
on $`E_5`$. For the last equality use the line of slope $`3/2`$ through $`(-4,-6)`$ and the origin. The remaining abscissa is $`9/4+4=25/4`$, and reflection gives the indicated sign.

The image of $`R`$ is primitive modulo torsion by Section 12.4. If $`R=mG'+T'`$ with $`G'`$ a generator modulo torsion, write $`\psi G'=aP_0`$ modulo torsion. The identity $`ma=-1`$ forces $`m=\pm1`$. Thus $`R`$ is a generator. The proof determines the integral index of the reverse map. An isomorphism after tensoring with $`\mathbb Q`$ would not determine it.

**Why the height scales by two.** For the rational map on first coordinates
```math
h\left(\frac{X^2+100}{4X}\right)=2h(X)+O(1).
```
Here is a direct proof. In coprime coordinates $`X=a/b`$ the output is $`[a^2+100b^2:4ab]`$. Before reduction the larger absolute coordinate lies between $`M^2`$ and $`101M^2`$ for $`M=\max(|a|,|b|)`$. The numerator is coprime to $`b`$ and its gcd with $`a`$ divides $`100`$. Thus the common factor divides $`400`$. This proves the uniform logarithmic estimate.

Apply the estimate to $`2^kR`$. The map commutes with multiplication by two. Divide by $`4^k`$ and pass to the limit. The bounded error disappears and we obtain
```math
H_{E_5}(\psi R)=2H_{A'_5}(R).
```
Since the left side is $`H(P_0)`$, the regulator on the companion curve is exactly $`H(P_0)/2`$. It matters that the generator was mapped primitively in this direction. In the forward direction a generator goes to twice a generator modulo torsion because $`\phi\psi=[2]`$.

## 14.7 The full calculation

**Theorem 14.1.** Both companion curves satisfy the strong formula over $`\mathbb Q`$. For $`A'_1`$ the analytic and algebraic ranks are zero and
```math
L(A'_1,1)=L(E_1,1)=\Omega_1/8
          =(\Omega_1/2)\frac{4}{4^2}.
```
For $`A'_5`$ both ranks are one and
```math
L'(A'_5,1)=L'(E_5,1)=\frac{\Omega_5 H(P_0)}2
       =\frac{\Omega_5}{2}\frac{H(P_0)}2\frac{2\cdot4}{2^2}.
```
The rightmost expressions are precisely the arithmetic products just calculated. The regulator is one for the first curve. Both Tate–Shafarevich groups have order one by Section 14.2.

**A way to find errors before seeing the answer.** On the rank-zero pair the period is halved and the Tamagawa product doubles, with the same torsion order. On the rank-one pair the period and regulator are both halved, the finite product is unchanged, and the square of the torsion order drops by four. Either a missed real component or a mistaken generator can give the wrong answer even when the analytic calculation is exact.

**A general exercise.** Let $`\alpha:A\to B`$ be an isogeny of degree $`m`$ between elliptic curves of common rank $`r`$. Its image on free lattices has index $`j`$. Use the canonical height identity $`H_B(\alpha P)=mH_A(P)`$ to derive the regulator ratio.

**Solution.** Polarization multiplies every entry of the Gram matrix by $`m`$ when evaluated on images of the original basis. Its determinant is $`m^r\operatorname{Reg}_A`$. On the target, the same images are an index-$`j`$ basis of a sublattice, with determinant $`j^2\operatorname{Reg}_B`$. Equating them gives
```math
\operatorname{Reg}_B/\operatorname{Reg}_A=m^r/j^2.
```
For the reverse map of Section 14.6 take $`m=2`$, $`r=1`$, $`j=1`$. For the forward map take $`j=2`$. These give reciprocal answers, as required. The general problem still needs a corresponding comparison of local indices and of the two Tate–Shafarevich groups. Their vanishing here was proved using the special descent.

## 14.8 Lean and references

The residue test in [Isogeny.lean](../../lean/Isogeny.lean) keeps the numerator before dividing by two. A square unit modulo eight corresponds to the numerator being two modulo sixteen. The variable `u` ranges over representatives and `oddUnit` tests this last congruence.

```lean
def oddUnit (d u : Nat) : Prop :=
  (u * (u^2 + d^2)) % 16 = 2

instance (d u : Nat) : Decidable (oddUnit d u) := by
  unfold oddUnit
  infer_instance

theorem twistObstruction :
    ∀ u : Fin 16, u.val % 2 = 1 → ¬oddUnit 5 u.val := by
  decide

theorem baseRestriction :
    ∀ u : Fin 16, u.val % 2 = 1 → oddUnit 1 u.val → u.val % 4 = 1 := by
  decide

theorem slopeChoice (v : Int) :
    ¬(16 ∣ v - 4 ∧ 16 ∣ v + 4) := by omega
```

The module also checks the duplication numerator, the image coordinates after clearing denominators, the integer argument for primitivity, and the two final scalar cancellations with rational variables. The local and global group arguments above are in prose.

**Cross-checks.** The two pairs can be located in the [level 32 isogeny class](https://www.lmfdb.org/EllipticCurve/Q/32/a/) and the [level 800 isogeny class](https://www.lmfdb.org/EllipticCurve/Q/800/d/). Their database records are not premises of this proof. The external theorems on which Chapters 11 and 12 depend remain part of the proof. The additional standard inputs here are good reduction detected by the rational Tate module, Hensel lifting and the elementary structure of real elliptic curves.
