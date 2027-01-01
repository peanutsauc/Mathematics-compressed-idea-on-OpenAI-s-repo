# 12. Put the regulator inside a period matrix

[Contents](README.md) · [Previous · Counting directions](Alphabet.md) · [Analytic conclusion](Ray.md) · [Return to XV](Volume.md) · [MarkedPeriods.lean](../../lean/MarkedPeriods.lean)

We will compute the same regular value as in Chapter 10 by a second route. Ask what would happen if each unit of rank contributed a copy of the split torus. A torus has a zeta pole. Removing $`r`$ such poles would produce a zero of order $`r`$. But how can the torus know the heights of the rational points?

## 12.1 Set the normalization before computing any determinant

Begin with $`A/K`$, and pass to $`B=\operatorname{Res}_{K/\mathbb Q}A`$. The cycle computation of §8.2 identifies Euler factors. The [arithmetic comparison in NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L432-L456) is an additional input. It uses the summed Poincaré pairing, identification of the full localization kernels by Shapiro, and the product of the component counts over places above $`p`$. An integral basis in each Lie coordinate has covolume $`\sqrt{|D_K|}`$ with the stated complex measure. The period over $`K`$ includes $`|D_K|^{-\dim A/2}`$. The paper also invokes finiteness of the Tate–Shafarevich group from earlier work. None of the finite calculations below proves finiteness.

Rename the restriction of scalars $`A/\mathbb Q`$. Let $`g=\dim A`$, $`r=\operatorname{rank}A(\mathbb Q)`$, $`c_\infty=\#\pi_0 A(\mathbb R)`$, $`t,t^\vee`$ the rational torsion orders of $`A,A^\vee`$, $`s_A=\#\mathrm{Sha}(A/\mathbb Q)`$. Use integral bases modulo torsion $`P_j,Q_i`$ on the variety and its dual. Put $`H_{ij}=\langle P_j,Q_i\rangle`$ and $`R_A=|\det H|`$ in the summed convention. The target is

```math
           \mathcal B=\Omega(A) R_A\,\frac{s_A}{tt^\vee}\prod_p c_p(A).
```

The real volume $`\Omega(A)`$ counts every component. The empty determinant is 1. A rational basis spanning the free part over $`\mathbb Q`$ need not give the right regulator. Replacing $`P_1`$ by $`3P_1`$ triples the determinant. The same change must be accounted for in the integral lattice.

## 12.2 The extension produces the missing rows

Take the extension by $`\mathbb G_m^r`$ classified by the chosen $`Q_i`$ and push out by multiplication by one common positive even integer $`m`$. The fiber at $`x`$ consists of nonzero vectors in the Poincaré lines at $`(x,mQ_i)`$. By the [bounded lift input](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18048-L18069), $`m`$ can be chosen so that each $`P_j`$ has a rational lift $`\widetilde P_j`$ bounded at every finite place. Call the extension $`G`$.

The marked columns are $`g`$ real periods and $`r`$ logarithms of $`[2]\widetilde P_j`$. Doubling puts the lifts in the real identity component. The pushout by $`m`$ and the doubling of marks have different purposes.

**Shear lemma.** Replace the last $`r`$ Lie coordinates by logarithms of the norms of the corresponding Poincaré vectors after exponentiation. These functions are continuous and additive, hence real linear. They restrict to the original log coordinates on the torus. In a splitting the change is therefore lower triangular with identity diagonal blocks. Its determinant is 1.

Each period now has last coordinates zero. The finite log norms of the bounded lifts vanish, leaving the whole height in the negative real log norm. Bilinearity inserts one factor of 2 and one of $`m`$. Thus [S4's block matrix](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18080-L18106) and its absolute determinant are

```math
 P_G\ \longmapsto\
 \begin{pmatrix}\Pi_A&*\\0&-2mH\end{pmatrix},
 \qquad |\det P_G|=\frac{\Omega(A)}{c_\infty}(2m)^r R_A.
```

Only the connected real volume appears because periods parameterize the identity component. The Lean result `shear` expands the three-by-three determinant for $`g=1,r=2`$ before removing the shear. It verifies independence of both shear parameters and the upper right row.

## 12.3 Why two separate powers of two enter

The [definition of marked volume](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18108-L18143) uses $`|\det P_G|\prod_\ell\ell^{m_{\ell,G}}`$. The signed integers measure *fractional* lattices relative to a marked wedge in the inverse determinant line. First use the strict lattice, with exponents $`\beta_{\ell,G}`$ before local replacements.

For a group of order $`\ell^a`$ concentrated in degree $`j`$, the inverse determinant contributes $`\ell^{(-1)^j a}`$. Resolve a cyclic summand by multiplication by $`\ell^a`$ in degrees $`j-1,j`$, then use multiplicativity. This fixes the orientation. See the [integral computation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L1908-L1949), [marked basis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L1950-L1975) and [strict exponents](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L1978-L2037) in S3.

| Contribution | Factor across primes | Explanation |
|---|---|---|
| Degree 1 torsion | $`1/(2^r t)`$ | Signs in the split torus above the origin and torsion on the base |
| Degree 2 finite group | $`s_A`$ | Full localization kernel in the integral computation |
| Degree 3 torsion | $`1/(m^r t^\vee)`$ | Dual invariants, with the kernel of multiplication by $`m`$ on the divisible rank part |
| Free degree 1 basis | $`2^{-r}`$ | Marked columns project to twice an integral basis |
| Real components | $`c_{\infty,G}=2^r c_\infty`$ | Component term in degree 2, with the [real component count](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L982-L985) |

There is a potential trap in the last row. Let $`I`$ be the image of the filled degree-one group in the real component group $`L`$ at $`\ell`$. The degree-one index is divided by $`\# I`$, and the strict degree-two order contains $`\# L/\# I`$. The former is inverted. Both occurrences of $`\# I`$ therefore cancel. No surjectivity onto $`L`$ is assumed.

Multiplying the rows gives

```math
 \prod_\ell\ell^{\beta_{\ell,G}}
 =\frac{(2^r c_\infty)s_A}{(2^r t)(m^r t^\vee)}\,2^{-r}
 =\frac{c_\infty s_A}{(2m)^rtt^\vee}.
```

It cancels exactly the artificial indices in the real determinant. The sign torsion has canceled against components. The doubled free wedge cancels against the doubled real columns. Confusing these cancellations changes the coefficient by $`2^r`$.

## 12.4 Why puncturing multiplies by an inverse Euler polynomial

Let $`S`$ contain infinity, 2 and all bad primes, and write $`S_f`$ for its finite part. Define $`D_{A,S}(z)`$ as the product of the local **inverse** Euler factors at $`1+z`$ over $`S_f`$. Put $`b_S=\prod_{p\in S_f}(1-1/p)`$. Use the prescribed $`S_0`$ in the potential comparison below.

For $`Y`$ of dimension $`d`$, the [local index](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L2187-L2202) is $`v_\ell(p^d/N_p(Y))`$ at a puncture. **Removing** it from the exponent multiplies the volume by $`N_p(Y)/p^d`$. For $`A`$ the numerator counts the full rational special fiber. Lang's theorem makes the rational components equally large, so the factor is $`c_p(A)P_p(A,1)`$. For the split torus the factor is $`(p-1)/p`$. The extension contributes the product. All nontrivial component numbers occur in $`S_f`$. Thus the [punctured volume theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L2248-L2286) gives

```math
 \mathcal V_S(G)
 = \underbrace{|\det P_G|\prod_\ell\ell^{\beta_{\ell,G}}}_{\Omega R_A s_A/(tt^\vee)}
    \prod_{p\in S_f} c_p(A)P_p(A,1)(1-1/p)^r
 = \mathcal B D_{A,S}(0)b_S^r .
```

**Numerical audit.** These are invented inputs for checking factors, with no claim of a curve realizing them. Take $`g=1,r=2,m=4,\Omega=6,c_\infty=2`$, $`H=\left(\begin{smallmatrix}3&1\\1&2\end{smallmatrix}\right)`$, $`s_A=9,t=t^\vee=3`$ and $`\prod c_p=3`$. The regulator is 5. The period determinant is $`3\cdot64\cdot5=960`$. The strict multiplier is $`18/(64\cdot9)=1/32`$. Thus the strict volume is 30, and after the component numbers the target is 90. As a separate check, a local correction with $`P_p(A,1)=5/2`$, $`p=2`$, $`c_p=1`$ contributes $`(5/2)(1/2)^2=5/8`$. Restoring just that correction multiplies by $`8/5`$. The results `strict` and `full` check the additive bookkeeping, for example on valuations. They do not assign integer valuations to real periods.

## 12.5 How a circle measures the torus shift

A determinant gives a number in a marked basis. To compare it with a potential, S4 needs to know that a change of paths between volume lines contributes zero **in total**. This step is independent of the arithmetic multiplication above.

Let $`C`$ be the norm-one torus of $`\mathbb Q(i)/\mathbb Q`$ and $`\chi=\chi_{-4}`$. The real period $`2\pi`$ times the strict factor $`1/(4\cdot2)`$ is $`\pi/4`$. The denominators are Gaussian units and dual invariants. Local replacements yield

```math
 \mathcal V_S(C)=\frac{\pi}{4}\prod_{p\in S_f}(1-\chi(p)/p)
                  =L^S(\chi,1).
```

The analytic computation uses $`\zeta_{\mathbb Q(i)}=\zeta L(\chi,\cdot)`$. The class number formula gives residue $`2\pi/(4\sqrt4)=\pi/4`$ for the quadratic field and 1 for $`\mathbb Q`$. Also $`z\zeta^S(1+z)`$ has value $`b_S`$ at zero. See [S4, the two tori](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18267-L18307).

Write $`\rho_{v,Z}`$ for the translation between the marked path and local coordinates for $`Z`$. The comparison of potentials for $`C`$ gives $`\sum_v\rho_{v,C}=\log|L^S(\chi,1)|-\log\mathcal V_S(C)=0`$. Now follow [S4's path comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18335-L18385).

1. Put the abelian variety, the extension and both tori on a common system. The cited comparison provides a volume-preserving arithmetic isomorphism on the Lie quotients of the two tori. The tori themselves have different Euler factors.
2. Split the determinant by the Lie exact sequence. On the abelian part use Chapter 10's descended coordinates. On each torus part use that comparison and then the marked path for $`C`$. A change of splitting contributes a shear.
3. Go forward by the marked path for $`G`$ and back by the path just built. The local translation of the loop is $`\rho_{v,G}-r\rho_{v,C}`$. The product formula gives $`\sum_v\rho_{v,G}=r\sum_v\rho_{v,C}=0`$.

This uses coordinates on $`A`$ alone and avoids the elliptic calibration in this deduction. The finite identity `transfer` checks the last substitution. The arithmetic loop and the identifications giving its translation are essential additional results.

## 12.6 The final subtraction

The shift comparison gives a limit in planar density for $`\Psi_G/2`$. The cited regularity and comparison results give its harmonic representative with that value at zero. A density limit by itself does not imply harmonicity. For instance $`|z|^2`$ tends to zero even pointwise and has Laplacian 4.

Use the [identity of potentials](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L18294-L18307)

```math
 P_A(z)-r\log|z|=
 \tfrac12\Psi_G(z)-\log|D_{A,S}(z)|-r\log|z\zeta^S(1+z)|.
```

Both factors inside the logarithms on the right are holomorphic units near zero. The regular value is therefore

```math
 \log(\mathcal B D_{A,S}(0)b_S^r)-\log D_{A,S}(0)-r\log b_S
      =\log\mathcal B.
```

This is exactly the input of [Chapter 8, §8.5](Ray.md). The [last comparison in NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L458-L507) identifies the log modulus on the overlap. The positive real branch fixes the sign. For rank zero the same proof uses an empty torus and leaves the phase question intact.

## 12.7 Reconstruct the proof with the book closed

1. Suppose only the inverse-coordinate injection of §10.1 is known. Which constant remains? Write the cone and give its cohomology degrees.
2. Starting with the period determinant, derive the exponent of 2 in the strict factor without using the final formula. Explain the roles of $`I`$ and $`L`$.
3. Enlarge the puncture set by a good prime $`p`$ where the comparison is available. Compute the ratios for the marked volume, omitted polynomial and punctured zeta residue. Prove invariance of the restored answer.
4. Remove the zero-free continuation from the hypotheses. Exhibit two units consistent with every real volume calculation.
5. Explain which implication in [XV, Theorem 4.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L1319-L1364) can now use NF, and identify the separate task of obtaining an independent comparison from the curve.

**Answer key.** The cone has just the degree-zero cokernel and the exponential of its length survives over the rational base. At 2 the strict exponent is $`v_2(c_\infty s_A)-r-rv_2(m)-v_2(tt^\vee)`$ by §12.3. The three ratios are $`P_p(A,1)(1-1/p)^r`$, $`P_p(A,1)`$ and $`1-1/p`$. The first divided by the second and the $`r`$th power of the third is one. Without a branch comparison, $`u`$ and $`-u`$ give the same volumes. Finally NF supplies the numerical identity used to evaluate the curve volume. Using that evaluation as evidence for the same numerical identity would be circular. The independent construction proposed in [Chapter 7](Volume.md) remains a separate problem.
