# 17. Finding one pair after averaging

## 17.1 The quantifiers are the problem

At each of $`m`$ places send a binary vertex to its corresponding coordinate. Every local map has only two values. The tuple of all maps is injective. Consequently the assertion that each place identifies some distinct pair cannot yield one pair identified at all places. Even passing to the most popular value at every place can select incompatible fibres.

We seek a different conclusion. Build a single flag for each vertex by taking a mean over places. Show that two of these flags are close. Translate their difference back to a measurement on one signed word. The following proof isolates an essential use of arithmetic tensor geometry. A bound for the size of each local image survives averaging in the form of a bound on the exponential moment of a join. It would generally fail as a bound on the size of the joint image.

## 17.2 Packets and the measurement

Keep $`P,m`$ from Chapter 15. Let $`g=1`$ for our elliptic curve. Retain the dimension letter $`g`$ so that the powers can be checked against the source. Fix a sufficiently large integer $`B_0`$ as in the arithmetic construction. Put
```math
\begin{aligned}
L&=\log P,& h&=0.01L/g,& r&=2^{\lfloor h/\log2\rfloor},\\
\gamma&=\log r,& D&=r^{100B_0g},& W&=2^{\lfloor30001\log_2 P\rfloor},\\
\Gamma&=(\mathbb Z/D)^{2g},& k&=200B_0g^2,& G&=\log|\Gamma|=k\gamma .
\end{aligned}
```
One element of the torsion group occupies exactly $`k`$ digits in base $`r`$ after a basis is chosen. Thus $`k`$ is fixed even as $`r`$ grows. We have $`h-\log2<\gamma\le h`$, $`D\asymp P^{B_0}`$, and eventually $`G\le\sqrt P`$. The constants hidden in the last threshold may be very large.

Let $`[a]=\{0,\ldots,a-1\}`$. A packet consists of independent uniform $`x\in[W]^m`$, $`z\in\Gamma`$ and $`b\in[r]`$. For every place $`v`$ above $`p`$ in a common number field $`K`$, let $`q_v:\mathbb Z^m\to\Gamma`$ be a group homomorphism. Use weights $`\alpha_v=[K_v:\mathbb Q_p]/[K:\mathbb Q]`$, whose sum is one. All the upper estimates hold for arbitrary such maps, so failed places may be filled in arbitrarily for this part. Define
```math
U_v=q_v(x)+z,\qquad z_v(i)=q_v(x+bi)+z=U_v+bq_v(i).
```
Here $`i`$ may be any integral word. The addition is in $`\Gamma`$ after applying $`q_v`$. The independent pad $`z`$ makes each tag uniform even conditional on $`x,b`$.

For a balanced reading $`a`$ (all fibres of the same size), $`F[a]`$ denotes the associated flag. Write $`\Phi`$ for the mean over places. Our measurement is
```math
Z_i=\Phi((F[z_v(i)])_v),\qquad
\delta_i=\langle Z_i,F[x,z,b]\rangle-\langle Z_i,F[x,z]\rangle.
```
The question is how much the extra digit changes a pairing. The background $`F[x,z]`$ can have very large norm. A proof using that norm as an error multiplier loses useful information.

## 17.3 What we assume about the tensor model

We use the [tensorization theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43534-L43607) and the [independent pair lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44497-L44510) of the pinned manuscript in this chapter. Chapter 25 derives the second from the model properties. Here is the precise content needed in the proof. A gate is a reversible recoding of finitely many uniform bits. On the model it acts by an isometry respecting the operations on cuts. The dyadic sizes above allow the indicated permutations to be gates.

**Readings.** The flag depends only on the partition into fibres. Its score is centered Gaussian with variance $`\log|\mathrm{im}(a)|`$. In independent coordinate blocks, joint readings add and their scores are independent. A reversible recoding may be used to exhibit those blocks. For two balanced readings on the same bits the model provides
```math
d(F[a],F[c])\le\sqrt{H(a\mid c)}+\sqrt{H(c\mid a)}.
```
Entropy here uses natural logarithms. These are assertions about the realization of readings, stronger than statements about their marginal scores alone.

**Mean.** On the height-zero domain the mean is order preserving, gate equivariant, positively homogeneous, fixes diagonal inputs, averages traces and commutes with common constant translations. Distances between means are at most the weighted average of distances. The domain is closed under the required joins and shifts. On disjoint blocks the product embedding is isometric, centered components pair to zero across blocks, and the mean commutes with adding chamber tuples on these blocks. We use no additivity for arbitrary tuples on the same block.

**Independence.** The cuts on a finite block lie in a closed sublattice increasing with the block. To a classical list supported there we may adjoin a pair of the centered states used here on a disjoint block once the new pair has all exponential moments. The enlarged list is classical and the new pair independent of the old list. This property will justify taking independent copies. Independence of each individual score from each old score would be insufficient.

## 17.4 The packing theorem used here

Write $`n=2^m`$ and $`H=\max(1,G)`$. A register consists of a root $`R`$ and endpoints $`E_i`$, indexed by vertices. Use countably many copies indexed by $`a`$. Here are the hypotheses of the [finite-scale theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4708-L4721) with its [array definition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4605-L4638).

**Individual condition.** Pair laws do not change with the copy. All listed scores $`V`$ are centered with $`\mathbb E e^{|V|/P}\le3`$. Each endpoint has distance within $`P^{-10000}`$ of one from its root.

**Independence condition.** In the closed sublattice generated by the cuts of finitely many registers and the two extrema, one may choose at most two flags in total. From each of finitely many other registers one may choose at most two listed flags. The resulting list must be classical, with the block from each additional register independent of the rest. Observe the difference between two from the whole starting block and two from each new register.

**Join condition.** For every finitely supported set of nonnegative weights $`w_a`$ with $`B=\sum_a w_a^2\le P^{3000}`$, form $`R^*=\sum_a w_aR^a`$, $`E_i^*=\sum_a w_a E_i^a`$ and $`J=\bigvee_i E_i^*`$. Require
```math
\log \mathbb E\exp(J-R^*)\le B/2+H
```
in the pair law. The star always means the same weights in all these sums.

**Conclusion used.** For sufficiently large $`P`$, if $`\log n\le P^{105}`$ and $`P^{-1}\le H\le P`$, two distinct indices satisfy
```math
d(E_i,E_j)\le(2+10/P)H/\log n .
```
The theorem supplies this implication. The task now is to prove all its hypotheses in our model. Chapters 20–24 prove this theorem. The example in Section 16.7 shows why the limiting constant is sharp.

## 17.5 The right root and the individual scores

In each copy put
```math
R_v=F[U_v,b]/\sqrt\gamma,\quad E_{i,v}=F[z_v(i)]/\sqrt\gamma,
\quad R=\Phi((R_v)_v),\quad E_i=Z_i/\sqrt\gamma .
```
The root retains the digit. This choice makes each local difference a normalized missing digit and allows a translation to preserve the root. Pair laws agree across copies by permutation of registers. Each local variance is at most $`1+G/\gamma=1+k\le P`$ eventually.

Let $`V=\Phi((V_v)_v)`$ be any listed flag. For a constant $`u`$, $`V\vee u\le\Phi((V_v\vee u)_v)`$ because the right side dominates both terms. Subtract $`u`$ from the traces. With $`Z`$ a real centered normal of variance $`P`$,
```math
\mathbb E(V-u)_+\le\sum_v\alpha_v\mathbb E(V_v-u)_+
\le\mathbb E(Z-u)_+ .
```
For the last step add independent centered Gaussian noise of the missing variance and condition on $`V_v`$. Jensen's inequality applies to the positive part. Trace averaging gives zero mean, so subtracting the identical means of $`V-u`$ and $`Z-u`$ also proves the estimate for the opposite tails.

For $`s>0`$, integration by parts gives $`e^{st}=\int_{\mathbb R}(t-u)_+s^2e^{su}\,du`$. Use the opposite tails for $`s<0`$. Tonelli's theorem applies to nonnegative integrands. Thus $`\mathbb E e^{sV}\le e^{Ps^2/2}`$ and $`\mathbb E e^{|V|/P}\le2e^{1/(2P)}\le3`$ for large $`P`$. This also supplies all the moments needed for the independent pair lemma. Start with the two arbitrary flags, which have a pair law, and adjoin the new pairs one block at a time. This proves the full independence condition.

## 17.6 Why wraparound is an error

Disjoint blocks give $`R=E_0+F[b]/\sqrt\gamma`$ and $`d(E_0,R)=1`$. For a vertex $`j`$, let $`g_j`$ substitute $`x-bj`$ for $`x`$ cyclically modulo $`W`$ with $`z,b`$ fixed. This permutation preserves the uniform law. If there is no wrap, the substituted tag equals $`z_v(i-j)`$ and adding $`bq_v(j)`$ to the first entry of the substituted root recovers $`(U_v,b)`$. The correction is a relabeling of root values because the root contains $`b`$.

**Check the boundary.** For $`\Gamma=\mathbb Z/8`$, $`W=4`$, $`q(x)=x\bmod8`$, $`x=0`$, $`b=j=1`$, the substitute for $`x`$ is three, while the intended signed integer is minus one. Their images differ by four. Both moduli being powers of two does not force $`q(W)=0`$. For the actual parameters the chance of any wrap is at most $`mr/W\le P^{-29000}=\rho`$ by a union bound.

Two readings disagreeing with probability at most $`\rho<1/2`$ after relabeling have either conditional entropy at most $`h_{\rm bin}(\rho)+\rho\log(|\Gamma|r)`$ here. Reveal the disagreement indicator first. On agreement the second value is known, on disagreement it has at most $`|\Gamma|r`$ possibilities. Binary entropy obeys $`h_{\rm bin}(\rho)\le\rho(1+\log(1/\rho))`$. Apply the entropy inequality of Section 17.3, then contractivity and equivariance, to obtain
```math
d(g_jZ_i,Z_{i-j})\le P^{-12000},\qquad
d(g_jR,R)\le P^{-12000}/\sqrt\gamma .
```
Indeed the unnormalized bound is twice the square root of the entropy bound, with $`\log(|\Gamma|r)\le\sqrt P+\log P`$. Take $`j=i`$ and compare both ends of the segment to $`(E_0,R)`$ to get $`|d(E_i,R)-1|\le2P^{-12000}/\sqrt\gamma\le P^{-10000}`$.

## 17.7 The estimate that survives unrelated local coincidences

Take the weights of Section 17.4. Form the corresponding local starred flags and $`J_v=\bigvee_i E_{i,v}^*`$. Since copies use disjoint blocks, the product property gives $`E_i^*=\Phi((E_{i,v}^*)_v)`$ and the analogous identity for the root. This argument supplies no formula for $`\Phi`$ of the local joins.

Fix $`i,v`$. Recode $`z`$ to $`z_v(i)`$, holding $`x,b`$ fixed. This is reversible by subtracting $`q_v(x+bi)`$. The readings $`(U_v,b)`$ and $`(z_v(i),b)`$ determine one another. The root is therefore the sum of the endpoint and an independent normalized digit in these coordinates. In the pair law $`E_{i,v}^*-R_v^*`$ has distribution $`\mathcal N(0,B)`$, the negative of a weighted sum of independent standard normals. We can use a different recoding for each pair $`i,v`$.

For each real $`u`$, monotonicity and translation give
```math
J\vee(R^*+u)\le\Phi\big((J_v\vee(R_v^*+u))_v\big).
```
Take the trace and subtract the trace of $`R^*+u`$. The result bounds $`\mathbb E(J-R^*-u)_+`$ by the average of the corresponding local quantities. At a fixed place begin with $`T_0=R_v^*+u`$ and adjoin distinct local endpoints one by one. At a later stage $`T\ge T_0`$, adjoining $`E`$ increases the trace by
```math
\mathrm{tr}(E)-\mathrm{tr}(E\wedge T)
\le\mathrm{tr}(E)-\mathrm{tr}(E\wedge T_0)
=\mathbb E(E-R_v^*-u)_+ .
```
Here the valuation identity and monotonicity of meet have replaced any putative simultaneous maximum of the random scores. Only $`q_v(i)`$ matters to an endpoint at this place, so there are at most $`|\Gamma|`$ increases. For $`Z_B\sim\mathcal N(0,B)`$ this gives
```math
\mathbb E(J-R^*-u)_+\le|\Gamma|\mathbb E(Z_B-u)_+.
```
The bound is identical at every place even when all the local partitions differ. Integrate against $`e^u\,du`$. The logarithm gives $`B/2+G`$ as an upper bound, proving the join condition, including zero weights.

## 17.8 A small signed difference

All scale inequalities now follow from Section 17.2 and $`\log n=m\log2`$. Invoke packing. For its two distinct vertices $`i,j`$, translate both by $`g_j`$ and put $`e=i-j`$. Undo the normalization and use both gate errors. We get
```math
d(Z_e,Z_0)\le(2+10/P)\frac{H\sqrt\gamma}{m\log2}+2P^{-12000}.
```
The state $`Z_0`$ belongs to the block $`(x,z)`$. By the product isometry, appending the centered digit to $`F[x,z]`$ leaves its pairing with $`Z_0`$ unchanged. In detail the squared norm and the squared distance from $`Z_0`$ both increase by $`\gamma`$, which cancels under polarization. Thus $`\delta_0=0`$. The distance between the two test flags is $`\sqrt\gamma`$. The four-point inequality gives
```math
|\delta_e|\le d(Z_e,Z_0)\sqrt\gamma
\le(2+11/P)\frac{H\gamma}{m\log2}\le P^{-4}.
```
To absorb the error use $`m\log2\le P^{105}`$, $`H\ge1`$ and $`\gamma\ge\log2`$. The last estimate follows already from $`m\ge P^{99}`$, $`H\le\sqrt P`$ and $`\gamma\le\log P`$. This finishes the [upper argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44614-L44793) assuming the specified tensor and packing results.

**Research exercise.** How sharp a packing theorem is necessary for this application? Suppose a weaker theorem gives distance at most $`C(H/\log n)^\beta`$ with $`\beta>0`$ fixed and the same hypotheses. Then $`P|\delta_e|=O(P^{1-100\beta}(\log P)^{1+\beta})+o(1)`$ because $`H=O(\log P)`$ and $`m\asymp P^{100}`$. Every $`\beta>1/100`$ suffices for the coming contradiction. At equality this upper bound alone fails. This computation separates the need to prove some packing estimate for nonclassical flags from the harder goal of obtaining its optimal constant.

## 17.9 Prove packing yourself under a stronger hypothesis

There is a short proof in a special case. Work it through to locate exactly why the general theorem is difficult. Suppose the root and all endpoints of each register have simultaneous classical scores, and the full registers are independent identically distributed copies in common coordinates. Require that joins in these coordinates are maxima. These extra assumptions are stronger than Section 17.4. For the parameters of this chapter we can then prove the existence of distinct endpoints at distance at most $`P^{-40}`$ using only the join bound and a central limit theorem.

**Step one.** Set $`X_i=E_i-R`$ in the joint law and write $`\sigma_i^2=\mathbb E X_i^2`$. These are centered random variables, with $`|\sigma_i^2-1|\le3P^{-10000}=\epsilon`$ for large $`P`$. Put $`B=P^{200}`$ and choose the first $`a`$ weights equal to $`\sqrt{B/a}`$ and all remaining weights zero. With $`P`$ fixed, let $`a\to\infty`$. The vector central limit theorem gives convergence of the weighted sums to $`\sqrt B\,Y`$ where $`Y`$ is a centered Gaussian vector with the covariance of $`X`$. Singular covariance is allowed.

The exponential of the maximum is unbounded. Apply convergence in distribution first to its minimum with a fixed constant, a bounded continuous function. Then increase the constant to infinity and use monotone convergence. The join bound passes in the needed direction,
```math
\mathbb E\max_i Z_i'\le e^H,\qquad Z_i'=\exp(\sqrt B\,Y_i-B/2).
```
There is no estimate uniform in the dimension hidden here. The number of endpoints is held fixed during this limit.

**Step two.** If all distances $`d_{ij}=d(E_i,E_j)`$ exceed $`P^{-40}`$ for $`i\ne j`$, the individual exponential moments nearly saturate the Gaussian bound while their overlaps are small. In fact
```math
\begin{aligned}
\mathbb E Z_i'&=e^{B(\sigma_i^2-1)/2}\ge e^{-B\epsilon/2},\\
\mathbb E\sqrt{Z_i'Z_j'}&=
\exp\left(\frac{B(\sigma_i^2+\sigma_j^2-2)}4-\frac{Bd_{ij}^2}{8}\right)\\
&\le\exp(B\epsilon/2-P^{120}/8).
\end{aligned}
```
For the second line, $`\mathbb E(Y_i-Y_j)^2=d_{ij}^2`$ since subtracting the same root cancels in joint coordinates. Expand the variance of $`Y_i+Y_j`$ and use the Gaussian moment formula.

For nonnegative numbers the sum minus the largest is at most the sum of all pairwise geometric means. Indeed choose a largest entry and pair each other entry with it. Taking expectations gives
```math
e^H\ge n e^{-B\epsilon/2}-\binom n2\exp(B\epsilon/2-P^{120}/8).
```
Since $`\log n\le P^{105}`$, the second term is $`o(n)`$ and the first is $`(1-o(1))n`$. But $`H\le\sqrt P`$ and $`\log n=m\log2\ge P^{99}`$ for large $`P`$. This contradiction proves the special case. The resulting distance suffices by the gate and four-point argument in Section 17.8.

**Why we cannot remove the extra assumption here.** The vector central limit theorem needs a covariance matrix of all root differences. In the plane of Section 16.7 put $`x=1`$. The root is zero and three endpoints give the indefinite matrix from Section 16.1. Even postulating a Gaussian vector with those pair covariances is impossible. A proof that uses only two endpoints at a time must replace the simultaneous maximum argument. Chapters 20–24 give that proof. Chapter 25 derives the needed independence from properties of the tensor model.
