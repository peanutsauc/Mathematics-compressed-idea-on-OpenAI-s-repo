# 3. From exact samples to a harmonic germ

## 3.1 What the samples must determine

We now enter the elliptic proof in paper V of the December 25 series. This is an independent line of argument. The cut estimate in Chapter 2 is not a hypothesis of this chapter. The common question is when a small discrepancy becomes an exact identity.

Use natural logarithms. Let $`A`$ range over a fixed finite list of elliptic curves over $`\mathbb Q`$ containing the reference $`E_*\colon y^2=x^3-x`$. Fix the same system of auxiliary choices and the same finite omission set $`S`$ throughout. Write $`z=s-1`$ and let $`L_A^S`$ omit the finite Euler factors at $`S`$. The arithmetic construction produces real section potentials $`\Phi_{A,S}`$ with possible logarithmic singularities. Define
```math
g_A(z)=\log|L_A^S(1+z)|-\tfrac12\Phi_{A,S}(z),\qquad
h_A=g_A-g_{E_*}.
```
The goal is $`h_A=0`$ as locally integrable functions. Knowing that $`g_A`$ and $`g_{E_*}`$ both tend to zero far to the right would leave infinitely many possibilities. Knowing their difference at every positive integer would still be insufficient for general harmonic functions.

**The mathematical division of labor.** The arithmetic construction supplies rational values with controlled denominators for $`\exp h_A(n)`$. The geometric and analytic constructions supply a domain, harmonic representatives, reflection and growth estimates. We prove the implications from these inputs. In particular we give the local linear algebra that produces full fibers, the progression argument, and the sampling uniqueness proof. The existence of the common section system and the global determinant divisibility theorem are research inputs. Their statements are recorded where used.

**A diagnostic.** On the right half-plane the function $`\Re(e^{-z}\sin\pi z)`$ is harmonic, symmetric under conjugation and zero at the positive integers. It tends to zero along the positive real ray, but is nonzero inside. Its growth on vertical lines is exponential. A proof that invokes the identity theorem directly on the integers has lost the crucial assumption.

## 3.2 Why a reciprocal determinant occurs

Let $`R`$ be a commutative local domain with maximal ideal $`\mathfrak m`$, residue field $`\kappa`$ and fraction field $`K`$. Consider a two-term cochain complex of finite free modules
```math
R^{d+2}\xrightarrow{\partial} R^d
```
in degrees one and two. Suppose $`u,v`$ are cycles independent after reduction modulo $`\mathfrak m`$, and $`\partial_K`$ is onto. For a free module $`P`$ of rank $`r`$ write $`\det P=\bigwedge^r P`$. Set
```math
\mathcal D=\det R^{d+2}\otimes(\det R^d)^{-1},
```
where inverse denotes the dual line. The exact sequence over $`K`$ identifies $`\det\ker\partial_K`$ with $`\mathcal D_K`$.

**Lemma 3.1 (fullness criterion).** If the image of $`u\wedge v`$ under this identification belongs to the lattice $`\mathcal D`$, then $`\partial`$ is onto over $`R`$ and the reduced cycles form a basis of the entire kernel on the special fiber.

**Proof.** Complete the two reduced vectors to a basis and lift the remaining $`d`$ vectors to $`w_1,\dots,w_d`$. The resulting determinant is nonzero modulo $`\mathfrak m`$, hence a unit. The columns give a basis over $`R`$. With respect to it the differential has matrix $`(0\mid B)`$ with $`B`$ square and invertible over $`K`$.

Fix a target basis $`e_1,\dots,e_d`$. The isomorphism of determinant lines sends $`u\wedge v`$ to
```math
(u\wedge v\wedge \widetilde e_1\wedge\cdots\wedge\widetilde e_d)
\otimes(e_1\wedge\cdots\wedge e_d)^* .
```
Changing lifts adds combinations of $`u,v`$ that disappear in the wedge. Choose the lifts with columns $`w B^{-1}`$. Relative to the integral basis of the determinant line the coordinate is $`1/\det B`$. Regularity puts this reciprocal in $`R`$. Since $`\det B\in R`$ as well, it is a unit. Reduction of $`B`$ is invertible. The first two columns are therefore exactly the kernel on the special fiber.

**Counterexample.** Over $`k[[t]]`$, take $`(0,0,t)`$. The first two standard vectors are independent even modulo $`t`$, but the special kernel has dimension three. The missing information is visible as the pole $`1/t`$. Reversing the determinant convention would wrongly make the obstructing coordinate look regular.

## 3.3 From local fullness to a common denominator

**Input V.** At a good auxiliary prime and an integer weight $`n\ge2`$, the manuscript constructs the local model of Lemma 3.1. The period calculation gives independence after specialization. Its cyclotomic determinant divisibility gives regularity of the wedge in the specified integral line. Lemma 3.1 yields fullness there. Transfer of fullness to the other finite primes and finite support of the relative indices require the comparison results of paper C4. No argument about a single local matrix proves that transfer.

Write $`B^S_n(A)`$ for the product of the real period determinant and the finite index factors of the full marks. This is a higher-weight volume. Reserve $`\mathcal B(A)`$ for the central BSD quantity. The sample formula and determinant comparison supply
```math
R_A(n)=e^{h_A(n)}=
\frac{L_A^S(1+n) B^S_n(E_*)}{L_{E_*}^S(1+n) B^S_n(A)}
\in \mathbb Q_{>0}.
```
The required valuation inputs have the following form. Outside a fixed finite set $`\Sigma`$, $`v_p(R_A(n))\ge0`$. At $`p\in\Sigma`$, the difference defining this valuation is locally constant on a sufficiently small congruence neighborhood of a given weight $`n_0`$, possibly after fixing its branch. These assertions jointly use the good-prime divisibility and the stronger unit statement for the reference.

**Lemma 3.2 (one subprogression).** Under these inputs, inside every progression $`n=n_0+aj`$, $`j\ge0`$, $`a>0`$, $`n_0\ge2`$, there is an infinite subprogression and one $`b\in\mathbb Z_{>0}`$ with $`bR_A(n)\in\mathbb Z`$ for every listed curve and every weight of the subprogression.

**Proof.** For each exceptional prime and curve take a step $`m_{p,A}`$ keeping the branch and the required precision. With a nonvanishing continuous coordinate $`f`$ the valuation is locally constant because $`|f(n)-f(n_0)|_p<|f(n_0)|_p`$ forces equal norms. Take the common multiple $`M`$ of all these steps and $`a`$. No compatibility problem arises since all classes contain $`n_0`$. On $`n_0+Mj`$ take
```math
b=\prod_{p\in\Sigma}p^{\max(0,\max_A -v_p(R_A(n_0)))} .
```
The rational numbers $`bR_A(n)`$ now have no prime in their reduced denominators.

## 3.4 Why the limits become exact

**Lemma 3.3 (grid isolation).** Suppose $`R_j\in b^{-1}\mathbb Z`$ for a fixed positive integer $`b`$ and $`R_j\to1`$. Then $`R_j=1`$ for all sufficiently large $`j`$.

**Proof.** Once $`|R_j-1|<1/b`$, the integer $`bR_j-b`$ has absolute value strictly less than one. It is zero. At the non-strict threshold $`1+1/b`$ would be a counterexample.

**Worked example.** Suppose the only exceptional primes are two and three. On one progression the worst valuations are $`-2`$ and $`-1`$ respectively. Then $`b=12`$. A rigorous enclosure $`0.94<R_j<1.06`$ forces equality for that sample. A small floating-point residual without a proven denominator is insufficient. If the denominator varies freely the sequence $`1+1/j`$ defeats the inference.

**Application.** The decay input in Section 3.6 will give $`h_A(R)\to0`$, so $`e^{h_A(n)}\to1`$ on the subprogression. Apply Lemma 3.3 and take the largest threshold over the finite list. Positivity and the real exponential give $`h_A(n)=0`$ on a common tail.

**Why every progression was useful.** For harmonic continuation one good progression suffices. For specialization at a fixed prime and a prescribed character $`k`$ we may need a different one. Suppose two determinant coordinates are regular and nonzero at $`k`$. Choose a branch and an integer step small in the $`p`$-adic metric that keeps both valuations fixed. Integer samples in that neighborhood can be arbitrarily large in the ordinary metric. If equality of their valuations holds at even one such exact sample, it holds at $`k`$. In Chapter 5 we exploit this with $`k=0`$ separately for every prime.

The two notions of closeness here should be kept distinct. High real weight supplies a small analytic error. Nearness to a fixed character supplies a stable arithmetic valuation. An arithmetic progression can arrange both simultaneously.

## 3.5 The chart and the cost of differentiation

Define
```math
\phi(t)=t-1+\sqrt{1+t}-\sqrt2,\qquad
U_\sigma=\phi(\{\Re t>\sigma\}),\qquad O=U_{1/2},
```
using the principal square root. The positive ray including zero lies in $`O`$ since $`\phi(1)=0`$ and the function increases on the positive real line. The shift was chosen so the center is an interior point.

**Lemma 3.4.** On $`\Re t>1/2`$ one has $`|\phi(t)-\phi(u)|\ge|t-u|`$. The open disk of radius $`\Re t-\sigma`$ about $`\phi(t)`$ lies in $`U_\sigma`$ when $`\Re t>\sigma\ge1/2`$.

**Proof.** For distinct $`t,u`$ the divided difference is
```math
1+\frac{1}{\sqrt{1+t}+\sqrt{1+u}}.
```
The second term has positive real part. This gives the bound, injectivity and a nonzero derivative. Any sequence whose images approach a finite boundary point is bounded by the bound with one variable fixed. A convergent subsequence has limit on the boundary line, since an interior limit would have interior image. The divided-difference estimate extends to this line. Hence every boundary point is at the asserted distance or farther. This proves the disk claim.

**Lemma 3.5 (interior derivative).** For a harmonic real function $`h`$ on a neighborhood of a closed disk of radius $`\rho`$, one has
```math
|(h_x-ih_y)(z_0)|\le \frac{4}{\pi\rho^3}
\int_{|z-z_0|<\rho}|h(z)|\,dA(z).
```
Indeed center the disk at zero. Take a harmonic conjugate on the disk and write $`h=\Re\sum_{n\ge0}a_n z^n`$. Integrating $`h(z)\bar z`$ over the disk kills every term except $`a_1 z/2`$. The result is $`a_1\pi\rho^4/4`$ and $`a_1=h_x(0)-ih_y(0)`$. Bound $`|\bar z|`$ by $`\rho`$. Expansion first on smaller disks and passage to the limit avoids any boundary-series issue.

This lemma turns information about absolute area averages into pointwise control of a holomorphic derivative. No global choice of harmonic conjugate is needed.

## 3.6 Sampling uniqueness with all hypotheses visible

**Theorem 3.6.** Let $`h`$ be locally integrable on $`O`$, with a harmonic representative off a locally finite subset, harmonic on a whole $`U_\sigma`$ for sufficiently large $`\sigma`$, and invariant there under conjugation. Assume that the integrals of $`|h|`$ on radius $`1/2`$ disks centered in $`U_{\sigma+1}`$ are bounded by $`C(1+|z|)^N`$ at center $`z`$. If $`h`$ vanishes on the tail of a real arithmetic progression of positive step, it is zero almost everywhere on $`O`$.

**Decay supplement.** If the absolute area means on the disks of radius $`R/4`$ centered at $`R`$ tend to zero, then $`h(R)\to0`$. Indeed the real solution of $`\phi(t)=R`$ satisfies $`t\sim R`$ because the square root term is $`O(\sqrt t)`$. The disks eventually lie in $`U_\sigma`$ by Lemma 3.4. The mean-value property proves the assertion. This decay is needed to obtain the zeros in Section 3.4. Once the zeros are given, the proof below does not need it again.

**Proof, first step.** Put $`F=h_x-ih_y`$ on $`U_\sigma`$. The Cauchy–Riemann equations follow from harmonicity and equality of mixed partials. Between consecutive real sample zeros, Rolle's theorem gives a real $`x_j`$ with $`h_x(x_j)=0`$. Reflection $`h(x,-y)=h(x,y)`$ gives $`h_y(x_j)=0`$. Hence $`F(x_j)=0`$. The points are distinct and $`x_j\sim aj`$ for sample spacing $`a`$.

For $`\Re t>0`$ consider
```math
H(t)=\frac{F(\phi(t+\sigma+1))}{(1+t)^M}.
```
The numerator is holomorphic and has growth $`O((1+|t|)^N)`$ by Lemmas 3.4 and 3.5 and the linear growth of $`\phi`$. Since $`|1+t|^2\ge1+|t|^2`$, any integer $`M\ge N`$ makes $`H`$ bounded. Its real zeros $`t_j=\phi^{-1}(x_j)-\sigma-1`$ are eventually positive and $`t_j\sim aj`$. We have reduced the problem to a precise question about bounded holomorphic functions. The zeros approach the boundary, which is why the ordinary identity theorem cannot yet be applied.

## 3.7 A proof of the disk zero condition

**Lemma 3.7.** The nonzero zeros $`w_j`$ of a bounded holomorphic function $`f`$ on the unit disk, counted with multiplicity, satisfy $`\sum_j(1-|w_j|)<\infty`$ unless $`f`$ vanishes identically.

**Proof.** Remove a finite-order zero at the origin by dividing by the appropriate power of $`w`$. The quotient is still bounded, by compactness near zero and direct estimation outside a smaller disk. Write $`f`$ for the quotient, with bound $`M`$ and $`f(0)\ne0`$.

Choose $`0<r<1`$ with no zero on the circle of radius $`r`$. There are finitely many zeros inside. For each use the factor
```math
b_{\alpha,r}(w)=\frac{r(w-\alpha)}{r^2-\bar\alpha w}.
```
It has modulus one on the circle, vanishes simply at $`\alpha`$ and has $`|b_{\alpha,r}(0)|=|\alpha|/r`$. Dividing by the finite product removes the zeros. The logarithm of the modulus of the resulting function is harmonic on the closed disk and its mean on the circle is at most $`\ln M`$. Evaluating at zero gives
```math
\sum_{|\alpha|<r}\ln(r/|\alpha|)\le \ln M-\ln|f(0)|.
```
Let $`r`$ increase to one along admissible radii. Monotone convergence and $`-\ln x\ge1-x`$ give the result.

**Completion of Theorem 3.6.** The Cayley map $`w=(t-1)/(t+1)`$ sends the right half-plane to the disk. For the eventually real $`t_j>1`$ one has $`1-|w_j|=2/(1+t_j)`$. The sum diverges by comparison to the harmonic series. Apply Lemma 3.7 to $`H`$ composed with the inverse Cayley map. Thus $`H=0`$. By holomorphic uniqueness $`F=0`$ on the connected right chart, and $`h`$ is constant there. A single sample zero fixes the constant.

Removing a locally finite set from the planar domain leaves it path connected. A compact polygonal path meets only finitely many exceptional points and can detour around them in small disks. Harmonic unique continuation therefore gives zero on the entire regular part. The exceptional set has area zero, yielding the claimed equality in local $`L^1`$.

## 3.8 What data can fail to determine

**Remove reflection.** The function $`h(z)=\Im z`$ vanishes at all real samples and has polynomial growth. Its normal derivative does not vanish on the axis. If decay of area means is desired as well, use $`h(z)=\Im(1/(1+z))`$ on the chart. Its pole is outside $`O`$, and on the large real disks its magnitude is $`O(1/R)`$.

**Thin the sample set.** Replace the arithmetic progression by $`x_j=2^j`$. For $`\Re z>0`$ the product
```math
B(z)=\prod_{j\ge1}\frac{2^j-z}{2^j+z}
```
converges locally uniformly because the factors differ from one by a summable sequence on compact sets. Every factor has modulus at most one there and is real on the positive ray. The product is nonzero at $`z=1`$ since none of its factors vanishes there and their deviations are summable. On $`O`$ the same product extends holomorphically since $`\Re z>-1`$ there, as follows from the chart formula. The function $`\Re(B(z)/(1+z))`$ has reflection symmetry, the required right-chart bounds and all the thinned sample zeros. This example explains exactly why the divergent zero sum matters.

**Input V and C4.** For the specified common choices the manuscripts supply harmonicity off the exceptional set, harmonicity far to the right, reflection, and area bounds for the potentials. The bounded Euler logarithms far to the right follow from absolute convergence. Their decay follows by domination of the absolutely convergent series. These facts place the differences $`h_A`$ under the decay supplement and Theorem 3.6. Establishing the bounds for the synthetic potentials is an independent research task.

**Conclusion.** The grid argument now gives a progression of actual zeros. The theorem gives $`g_A=g_{E_*}`$ in local $`L^1`$. On any open region where both representatives are harmonic, this is pointwise equality by continuity. At a singular point there is no such conclusion until the appropriate combination is extended. The distinction is critical at $`z=0`$.

## 3.9 Restoring factors and cancelling the common term

Write $`D_{A,S}(z)`$ for the product of reciprocal local Euler factors at the omitted finite places, evaluated at $`1+z`$. Thus $`L_A^S=L_A D_{A,S}`$. Define the restored half-potential
```math
P_A(z)=\tfrac12\Phi_{A,S}(z)-\ln|D_{A,S}(z)|.
```
The sign is fixed by substitution. One has $`g_A=\ln|L_A|-P_A`$ where the arguments of $`L_A`$ are $`1+z`$. At zeros and poles interpret this as a locally integrable equality. A local factor $`(z-z_0)^m u(z)`$ with $`u`$ holomorphic and nonzero has logarithmic absolute value $`m\ln|z-z_0|+\ln|u|`$, locally integrable by polar coordinates.

**Theorem 3.8 (relative comparison under the recorded inputs).** If integers $`n_i`$ satisfy $`\sum_i n_i=0`$, then
```math
\ln\left|\prod_i L_{E_i}(1+z)^{n_i}\right|=\sum_i n_iP_{E_i}(z)
\qquad\text{in }L^1_{\rm loc}(O).
```
Indeed $`\sum_i n_i g_{E_i}=(\sum_i n_i)g_{E_*}=0`$. This uses no assumption about the ranks. For unequal total exponents the common function remains.

**Two logically different cancellations.** At a regular central quotient we also need $`\sum_i n_i r_i=0`$ where $`r_i`$ are the orders at one. This kills the coefficient of $`\ln|z|`$. It is independent of the first condition. For ranks $`(2,0,1)`$ the vector $`(1,-1,0)`$ has exponent sum zero and order sum two. The vector $`(1,0,-2)`$ has order sum zero and exponent sum $`-1`$. Their common constraint has primitive vector $`(1,1,-2)`$. This explains the particular exponents of the conductor-389 quotient before computing any special values.
