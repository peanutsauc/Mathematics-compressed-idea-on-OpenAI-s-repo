# 5. Why a fourth power can exclude an off-line zero

[Contents](README.md) · [Previous · Reciprocity](Reciprocity.md) · [Next · Heights](Heights.md)

This chapter takes the **anonymous** route. Read [The proofs in constantterm/gln, §§11–12](https://hexagonmath.org/pdf/2701.00220v1#page=109), version 0.7.2. The account credits Claude Fable 5.2, Codex Astra 6.3 and Gemini Neon at Michael O. Rubinstein's request. It names the commit studied here and says the authors did not compile the library. We check a particular argument against the source below. The shared conclusion with OpenAI VII makes it worthwhile to see how different the intermediate objects are.

## 5.1 The idealized lemma

Let $`B`$ be a positive semidefinite Hermitian form, linear in its first variable. Suppose $`B(Tx,Ty)=\lambda B(x,y)`$ with $`\lambda>0`$. If $`(T-\mu)^{m+1}v=0`$ and $`|\mu|^2\ne\lambda`$, then $`B(v,y)=0`$ for every $`y`$.

**Proof.** The null space is the radical by Cauchy–Schwarz and is stable under $`T`$. Pass to the quotient by it. If the image of $`v`$ is nonzero, choose the largest $`j`$ with $`(T-\mu)^j v`$ still nonzero in the quotient. This is an eigenvector. Its positive norm squared scales both by $`|\mu|^2`$ and by $`\lambda`$, a contradiction. No diagonalization, completeness or finite dimension is required.

In the convention of the expository paper, §12.2, write $`w=(r+1)/2-s`$. A nontrivial dilation by a real parameter $`a`$ gives $`\lambda=e^{-ra}`$ and $`\mu=e^{-wa}`$. Hence

```math
       \log\frac{|\mu|^2}{\lambda}=(2\operatorname{Re}s-1)a .
```

The critical line is exactly the locus where the norm argument loses its force. For $`r=2`$, $`\operatorname{Re}s=3/4`$ and $`a=\log 4`$, the ratio is two. The model strategy is to turn a hypothetical zero into such a class and find another class with a nonzero pairing against it.

**Failure test.** On $`\mathbb R^2`$ put $`B(x,y)=x_1 y_2+x_2 y_1`$ and $`T=\operatorname{diag}(2,1/2)`$. Here $`\lambda=1`$, the first basis vector is isotropic, yet its pairing against the second is one. Covariance alone controls the self-pairing. It cannot kill the cross term. The quotient proof above would be invalid.

## 5.2 What the Lean file actually supplies

The [numerical sign field](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/Limit/Defs.lean#L81-L87) lives in a structure. A structure field expresses an obligation. To use the argument for an actual zero one still needs an instance satisfying it. This is an important checkpoint when reading a large Lean development backwards.

Suppressing the domination, convexity and size hypotheses for a moment, write $`I`$ for the numerical functional, $`H`$ for a polarization, and $`\xi`$ for a middle-degree class. A product $`H\xi`$ must be approximated by a controlled sum of terms carrying nonnegative divisors $`D_a`$. A schematic reading of the **conclusion** is

```math
     (-1)^n\operatorname{Re} I(\xi^2)\ \ge -N^c\gamma .
```

Here $`N`$ bounds the lengths of the lists, $`M\ge N\ge2`$ controls sizes, and the approximation error must be at most $`M^{-c}`$. In the premise $`\gamma\ge M^{-1}`$ also bounds each squared coefficient times the relevant intersection with $`H^{2n-1}`$. The exponent $`c`$ is chosen before the test data. Replacing this with unconditional semidefiniteness would erase the substance of the proof.

Why are there so many powers of a small number? In the idealized notation of §12.7 the polarization has one large fiber term and thirteen further terms,

```math
 H_\varepsilon = \varepsilon^{-6} z+\sum_{j=0}^{12}\varepsilon^j L_j .
```

The relations involving $`z^2`$ and annihilation by $`z`$ prevent the largest term from overwhelming the calculation. The [actual cost theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/HodgeSign/PolarisationCost.lean#L109-L114) controls families. Its two outputs concern the scaled class and its product with the polarization. The latter costs $`d_i\varepsilon_i^4`$. The hypotheses include bounds on the degree against the fiber and on the top term after multiplication by $`\varepsilon_i^6`$. The [primitive estimates](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/HodgeSign/Primitive.lean#L20-L34) are where one should next inspect the production of the remainders.

## 5.3 Derive the gap in the exponents

Let the signed real cross term be $`x`$, the signed second self-pairing $`y`$, and the first self-pairing zero. Inserting the first class plus $`\varepsilon^3`$ times the second produces the scalar inequality

```math
               2x\varepsilon^3+y\varepsilon^6
                     \ge -C\varepsilon^4 .
```

Assume $`x<0`$ and $`C\ge0`$. For $`0<\varepsilon\le1`$ the inequality implies $`2x\ge-(C+|y|)\varepsilon`$. If $`(C+|y|)\varepsilon\le -x`$, it follows that $`2x\ge x`$, impossible.

The subtlety is that the constant varies with the index. [The choice in cross_nonneg](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/HodgeSign/PolarisationCost.lean#L145-L178) is made after obtaining the degree and cost bounds. It absorbs list growth into the choice of $`\varepsilon_i`$ while keeping its reciprocal controlled. Sending a single epsilon to zero while silently fixing a changing constant would be a gap.

**Quantitative exercise.** Suppose $`C_i\le 7i^5`$, $`|y|\le3`$, and $`x=-1/4`$. Give a choice with polynomially growing reciprocal that contradicts the displayed bound at every admissible index $`i\ge1`$.

**Solution.** Take $`\varepsilon_i=(40i^5)^{-1}`$. The product with $`C_i+|y|`$ is at most $`1/4`$. If the remainder had order three instead, the scalar test could fail. For example $`x=-1/2`$, $`C=1`$, $`y=0`$ gives equality with that weaker error for every epsilon.

[CrossGap.lean](../../lean/CrossGap.lean) formalizes the scalar argument with integer coefficients. Set $`\varepsilon=1/k`$ and clear $`k^6`$. The bound becomes $`-Ck^2\le 2(kx)k^2+y`$. Given a nonnegative upper bound $`b`$ for $`y`$, `nonnegAt` uses a test for which $`C+b\le -kx`$ under the contrary assumption $`x<0`$. For fixed nonnegative $`C`$ the integer case admits the explicit choice $`k=C+b+1`$. The theorem `twoSigns` takes both signs of the cross term. This calculation starts after the analytic choice of tests and does not assume that the original intersection numbers are integers.

## 5.4 How a real inequality kills a complex number

The [orthogonality lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/HodgeSign/PolarisationCost.lean#L182-L191) applies the inequality after conjugation and scalar multiplication. For a proposed nonzero pairing $`b`$, the choices $`1/b`$ and $`-1/b`$ would force both signs of one to be nonnegative after the same parity factor. This is impossible. The [final contradiction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AllRanks/HodgeSign/NoPairOfClasses.lean#L11-L28) calls orthogonality against an asserted nonvanishing pairing. Notice the premise `Zero.HasPairs` in the last declaration. Producing the classes and the required nonvanishing is a separate mathematical task.

Compare [Chapter 2](Hecke.md). There the outlying real exponent is contradicted by square summability versus a divergent prime sum. Here the outlying exponent makes a self-pairing vanish, then the sign estimate forces a cross term to vanish. In both arguments a nonzero witness must survive the construction. The different witnesses explain why a theorem-name match gives so little information about the proof.
