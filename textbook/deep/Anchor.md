# 11. A complete calculation in rank zero

## 11.1 A value that fixes the scale

Chapters 5 and 10 needed a curve whose absolute value was known. Here is the first one. Throughout Chapters 11 and 12 put
```math
E_d:\quad y^2=x^3-d^2x,\qquad d\in\{1,5\},\qquad \omega_d=dx/(2y).
```
Our $`E_1`$ is $`E_*`$ of Chapter 5. The symbol $`E_5`$ here means its quadratic twist by five. Neither is one of the conductor-389 example's twists.

**Theorem 11.1.** The group $`E_1(\mathbb Q)`$ consists of the four points killed by two. The whole Tate–Shafarevich group over $`\mathbb Q`$ is trivial. The finite-factor $`L`$-function has order zero at one, and
```math
L(E_1,1)=\frac{\Omega_1}{8}
=\frac{\Omega_1\,\operatorname{Reg}_1\,\#\mathrm{Sha}(E_1/\mathbb Q)\prod_p c_p}
            {\#E_1(\mathbb Q)_{\mathrm{tors}}^2}.
```

**Scope of this proof.** We use established theorems, including modularity, the elementary structure theorems for elliptic curves specified below, and Rubin's complex multiplication theorem over an imaginary quadratic field. We do not use a general rank comparison, the conjectured formula over the rationals for this example, or a table of analytic orders. The one serious input concerning odd primary groups is stated in Section 11.9. This is a proof for a specific curve from those cited theorems.

**The discovery question.** Before calculating anything, predict where a factor of two could enter the answer. There will be a real component index, a finite component index and the square of a torsion order. A fourth possible source is the normalization of the invariant differential. We calculate them independently of the special value. Sections 11.2–11.6 treat both curves to expose the one change that forces a derivative in the next chapter.

## 11.2 Minimal models and the component groups

The discriminant is $`64d^6`$. At every prime its valuation is either zero or six. Passing between integral Weierstrass equations changes this valuation by a multiple of twelve, so the displayed equations are minimal everywhere. In particular our differential is a minimal one. At good primes $`c_p=1`$.

On a minimal Weierstrass equation the subgroup $`E_0(\mathbb Q_p)`$ consists of points with smooth reduction, including those reducing to infinity. Write $`f(x)=x^3-d^2x`$. If $`e`$ is any of its three roots, translation by $`T_e=(e,0)`$ has the useful formula
```math
x(P+T_e)= e+\frac{f'(e)}{x(P)-e}.
```
For a proof, insert the slope $`y/(x-e)`$ into the addition formula and expand $`f(x)`$ about $`e`$. The pole corresponds to $`P=T_e`$, for which the sum is infinity.

**At two.** The singular point modulo two is $`(1,0)`$. For a point reducing there, $`x`$ is an odd 2-adic integer. Translation by $`T_d`$ changes its coordinate to
```math
d\frac{x+d}{x-d}.
```
The point $`T_d`$ itself maps to infinity. Otherwise the valuations of $`x+d`$ and $`x-d`$ are unequal. Both are positive, and exactly one is one because their difference is $`2d`$ and exactly one of the two even numbers is divisible by four. Include infinity as the valuation of zero here. Thus the new coordinate is even or nonintegral, giving smooth reduction. All singular points lie in one coset, represented by $`T_d`$. That coset is nonempty, so $`c_2=2`$.

**At five for the twist.** The only singular point is $`(0,0)`$. If $`x`$ is divisible by five and none of $`x,x-5,x+5`$ is divisible by twenty-five, the valuation of their product is three. A square cannot have odd valuation. Hence $`x`$ is congruent to one root $`e`$ modulo twenty-five. The other two factors have valuation one. For $`x\ne e`$ the numerator $`f'(e)`$ has valuation two, so the fraction in the translation formula is a unit or is nonintegral. Adding $`e`$ preserves that property. Again the translated point is smooth. The three nonidentity two-torsion points themselves have singular reduction, and the difference of two distinct ones is the third. Their cosets are distinct. Thus $`c_5(E_5)=4`$.

This proves $`\prod c_p=2`$ for $`E_1`$ and $`\prod c_p=8`$ for $`E_5`$. Counting singular points in the reduced equation at five would have returned one singular point and missed three different cosets above it.

## 11.3 Rational torsion and a first witness

At a good prime $`p\equiv3\bmod4`$, the terms in the quadratic character sum for $`f(x)`$ cancel in pairs $`x,-x`$ because $`-1`$ is a nonsquare and $`f`$ is odd. The zero term contributes zero. Including the point at infinity gives $`\#E_d(\mathbb F_p)=p+1`$. Both curves have good reduction at three and seven.

Reduction injects torsion of order prime to $`p`$ into the finite fiber. At three the prime-to-three torsion therefore has order dividing four. At seven the three-primary torsion injects into a group of order eight and is zero. The four visible two-torsion points account for everything. In particular $`(-4,6)`$ on $`E_5`$ is nontorsion because $`(-4)^3-25(-4)=36`$ and its second coordinate is nonzero.

A tempting shortcut would have been to stop at the reduction of order four. The prime of reduction is exactly the one prime at which the stated injection needs another argument.

## 11.4 Where a quartic covering comes from

We develop the two-isogeny descent used here. For $`b\ne0`$ put $`C_b:y^2=x^3+bx`$ and $`C'_b=C_{-4b}`$. Quotient by $`(0,0)`$ gives a degree-two isogeny $`\phi:C_b\to C'_b`$ given in affine coordinates by
```math
X=x+b/x=(y/x)^2,\qquad Y=y(1-b/x^2).
```
Substitution gives $`Y^2=X^3-4bX`$. The poles are the identity and $`(0,0)`$. The extended morphism sends identity to identity and therefore is a group map. Applying the corresponding construction again gives the curve with parameter $`16b`$. Dividing the new coordinates by four and eight gives the dual map $`\psi`$ with $`\psi\phi=[2]`$, as one also checks from duplication.

For a characteristic-zero field $`k`$, the connecting map for the incoming isogeny on $`C_b(k)`$ is
```math
\delta_b(O)=1,\qquad \delta_b((0,0))=b,\qquad
 \delta_b(P)=x(P)\quad\bmod k^{\times2}.
```
Here is why. Identify the two-element kernel with $`\mu_2`$. For a nonzero target first coordinate $`x`$, the source point on $`C'_b`$ above it has slope $`Y/X=\pm2\sqrt x`$. The second coordinate relation and $`X-4b/X=4x`$ recover $`X`$ from the choice of sign, since $`X+4b/X=8y/(Y/X)`$. Thus the two lifts are interchanged by exactly the square-root character of $`x`$. Above $`(0,0)`$ the nonzero source roots have $`X^2=4b`$. Kummer theory now gives the displayed square classes, including their homomorphism law and kernel. On the other curve the same test computes the quotient by $`\phi`$, since the scaling by four is a square.

For a representative $`a`$ of a class, write $`x=a(u/v)^2`$. The equation becomes
```math
w^2=a u^4+(b/a)v^4,\qquad y=au w/v^3.
```
Indeed cancelling $`a^2u^2/v^6`$ gives the quartic. The cases $`v=0`$ and $`u=0`$ give the classes of the identity and $`(0,0)`$. Local solubility means a solution with $`(u,v)\ne(0,0)`$, and over a local field we can make the pair integral and primitive by scaling $`w`$ by the square of the same scalar.

**Why there are so few candidates.** At any prime $`p\nmid b`$ an odd valuation of a nonzero $`x`$ is impossible. For negative valuation the cubic dominates and $`v_p(y^2)=3v_p(x)`$. For positive valuation the linear term dominates and $`v_p(y^2)=v_p(x)`$. Both must be even. Hence a rational square class surviving all the local tests has a signed squarefree representative supported on primes dividing $`b`$. This argument applies to each target separately, with its own parameter.

**What is being bounded.** The classes passing every local test form the Selmer group for the incoming isogeny. For example
```math
0\longrightarrow C_b(\mathbb Q)/\psi C'_b(\mathbb Q)
\longrightarrow \operatorname{Sel}^{\psi}(C'_b/\mathbb Q)
\longrightarrow \mathrm{Sha}(C'_b/\mathbb Q)[\psi]\longrightarrow0 .
```
This follows by applying the connecting sequence over $`\mathbb Q`$ and over each completion. A class maps to a locally trivial torsor exactly when its restrictions come from local points. Conversely a locally trivial torsor killed by $`\psi`$ lifts globally by exactness and its lift then satisfies the local conditions. The group on the right belongs to the **source** of the isogeny.


## 11.5 Computing all four Selmer groups

Take $`b=-d^2`$. On $`E_d`$ the candidate classes are $`\{1,-1\}`$ for $`d=1`$ and $`\{1,-1,5,-5\}`$ for $`d=5`$. Every one occurs already on rational two-torsion by the formula for $`\delta_b`$. Thus the corresponding Selmer orders are two and four.

On the target $`C'_b`$ the parameter is positive, so the real equation forces $`X\ge0`$ and the exceptional class at zero is positive. For $`d=1`$ the candidates are $`1,2`$. They occur at infinity and at $`(2,4)`$ on $`Y^2=X^3+4X`$.

For $`d=5`$ the candidates are $`1,2,5,10`$. The point $`(5,25)`$ on $`Y^2=X^3+100X`$ realizes five. We need one obstruction to two, since ten is its product with five. Here are independent checks on both.

**Class two.** The equation $`w^2=2u^4+50v^4`$ modulo five forces $`5\mid u`$ and $`5\mid w`$ because the only fourth powers are zero and one, and two is a nonsquare. Substitute $`u=5u_1,w=5w_1`$ and divide by twenty-five. The result $`w_1^2=50u_1^4+2v^4`$ forces $`5\mid v`$. This contradicts primitivity.

**Class ten.** The equation $`w^2=10(u^4+v^4)`$ has right side of valuation one for a primitive pair. The sum of the fourth powers is one or two modulo five. Again this is impossible.

Thus the incoming image on the second target has order two in both examples. All four Selmer groups equal their point images. In particular both isogeny kernels on the respective Tate–Shafarevich groups vanish. If a class on $`E_d`$ is killed by two, its image under $`\phi`$ is killed by $`\psi`$ and hence zero. The original class is then killed by $`\phi`$ and hence zero. Consequently
```math
\mathrm{Sha}(E_d/\mathbb Q)[2^\infty]=0 .
```
Any nonzero element of order a power of two would give one of order two. The argument has made no assumption about finiteness of the full group.

## 11.6 Why the indices multiply here

Let $`M=E_d(\mathbb Q)`$ and $`M'=C'_b(\mathbb Q)`$. The sequence of quotients
```math
M'/\phi M\xrightarrow{\;\psi\;}M/2M
       \longrightarrow M/\psi M'\longrightarrow0
```
is exact at the last two terms since $`\psi\phi=2`$. Its first map has kernel the image of $`M'[\psi]`$. Indeed $`\psi x'=2y`$ implies $`x'-\phi y\in M'[\psi]`$. In our case $`M'[\psi]`$ is contained in $`\phi M`$ since the point $`(d,0)`$ maps to $`(0,0)`$ on $`C'_b`$. Thus the first arrow is injective.

By Mordell–Weil and the torsion computation, $`[M:2M]=2^{r+2}`$. The two calculated indices multiply to four and eight, respectively. We have proved
```math
\operatorname{rank}E_1(\mathbb Q)=0,\qquad
\operatorname{rank}E_5(\mathbb Q)=1.
```
In particular the nontorsion witness gives a finite-index subgroup on the second curve. We have not identified that index. Chapter 12 will avoid guessing it.

## 11.7 The real integral and the modular form

On the unbounded component the two branches each contribute half of the same integral. Translation by a point on the bounded component preserves the differential and identifies the two components. Scaling $`x=dt`$ gives
```math
\Omega_d=\frac{2}{\sqrt d}\int_1^\infty\frac{dt}{\sqrt{t^3-t}}
         =\frac1{\sqrt d}\mathrm B(1/4,1/2).
```
For the last equality put $`v=t^{-2}`$. The integrand becomes $`-\tfrac12v^{-3/4}(1-v)^{-1/2}dv`$. Here $`\mathrm B(a,b)`$ denotes the Euler beta integral.

**Finding the form.** At two translate the point $`(1,0)`$ on the reduced cubic of $`E_1`$ to zero by $`x=X+1`$ and set $`y=Y+X`$. The new equation is
```math
Y^2+2XY=X^3+2X^2+2X.
```
Its $`a_6`$ is zero and $`b_8=-4`$. The type III step of Tate's algorithm applies since the valuation of $`b_8`$ is two. The fiber has two geometric components. Ogg's conductor formula gives $`6+1-2=5`$ at two, so $`N=32`$. In particular one must include wild ramification at two.

By modularity the form lies in $`S_2(\Gamma_0(32))`$. The genus formula gives index $`48`$, eight cusps and no elliptic orbits, hence genus $`1+48/12-8/2=1`$. For the cusp count sum $`\varphi(\gcd(c,32/c))`$ over divisors $`c`$ of $`32`$. The disappearance of the elliptic terms follows from divisibility by four and the absence of a root of $`x^2+x+1`$ modulo two.

Put $`q=e^{2\pi i\tau}`$ and $`\eta(\tau)=q^{1/24}\prod_{n\ge1}(1-q^n)`$. The eta-quotient criterion places
```math
f(\tau)=\eta(4\tau)^2\eta(8\tau)^2
        =q\prod_{n\ge1}(1-q^{4n})^2(1-q^{8n})^2
```
in that space. The two divisibility sums are $`2(4+8)=24`$ and $`2(8+4)=24`$, the character is trivial because $`4^2 8^2`$ is a square, and every cusp order is positive by the eta cusp formula. Its first coefficient is one. The dimension calculation identifies it with the form of $`E_1`$.

## 11.8 Two integrals with the same endpoint

The Mellin transform of the cusp form gives
```math
L(E_1,1)=2\pi\int_0^\infty f(iy)\,dy .
```
For large real part this follows by integrating the Fourier series against $`y^{s-1}`$, with prefactor $`(2\pi)^s/\Gamma(s)`$. Cuspidality at zero and infinity gives convergence locally uniformly in $`s`$ and allows continuation to one. Termwise absolute convergence of the original Dirichlet series at one is unnecessary.

**Discovering the substitution.** The expected real integral has exponents with denominators two and four. The Jacobi parameter $`x=\theta_2(z)^4/\theta_3(z)^4`$ has precisely the complementary expression $`1-x=\theta_4(z)^4/\theta_3(z)^4`$. We use the usual theta constants with nome $`e^{\pi i z}`$. Take $`z=4iy`$. The product identities $`\theta_2(z)=2\eta(2z)^2/\eta(z)`$ and $`2\eta(z)^3=\theta_2(z)\theta_3(z)\theta_4(z)`$ give
```math
f(iy)=\tfrac14\theta_2(z)^2\theta_3(z)\theta_4(z)
      =\tfrac14\theta_3(z)^4 x^{1/2}(1-x)^{1/4}.
```
The powers are positive on this ray. Jacobi's differential identity reads
```math
\frac{dx}{dz}=\pi i\,\theta_3(z)^4x(1-x).
```
One way to remember its constant is to compare the first term $`x\sim16e^{\pi i z}`$ at infinity. The identity itself follows from the theta logarithmic derivative formula $`4(\theta_2'/\theta_2-\theta_3'/\theta_3)=\pi i\theta_4^4`$, with primes denoting differentiation in $`z`$.

Now $`dx/dy=-4\pi\theta_3(z)^4x(1-x)`$. The endpoints are one and zero by theta inversion and the expansion at infinity. Substituting cancels every remaining theta constant and yields
```math
L(E_1,1)=\tfrac18\int_0^1 x^{-1/2}(1-x)^{-3/4}\,dx
 =\tfrac18\mathrm B(1/2,1/4)=\Omega_1/8>0 .
```
The order is zero. At this point the proposed arithmetic formula predicts a trivial Tate–Shafarevich group. That prediction cannot be used as its proof.


## 11.9 Removing every odd primary group

Set $`K=\mathbb Q(i)`$. The map $`(x,y)\mapsto(-x,iy)`$ acts on $`\omega_1`$ by $`i`$. In characteristic zero the endomorphism ring embeds in the multipliers of the complex period lattice. It contains the maximal order $`\mathbb Z[i]`$, so the curve has full complex multiplication over $`K`$.

**External theorem used here.** We use the nonzero-value part of Rubin's CM theorem as stated in Miller, Theorem 3.1(1). In this case, if $`L(E_1/K,1)\ne0`$, both $`E_1(K)`$ and $`\mathrm{Sha}(E_1/K)`$ are finite. For the complex period lattice $`\tau\mathbb Z[i]`$ of the differential, the formula is, up to a unit after inverting the number of roots of unity,
```math
\frac{L(E_1/K,1)}{\tau\bar\tau}
 =u\frac{\#\mathrm{Sha}(E_1/K)}{\#E_1(K)^2},
 \qquad u\in\mathbb Z[i,1/2]^\times .
```
Only valuations away from two are used. The unit may be inverted without changing the assertion. The four roots of unity introduce no exception at three. Our differential is minimal away from two even after base change by good reduction. A change to a minimal lattice at the place over two has no odd valuation.

**Why a square occurs.** Quadratic base change factors the $`L`$-function into that of the rational curve and its twist by $`-1`$. This is the induction identity for the trivial and sign characters of the quadratic extension, applied to the rational Tate representation. It includes ramified Euler factors. The twist by $`-1`$ of $`y^2=x^3-x`$ has the very same equation. Thus $`L(E_1/K,1)=L(E_1,1)^2\ne0`$.

**The period ratio.** The lattice is free of rank one over the Gaussian integers since this ring is principal. Conjugation preserves the lattice, so $`\bar\tau/\tau`$ is a Gaussian unit. After multiplying $`\tau`$ by a unit, the lattice is either aligned with the real axis or rotated by forty-five degrees. The shortest positive real period $`\omega_+`$ is respectively $`|\tau|`$ or $`\sqrt2|\tau|`$. Indeed in the rotated case the shortest vector along the real line has Gaussian multiplier of norm two. The identity component has period $`\omega_+`$ and there are two real components. Hence
```math
\frac{L(E_1/K,1)}{\tau\bar\tau}
 =\frac{(2\omega_+/8)^2}{|\tau|^2}\in\{1/16,1/8\}.
```
Identifying which orientation occurs is unnecessary for the odd valuations.

**Torsion over the larger field.** If $`P\in E_1(K)`$ has odd order, both $`P+\bar P`$ and $`i(P-\bar P)`$ are fixed by conjugation. Here $`i`$ denotes the CM automorphism. They are rational points of odd order, so both vanish by Section 11.3. Adding the equations for $`P`$ gives $`2P=0`$, whence $`P=0`$. Finiteness from Rubin now shows that $`\#E_1(K)`$ is a power of two.

Taking valuations at every Gaussian prime away from two in the CM formula proves that $`\#\mathrm{Sha}(E_1/K)`$ is also a power of two. A rational locally trivial class restricts to a locally trivial class over $`K`$. Corestriction after restriction is multiplication by two, so restriction is injective on odd-primary classes. They therefore vanish over $`\mathbb Q`$.

Every class of the Weil–Châtelet group has finite order. For instance its torsor acquires a point over a finite extension and restriction followed by corestriction kills the class by the degree. Together with Section 11.5 this proves full triviality. Finally the regulator of the zero lattice is one, and the arithmetic side equals $`\Omega_1\cdot2/4^2=\Omega_1/8`$. Theorem 11.1 follows.

## 11.10 Reconstructing the proof

**Question 1.** Where could a circular argument enter if a database reports a numerical analytic order for the Tate–Shafarevich group?

**Solution.** Solving the predicted formula for the order and evaluating the other terms computes a prediction. The independent information in the present proof was the local obstruction for the two-part and Rubin's theorem together with restriction for the odd part. The first value calculation did not need either.

**Question 2.** Suppose the quotient isogeny had a rational dual kernel of order two and no nonzero point of this kernel lifted rationally under $`\phi`$. What would happen to Section 11.6?

**Solution.** The first arrow would have kernel of size two. The product of the two indices would be twice $`[M:2M]`$. The correction is the size of $`M'[\psi]/(M'[\psi]\cap\phi M)`$. Omitting it would inflate the estimated rank by one.

**Question 3.** Is a proof at all odd primes together with equality of analytic and algebraic ranks enough to establish the exact coefficient here?

**Solution.** It still allows a power of two. Even a square-order constraint allows four. In our argument a nontrivial two-primary group would contain a nonzero element killed by two, which is ruled out by the descent. That is the extra piece of arithmetic.

**Question 4.** The literature also writes the answer as $`2^{-7/2}\mathrm B(1/4,1/4)`$. Is that a different convention?

**Solution.** Euler's identity $`\mathrm B(x,y)=\Gamma(x)\Gamma(y)/\Gamma(x+y)`$ gives
```math
\frac{\mathrm B(1/4,1/4)}{\mathrm B(1/4,1/2)}
 =\frac{\Gamma(1/4)\Gamma(3/4)}{\Gamma(1/2)^2}
 =\sqrt2 .
```
The last equality is the reflection formula at a quarter. The two beta values therefore give exactly the same central value after their powers of two are included. In contrast, integrating only over the real identity component divides the period by two. In that convention one must include the real component index separately.

**Question 5.** Could one dispense with the geometric identification of the real period and compare the answer only up to an algebraic multiple?

**Solution.** Such a statement would allow arbitrary rational prime factors. Even to use the odd part of the CM theorem, one needs to know which finite primes divide the change of normalization. The square lattice and its real line restrict that change to powers of two here.

**Sources and prerequisites.** See [paper V on the first calibration](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L12819-L12846), and [Miller, Theorem 3.1 and Corollary 3.2](https://arxiv.org/pdf/1010.2431) for the CM theorem and the odd-prime conclusion. Compare [Lemma 3.1 of the special-value calculation](https://www.imath.kiev.ua/~sigma/2018/090/sigma18-090.pdf) and the [level-32 isogeny class](https://www.lmfdb.org/EllipticCurve/Q/32/a/). The standard tools include the isogeny connecting sequence, good reduction on prime-to-residue-characteristic torsion, Tate's algorithm, the conductor formula, modularity, the genus and eta criteria, Jacobi's identities and Artin formalism. The arguments here give a route through these results, without proving them afresh. For the formal calculations see Section 12.10.
