# 33. Choosing the model before the signed difference

## 33.1 An order of choices that would be circular

Chapter 19 used the first two conclusions of the common model proposition. We now derive the required bounds from a more specific arithmetic input. The danger is in the order of choices. Packing will return a word $`e`$ after it has seen distances in a model. If a later choice of probe changes that model, the same word need no longer have small increment.

Fix a large outer parameter $`P`$ and $`L=\log P`$. Assume the field and switch data of Sections 17.2 and 19.2. In particular we need a finite Galois field $`K`$ over $`\mathbb Q`$, an unramified $`p`$, a second unramified prime $`q`$, a unit $`\theta`$ whose conjugates have absolute value at most $`\exp(1)`$, and the same lists of tags and switches for all signed differences and offsets. Put $`n_K=[K:\mathbb Q]`$ and $`R_K=\log|\operatorname{disc} K|/n_K`$. The field can depend on $`P`$. It is fixed while taking the internal precision limit.

**Initial-square input.** Chapters 43–48 derive this step from the arithmetic inputs in Section 43.1. Here use the [initial square theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10957-L11032) with its prescribed precision scales and the reconstruction and local rules of Chapters 26–28. The precision $`n`$ is an infinite integer in the source's elementary extension. For a finite internal number, $`\operatorname{st}`$ denotes its ordinary real standard part, obtained by ignoring infinitesimal errors. We will only use bounds on ratios and the fact that $`1/n`$ is smaller than every fixed positive real. The existence theorem supplies one full model for a countable list of permitted slots and degree measurements, with horizontal weights $`1/n_K`$ and all prescribed branches. We give the actual estimates used below. No finite numerical experiment substitutes for the existence theorem.

For each positive grid scale $`s`$ reserve a slot with band $`(s,se^{0.1})`$ and thickness $`s`$. Length is thickness times logarithmic band length, and the degree slope is thickness times the difference of the reciprocal endpoints. Thus
```math
\mu=0.1s,\qquad \nu=1-e^{-0.1}.
```
Write $`b_S`$ for its degree at width $`\mu`$. We assume $`0\le b_S\le C s\nu`$. Include also slots of thickness $`10T`$ with logarithmic band length $`0.1`$ for each positive integer $`T`$, giving the unbounded lengths required by the theorem. All scales form a countable set.

## 33.2 Matrices that advance a coefficient

Write $`k_0=\lfloor ns\rfloor`$. Choose a power of two $`J`$ between $`nsL^2`$ and $`2nsL^2`$. Then $`J\ge2k_0`$ and $`\operatorname{st}(J/k_0)\in[L^2,2L^2]`$. Use $`J`$ for the number of columns to keep the packet count $`k`$ of Chapter 19 separate.

The arithmetic input permits a power-of-two spectator size $`N_{\rm sp}`$ with $`\log N_{\rm sp}\sim(\log n)^2`$. Indeed at the [prescribed scales](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10916-L10930), $`\log n\sim(\log d_0)^{100}`$, so $`(\log n)^2=d_0^{o(1)}`$. This meets the logarithmic size condition of the initial theorem. Also $`N_{\rm sp}`$ exceeds every fixed power of $`n`$, so $`J`$ divides it. Every fixed finite list of auxiliary dimensions polynomial in $`n`$ fits even after padding each to a power of two. This observation concerns any ordinary finite request. It makes no claim about the product of infinitely many dimensions.

On branch $`\sigma`$ put $`z=\sigma^{-1}\theta`$. Number columns $`i=0,\ldots,J-1`$ and form rows indexed by $`j`$ with entries $`z^j\binom ji`$, taking zero for $`i>j`$. Split the rows into $`r+1`$ consecutive blocks $`G_0,\ldots,G_r`$ of size $`J`$. If column $`i`$ carries the coefficient of $`X^{J-1-i}`$ of a polynomial $`f`$, the row computes
```math
[X^{J-1}]\,(z(1+X))^j f(X).
```
This follows by multiplying out the binomial. Thus multiplying $`f`$ by $`(z(1+X))^a`$ modulo $`X^J`$ moves the requested row from $`j`$ to $`j+a`$. Extra rows record this shift.

For $`J=3`$ the first block and its inverse are
```math
G_0=\begin{pmatrix}1&0&0\\ z&z&0\\z^2&2z^2&z^2\end{pmatrix},
\qquad G_0^{-1}=\begin{pmatrix}1&0&0\\-1&z^{-1}&0\\1&-2z^{-1}&z^{-2}\end{pmatrix}.
```
In general the inverse entry in row $`i`$, column $`j\le i`$ is $`(-1)^{i-j}\binom ij z^{-j}`$. The product reduces to $`\binom ij z^{i-j}\sum_{l=j}^i(-1)^{l-j}\binom{i-j}{l-j}`$, which vanishes unless $`i=j`$. The unit hypothesis makes both matrices integral over the field's ring of integers. It also bounds all conjugates of $`z^{-1}`$ by $`\exp(n_K-1)`$ via the norm. This verifies finite matrix costs for fixed $`K,r`$. It does not imply the uniform degree estimate used below.

## 33.3 Verifying both threshold conditions

Fix $`C_0\ge2`$ as in the [clipping choice](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44837-L44853) and $`r_0=64 C_0`$. Take a reciprocal power of two $`\delta`$ small enough for the arithmetic mesh restriction there and
```math
(Lr_0+1)\delta\le\alpha/2,\qquad \alpha=(1+R_K)^{-1}.
```
The latter choice costs nothing since the mesh can be refined before taking $`n`$ infinite. In particular $`\alpha R_K\le1`$ even as the discriminant changes with $`P`$.

For each column take a suffix flag $`\Lambda`$ whose level at a grid point $`t`$ is the kernel of restriction to thickness $`st`$. The endpoints give the whole space and zero respectively. Include thinner slots for all interior marks. At column $`i`$ put $`\xi_i=\delta\lfloor i/(J\delta)\rfloor`$. Use the score $`-r_0\xi_i+\Lambda/L`$ and transport its cuts by $`G_0`$. At threshold $`x`$ the transported cut $`M_x`$ is therefore the image under $`G_0`$ of the sum of suffixes starting at the fractions
```math
t_i=\min\big(1,\max(0,\delta\lceil L(x+r_0\xi_i)/\delta\rceil)\big).
```
This is the first grid point reaching the required score, clipped to the available range. Put $`l_i=\lfloor k_0t_i\rfloor`$. Then $`\operatorname{st}(l_i/n)=s t_i`$ since $`t_i`$ ranges over a fixed finite grid. The thresholds are nondecreasing with only an ordinary finite number of values.

For $`i'\ge i`$ use $`\xi_{i'}-\xi_i\le(i'-i)/J+\delta`$. The ceiling adds at most $`\delta`$ to the difference after rescaling. Clipping does not enlarge it. Taking the last floor costs at most one, so
```math
l_{i'}-l_i\le\frac{k_0Lr_0}{J}(i'-i)+k_0(Lr_0+1)\delta+1 .
```
The first coefficient is at most $`r_0/L\le1`$ eventually. Since $`1/k_0\le\alpha/2`$ for fixed ordinary $`s,K`$, the remainder is at most $`\alpha k_0`$. This proves the first condition of the initial theorem.

The second condition is needed only with extra blocks, used at $`x=-4C_0`$. If $`i\ge J/2`$ then $`\xi_i\ge1/2`$ by the dyadic mesh, so $`x+r_0\xi_i\ge28C_0`$. Thus $`t_i=1`$ and $`l_i=k_0`$. If $`i<J/2`$ then $`i+k_0\le J`$. In both cases
```math
i+k_0-l_i\le J,
```
even stronger than the required bound with slack $`\alpha k_0`$. The index direction matters. A reversal of the columns would put the saturation on the wrong end of the row array.

## 33.4 The three costs and the one budget

Use the canonical lattices for $`\deg`$. For $`\deg'`$ at each horizontal place over a ramified prime replace the lattice $`F`$ by the intersection of the inverse images $`(G_iG_0^{-1})^{-1}F`$ for $`0\le i\le n_K`$. The term $`i=0`$ retains the original condition. We use the following nonnegative costs with the spectator normalization of the arithmetic input,
```math
B_1=b_S,\qquad B_2=\int_{-r_0}^{2C_0}(b_S-\deg M_x)\,dx,\qquad
B_3=b_S-\deg' M_{-4C_0}.
```
There are only finitely many ordinary threshold values since both $`\xi_i`$ and the suffix scores are on fixed finite grids. Thus the integral is a finite nonnegative linear combination of budget coordinates, with the lengths of the corresponding intervals as coefficients. The third cost controls the extra lattice index on any rational subcut of $`M_{-4C_0}`$, because the corresponding quotient for the subcut injects into the quotient for the full cut and $`b_S-\deg M_{-4C_0}\ge0`$.

**Degree input and calculation.** Given the threshold conditions, the initial theorem bounds each probe deficit by
```math
C\big(\operatorname{st}(J/k_0)+\alpha R_K\big)s\nu\le C(2L^2+1)s\nu .
```
The constant is independent of the field and the number of extra blocks. We use $`r=0`$ in the integral and $`r=n_K`$ for the last term. A bound depending arbitrarily on $`n_K`$ could defeat the argument when $`P`$ changes. Since the interval has length $`66C_0`$, the preceding bounds imply
```math
u_s=\frac{B_1+B_2+B_3}{sL^3}
\le C\nu\frac{1+(66C_0+1)(2L^2+1)}{L^3}\le1
```
for sufficiently large $`P`$. This holds at every grid position in the initial model. It verifies the starting hypothesis of Section 29.1.

The functional $`u_s`$ and its probe have been specified without reference to $`e`$ or to a number of copies. Apply the conditional tensorization theorem. In its selected model the same costs can change. But at every good leaf $`u_s\le21`$, hence separately
```math
B_j\le21sL^3\le sL^4\qquad (j=1,2,3)
```
once $`L\ge21`$. Section 31.3 ensures that these leaves carry total weight at least $`9/10`$. The field and weights never changed. The simultaneous field identities assumed in Section 19.2 are still available.

## 33.5 Feeding the model into the contradiction

With the selected model fixed, apply Sections 17.5–17.8. The hypotheses on tags there, the entropy estimate of Chapter 32, the independence argument of Chapter 25 and packing in Chapters 20–24 supply some nonzero signed difference $`e`$ with $`|\delta_e|\le P^{-4}`$. In particular the model was chosen before this word.

For any such word use the packet schedule of Section 19.3 with fixed ordinary repetition count $`N`$. Put $`\mathcal R_v=PL F[a_v]/\sqrt h`$, where $`a_v`$ records all $`Nk`$ local tags and $`h`$ is the digit normalization of Chapter 19. By the disjoint product rule and homogeneity each packet contributes $`PL\delta_e/\sqrt{hG}`$ to the numerator of the replication identity. This gives exactly $`kPL\delta_e/\sqrt{hG}`$ after division by $`N`$.

Use Section 31.3 with accuracy $`1/P`$ for this tuple. At every leaf $`H_s=\lambda_{s\mathcal R}/s`$ is in the cone of the marker block. In particular disjoint copies have additive squared norms, $`H_s`$ is orthogonal to the state $`S`$ on the fresh register, and it is fixed by shifts of that register controlled by the markers. For the last assertion the gate leaves the marker word unchanged, hence fixes each tag reading. Equivariance then fixes $`H_s`$. This uses more than invariance under gates supported entirely outside the marker block.

Given the simple charge approximation of Section 19.4 with $`d(Q_v+c,s\mathcal R_v)\le s/P`$ and $`c=sP^2L`$, translation and contraction in Chapter 26 give $`d(\lambda_Q+c,sH_s)\le s/P`$. Also $`\langle Q_v,S\rangle\ge-s/P`$ by the four-point estimate, since $`S`$ has norm one and trace zero and $`\mathcal R_v`$ is orthogonal to $`S`$. This identifies exactly what has to be checked about the rounding in the arithmetic realization.

**Dependency check.** We have reduced the common model and degree bounds of Section 19.2 to the initial-square theorem, the structural inputs of Chapters 26–28 and the simultaneous field data. We have not constructed those data or proved the one-slot switch estimates, the charge approximation or propagation of masks. For the full route through strong BSD the rank and leading-coefficient inputs in Chapter 13 remain separate.

**Sources and code.** Compare [the matrix and budget definitions](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44854-L44940), [selection of a common model](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44943-L45061) and [the packet and leaf calculation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L50169-L50229). [Probes.lean](../../lean/Probes.lean) checks the scalar mesh inequalities, the two cases at the end of the array, the separate budgets and the repetition factor. The last budget step is short because the dependence on the field was removed earlier.


```lean
theorem separate (r h d base L : Rat)
    (a : 0 ≤ r) (b : 0 ≤ h) (c : 0 ≤ d)
    (pos : 0 ≤ base) (large : 21 ≤ L)
    (sum : r+h+d ≤ 21*base) :
    r ≤ base*L ∧ h ≤ base*L ∧ d ≤ base*L := by
  have u := Rat.mul_le_mul_of_nonneg_left large pos
  rw [show base*21 = 21*base by grind] at u
  grind
```
