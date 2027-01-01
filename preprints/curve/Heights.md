# 6. Can moving zeros measure a point?

[Contents](README.md) · [Previous · Sign](Sign.md) · [Next · BSD and arithmetic volumes](Volume.md)

Imagine watching three zeros separate. One stays put. The others leave at opposite imaginary velocities. How much of the height of a fixed rational point belongs to the stationary branch?

Paper XVIII opens with this problem. We first identify the data that make the question meaningful, then derive a sharp four-measurement theorem for a finite-dimensional model.

## 6.1 Rank, extension and metric

For a geometric coefficient $`U`$ let $`U^!=U^\vee(1)`$. The [order formula of XIII as presented in the guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1157-L1173) is

```math
 \operatorname{ord}_{s=0}L(U^!,s)
      =\dim H^1_f(F,U)-\dim U^{G_F}.
```

The finite Selmer condition singles out classes by local restrictions, including the crystalline condition above the coefficient prime. The invariants matter. For the trivial line over the rationals the dual twist gives a zeta function with a pole at the test point. In weight minus one, the invariants vanish and the two order conventions agree as described in the guide.

For $`U=V_\ell A`$ the [Kummer comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1115-L1124) takes the form

```math
 0\longrightarrow A(F)\otimes\mathbb Q_\ell
 \longrightarrow H^1_f(F,V_\ell A)
 \longrightarrow V_\ell\mathrm{Sha}(A/F)\longrightarrow 0.
```

The guide invokes a separate finiteness result to kill the last term. Vanishing of a rational Tate module alone would not recover the order of a finite group. This distinction will matter for the leading coefficient.

Now let $`P`$ be a point. Its Kummer extension has matrices of the form

```math
      M(g)=\begin{pmatrix}\rho(g)&c_P(g)\\0&1\end{pmatrix}.
```

Multiplying the matrices gives $`c_P(gh)=c_P(g)+\rho(g)c_P(h)`$. Changing the lift of the quotient generator by $`b`$ changes the column by $`(\rho(g)-1)b`$. The resulting class is extension data. But $`\det(XI-M(g))=(X-1)\det(XI-\rho(g))`$ forgets the whole column. [The guide identifies this loss](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1183-L1189) as motivation for recovering extensions. Even perfect access to these characteristic polynomials cannot select a point.

## 6.2 The calibration fixes a scale

[Paper XIV's harmonic regulator](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIV/paper.tex#L247-L275) compares weight-minus-one extensions with harmonic classes on a suitably marked curve. In its ordered pairing the formula is

```math
 \deg_F\langle\mathcal R_{F,R}(x)\smile\mathcal R_{F,R^!}(y)\rangle
       = i\, h_F(x,y).
```

Here $`h_F`$ is **field-summed**. On passage to a larger field the form pulls back unchanged, while integration and the height both multiply by the relative degree. Rescaling the point map by two would multiply a squared norm by four. An abstract linear isomorphism leaves this error invisible.

Why does one height suffice? In [the comparison in the guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1280-L1316), already established compatibilities reduce the choice to a real line in a shared auxiliary plane. A single nonzero height fixes a vector on this line up to one common sign. Without the reduction to a common line, calibrating one vector of a higher-dimensional space could leave arbitrary distortion transverse to it.

For the calibration example $`E_*:y^2=x^3-25x`$, $`P_*=(25/4,75/8)`$, the tangent slope is $`(3(25/4)^2-25)/(75/4)=59/12`$. Thus $`x(2P_*)=(59/12)^2-25/2=1681/144`$. The line through $`(0,0)`$ and $`P_*`$ has slope $`3/2`$. The addition law gives $`P_*+(0,0)=(-4,6)`$. Both points give the same real form. [The integral lifts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1319-L1325) distinguish them at two. This calibration example is separate from the non-CM hypothesis below.

## 6.3 What moves in XVIII?

For a non-CM elliptic curve $`J/\mathbb Q`$ use the complexified point space with the Hermitian norm obtained from the height pairing $`S`$, normalized by $`S(P,P)=2\widehat h_{[0]}(P)`$. [XVIII, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVIII/paper.tex#L194-L256) constructs a real skew operator with simple eigenvalues $`\lambda_j`$ and a deformation of good Euler factors. Relative to the classical center one, the local zero trajectories are $`s_j(u)=u\lambda_j`$. The marked surface identifies branch classes with orthogonal projections $`P_j`$ under pullback at zero. Therefore

```math
               \sum_j\|P_j\|^2=2\widehat h_{[0]}(P).
```

The paper asserts strict positivity of **each** summand for every nontorsion rational point for its choice. A generic demonstration in Euclidean coordinates would not prove this arithmetic assertion. [The guide also warns](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1327-L1345) that for small nonzero parameter the completed function has infinite order of growth and leaves the cuspidal class. One cannot silently replace this deformation with a family of ordinary elliptic curves.

## 6.4 An inverse problem in three real dimensions

In height-orthonormal coordinates, fix a unit vector $`a`$ and put $`D_a x=\omega\,a\times x`$ for fixed $`\omega>0`$. The vector triple product gives $`D_a^2=\omega^2(aa^{\mathsf T}-I)`$. Every axis gives the same three eigenvalues. For real $`p`$, conjugation interchanges the moving lines isometrically, so the stationary mass and the two moving masses are

```math
       m_a(p)=(a\cdot p)^2,\qquad
       m_+(p)=m_-(p)=\frac{\|p\|^2-m_a(p)}2.
```

With $`p=e_1`$ take axes proportional to $`(1,1,1)`$ and $`(2,1,1)`$. Their mass triples are respectively $`(1/3,1/3,1/3)`$ and $`(2/3,1/6,1/6)`$. All entries are positive. The first three probes below also fail to distinguish axes proportional to $`(1,-1,0)`$ and $`(1,1,0)`$, while the last gives $`1/2`$ and $`49/2`$. No measurement of the three speeds can distinguish these examples. The [paper describes the freedom of direction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVIII/paper.tex#L257-L265).

**Finite theorem.** For arbitrary real unit axes, four fixed measurements of $`m_a(p)`$ suffice to recover the unoriented axis. No three fixed measurements suffice for every axis. The norm of the axis is known and the probes are unrestricted real vectors.

**Upper bound.** Use $`(1,0,1),(1,0,-1),(0,1,1),(3,4,5)`$. If unit axes $`a,b`$ agree on them, the symmetric matrix

```math
 H=aa^{\mathsf T}-bb^{\mathsf T}=
 \begin{pmatrix}A&D&E\\D&B&F\\E&F&C\end{pmatrix}
```

has trace zero, rank at most two and $`p^{\mathsf T}Hp=0`$ on every probe. The first pair gives $`A=-C,E=0`$, so $`B=0`$. The third gives $`F=-C/2`$. The last gives $`24D-4C=0`$. Hence $`A=-6D,C=6D,F=-3D`$ and direct expansion gives $`\det H=48D^3`$. Singularity forces $`H=0`$. Equal orthogonal projectors have the same line as image.

**Lower bound.** Traceless real symmetric three by three matrices form a five-dimensional space. At most three linear tests leave a kernel of dimension at least two. Take a circle in a two-dimensional subspace of that kernel, centered at zero. Determinant is continuous and odd on the circle, so it vanishes somewhere. A nonzero singular traceless symmetric matrix has eigenvalues $`\lambda,-\lambda,0`$ with $`\lambda>0`$. Divide by $`\lambda`$ and use orthonormal eigenvectors to obtain $`aa^{\mathsf T}-bb^{\mathsf T}`$. These distinct axes give identical test results. This supplies an actual ambiguity, stronger than counting unknowns.

[SpectralWeights.lean](../../lean/SpectralWeights.lean) checks the polynomial identities and the four-probe kernel calculation over integers. The real spectral theorem and the circle argument are used in the written proof. We make no claim that this finite result is new to phase retrieval.

**Exercise.** Can the four displayed probes be used directly as rational points on a specified curve?

**Solution.** One would need those vectors in the image of the point lattice in the chosen orthonormal coordinates, and would need access to their individual stationary masses. Neither follows from knowledge of the zeros. The theorem diagnoses the missing measurements in a real model. It supplies no algorithm for extracting heights from the scalar Euler product alone.

## 6.5 Reverse the unknowns and one branch suffices

The previous theorem held the probes fixed and varied the unknown axis over all real directions. Paper XVIII now asks a different inverse question. Fix an exceptionally well-chosen operator. Can one learn the **rational point line** from a single exact height share?

[The proposition on the choice of eigenlines](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVIII/paper.tex#L5521-L5547) gives a positive answer for rank at least three. It applies to any one branch, including either moving line of a conjugate pair. In rank two both moving shares equal one half for every real point. We reconstruct the mechanism, then give an explicit three-dimensional arithmetic model.

Let $`k_0`$ be a countable subfield containing the coordinates and pairings of a rational basis in the chosen real orthonormal frame. This order of operations matters. Choose the upper entries of a real skew matrix $`D`$ algebraically independent over that field. One can do this inside arbitrarily small intervals by successively avoiding countably many forbidden numbers. The characteristic discriminant is a nonzero polynomial, since separate rotation planes with distinct positive speeds and at most one stationary direction give an example with simple spectrum.

Fix one orthogonal eigenprojector $`\Pi_j`$. The key claim is stronger than distinguishing points. The real-linear functional $`X\mapsto\operatorname{tr}(\Pi_j X)`$ is injective on the symmetric matrices **with entries in the initial real field**. Its real kernel is large, but can miss every nonzero matrix in that restricted domain.

**Why every eigenline works at once.** Fix such a nonzero symmetric $`X`$. Introduce a variable skew matrix $`B`$ and polynomials

```math
 f_B(t)=\det(tI-B),\qquad
 g_B(t)=\operatorname{tr}(\operatorname{adj}(tI-B)X).
```

In an orthonormal eigenbasis at a simple eigenvalue $`\lambda`$, only the diagonal cofactor belonging to $`\lambda`$ survives. Consequently $`g_B(\lambda)=f'_B(\lambda)\operatorname{tr}(\Pi_\lambda X)`$. Multiply over the eigenvalues by taking $`\det g_B(B)`$. This is a polynomial in the independent entries of $`B`$ over the initial field. It detects a vanishing measurement on *any* eigenline without having to choose algebraic labels for the roots.

To prove the polynomial is nonzero, hold distinct rotation speeds fixed and rotate the orthonormal frame. On an axis the measurement is $`v^{\mathsf T}Xv`$. On either moving line in a plane with orthonormal basis $`v,w`$ it is half the sum of the two quadratic evaluations, since the skew cross terms cancel. The first can be made nonzero using a nonzero eigenvalue of $`X`$. The second can be made nonzero because in dimension at least three all pairwise sums of eigenvalues can vanish only if every eigenvalue is zero. The nonzero set for each measurement is open dense by real analyticity on the connected rotation group. The finite intersection is nonempty. This supplies one frame witnessing that the polynomial is nonzero.

[The algebraic independence argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVIII/paper.tex#L5565-L5631) now excludes its vanishing at $`D`$ for each permitted $`X`$. Apply the result to differences of $`pp^{\mathsf T}`$ to recover a point up to sign, or differences of $`pp^{\mathsf T}/\|p\|^2`$ to recover its line. Enlarging the coefficient field by the entries of $`D`$ **before** this argument would invalidate the independence step.

## 6.6 An explicit degree-six model

Here is a separate finite construction for the stationary branch of an ordinary Euclidean space with point coordinates in $`\mathbb Q^3`$. It avoids a generic choice and gives a bound for finite precision. We make no assumption that the coordinates of a Mordell–Weil basis in a height-orthonormal frame are rational.

Let $`t>0`$ satisfy $`t^6=2`$, set $`u=(1,t,t^2+t^3)`$ and take the stationary axis through $`u`$. The unit projector is $`uu^{\mathsf T}/(u^{\mathsf T}u)`$. The polynomial $`T^6-2`$ is Eisenstein at two, so $`1,t,\ldots,t^5`$ form a rational basis of the field.

**Theorem.** The single number $`u^{\mathsf T}Xu/(u^{\mathsf T}u)`$ determines every rational symmetric three by three matrix $`X`$. Among number fields containing all the coefficients of a rational-linear scalar measurement that separates this entire matrix space, degree six is minimal.

**Proof.** Use the six entries $`A,B,C,D,E,F`$ in §6.4. Multiply the output by the known squared length of $`u`$. Reducing the numerator by $`t^6=2`$ gives the coefficient vector

```math
 (A+2C,\ 2D,\ B+2E,\ 2E+2F,\ C+2F,\ 2C).
```

Read the entries in positions $`5,4,3,2,1,0`$, starting the index at zero. They recover $`C,F,E,B,D,A`$ in that order by subtraction and division by two. Thus the map is injective. The domain has dimension six over the rationals. A number field of smaller degree has smaller rational dimension, so it cannot receive an injective rational-linear map from this domain. The minimality statement concerns all symmetric matrices. It makes no lower-bound claim for the smaller set of point projectors.

For $`p=(1,2,-1)`$, the numerator has coefficients $`(3,4,2,-6,-3,2)`$. To obtain the share, divide its value at $`t`$ by $`6(1+t^2+(t^2+t^3)^2)`$. On the two moving branches each share is half of one minus the stationary share, so either of them determines it as well.

[BranchCode.lean](../../lean/BranchCode.lean) proves the reduction identity with the full multiple of $`T^6-2`$ retained, the equality of the outer-product quadratic form with a square, and injectivity of the six integer coefficients after clearing denominators. The number-field argument is proved here in prose.

## 6.7 How much precision is enough on a bounded box?

[The paper warns about exact data](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVIII/paper.tex#L313-L325). For independent rational points $`P,Q`$, the lines through $`mP+Q`$ tend to the line through $`P`$. All their shares converge to those of $`P`$. Exact uniqueness gives no global tolerance for numerical recovery.

**Bound for the degree-six model.** Restrict to nonzero integer representatives with coordinate absolute values at most $`H\ge1`$. Distinct unoriented lines have stationary shares differing by at least

```math
 \Delta_H=\frac{1}{324\cdot216^5 H^{24}} .
```

To see this, subtract the shares for $`p,q`$. After clearing the common denominator, the numerator is the nonzero algebraic integer

```math
 N=\|q\|^2(u\cdot p)^2-\|p\|^2(u\cdot q)^2 .
```

Each conjugate of $`t`$ has modulus less than $`6/5`$. For every embedding $`\sigma`$, $`|\sigma(u)\cdot p|\le 6H`$ by the triangle inequality, and $`\|p\|^2\le3H^2`$. Hence every conjugate of $`N`$ has modulus at most $`216H^4`$. Its field norm is a nonzero integer. Bounding the other five factors gives $`|N|\ge(216H^4)^{-5}`$. The real denominator $`\|p\|^2\|q\|^2\|u\|^2`$ is at most $`324H^4`$. Division proves the bound.

This conservative estimate gives a testable distinction. If the measured share has absolute error strictly below $`\Delta_H/2`$, at most one candidate line can be consistent with it. For $`H=5`$, 104 fractional binary digits with error bounded by $`2^{-104}`$ suffice. This is a sufficient guarantee, with no optimality assertion.

**Exercise.** Give a reason that some loss of precision with growing $`H`$ is inevitable even for an ideal axis.

**Solution.** The $`(H+1)^2`$ vectors $`(1,i,j)`$ for integers $`0\le i,j\le H`$ give distinct lines. Their shares lie in the unit interval. For integer $`H`$, either two coincide or a neighboring pair has distance at most $`1/(H^2+2H)`$. No fixed positive separation works for all boxes. This conclusion is compatible with exact injectivity.
