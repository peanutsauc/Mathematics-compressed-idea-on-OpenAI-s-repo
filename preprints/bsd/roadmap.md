# From a central zero to rational points, and back

**BSD reading seminar · 386.3 · 23 December 2026**

[All 177 results](atlas.html) · [Rebuild the index](atlas.py) · [Gram matrices](paper.md) · [Sampling](sampling.md) · [Tensor geometry](../atg/README.md)

Let $`m=\operatorname{rank} E(\mathbb Q)`$ and $`r=\operatorname{ord}_{s=1}L(E,s)`$. The central problem in reading this paper is easy to miss. Even if one constructs a positive definite matrix of size $`r`$ out of prime counts, why should its vectors have **rational coordinates on a fixed cubic**? Chapters 13–15 have to produce those points. They also have to rule out relations among them.

This guide traces [OpenAI's December 19 manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf) at a fixed revision. It reconstructs the principal implications and works out several transitions. The long existence, comparison and limit arguments cited below remain inputs. For the exact hypotheses follow the line links. If GitHub truncates the TeX, use **Raw** and the same line numbers. The [offline result finder](atlas.html) opens after downloading the raw HTML. Each result also has a page link into the 896-page PDF. Search by printed number or topic.

## 1. Read the conclusion first

Write $`L(E,s)=\sum_j c_j(s-1)^j`$. Mordell–Weil gives a lattice of rank $`m`$ after quotienting by torsion. For each integer $`a\ge0`$, compare the predicates “this lattice contains $`a`$ independent vectors” and “the coefficients of degrees below $`a`$ all vanish.” The largest admissible integers are $`m`$ and $`r`$ respectively.

| Conclusion | Where it is stated | Where the argument closes |
| --- | --- | --- |
| $`m\le r`$ | [Theorem 1.2](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L285-L288) | [Mean versus infimum](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1982-L2000), after [the uniform estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43996-L44027) |
| $`r\le m`$ | [Theorem 1.3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L290-L293) | [Apply the extraction criterion on all axes](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61942-L61960) |
| $`m=r`$ | [Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L259-L280) | Combine the two implications. Neither direction assumes the other. |

The statement concerns the **position** of the first nonzero Taylor coefficient. The authors explicitly leave its general value over $`\mathbb Q`$ undetermined. Chapter 16 contains consequences, including [Selmer coranks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L62032-L62068). Using those consequences as initial hypotheses would obscure the argument.

### Where arithmetic tensor geometry enters

The authors call the [analytic companion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L202-L210) I and the [Tate–Shafarevich companion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4709-L4719) II. These are the three connections most useful for reading the proof.

* [I, Theorem 3.5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L9633-L9658) fixes a geometric functional and local averages that can be reused on different tensors. A direct sum combines values by a width-dependent log-sum-exp. A scalar changes a local value by its logarithmic absolute value divided by the scale denominator. [BSD, Proposition 3.43 and its proof](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L5698-L5746) explicitly invoke this common choice. Subtracting the costs of two related diagrams would lose its meaning if one optimized the measuring rule separately for each diagram.
* [I, the system of restrictions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L34537-L34548) places local conditions on one space. [I, Frobenius phases](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L44080-L44097) supplies a group-valued phase whose real part, multiplied by $`2\sqrt p`$, is $`a_p`$. [I, Proposition 9.14](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L44596-L44613) later transfers entire diagrams with fixed mixed blocks and computes slopes by a Schur complement. This last input recurs in the proof of independence.
* [II, Theorem 4.4](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4709-L4719) gives a **single pair** of indices close across many registers. [BSD, Theorem 14.26](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L60700-L60724) imports the estimate. A different pair in each register would give no common translation. The proof uses specific tools from II. Merely knowing finiteness of a Tate–Shafarevich group would not give these estimates.

The [separate inverse problem](../atg/recovery.md) uses the probability laws of the December 14 comparison theorem. I defines an average as a positive normalized linear functional. We do not silently replace this average by a countably additive joint law, or use our inverse result as a step of BSD.

## 2. How a count becomes an inner product

At a good prime let $`A(p^j)=1+p^j-\#E(\mathbb F_{p^j})`$. On the product of the reduced curve with itself write $`H,V`$ for the two fibers and $`\Gamma_j`$ for the graph $`X=F^jY`$. The diagonal meets this graph transversely at the fixed points. Removing the two fiber contributions gives [the key sign](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L572-L650),

```math
(\Gamma_0-H-V)\cdot(\Gamma_j-p^jH-V)
=\#E(\mathbb F_{p^j})-1-p^j=-A(p^j).
```

For example, two evaluations of a section usually impose two conditions. At a crossing the values must agree. The lost condition is an intersection multiplicity. Over different residue fields one needs a common source for these evaluations. That is the purpose of the restrictions above.

A displacement of $`j\log p`$ on a log-frequency interval of length $`L`$ has overlap $`(L-j\log p)_+`$. In the simplest normalization the [analytic input](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L356-L371) yields

```math
-\frac{2}{L^2}\sum_{\substack{p\nmid N_E,\ j\ge1\\p^j\lt e^L}}
 (L-j\log p)\frac{A(p^j)\log p}{p^j}
 =r+O_E(L^{-1}).
```

The actual argument uses clipped functions, two intervals and an omitted prime. The simple triangular formula motivates the score. [I, Theorem 12.3 and Corollary 12.5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L47466-L47564) control the modifications.

## 3. From points to vanishing

Assume $`m>0`$. A **flag** is a nested collection of subspaces with assigned scores. Moving the conditions defining the subspaces changes their arithmetic height even when their dimensions stay the same. A layout specifies how the log-frequency intervals are placed and divided. Its score $`\mathcal Q`$ contains scalar corrections and correlations between points separated by $`j\log p`$ [in the definition](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1587-L1624).

### Where the two estimates come from

| Result | What it supplies and why the next step needs it |
| --- | --- |
| [3.7](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L2445-L2513), [3.26](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L4256-L4301), [3.85](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L9977-L10033), [3.87](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L10175-L10193) | Transfer translations to evaluations, choose the constraints together, and retain common quotients on restriction. Overlap at a prime must be charged once. |
| [4.14](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L10871-L11027), [4.16](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L11093-L11190), [5.18](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L27726-L27770), [5.20](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L29328-L29338), [5.21](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L29664-L29672) | Choose translated flags whose height and projection estimates survive on the same space. The proof of 4.16 is deferred [to the end of Chapter 5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L30521-L30589). Reading in numerical order alone hides this dependence. |
| [6.8](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L30929-L31075), [6.44](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L34376-L34388) | Convert small motions into compatible real-valued velocities. The Frobenius recurrence fixes correlations over many lags at the same prime. |
| [7.29](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L39212-L39244), [7.32](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L39283-L39303), [7.51](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L42697-L42721) | Evaluate the change of height caused by inserting a point and control stability of the optimizing flags. |
| [7.12](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L37496-L37572), [7.13](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L37597-L37614), [7.52](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43239-L43273) | Interpolation gives a nonnegative defect. Subtracting the terminal auxiliary contribution gives the row gain. Substituting the local velocities turns crossings into the score for the column bound. |

For instance, put $`\ell=\log p`$ and $`a_p=2\sqrt p\cos\theta_p`$. The [recurrence for a velocity](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1458-L1476) gives

```math
U_p(x-j\ell)+U_p(x+j\ell)=2\cos(j\theta_p)U_p(x).
```

Multiply by $`U_p(x)`$ and take expectations. The two neighboring covariances sum to $`4\cos(j\theta_p)`$ because the variance is two. Splitting them equally and handling nonlinear clipping require more than this equation. [Lemma 2.10](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1686-L1694) obtains the pair law at nonzero trace. [Lemma 2.13](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1763-L1774) uses randomization of the origin to include the trace-zero case. At a crossing of ratio $`p^j`$, adding the two orientations gives the weight $`p^{-j/2}\log p`$ once [in Chapter 7](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43885-L43906). This explains how the original trace term reappears.

### The short deduction after the long construction

[Proposition 3.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L2085-L2113) supplies one array. Its weighted round sums $`W_j`$ satisfy the following two inequalities, with $`N`$ here the number of rounds, $`h_j=(j+2)/N`$ and $`A_\lambda=\lambda(e^{2/\lambda}-1)/2`$.

```math
\begin{aligned}
\sum_{j=1}^{N}W_j &\ge 2m e^{-m/\lambda}-O_{E,\lambda}(L^{-1/200}),\\
NW_j &\le 2h_j\big(mA_\lambda+\mathcal Q+O_{E,\lambda}(L^{-2/25})\big).
\end{aligned}
```

The lower estimate [sums translations](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43561-L43662). The upper one [keeps the flags fixed in a column](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43967-L44016). Since $`2\sum h_j=N+5`$, summation and division give

```math
\mathcal Q\ge\frac{2N}{N+5}m e^{-m/\lambda}
                 -mA_\lambda-O_{E,\lambda}(L^{-1/200}).
```

First take the infimum over layouts. Then take the lower limit in $`L`$ with $`\lambda`$ fixed, so $`N\to\infty`$. Finally let $`\lambda\to\infty`$. The same velocity laws work throughout. The limit on the right is $`2m-m=m`$. This proves [Theorem 2.8](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1625-L1637).

Independently [Proposition 2.16](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1858-L1867) decomposes the mean. The scalar term tends to zero. Each angular term has leading value $`-r(1+P^{-1})^2/2`$. Restoring the two coefficients and the sign gives [the conclusion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1931-L2000),

```math
m\le\liminf_L\inf_{\mathrm{layouts}}\mathcal Q
 \le\liminf_L\mathbb E_{\mathrm{layout}}\mathcal Q
 =\lim_L r(1+P^{-1})^2(1+\eta^2/3)=r .
```

The uniformity is essential. A lower bound on a score chosen *after* seeing the layout would not control the mean for one fixed family of laws. For $`m=0`$ holomorphy gives the inequality immediately.

## 4. From vanishing to a space of translations

Assume $`r>0`$. Part II starts afresh. It needs the analytic order as a coefficient of a positive quadratic form. The construction has three distinct outputs, a degree form, a basis and a compatible action.

**A degree form.** A wave prescribes vanishing conditions over a range of frequencies. [I, Theorem 11.4](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L46959-L46973) compares the energy of a wave sum with $`r|q(P)|^2`$, up to an error controlled by its spread parameter. The letter $`q(P)`$ denotes a mixed degree here. In [Theorem 8.21](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L44651-L44780) the authors vary several pairs of variables together. With zero background and $`D\succeq0`$ their volume formula is

```math
V(D)=[u_1\cdots u_n]\det(I+\operatorname{diag}(u_i)D)^r.
```

For a real two-by-two matrix with diagonal $`a,b`$ and off-diagonal $`c`$, the determinant polynomial is $`1+au+bv+(ab-c^2)uv`$. The coefficient of $`uv`$ in its $`r`$-th power is

```math
r(ab-c^2)+r(r-1)ab=r^2ab-rc^2.
```

Fixing the diagonal leaves a measurable deficit $`rc^2`$. This example sees the magnitude of one coupling. It cannot distinguish its sign. One needs compatible tests on more variables.

[Proposition 8.39](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L45802-L45823) integrates out a section. [Propositions 8.46–8.47](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L46782-L46798) pass to a centered limit and [large widths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L46936-L46953). The rank lost on imposing a test becomes a one-sided derivative of volume. [Proposition 9.30](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L49041-L49050) recovers a Hermitian quadratic form when the coordinate degrees are finite. [Theorem 9.6](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L48275-L48347) makes variations on a prescribed finite list of tests hold together up to any given tolerance. Its [averaging step](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L49679-L49690) is important because the limits need not be pointwise smooth. A collection of separate derivatives on unrelated cuts would give no mixed moment.

**A basis of the required dimension.** Chapter 10 turns the tests into slope and energy bounds. [Theorem 10.37](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L51001-L51012) supplies interpolation on the auxiliary curve under an injectivity condition. [Proposition 10.75](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52401-L52411) identifies slope distributions. [Proposition 10.76](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52440-L52450) bounds complex rank by $`2r`$ for the specified tests. On the real coordinates used in the [next argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L44148-L44181), the cap is $`d=4r`$.

A random rank-one projection, multiplied by the dimension and chosen uniformly among coordinate axes, has identity mean. The first moment therefore cannot show that rank $`d`$ occurs. [Proposition 10.78](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52559-L52570) adds a second-moment bound. To see the mechanism in [Lemma 10.80](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52894-L52950), freeze the real Gram matrix $`G`$ and average over independent random signs. The distinct off-diagonal sign products are orthogonal, so

```math
\mathbb E_\epsilon(\epsilon^\top G\epsilon)^2
=(\operatorname{tr}G)^2+2\|G\|_F^2-2\sum_iG_{ii}^2.
```

The remaining estimates of that lemma bound the mixed and diagonal terms. For $`b`$ selected rows, pad the eigenvalues of $`G/b`$ with zeros to length $`d`$. The result is

```math
\mathbb E\left[\left(\frac{\operatorname{tr}G}{b}-r\right)^2+
 2\sum_{j=1}^d(\lambda_j-1/4)^2\right]\le C/b .
```

A missing direction alone costs $`2/16=1/8`$. Consequently the probability of deficient rank is at most $`8C/b`$. For $`b>8C`$ there is a positive chance of full rank. Some fixed principal minor of size $`d`$ is then positive with positive probability, by the finite union bound. [Consistency and restriction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52953-L52987) place that basis in a common system. Our [earlier papers](sampling.md) study sampling at this particular step. They do not supply the moment inequality.

**An action compatible with Frobenius.** [Theorem 10.14](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L50127-L50148) gives a real basis together with changes of frame $`R_{ij}`$ satisfying $`R_{12}R_{23}=R_{13}`$. Different copies can still use different frames. [Theorem 12.6](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L54690-L54697) splits the resulting compact-group cocycle under its closure hypotheses. [Theorem 11.16](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L53423-L53465) permits changes of family while preserving restriction diagrams. [Theorem 12.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L54640-L54645) aligns the marks on all axes on a common limit.

Why four? The [authors' explanation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1026-L1036) uses commuting quaternion actions, after an enlargement if needed. Left and right multiplication give $`\mathbb H\otimes_{\mathbb R}\mathbb H^{\mathrm{op}}\simeq M_4(\mathbb R)`$. The four diagonal matrix units project to four isometric parts. The aligned construction chooses one real direction per quaternionic axis, yielding $`r`$ orthogonal directions. Dividing a dimension by four without this compatibility would prove nothing about points.

## 5. From translations to rational points

[Theorem 15.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61407-L61426) is the most useful place to start a second reading. It requires **three inputs and a Gram inequality**.

| Input | Supplier | Crucial quantifier |
| --- | --- | --- |
| Semistability and transfer of finite diagrams | [13.6](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L55886-L55998) and [I, 9.14](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L44596-L44613) | Jointly across all axes, including repetitions, with the sign appropriate to the dual convention. |
| A return near the origin at an auxiliary prime $`p`$ | [14.3, first part](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L58555-L58568) | All directions have returns along the same sequence. Their ranks need only be positive. |
| A Frobenius comparison at another prime $`q`$ | [14.3, second part](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L58569-L58601) | For fixed lower width $`n`$, it works for every sufficiently large $`q`$ and every admissible pair at widths $`n,qn`$. |

[Theorems 13.12 and 13.18](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L56279-L56315) control a change of center and [amplification](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L56757-L56795). In Chapter 14, [14.12](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L58913-L58935) separates conditions, [14.23](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L60174-L60191) coordinates shifts, and [14.26–14.27](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L60700-L60724) use packing to find a [nonzero low-cost combination](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L60901-L60910). The interpolation and common subspace arguments in [14.29–14.31](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61080-L61096) lead to the [uniform comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61320-L61396). A local return by itself would only tell us about a reduction at one prime.

### 5.1 Find one point that survives a change of prime

A packet $`J_P(e)`$ consists of dual evaluations using a bounded number of Taylor coefficients at $`P`$. Here thickness $`e`$ corresponds to $`eK`$ coefficients at the divisible level $`K`$. Shortening is dual to multiplication by a section. Its kernel detects where that section vanishes.

1. [Lemmas 15.9–15.10](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61548-L61591) turn an arbitrarily small positive return into admissible prefixes $`T_w`$ of rank fraction at least $`\beta/2`$ for all large widths, with $`\beta=10^{-40}`$.
2. [Lemma 15.11](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61625-L61641) chooses a single sequence $`B_N`$ with widths between $`N`$ and $`2N`$, aligned with each fixed sufficiently large width eventually. This permits a different lower width at each later prime.
3. [Lemma 15.12](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61655-L61664) forces at least $`0.98`$ of the reduced length into each coordinate test for the prime field. [Lemma 15.13](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61707-L61721) builds a single form satisfying many congruences while controlling its size at infinity.
4. If repeated shortening by this form remained injective in characteristic zero, the many local kernels would force the slope past its upper bound. The diverging sum $`\sum_q(\log q)/q`$ powers [this contradiction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61735-L61774). The first nonzero kernel is supported on finitely many zeros. [Lemma 15.5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61474-L61488) uses diagonal alignment to select a point. [Lemma 15.14](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61729-L61734) pins down a unique $`P_*`$ for the fixed lower cut, and all sufficiently late $`B_N`$ lie in its packet.

The order matters. First fix $`P_*`$, then pick an arbitrarily large suitable $`q`$, and only then take $`N`$ sufficiently large for that prime. Choosing a new algebraic point for each prime would invalidate the next argument.

### 5.2 Why the point is rational

Here is the arithmetic core of [Lemma 15.15](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61793-L61834). Treat the origin separately. For either affine coordinate $`\alpha`$ let $`F=\mathbb Q(\alpha)`$ have degree $`d`$. Outside a finite set of primes, the reduction of $`\alpha`$ generates the residue field at each place over $`q`$. In a sector where that field has degree greater than one the prime-field test is a unit on the jets, so its shortening has zero kernel there. A degree-one sector has weight $`1/d`$. Thus

```math
0.98\le \frac{\#\{v\mid q:[F_v:\mathbb Q_q]=1\}}{d}
\qquad\text{for every sufficiently large prime }q.
```

If $`d>1`$, this gives two different prime ideals $`U_q,V_q`$ of norm $`q`$ for every large $`q`$. Let $`M`$ contain the excluded primes as factors. For each remaining $`q\le X`$ and $`t\le X/q`$ with $`t\equiv1\bmod M`$, form

```math
 V_q\prod_{p\mid t} U_p^{v_p(t)}.
```

Its norm is $`qt`$. The unique factor of type $`V`$ recovers $`q`$, and the rest recover $`t`$. We have at least $`X(2M)^{-1}\sum_{q\le X,\ q\nmid M}1/q`$ different ideals, contradicting the linear bound for ideals of bounded norm proved [in the same paragraph](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61813-L61832). Thus $`d=1`$ for both coordinates. In this deduction any uniform fraction strictly greater than one half would suffice.

### 5.3 Why the points are independent

Assume a relation modulo torsion and clear torsion to get $`\sum_i v_iP_i=O`$ with nonzero integral $`v`$. Set $`V_R=\sum_i R_iv_i^2`$ and $`T=\sum_i v_i\mu_i`$. Pull a section back along the sum map. Its vanishing on the product of the packets lets [Lemma 15.16](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61873-L61889) give an integral comparison with a controlled cost at infinity.

The final numerical step is a useful exercise in completing the square. With $`u=\sum v_i^2/m_i`$ and suitably balanced widths $`m_i`$, the manuscript arranges $`hu\le1/4`$. For a fixed displacement $`Y`$, weighted Cauchy–Schwarz first gives the minimum $`\|Y\|^2/u`$. Now

```math
\min_Y\left(\frac{\|Y\|^2}{u}+h\|Y+T\|^2\right)
=\frac{h}{1+hu}\|T\|^2\ge\frac45h\|T\|^2.
```

The minimizer is $`-huT/(1+hu)`$. The [two bounds on the same slope](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61906-L61940) imply $`\|T\|^2\le 10a\beta V_R+5C_E/4`$ for $`a`$ axes. Apply this to $`kv`$ and divide by $`k^2`$. The constant disappears. The Gram hypothesis gives the incompatible lower bound $`200aV_R`$. This proves independence. Orthogonality alone could not exclude a relation among the points without the slope comparison.

### 5.4 Close the second direction

Set $`a=r`$. The first marks have $`\mu_i=c_i e_i`$ with orthonormal $`e_i`$. The common return sequence satisfies $`\min_i c_i^2/R\to\infty`$, so one stage satisfies all error thresholds and $`\operatorname{Gram}(\mu_i)\succeq200rR I`$. [Apply 15.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61942-L61960) to obtain $`r`$ independent rational points. For $`r=0`$ the empty set suffices. This proves $`r\le m`$. Section 3 gave the reverse inequality.

## 6. Audit trail

* [The Lean target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BSD.lean#L41-L56) specifies the statement. [The implementation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/BSD/WeakBSD.lean#L88-L106) invokes `RADCOM.main`, matches the Euler series and converts the rank to the finite-rank convention. The [scope document](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/386.md) distinguishes the rational and function-field results. I inspected those files without rebuilding the upstream formalization.
* I matched the type and printed number of every indexed statement to its PDF page. The [result finder](atlas.html) follows the [chapter reset and shared counter](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L78-L115). Its 46 theorems, 86 lemmas, 37 propositions and 8 corollaries include the applications. It counts distinct **result and source line** pairs. An explicit reference can be an announcement or a proof heading. The arrows of the argument in this guide are a separate mathematical reading.
* Run `python preprints/bsd/atlas.py` to rebuild from the pinned public source. Supply a local `main.tex` path as the last argument for an offline rebuild. The generator checks the source digest, statement labels, counts and the line attached to each editorial description.

This independent AI-assisted guide explains the authors' proposed proof. It does not certify the manuscripts, report a new proof of BSD, or claim a prize decision.
