# 8. How the Euler product reaches the center

[Contents](README.md) · [Previous · The volume identity](Volume.md) · [Next · Prime graphs](Trace.md)

The last chapter stopped where the proof of [XV, Theorem 4.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.tex#L1319-L1364) invoked numerical BSD. This chapter follows that citation into the [December 25 number-field paper](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L122-L170), abbreviated **NF**. We use **S2**, **S3** and **S4** for the second, third and fourth papers of *Synthetic arithmetic cohomology*. The numbers refer to titles. Internal bibliography keys in the TeX sources use another numbering system.

**Reading contract.** We reconstruct deductions inside the cited manuscripts and identify where stronger inputs enter. A theorem used from another paper is an input to the argument here. In particular the analytic estimate in §8.3, the local-to-global comparison of potentials, and finiteness of the Tate–Shafarevich group have separate proofs. Our finite calculations do not verify them.

## 8.1 Three questions about the same Taylor coefficient

For an abelian variety $`A/K`$, write $`r=\operatorname{rank} A(K)`$, $`z=s-1`$, and let $`\mathcal B(A/K)>0`$ denote the arithmetic side with the [period conventions of NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L155-L191). We want a holomorphic unit $`u`$ at zero with

```math
             L(A/K,1+z)=z^r u(z),\qquad u(0)=\mathcal B(A/K).
```

There are three tasks. Find the exponent. Compute the absolute value of the unit. Identify its phase relative to the Euler product. They can fail separately. The germs $`3z^2,-3z^2,5z^2`$ have the same order. Only the first two have the same log modulus. Evaluating a product of positive local factors at one would appear to settle the sign. Try that reasoning on [the paper's counterexample](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L193-L209), $`\zeta(s-1/2)`$. Every local factor is positive at one, but continuation along the ray encounters a pole at $`3/2`$. The continued value $`\zeta(1/2)`$ is negative since the alternating eta series is positive and $`1-2^{1-1/2}<0`$.

The statement needed here concerns a particular analytic domain. It is enough to construct a zero-free function for $`\operatorname{Re}s>1`$, then attach a disk about one on which the normalized function is a unit. No functional equation is used to choose the sign.

## 8.2 Why restriction of scalars preserves every local factor

Set $`B=\operatorname{Res}_{K/\mathbb Q}A`$. It satisfies $`B(\mathbb Q)=A(K)`$. In the induced cohomology representation consider a prime $`v\mid p`$ with ramification index $`e`$ and residue degree $`f`$. The $`ef`$ embeddings associated to this place break into $`f`$ inertia orbits. An invariant vector on an orbit is determined by one value fixed by the stabilizer. Geometric Frobenius on these copies is a cycle, and the return operator is $`F_v`$ on the local inertia invariants. See [NF's calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L314-L341).

**Cycle lemma.** If $`C(x_1,\ldots,x_f)=(F x_f,x_1,\ldots,x_{f-1})`$ on a direct sum of copies of a finite-dimensional space, then

```math
                  \det(I-TC)=\det(I-T^f F).
```

For $`f=1`$ this is immediate. Otherwise use the last $`f-1`$ equations $`x_j-Tx_{j-1}`$ to eliminate $`x_2,\ldots,x_f`$ in the first. The eliminated block is triangular with identity diagonal. The remaining coefficient is $`I-T^f F`$. This proof allows singular $`F`$ and has no diagonalizability assumption.

At $`T=p^{-s}`$ the right side uses $`q_v^{-s}`$. Multiply over $`v`$. The factor $`e`$ has disappeared **before** taking the determinant. For one scalar block with $`e=3,f=2`$ and return $`a`$ the polynomial is $`1-aT^2`$. Raising this polynomial to the third power would count the inertia orbit three times. The argument uses inertia invariants at bad places as well.

## 8.3 What cancellation is actually needed

Take the trace $`c`$ on $`V_\ell B`$, and use arithmetic Frobenius on this module. At a good prime its trace $`c_p`$ agrees with the geometric first-cohomology convention used above. The [smooth trace proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L780-L805) has a hypothesis on the span of the translates $`c(h\,\cdot)`$. No nonnegative integral power of the cyclotomic character may lie in this span.

**Why one good prime suffices for this test.** Choose one such Frobenius $`F`$ away from $`\ell`$. Let $`D`$ be its characteristic polynomial on the Tate module. Right translation by $`F`$ acts by inserting successive matrix powers into the trace. Cayley–Hamilton shows that $`D(R_F)`$ kills every translate, hence their span. On the $`j`$th cyclotomic power it acts as $`D(p^j)`$. All the roots have modulus $`\sqrt p`$, which differs from $`p^j`$ for every nonnegative integer $`j`$. This proves the exclusion. It does not prove cancellation. [NF applies the proposition at this point](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L343-L370).

For every compact support interval and every $`\varepsilon>0`$ the needed estimate gives a finite $`k`$ and a uniform constant with

```math
 \left|\sum_{p\ \mathrm{good},\ p\ne\ell}
        \frac{\log p}{p} c_p\,\psi(\log(p/X))\right|
      \le C X^\varepsilon\|\psi\|_{C^k}.
```

Compare the $`O(\sqrt X)`$ available by the triangle inequality. The gain recovers precisely the missing half-plane of convergence for a logarithm. [Chapter 9](Trace.md) opens the proof of this estimate.

## 8.4 A partition of unity in log scale

Choose a smooth nonnegative bump $`b`$ supported in $`[-1,1]`$ and positive inside. Put $`w(t)=b(t)/\sum_{j\in\mathbb Z} b(t-j)`$. The denominator is positive and periodic. Thus the integer translates of $`w`$ sum to one. Fix a compact set $`D`$ in the half-plane $`\operatorname{Re}s>1`$ and write $`\delta=\min_D(\operatorname{Re}s-1)>0`$.

For $`m\ge2`$ use $`X=e^m`$ and

```math
 \psi_{m,s}(t)=\frac{w(t)e^{(1-s)t}}{m+t}.
```

Every derivative up to the fixed order $`k`$ is $`O_{D,k}(1/m)`$. Indeed the derivatives of the exponential are uniformly bounded on the support and the $`j`$th derivative of the reciprocal is bounded by $`j!/(m-1)^{j+1}`$. At $`t=\log p-m`$ the denominator cancels $`\log p`$. Multiply the estimate by $`X^{1-s}`$ and choose $`\varepsilon=\delta/2`$. The first-power windows converge normally, with tail after $`m=M-1`$ bounded by

```math
 \frac{C_D\,e^{-\delta M/2}}{M(1-e^{-\delta/2})}.
```

The constant and the derivative order can depend on the compact set. This proves local uniform convergence of the **window sums**. It does not justify arbitrary rearrangement of the prime series. Agreement in absolute convergence determines the continuation. For $`j\ge2`$, summing $`p^{-j(\operatorname{Re}s-1/2)}/j`$ costs $`O_D(p^{1-2\operatorname{Re}s})`$ per prime. The latter is summable. The omitted finite factors admit logarithms on this domain by the local root bounds. This gives [the logarithm constructed in NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L372-L392). Reflection from the absolutely convergent region makes it real on the positive ray, so its exponential is strictly positive there.

## 8.5 Recover the unit from a potential

This is the final step of [NF's second deduction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L458-L507). Assume the restored half-potential has a representative

```math
                 P_B(z)=r\log|z|+H(z)
```

in local $`L^1`$ on a disk, with $`H`$ harmonic and $`H(0)=\log\mathcal B(A/K)`$. Also assume the cited comparison theorem on the connected overlap, identifying $`P_B`$ almost everywhere with the log modulus of the continuation. These are real mathematical inputs. A local Taylor expansion in the absolutely convergent region would not prove either. [Chapter 12](Marked.md) explains the central value.

Choose a holomorphic $`h`$ on the disk with real part $`H`$ and imaginary part zero at the origin. On the right half-disk form $`L(A/K,1+z)/(z^r e^{h(z)})`$. It is holomorphic of modulus one almost everywhere. Continuity upgrades this to everywhere, since a nonempty open exceptional set has positive area. The open mapping theorem makes the quotient constant. Along the positive ray its phase tends to one by §8.4 and the normalization of $`h`$. Hence the quotient equals one, and $`e^h`$ provides the required unit. This also covers $`r=0`$.

**Exercise.** Replace the smooth trace bound by $`X^{\beta+\varepsilon}`$ with fixed $`0<\beta<1/2`$. What remains of the argument?

**Solution.** The window proof now reaches $`\operatorname{Re}s>1+\beta`$. A small disk of radius below $`\beta`$ about one has empty intersection with that domain. Even a perfectly evaluated central potential would leave the branch comparison unjustified by this method. This is why the exponent in the trace estimate matters to the exact coefficient.
