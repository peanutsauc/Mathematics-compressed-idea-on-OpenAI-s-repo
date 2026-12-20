# A sharp basis probability bound in the Birch and Swinnerton-Dyer rank argument

**Research note 386** · 20 December 2026 · [Overview](README.md) · [Exact examples](check.py) · [Lean](GramSupport.lean)

**Abstract.** OpenAI's proposed proof of the Birch and Swinnerton-Dyer rank conjecture passes from a central zero of order $`r>0`$ to random Gram matrices of rank at most $`4r`$. A large matrix almost attains an isotropic spectrum. What does this imply for a block of rows chosen **before** the matrix is sampled? We prove a sharp lower bound for the probability that a prescribed block is a basis. The proof uses consistency of principal submatrices, a weighted determinant inequality and only pairwise independence of diagonal entries. A first variation gives an explicit interval containing every eigenvalue on an event of positive probability. The matrix results are self-contained. Their application to elliptic curves takes the arithmetic construction in the preprint as input.

## 1. Where the matrix comes from

For an elliptic curve $`E/\mathbb{Q}`$ write

```math
a=\mathrm{rank}_{\mathbb{Z}} E(\mathbb{Q}),
\qquad r=\mathrm{ord}_{s=1} L(E,s).
```

The [Clay problem description, p. 2](https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf) asks for $`a=r`$. In the expansion $`L(E,1+z)=L^*(E,1) z^r+O(z^{r+1})`$, the refined conjecture also prescribes the value of $`L^*(E,1)`$. The December 19 [rank manuscript, Chapter 1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf) claims the equality of ranks. It leaves $`L^*(E,1)`$ undetermined in general.

**Points force vanishing.** At a good prime $`p`$ put $`A(p^j)=1+p^j-\lvert E(\mathbb{F}_{p^j})\rvert`$. The diagonal on the square of the reduced curve intersects the graph of the Frobenius map iterated $`j`$ times at its fixed points, each with multiplicity one. Removing the two fibre components subtracts $`1+p^j`$ from the intersection. This explains the minus sign in

```math
T_L=-\frac{2}{L^2}
\sum_{p\nmid N,\ j\ge 1,\ p^j < e^L}
(L-j\log p)\frac{A(p^j)\log p}{p^j},
```

where $`N`$ is the conductor. The weight is the overlap length of an interval of length $`L`$ with its translate by $`j\log p`$. In the [analytic companion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/paper.pdf), the twice-integrated explicit formula gives a contribution $`L^2/2`$ for each central zero before normalization. Under the zero-location result claimed there, the contributions from the other zeros have bounded sum for fixed $`E`$. The linear term and omission of the bad primes leave $`T_L=r+O_E(1/L)`$.

The arithmetic step compares changes in heights of filtrations of sections under translations by independent points. A row estimate and a column estimate on the same array give a lower bound for a score $`\mathcal{Q}`$ uniform over the placements and subdivisions of intervals. The mean over those choices recovers the limit of $`T_L`$. In the notation of Chapters 2 and 7 the inference is

```math
a\le \liminf_{L\to\infty}\inf_{\rm layouts}\mathcal{Q}
\le \liminf_{L\to\infty}\mathbb{E}_{\rm layout}\mathcal{Q}=r .
```

Uniformity matters. A separate choice of translations for each layout would require a fresh justification of the mean calculation. The argument uses the same laws throughout the average.

**Vanishing should produce points.** For the converse $`r\le a`$, the case $`r=0`$ is immediate. Suppose $`r>0`$. Chapter 8 couples two spaces of sections with remaining normalized dimensions $`w_1,w_2`$. The coupling is described by a quaternion $`q`$. Under $`w_1w_2\ge r^2|q|^2`$, the limiting dimension formula (8.0) reduces to a coefficient we can check directly. Set $`x=w_1/r`$ and $`y=w_2/r`$. Then

```math
\begin{aligned}
[uv]\big(1+xu+yv+(xy-|q|^2)uv\big)^r
&=r(xy-|q|^2)+r(r-1)xy\\
&=w_1w_2-r|q|^2 .
\end{aligned}
```

The two terms count choices of $`u,v`$ from the same factor or different factors. The lost dimension measures the quadratic form $`r|q|^2`$. To count directions one must compare several such forms on a common space. Chapters 9 and 10 introduce simultaneous tests and random Gram matrices. A complex rank bound of $`2r`$ gives a real rank bound $`d=4r`$ on taking one real coordinate per row.

Why is attaining the bound difficult? For independent fair signs $`\xi_i`$, the matrix $`r\xi\xi^{\mathsf T}`$ has mean $`rI`$ and rank one on every draw. The argument needs information about the spectrum of each sample. The relevant estimate in [§10.30](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex) concerns the mean square deviations of the individual eigenvalues.

## 2. A theorem about consistent Gram matrices

Let $`d\ge 1`$ be fixed. For every $`m\ge 1`$ let $`G_m`$ be a random real symmetric positive semidefinite matrix of size $`m`$ and rank at most $`d`$. It can be viewed as the Gram matrix of $`m`$ vectors in $`\mathbb{R}^d`$. We require three properties.

1. **Consistency.** Every principal submatrix on $`k`$ distinct indices in increasing order has law $`G_k`$. This is a statement about distributions. The matrices may live on different probability spaces.
2. **Diagonal moments.** Within each matrix the diagonal entries $`h_i`$ are pairwise independent. Their common law, denoted by $`h`$, satisfies $`\mathbb{E} h=r>0`$ and $`\mathbb{E} h^2=b<\infty`$. Here $`r`$ can be any positive real number.
3. **Spectral limit.** List the positive eigenvalues of $`G_m/m`$ in decreasing order and pad with zeros to length $`d`$. The resulting vector converges in probability to $`(r/d,\ldots,r/d)`$.

For $`0\le k\le d`$ write

```math
D_k=\det G_k,\quad D_0=1,\qquad
c_k=\frac{k!\binom{d}{k}}{d^k},\qquad
\mu_k=c_k r^k,\qquad \alpha=\frac{r^2}{b}.
```

Here $`0<\alpha\le 1`$. Geometrically, $`D_k`$ is the squared volume spanned by a prescribed set of $`k`$ vectors.

**Theorem 1 (fixed principal minors).** For $`1\le k\le d`$,

```math
\mathbb{E} D_k=\mu_k,\qquad
\mathbb{E} D_k^2\le c_k b^k,\qquad
\boxed{\Pr(G_k\succ 0)\ge c_k\alpha^k}. \tag{1}
```

For every admissible $`d,r,b`$, a single family attains all the bounds for every $`k`$. In particular the probability that the first $`d`$ vectors span is at least $`(d!/d^d)\alpha^d`$.

For independent isotropic vectors the expected squared determinant is classical. See [Fodor, Naszódi and Zarnócz, Lemmas 1–2](https://arxiv.org/pdf/1804.03444) for the full-dimensional case and its history. The proof below works directly with the submatrix laws. It requires no representation of the entire family by independent random vectors.

### 2.1. Weighting the rows

**Lemma 2.** For every nonnegative measurable function $`f`$ with $`\mathbb{E}[h f(h)]<\infty`$,

```math
\mathbb{E}\!\left[D_k\prod_{i=1}^{k} f(h_i)\right]
\le c_k\big(\mathbb{E}[h f(h)]\big)^k. \tag{2}
```

**Proof.** First assume $`f`$ and $`x f(x)`$ are bounded for $`x\ge 0`$. Set $`W=\mathrm{diag}(\sqrt{f(h_i)})`$ and $`H_m=WG_mW`$. Write $`e_k(M)`$ for the elementary symmetric polynomial of degree $`k`$ in the eigenvalues of $`M`$. Expanding $`\det(I+zM)`$ in columns shows that $`e_k(M)`$ is the sum of the principal minors of order $`k`$. Consequently, for $`m\ge k`$,

```math
\mathbb{E} e_k(H_m/m)
=\frac{\binom{m}{k}}{m^k}
\mathbb{E}\!\left[D_k\prod_{i=1}^k f(h_i)\right]. \tag{3}
```

This is the only counting step. Each minor acquires exactly one factor $`f(h_i)`$ from each selected index.

Among $`d`$ nonnegative numbers with fixed sum, $`e_k`$ is maximal when they coincide. Indeed, replacing two entries by their average increases $`e_k`$ by one quarter of their squared difference times $`e_{k-2}`$ of the remaining entries for $`k\ge 2`$. A maximizer minimizing the sum of squares must therefore have all entries equal. For $`k=1`$ the sum is fixed. Since $`H_m`$ has rank at most $`d`$, padding its spectrum by zeros gives

```math
e_k(H_m/m)\le \binom{d}{k}
\left(\frac{1}{dm}\sum_{i=1}^m h_i f(h_i)\right)^k .
```

The sample average inside has variance $`\mathrm{Var}(h f(h))/m`$ by pairwise independence. Boundedness therefore gives convergence of its moment of order $`k`$ to $`(\mathbb{E}[h f(h)])^k`$. Let $`m\to\infty`$ in (3) and use $`\binom{m}{k}/m^k\to 1/k!`$. Finally apply the result to $`f_M(x)=\min(f(x),M)\mathbf 1_{\{x\le M\}}`$ and use monotone convergence on both sides. This truncation avoids any assumption on the moment of order $`2k`$ of $`h`$. $`\square`$

### 2.2. Recovering equality and controlling the second moment

**Proof of Theorem 1.** Lemma 2 with $`f=1`$ gives $`\mathbb{E} D_k\le\mu_k`$. The spectral limit gives

```math
e_k(G_m/m)\longrightarrow \binom{d}{k}(r/d)^k
\quad\text{in probability}.
```

The variables are nonnegative. The lower limit of their expectations is at least this constant, as one sees by restricting to the event on which the variable exceeds the constant minus $`\varepsilon`$. Equation (3) with $`f=1`$ now gives the reverse inequality $`\mathbb{E} D_k\ge\mu_k`$. No exchange of an unbounded limit with expectation is needed.

Hadamard's inequality gives $`0\le D_k\le\prod_i h_i`$. Thus (2) with $`f(x)=x`$ yields

```math
\mathbb{E} D_k^2\le\mathbb{E}\!\left[D_k\prod_i h_i\right]\le c_k b^k .
```

Cauchy–Schwarz applied to $`D_k\mathbf 1_{\{D_k>0\}}`$ gives $`\mu_k^2\le \Pr(D_k>0)\mathbb{E} D_k^2`$. Positive semidefiniteness identifies $`D_k>0`$ with positive definiteness. This proves (1).

**Equality case.** Independently for each row take the zero vector with probability $`1-\alpha`$. Otherwise choose one of the $`d`$ coordinate vectors uniformly and multiply it by $`\sqrt{r/\alpha}`$. The squared length has moments $`r,b`$. The nonzero eigenvalues of $`G_m/m`$ are the positive axis counts times $`r/(m\alpha)`$, so the law of large numbers gives the required limit. The first $`k`$ vectors are linearly independent precisely when all are nonzero and use different axes. This has probability $`\alpha^k c_k`$. On that event $`D_k=(r/\alpha)^k`$ and elsewhere $`D_k=0`$. Both moment bounds are attained. $`\square`$

## 3. A basis with controlled eigenvalues

Chapter 10 goes on to compare several bases of a common space. For that purpose one wants constants bounding both the matrix and its inverse. We obtain explicit constants from the same inequality.

**Proposition 3.** Under the assumptions of Theorem 1,

```math
\mathbb{E}[D_k\mathrm{tr}G_k]=\mu_k\, kb/r. \tag{4}
```

With $`t_k=r(d-k+1)/(4dk)`$ and $`u_k=4kb/r`$ one has

```math
\Pr\!\left(t_k I_k\preceq G_k\preceq u_k I_k\right)
\ge \frac14 c_k\alpha^k. \tag{5}
```

**Proof.** For bounded nonnegative $`g`$ substitute $`f=1+s g`$ in (2). Both signs of $`s`$ are allowed near zero. The two sides are polynomials in $`s`$ and agree at zero by (1). Their derivatives there must agree. Thus

```math
\mathbb{E}\!\left[D_k\sum_i g(h_i)\right]
= k c_k r^{k-1}\mathbb{E}[h g(h)].
```

Take $`g(x)=\min(x,M)`$ and let $`M`$ increase to infinity to get (4).

Now give each outcome weight $`D_k/\mu_k`$ relative to its original probability, and denote this new probability by $`\nu`$. Under $`\nu`$ the matrix is invertible almost surely. By (4), its expected trace is $`kb/r`$. On invertible matrices, $`D_k\mathrm{tr}(G_k^{-1})=e_{k-1}(G_k)`$. The next step is an inequality because singular matrices can have a positive minor of order $`k-1`$.

```math
\mathbb{E}_\nu\mathrm{tr}(G_k^{-1})
\le \frac{k\mu_{k-1}}{\mu_k}
=\frac{kd}{r(d-k+1)}.
```

A trace dominates the largest eigenvalue of a positive matrix. Applying Markov's inequality to the matrix trace and the inverse trace shows that each endpoint in (5) fails with $`\nu`$-probability at most $`1/4`$. The event $`A`$ in (5) therefore satisfies $`\mathbb{E}[D_k\mathbf 1_A]\ge \mu_k/2`$. Another application of Cauchy–Schwarz gives (5). $`\square`$

**Example.** For $`r=1`$ and $`d=4`$ the expected squared volume of four rows is $`3/32`$. If the diagonal second moment is $`b=2`$, the sharp lower bound for an invertible block is $`3/512`$. The equality model chooses zero half the time and otherwise chooses a uniformly random axis with squared length two. The probability is $`(1/2)^4(4!/4^4)`$. With the same moments, (5) guarantees probability at least $`3/2048`$ that all eigenvalues lie in $`[1/64,32]`$. These parameters illustrate the theorem. We have not computed $`b`$ for any particular elliptic curve.

**Equal mean squared volume, different probabilities.** Now hold $`d=4`$, $`r=1`$ and $`b=1`$ fixed. Compare uniform coordinate vectors with uniform vectors $`(1,\pm1,\pm1,\pm1)/2`$. Both distributions have second moment matrix $`I_4/4`$, so independent samples satisfy the spectral limit by the law of large numbers applied to the $`4\times4`$ empirical second moment matrix. Both give $`\mathbb{E} D_4=3/32`$. Exact enumeration gives

| Row distribution | Linearly independent ordered samples | Probability |
| --- | ---: | ---: |
| Four coordinate axes | 24 of 256 | $`3/32`$ |
| Eight antipodal representatives of the cube | 1392 of 4096 | $`87/256`$ |

For the axes, all nonzero determinants equal one. The cube spreads the same expected squared volume across more samples with smaller positive determinants. The first moment of the determinant alone cannot distinguish these laws.

## 4. Applying the result to the manuscript

The exact choice of random matrix matters. In [§10.29 of the rank manuscript](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex) an ordinary finite word and a longer word restricted to active rows are first compared by conditional expectation. Equality of their laws would be a stronger assertion. The paper groups rows into long blocks, keeps one active row in each and takes a limit in the block length. We apply Theorem 1 **after** this stabilization, then let the number $`m`$ of active rows tend to infinity.

Here are the inputs from the December 19 edition. Line numbers refer to the [pinned TeX source](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex) and are independent of the PDF pagination.

| Location | Mathematical input used here |
| --- | --- |
| §10.29, lines 52801–52809 and 52830–52834 | The real restriction is positive semidefinite of rank at most $`4r`$. A diagonal entry has mean $`r`$ and bounded second moment. The rank bound survives the weak limit. |
| §10.29, lines 52866–52868 | The stabilized law restricts consistently to sublists, and submatrix events on disjoint lists are independent. Singleton lists suffice for Lemma 2. |
| §10.30, lines 52894–52953 | The spectral estimate holds uniformly before stabilization. Lower semicontinuity passes the nonnegative quadratic bound to each stabilized law. |
| §10.30, lines 52957–52978 | The paper obtains a positive-probability basis event and repeats it on disjoint groups. Proposition 3 supplies explicit constants for that event. |

In detail, with $`\lambda_j`$ the padded eigenvalues of $`G_m/m`$, the estimate used in §10.30 reads

```math
\mathbb{E}\!\left[
 \left(\frac{\mathrm{tr}G_m}{m}-r\right)^2
 +2\sum_{j=1}^{4r}(\lambda_j-1/4)^2
\right]\le C/m .
```

A missing eigenvalue costs at least $`1/8`$, so the manuscript gets a failure probability at most $`8C/m`$ for the **whole** matrix. Our question concerns the first $`d`$ rows, even when $`m`$ is very large. The spectral estimate supplies hypothesis 3. Putting $`d=4r`$ and $`k=d`$ in (1) and (5) gives

```math
\begin{aligned}
\mathbb{E}\det G_d &= d!/4^d,\\
\Pr\!\left(\frac{1}{16d}I_d\preceq G_d\preceq16b I_d\right)
&\ge p_*=\frac{d!}{4d^d}\left(\frac{r^2}{b}\right)^d .
\end{aligned}
```

Here $`p_*`$ depends on the one-row moment. If desired the estimate for $`m=1`$ gives $`3b-r^2-2r^2/d\le C`$. A numerical value for $`C`$ is unnecessary for existence.

Using the additional independence of disjoint blocks from §10.29, the probability that **none** of $`\lfloor m/d\rfloor`$ disjoint blocks has these eigenvalue bounds is at most $`(1-p_*)^{\lfloor m/d\rfloor}`$. No independence of overlapping blocks was used. The equality example proves sharpness of (1) for the abstract assumptions. It makes no assertion about sharpness within the arithmetic construction or about the constants in (5).

## 5. Why a basis still falls short of rational points

A basis of the real Gram space has no Weierstrass coordinates. The following steps explain what remains in the proposed proof of $`r\le a`$.

**Alignment.** Chapters 11–12 arrange compatibility with Frobenius. Two commuting quaternion actions give a module over $`\mathbb{H}\otimes_{\mathbb{R}}\mathbb{H}^{\rm op}\simeq M_4(\mathbb{R})`$. Its four diagonal matrix units split the space into equal-dimensional summands. The construction uses $`r`$ orthonormal directions in one summand. The factor four in Chapter 10 counts real coordinates, so it does not multiply the predicted number of rational points.

**Support.** Chapters 13–14 translate conditions on sections and use a [packing theorem for flags](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/paper.pdf) to obtain local returns. Chapter 15 uses a common section satisfying congruences at finitely many primes. If successive shortening maps stayed injective in characteristic zero, their local kernels would force growth of the arithmetic slope proportional to $`\sum_{q}(\log q)/q`$ over that finite set, contradicting a fixed upper bound as the set grows. A failure of injectivity confines a nonzero kernel to the zeros of a section.

The role of jets can be seen on an ordinary elliptic curve over an algebraically closed field. Let $`\mathcal{L}`$ have degree $`n>2s`$. If $`P\ne Q`$, the bundle $`\mathcal{L}(-sP-sQ)`$ has positive degree, so its first cohomology vanishes by duality. Restriction to the two jets of length $`s`$ is surjective. A functional on sections that factors through either jet separately must therefore be zero. A nonzero functional with such a factorization singles out at most one point. The manuscript must establish existence and transfer this separation argument to its arithmetic subspaces.

**Rationality.** The order of quantifiers is essential. The support point is fixed first. For either coordinate $`\gamma`$ of that point, put $`F=\mathbb{Q}(\gamma)`$ and $`n=[F:\mathbb{Q}]`$. Chapter 15, lines 61793–61829, claims that for every sufficiently large prime $`q`$, at least $`0.98n`$ places of $`F`$ above $`q`$ have degree one. If $`n>1`$ there are at least two. Choose one prime ideal of each of two types above each such $`q`$. Represent every positive integer $`t`$ avoiding the excluded primes by multiplying ideals of the first type according to its prime factorization. Multiply this ideal by one prime of the second type of norm $`q`$. Unique factorization recovers $`(q,t)`$ from the result. Counting $`qt\le X`$ now produces at least a constant times $`X\sum_{q\le X}1/q`$ distinct ideals of norm at most $`X`$, omitting only finitely many primes from the sum. This contradicts the standard $`O_F(X)`$ bound. The same reasoning works with any fixed fraction strictly larger than one half.

**Independence.** After clearing torsion, suppose $`\sum v_i P_i=O`$ for a nonzero integer vector $`v`$. Let $`\mu_i`$ be the translation vectors, $`m_i>0`$ the widths, $`T=\sum v_i\mu_i`$ and $`u=\sum v_i^2/m_i`$. The quadratic minimization at the end of Chapter 15 is explicit. For $`H>0`$,

```math
\min_Z\left(\sum_i m_i\|Z_i-\mu_i\|^2+
H\left\|\sum_i v_iZ_i\right\|^2\right)
=\frac{H\|T\|^2}{1+Hu}.
```

Indeed, fix $`Y=\sum_i v_i(Z_i-\mu_i)`$. The first sum has minimum $`\|Y\|^2/u`$, attained at $`Z_i-\mu_i=v_iY/(m_i u)`$. Completing the square in $`Y`$ gives the formula. The manuscript chooses $`Hu\le 1/4`$. Its slope comparison then yields, for $`V=\sum R_i v_i^2>0`$,

```math
\|T\|^2\le 10r\beta V+\tfrac54 C_E,\qquad
\|T\|^2\ge 200r V,\qquad \beta=10^{-40}.
```

The cost $`C_E`$ must be independent of the relation. Applying the upper bound to $`kv`$ and dividing by $`k^2`$ eliminates that cost as $`k\to\infty`$. This contradicts the lower bound. See lines 61840–61849 and 61912–61959. Neither the matrix estimate nor this minimization proves the slope comparison.

## 6. Reproduction and scope

[check.py](check.py) enumerates finite probability spaces with rational arithmetic. It tests both determinant moments, the support bound, the trace identity and the spectral interval. [GramSupport.lean](GramSupport.lean) isolates the finite Cauchy–Schwarz step for a list of nonnegative integer weights. Repeating outcomes and clearing denominators covers rational weights on finite rational probability spaces. Lean 4.28.1 checked this standalone file. The axiom report for `Ideas.BSD.gramSupport` lists `propext` and `Quot.sound`. The repository pins Lean 4.24.0, which was not tested here. This lemma does not formalize the matrix limit or any BSD claim.

From the repository root, run

```sh
python preprints/bsd/check.py
lake env lean preprints/bsd/GramSupport.lean
```

The [Comparator specification](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BSD.lean#L41-L56) gives a target with a placeholder proof. The [configuration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/BSD.json) points to the separate [solution module](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/BSD/WeakBSD.lean#L84-L104). That module identifies the Euler series and invokes [RADCOM](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/BSD/RADCOM.lean). The [assembly lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/BSD/Assembly.lean) combines the two inequalities by antisymmetry. Reading these declarations does not check the proof dependencies. No full upstream Lean or Comparator run is claimed here.

### References

1. A. Wiles. [The Birch and Swinnerton-Dyer Conjecture](https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf). Clay Mathematics Institute, p. 2, conjecture and Remark 1.
2. OpenAI. [On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf). [TeX](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex). Chapters 1–2, 7–10 and 12–15.
3. OpenAI. [The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/paper.pdf). [TeX](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex), lines 343–377 on the weighted prime sum and 1302–1348 on the degree estimate.
4. OpenAI. [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/paper.pdf). [TeX](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex), §4 on packing. The rank manuscript uses this machinery without assuming the finiteness conclusion.
5. F. Fodor, M. Naszódi and T. Zarnócz. [On the volume bound in the Dvoretzky–Rogers lemma](https://arxiv.org/abs/1804.03444), arXiv:1804.03444v2, 2019, §2.

All OpenAI references use the December 19, 2026 edition at [commit 25d68c0](https://github.com/openai/math/commit/25d68c071b4859f800ddbe07a3d51f37830104d2). This independent AI-assisted note gives a derivation under stated hypotheses. It makes no priority claim or claim of independent verification of the upstream preprints.
