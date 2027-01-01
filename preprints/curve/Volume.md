# 7. Strong BSD as a comparison of two volumes

[Contents](README.md) · [Previous · Heights](Heights.md) · [Next · The numerical input](Ray.md) · [Earlier BSD study](../bsd/README.md)

What would it take to prove the leading coefficient formula *starting* with the arithmetic tensor curve? Paper XV is particularly useful because its Theorem 4.1 states both directions. We will keep two computations separate until their last line.

Let $`A/F`$ be an abelian variety in the setting of XV. Put $`g=\dim A`$, $`n=[F:\mathbb Q]`$, $`r=\operatorname{rank}A(F)`$, $`M=A(F)`$ and $`M'=A^\vee(F)`$. Use geometric Frobenius on first cohomology and include all finite Euler factors. Throughout the comparison assume the order formula and finiteness of $`\mathrm{Sha}(A/F)`$. The point of this chapter is to track what is still needed after granting them.

## 7.1 The determinant calculation

Write $`z=s-1`$. With the normalizations of [XV, Proposition 2.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L654-L665) the full determinant is $`D_A(z)=g_{\mathbb C}(1+z)^{ng}L(A/F,1+z)`$. The point forms span the stationary space of dimension $`r`$. A zero mode contributes $`z/(2\pi)`$. Removing those factors gives

```math
 D_A^*(0)=\lim_{z\to0}\left(\frac{2\pi}{z}\right)^r D_A(z)
        =(2\pi)^{r-ng}\frac{L^{(r)}(A/F,1)}{r!}.
```

The two exponents have different origins. The positive one comes from removing stationary modes. The negative one is the archimedean normalization. See [the guide's description of the restricted time generator](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L1382-L1398). The regularization and identification of the full determinant with the completed analytic object are major inputs. Taking this limit just explains the bookkeeping once they are available.

**Check.** For $`n=g=1,r=2`$ and $`L(1+z)=7z^2+O(z^3)`$, the answer is $`14\pi`$. Substituting the second derivative directly would double the answer. For rank zero one removes no factors and still retains $`(2\pi)^{-ng}`$.

## 7.2 Why the regulator first appears downstairs

For the [two groups in XV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L817-L840) the same choice of Lebesgue measure on $`V=M\otimes\mathbb R`$ is used twice. Let $`C`$ be the covolume of the free point lattice in that measure. Let $`H`$ denote the field-summed Poincaré height matrix in free bases of $`M,M'`$, with convention that $`Hx`$ gives the pairings of $`x`$ against the chosen dual-side basis. Write $`R=|\det H|`$.

The first group is $`G_1=\operatorname{Hom}(M',\mathbb R/\mathbb Z)`$. In coordinates the character of $`x`$ has values $`2\pi Hx`$ modulo integers. Its period lattice is $`(2\pi H)^{-1}\mathbb Z^r`$. Each character on the finite torsion subgroup extends to the whole group, giving one component. Thus

```math
 \operatorname{vol}G_1=C\frac{\#M'_{\rm tors}}{(2\pi)^r R}.
```

In rank one the period of the circle in the coordinate $`x`$ is $`1/(2\pi|h|)`$. A larger height makes that circle shorter. This is why putting the regulator in the numerator here would be a sign of a mistaken change of variables.

The second group $`G_2`$ uses locally soluble torsors, choices of points at every completion and an affine coordinate for $`V`$. Restrict the latter to a half-open fundamental parallelepiped. The free part is accounted for by $`C`$. Torsion translates the remaining marks freely, so one divides by its size. The locally soluble torsor classes supply the finite Sha factor. With XV's local measure comparison, [Theorem 3.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L1143-L1178) gives

```math
 \operatorname{vol}G_2=C\frac{\#\mathrm{Sha}(A/F)}{\#M_{\rm tors}}\,
      (2\pi)^{-ng}\Omega_F(A)\prod_{v\nmid\infty} c_v(A).
```

Local Tamagawa numbers and periods enter through that measure calculation. The quotient cancels $`C`$. It also moves the regulator upstairs and the torsion of the dual variety downstairs. One should retain both torsion groups until a specific identification is given.

## 7.3 A change of basis is an arithmetic test

Use the illustrative height matrix $`H=\begin{pmatrix}3&1\\1&2\end{pmatrix}`$. Its determinant is five. With $`U=\begin{pmatrix}1&1\\0&1\end{pmatrix}`$ the new matrix $`U^{\mathsf T}HU=\begin{pmatrix}3&4\\4&7\end{pmatrix}`$ still has determinant five. With $`U=\operatorname{diag}(2,1)`$ the new matrix has determinant twenty. One has used an index-two sublattice in both arguments. On only one side the determinant would instead be ten.

This example diagnoses a failure that rank and positivity cannot detect. A list of independent points can span the correct real subspace and still have the wrong regulator. More generally under independent changes $`U,V`$ the absolute determinant picks up $`|\det U|\,|\det V|`$. A common rescaling of all heights by $`t>0`$ contributes $`t^r`$. This is why field-averaged and field-summed heights are not interchangeable.

## 7.4 Where the numerical formula enters

Write $`L^*=L^{(r)}(A/F,1)/r!`$ and put

```math
 B_A=\frac{\Omega_F(A)\,R\,\#\mathrm{Sha}(A/F)\prod_{v\nmid\infty} c_v(A)}
             {\#M_{\rm tors}\,\#M'_{\rm tors}}.
```

We have separately obtained $`D_A^*(0)=(2\pi)^{r-ng}L^*`$ and $`\operatorname{vol}G_2/\operatorname{vol}G_1=(2\pi)^{r-ng}B_A`$. The common nonzero constant yields the biconditional

```math
 D_A^*(0)=\frac{\operatorname{vol}G_2}{\operatorname{vol}G_1}
                    \quad\Longleftrightarrow\quad L^*=B_A .
```

Read [XV, Theorem 4.1 and its proof](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L1319-L1364). The authors invoke [the December 25 number-field BSD paper](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf) in the direction from right to left. They check the same Frobenius convention, summed heights, all real components and the use of $`2\,dx\,dy`$ in each complex coordinate. This is a valid use of an earlier result if granted. Citing the resulting left side in a proposed independent derivation of the right side would reuse the desired equality.

## 7.5 Can deleting bad places help?

Take any finite $`B`$ containing all archimedean places. [The omission formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L744-L754) changes the starred determinant by $`\prod_{v\in B}\delta_v(0)`$. The arithmetic mass changes by the same factor, and all factors are nonzero. Thus even one such partial comparison implies the full numerical formula. A vanishing multiplier would destroy the converse, as $`0\cdot3=0\cdot5`$ illustrates.

**Research exercise.** Suppose a new construction gives an isomorphism of the two real determinant lines. What is missing?

**Solution.** Every pair of one-dimensional real spaces admits an isomorphism. Rescaling by any positive number preserves invertibility. One must compare the specified elements or norms, including integral indices, torsion, periods and local factors. A useful independent target is a measure-preserving comparison for a single admissible set $`B`$ constructed without assuming the numerical formula. The biconditional explains both its potential and its difficulty. This chapter does not supply that construction.

[VolumeUnits.lean](../../lean/VolumeUnits.lean) checks rank-two determinant multiplication, scaling, polarization and cancellation of a list of positive factors in elementary coefficient systems. These tests protect the normalization argument. They do not construct a regularized determinant or prove strong BSD.
