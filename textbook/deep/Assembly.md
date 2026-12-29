# 19. One model for all differences

## 19.1 The theorem we can now try to prove

**Conditional finiteness theorem.** Let $`E/F`$ be an elliptic curve over a number field. Assume that along a sequence of unbounded periods, after any required fixed base change, one can make the common arithmetic construction of Section 19.2. Assume the continuous flag geometry, tensorization and finite-scale packing inputs of Chapters 16 and 17 and the switch and propagation inputs stated below. Then $`\mathcal S`$ is finite.

The hypothesis concerning unbounded periods is an implication. If such periods exist, the constructions must apply along a sequence with $`P\to\infty`$. We will derive incompatible estimates for an explicitly specified pairing. We do not assume finiteness, a nonzero lower bound for that pairing, or a formula for an $`L`$-value. Chapters 20–24 discharge the packing hypothesis. Chapters 26–32 derive tensorization from the initial model and reconstruction inputs. Chapter 13 also uses rank and volume statements outside this theorem.

**Try the proof first.** Use only the conclusion of Section 17.8 and the inequality in Section 18.7. Find a reading whose endpoint increase divided by $`N`$ is an explicit multiple of $`\delta_e`$. Determine the required scaling by insisting that a constant lower bound on the increase give a lower bound of size $`1/P`$ on $`\delta_e`$. Then work backwards to see what properties of the switches must be uniform in $`e`$. The calculation follows.

## 19.2 The arithmetic data that have to coexist

Assume infinitude. The restriction argument and period criterion of Chapter 15 let us make fixed extensions and then choose periods $`M\to\infty`$. All fixed data, including $`n_F=[F:\mathbb Q]`$ after these extensions, are frozen before $`M`$ varies. For each large $`M`$ use the parameters in Chapters 15 and 17. The [points and fields proposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L1701-L1755) and the [simultaneous field assertion](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L3572-L3610) are arithmetic inputs. We describe the part used here.

One field $`K`$, one group $`\Gamma`$, all maps $`q_v`$ and a family of auxiliary torsor data called switches must work together. A switch is indexed by a nonzero signed difference $`e`$ and an offset $`\tau\in\Gamma`$. It provides a linear combination of auxiliary terms whose reductions modify the tag. There are two horizontal events $`E_\ell`$ of probabilities at least $`f/2`$, $`f=P^{-0.4}`$, for $`\ell=0,1`$. For an embedding $`u`$ in the event and an active successful branch $`\sigma`$, with vertical place $`v`$ determined by $`u\sigma`$, the input has the form
```math
\chi(a_v)-\sigma\sum_j\beta_j t_j=q_u(x)+\ell b\tau .
```
Here $`\chi`$ takes the relevant tag component of a joint reading and transports it by $`\sigma`$, the $`t_j`$ are the torsion offsets of the auxiliary terms after reduction and $`\beta_j`$ their coefficients. The horizontal offset $`q_u(x)`$ is known from the marker $`x`$. The crucial feature is that the right side no longer depends on the branch. For each $`u`$ the active fraction is $`1/n_F`$, with failure among active branches of probability $`O(P^{-100})`$. The predicted shift can therefore be used on an entire horizontal reduction, with an error estimate for the failures.

The height and ramification bounds that make these switches admissible in the model are additional inputs. As a check on the scales, the ordinary contribution $`O(W^2 P/D^2)`$ is $`O(P^{60003-2B_0})`$, hence $`O(P^{-B_0/2})`$ when $`B_0>40002`$. The separate, much larger contribution of the coarse term requires the estimates of the source. A large period alone does not imply the displayed reduction identity.

Use the existence and budget parts of the [common model proposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44943-L44972). Chapter 33 derives these from the initial square and field data. Chapter 17 proves the small increment. From now on the model, $`\Phi`$, the weights $`\alpha_v`$ at every vertical place and all the $`q_v`$ are fixed for this $`P`$. Only now choose an arbitrary nonzero $`e`$.

## 19.3 Repetition has an exact conversion factor

Take $`Nk`$ independent packets from Chapter 17, indexed by $`j,i`$, and the independent symbol $`y`$ of Chapter 18. Take the initial marker $`m_*`$ to consist of every $`x_{ji},z_{ji}`$. Let $`a_v`$ be the joint reading of the $`Nk`$ tags $`q_v(x_{ji}+b_{ji}e)+z_{ji}`$. Its entropy is $`NkG`$. Put
```math
\mathcal R_v=\frac{PL}{\sqrt h}F[a_v],\qquad
H'=\Phi((\mathcal R_v)_v),\qquad L=\log P.
```
**Replication identity.** We claim
```math
\frac{\langle H',T_N-T_0\rangle}{N}
=\frac{kPL}{\sqrt{hG}}\,\delta_e .
```
At each $`v`$ the packet recodings of Section 17.7 are simultaneous on disjoint bits. Every partial joint reading is a chamber on the union of its registers. Consequently the restricted product rule for the mean can be applied successively. The result is a scaled sum of the copies of $`Z_e`$. Both endpoints split over the same registers and the register for $`y`$. Polarize the product distance identity. Squared norms and squared distances add, hence the pairings add. The $`y`$ component contributes zero. The two endpoint contributions in one packet differ by $`PL\delta_e/\sqrt{hG}`$, since the endpoints themselves are normalized by $`\sqrt G`$. Multiply by $`Nk`$ and divide by $`N`$.

If the factor $`1/\sqrt h`$ were omitted, the coefficient of $`\delta_e`$ would be of order $`P\sqrt{\log P}`$ for fixed $`k`$. Tracking both square roots is necessary for the stated $`1/P`$ lower bound.

## 19.4 A common threshold produces a common witness

Here are the remaining model inputs, and the estimates they imply. A finite tree of geodesic interpolations approximates $`H'`$ within $`1/P`$ with leaf backgrounds $`H_s`$ at positive scales $`s`$. Good leaves have total probability at least $`9/10`$ and satisfy the three degree bounds of the common model. Each background is carried by the marker bits, pairs to zero with $`S`$ and is fixed by shifts of $`y`$ by marker functions. At a leaf write $`\mu=0.1s`$, $`c=sP^2L`$ and $`\nu=1-e^{-0.1}`$. The model supplies a tuple of charges $`Q_v`$ and a reference flag $`\lambda_Q`$ with
```math
d(\lambda_Q+c,sH_s)\le s/P,\qquad
\mathbb E_v\langle Q_v,S\rangle\ge -s/P.
```
These estimates use the rounding error of at most $`s/P`$ per entry and orthogonality to the disjoint register of $`y`$. The expectation over $`v`$ here and below uses the original weights.

**Switch input.** At a good leaf use the [one-slot proposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L47500-L47547) for the empty switch and the $`Nk`$ switches with offsets $`\tau_i`$ in their specified packets. A slot is the common space on which these auxiliary filtrations live. We need bounded simple flags $`J_0,J_{ji}`$ there, with scores in one interval $`I=[-2C_0,2C_0]`$ independent of $`N,P,e`$. The proposition supplies a pairing with $`f_y`$ of at least $`1/(2n_F)`$ for $`J_0`$, where $`S=\sqrt{h/G}\,f_y`$. It supplies nonpositive pairings of $`H_s`$ with indicators of their cuts, using the disjoint-copy norm identity for $`H_s`$. We also use its integrated degree estimate and its mean square comparison on active successful branches.

Choose one uniform threshold $`t`$ on $`I`$ and put $`M_0=(J_0)_t`$, $`M_{ji}=(J_{ji})_t`$. These cuts are called masks. There are only finitely many tuples of masks of positive probability, because the flags have finitely many jumps. Integrating a cut indicator reconstructs its score up to the constant lower endpoint of $`I`$. That constant pairs to zero with $`S`$. Therefore
```math
\mathbb E_t\langle 1_{M_0},S\rangle
=\frac{\langle J_0,S\rangle}{|I|}
\ge\frac{1}{2n_F|I|}\sqrt{h/G}.
```
The same threshold also computes discrepancies. For two real scores in $`I`$ the measure of thresholds separating them equals their absolute difference. In the pair law this gives the integral of cut discrepancies as the $`d_1`$ distance. With independent thresholds even two copies of the same constant score at the midpoint would disagree half the time.

For a mask $`M`$ denote its length fraction by $`r(M)`$ and the charged degree by $`\deg_{\rm ch}(M)`$. The [propagation cost](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L49001-L49018) uses a common scalar $`b_S`$ from the slot. Since $`\|1_M\|\le1`$ and $`\langle H_s,1_M\rangle\le0`$, the reference estimate gives
```math
\begin{aligned}
C(M)&=b_S-\deg_{\rm ch}(M)+\nu\langle\lambda_Q,1_M\rangle\\
&\le b_S-\deg_{\rm ch}(M)-\nu c\,r(M)+\nu s/P.
\end{aligned}
```
The integrated degree input bounds the integral over $`I`$ of the first three terms on the right by $`O_N(sP^{0.6-0.18/g})`$. Divide by $`|I|`$ and absorb the rounding term. Thus $`\mathbb E_t C(M)=O_N(sP^{0.6-0.18/g})`$. The fraction $`r(M)`$ includes the inactive branches when their zero score exceeds or equals the threshold.

## 19.5 Horizontal conditioning and the price of a test

For a fixed step and event $`E_\ell`$ let the gate on the factor at $`u`$ act on readings by $`y\gets y+q_u(x)+\ell b\tau_i`$. It preserves the marker and charge. Section 19.2 identifies its shift on each successful active branch. The joint probability of the horizontal event and active success is at least a fixed positive multiple of $`f`$. Thus the conditional mean square comparison in the switch input applies and is $`o(1)`$ there for fixed $`N`$, uniformly in the switch and good scale. The flags on inactive branches have score zero. On failed active branches the bounded scores and vanishing failure probability contribute $`o(1)`$. With equal branch lengths, Cauchy–Schwarz gives mean $`d_1=o(1)`$ conditional on $`u\in E_\ell`$.

A bar denotes reduction. Write $`\Delta_{\rm len}`$ for the discrepancy using actual length before normalization. The charged slot has reduction length $`\mu P`$. Integrating the common threshold therefore yields
```math
\mathbb E_{u\mid E_\ell,t}
\frac{\Delta_{\rm len}(\overline M_{ji},\overline U_\ell\,\overline M_0)}{sP}
=\frac{\mu}{s|I|}\,o(1)=o(1).
```
There is no selection of a branch at which all steps succeed. We need one mean bound for each step.

**Constructing the test from the degree inequality.** The source realizes the flags on an auxiliary space $`V[T]`$ of length $`T`$ and degree zero, called a tape. Assume its semistability, which ensures each subobject has nonpositive degree, and the stated semicontinuity and degree inequality. Normalize by
```math
\lambda(A)=|A|/T,\qquad
\mathrm{ht}(A)=-\deg(A)/(\tfrac12 TP^{0.6}).
```
Take the full product of reductions over an event of mass $`a\ge f/2`$, using conditional weights on the horizontal factors and length divided by $`TP`$ in each. The reduction preserves order and normalized length. The [degree inequality](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6568-L6587) in the normalization of the [reduction argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L49664-L49702) gives
```math
aTP\,e_\rho(A,Z)\le
\deg(A\vee Z)+\deg(A\wedge Z)-\deg(A)-\deg(Z).
```
Since $`aTP\ge TP^{0.6}/2`$, division gives exactly the test inequality of Chapter 18. Restricting also to good vertical branches would require a new proof of length preservation for arbitrary cuts and could change the mean in Chapter 17.

## 19.6 Lifting the masks and checking every power

**Propagation input.** Use [propagation of a mask](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L49027-L49070) and the common realization of the reading flags. It is essential that all masks can be lifted on the same $`V[T]`$ for sufficiently large $`T`$, with pairings, geodesics, gates and height-zero readings preserved. For each mask the theorem gives a flag $`F_M`$ within $`\mu+2/T`$ of the neutral reference on the tape. After adding $`c`$ and dividing by $`s`$, that reference is within $`1/P+o_T(1)`$ of $`H_s`$. The input for a centered height-zero $`S`$ is
```math
\liminf_{T\to\infty}\langle F_M,S\rangle
\ge\mathbb E_v\langle Q_v,S\rangle+\mu\langle1_M,S\rangle .
```
Write $`h_T`$ for the unscaled integrated height with length normalization $`T`$. The theorem gives nonnegative penalties $`p_M(u)`$ with
```math
h_T(F_M)+\tfrac12\mathbb E_u p_M(u)\le C(M)+o_T(1).
```
The last input bounds $`P`$ times the normalized $`d_1`$ discrepancy between the reduced lifts by the actual mask discrepancy plus both penalties. We use depth $`P`$ and the same lift for every comparison, even when the gate depends on $`u`$.

At a good leaf use $`X=(F_{M_0}+c)/s`$ and $`Y_{ji}=(F_{M_{ji}}+c)/s`$. Their common reference gives $`d(X,H_s)\le0.1+2/(Ts)+1/P+o_T(1)\le1`$. The signal is at least
```math
\mathbb E_t\langle X,S\rangle\ge
\frac{0.05}{n_F|I|}\sqrt{h/G}-1/P-o_T(1).
```
Indeed the constant shift pairs to zero and $`\mu/s=0.1`$. For heights divide the bound for $`h_T`$ by $`sP^{0.6}/2`$. Each expected height is $`O_N(P^{-0.18/g})+o_T(1)`$. For each penalty, conditioning can enlarge the mean by at most $`2/f`$ since the penalty is nonnegative. Dividing by $`sP`$ gives
```math
\frac{\mathbb E_{u\mid E_\ell,t}p_M(u)}{sP}
\le\frac{4\mathbb E_t C(M)}{fsP}+o_T(1)
=O_N(P^{-0.18/g})+o_T(1).
```
The equality uses $`fP=P^{0.6}`$. The mask discrepancy was already controlled in Section 19.5. Thus the expected cost per step tends to zero after taking $`T`$ sufficiently large for each fixed finite instance.

Replace the leaf by the finite distribution of simultaneous masks from the common threshold, expressed as a binary tree by splitting off one possible tuple at a time. Repeating the background at the new leaves leaves its interpolant unchanged. At other leaves use the rescaled neutral reference for every comparison flag. Its neutrality and invariance under the charge-preserving gates give zero cost, and its signal is at least $`-1/P-o_T(1)`$ by proximity to the orthogonal background. These neutral reference properties are part of the [realization used here](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L50365-L50455).

For each fixed $`N,P,e`$ we now choose $`T`$ after all masks and scales. There are finitely many, so take the scaled errors below $`1/P`$. The good weight is at least $`0.9`$ and $`G/h\to k`$. Since $`0.9\cdot0.05>0.04`$, we can take
```math
\eta=\frac{0.04}{n_F|I|\sqrt k}>0,\qquad
\varepsilon_P\longrightarrow0\quad\text{for fixed }N.
```
The constant $`\eta`$ is independent of $`N`$. The error bound is uniform over the signed differences by the uniform estimates above. The chosen auxiliary length itself may vary.

## 19.7 Finishing the contradiction

Insert $`H'`$ of Section 19.3 in the result of Chapter 18, taking $`\delta=1/P`$. The identity gives
```math
\frac{kPL}{\sqrt{hG}}\,\delta_e\ge
\eta-\frac{1+1/P}{\sqrt N}-k(R\varepsilon_P+2\tau_2(R)).
```
First choose $`N`$ with $`2/\sqrt N<\eta/4`$. Next fix $`R`$ with $`2k\tau_2(R)<\eta/8`$. For these fixed choices take $`P`$ large enough that $`kR\varepsilon_P<\eta/8`$. The auxiliary $`T`$ is always chosen last within each finite instance. We obtain
```math
P\delta_e\ge\frac{\eta}{2k}\frac{\sqrt{hG}}{L},\qquad
\frac{\sqrt{hG}}{L}\longrightarrow\frac{0.01\sqrt k}{g}.
```
For example $`c_* =0.01\eta/(4g\sqrt k)`$ is an eventual positive lower bound. This holds for every nonzero $`e`$ in the fixed model. Chapter 17 gives one such $`e`$ with $`|\delta_e|\le P^{-4}`$. Combining yields $`0<c_*\le P^{-3}`$ along an unbounded sequence, an impossibility. The period criterion proves the conditional theorem. Compare the [final assembly](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L50456-L50526).

**Quantifier test.** Suppose instead we were given a model for each $`e`$ in which only that $`e`$ has a lower bound. With two differences and two models, assign the measurements $`(1,0)`$ and $`(0,1)`$ in the respective models. Each difference can be detected somewhere. Each model also has a zero measurement. There is no contradiction. Permitting a different width $`T`$ in the auxiliary proof is safe precisely because the resulting inequality is about the original, unchanged $`\delta_e`$.

## 19.8 What this gives back to BSD

With finiteness in hand, take $`h`$ divisible by the exponent in Section 15.3. The higher Selmer image at every level $`m`$ is exactly the point subgroup. For a prime $`\ell`$ the inverse limit of the $`\ell^u`$-Selmer groups under the downward maps is then $`E(F)\otimes\mathbb Z_\ell`$. Indeed each component of a coherent family comes from a point class by lifting far enough. Injectivity on the left makes these point classes compatible. Conversely compatible point classes map to coherent Selmer classes. Finite generation of $`E(F)`$ identifies the completion with the indicated tensor product, including its $`\ell`$-primary torsion. Tensoring with $`\mathbb Q_\ell`$ now gives the algebraic rank.

This controls a group appearing in the BSD formula. It does not establish the analytic order of vanishing, compute the order of $`\mathcal S`$ from an $`L`$-value or identify the integral volume in Chapter 13. A reader claiming the full formula here should point to the first line comparing a period or a regulator with an analytic leading coefficient. There is no such line in the finiteness proof.

**Source audit.** The references in Chapters 15–19 pin OpenAI's December 19 finiteness manuscript with its [December 25 correction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/README.md). In [Proposition 18.3](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40443-L40456) the station list meets the size bound at $`S`$. The generator count is controlled by a fixed power of $`e_{18}`$, giving logarithmic size $`O((\log d)^{18})`$ within the Mid budget. The input count per added operation is controlled at High. This is part of the imported construction. It would be incorrect to assign both lists the bound at $`S`$. The corrected estimates and the source's other model-building results are dependencies of this exposition, without an independent verification here.

**Reconstruction examination.** Close Chapters 15–19. Given only the inputs explicitly marked in these chapters, derive the image criterion, the period margin, the mean join estimate, the two monotone functions, the shared-witness argument and the factor $`kPL/\sqrt{hG}`$. For each step give one false replacement and explain its failure. As a transfer problem replace the event scale by $`P^{-\theta}`$ and the degree-cost bound by $`sP^\beta`$. What exponents allow the same deduction?

**Solution to the transfer problem.** Use normalized height with denominator $`TP^{1-\theta}/2`$, assuming the corresponding reduction inequality and all other hypotheses persist. The height bound and the conditional penalty bound both scale as $`P^{\beta+\theta-1}`$. Thus $`\beta+\theta<1`$ suffices. Equality gives only bounded cost and might still work with an additional vanishing factor. The original margin is $`0.18/g`$. This checks the exponent arithmetic without claiming a new construction at other scales.

## 19.9 Checking the algebra of repetition

[Repetition.lean](../../lean/Repetition.lean) works in integer units. The scalar inputs are the geometric inequalities after a common rescaling in the discrete version. The file proves the clipped-step cancellation, two nested telescoping estimates, the positive margin and the logical and arithmetic contradictions. In this listing `d j i` is a pairing after digit $`i`$ and `t j` is an endpoint pairing. The theorem applies the transfer error once. It neither models Gaussian scores nor constructs a Tate–Shafarevich group.

```lean
theorem repeat_blocks (t : Nat → Int) (d : Nat → Nat → Int)
    (n k : Nat) (signal loss err out : Int)
    (start : ∀ j, j < n → d j 0 = t j)
    (step : ∀ j, j < n → ∀ i, i < k → d j i - d j (i+1) ≤ loss)
    (renew : ∀ j, j < n → d j k + signal ≤ t (j+1))
    (transfer : t n - t 0 ≤ out + err) :
    n * (signal - k * loss) ≤ out + err := by
  apply Int.le_trans _ transfer
  apply telescope
  intro j hj
  have a := telescope (d j) k (-loss) (by
    intro i hi
    have := step j hj i hi
    omega)
  rw [Int.mul_neg, start j hj] at a
  have b := renew j hj
  omega
```
