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
