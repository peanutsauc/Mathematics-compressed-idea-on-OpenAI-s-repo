# 24. A prediction at many scales

## 24.1 Two contractions with different jobs

Keep the notation of Chapters 21–23. The proof needs two contractions. Contracting the targets alone exposes a lower bound for $`Q_c`$. Contracting the targets and the candidate together permits comparison between two scales. Confusing these operations loses the small excess above the lower bound.

For each $`i`$ suppose $`T_i,T_0`$ belong to a common probe lattice, which can vary with $`i`$. Use the abbreviations
```math
\begin{aligned}
D^2&=\overline{d_{\nu_i}(T_i,T_0)^2},&
Z_0^2&=d_{\nu_0}(S,T_0)^2,\\
\mathcal E_c(S)&=\overline{E_i^c(S,T_i)},&
L_c(S)&=h(S)/c-\gamma_0^c(S,T_0)/r .
\end{aligned}
```
Here $`Z_0^2`$ is a scalar and the letter $`L_c`$ denotes a remainder. The objective becomes
```math
Q_c(S)=L_c(S)+\frac{Z_0^2}{2r}+\frac{\mathcal E_c(S)}{2\theta}.
```
Use the common-target bound with $`T_0`$ on all legs. Since outgoing discrepancies are nonnegative, $`L_c(S)\ge0`$. Also $`cL_c(S)`$ is nonincreasing by Section 23.6. Dividing by the increasing positive $`c`$ shows $`L_c(S)`$ itself is nonincreasing.

For $`0<q<1`$ let $`T_i(q)=(1-q)T_0+qT_i`$. Denote by $`Q_{c',q}`$ the objective with these targets at scale $`c'`$ and unchanged root. We first prove for $`c\le c'<c/q`$ that
```math
\begin{aligned}
0\le \overline{E_i^{c'}(S,T_i(q))}
\le q\mathcal E_c(S)+(1-q)Z_0^2-q(1-q)D^2 .
\end{aligned}
```
The main issue is comparing the mixed terms at different scales.

## 24.2 Why the ratio of scales is restricted

Set $`u=c'q/c`$. The strict ratio condition gives $`0<u<1`$, so on the probe lattice of $`T_i,T_0`$ we can write
```math
c'T_i(q)=u(cT_i)+(1-u)\left(\frac{c'(1-q)}{1-u}T_0\right).
```
Apply concavity of $`p_i^1(S,\cdot)`$, use the pairing lower bound at the second target and divide by $`c'`$. By the scale identity this gives
```math
p_i^{c'}(S,T_i(q))
\ge q p_i^c(S,T_i)+(1-q)\langle S,T_0\rangle_{\nu_i}.
```
The second target may be very large. Its bound is needed only for fixed scales as $`t\to0`$. A uniform bound over all ratios has not been used.

Expand the squared target norm by the chord identity in the pair law,
```math
\begin{aligned}
\|T_i(q)\|_{\nu_i}^2={}&(1-q)\|T_0\|_{\nu_i}^2+q\|T_i\|_{\nu_i}^2\\
&-q(1-q)d_{\nu_i}(T_i,T_0)^2.
\end{aligned}
```
On substituting in $`E_i^{c'}`$, the terms with coefficient $`1-q`$ form $`(1-q)d_{\nu_i}(S,T_0)^2`$. Averaging gives $`(1-q)Z_0^2`$ by valuation balance. This proves Section 24.1. The calculation combines real numbers obtained from separate pair laws. It made no simultaneous choice of scores for the root, endpoint and predictor.

## 24.3 A lower bound that sees the excess

Choose $`q=r`$, $`c'=c`$. Since $`1-r=\theta`$, the upper bound becomes
```math
r\mathcal E_c(S)+\theta Z_0^2-r\theta D^2
=2r\theta\big(Q_c(S)-L_c(S)-D^2/2\big).
```
The lower bound zero at the contracted targets therefore implies
```math
\begin{aligned}
Q_c(S)-D^2/2&\ge L_c(S)\ge0,\\
\overline{E_i^c(S,T_i(r))}
&\le2r\theta\big(Q_c(S)-D^2/2\big).
\end{aligned}
```
The subtraction of $`D^2/2`$ is decisive. An upper bound of one half for $`Q_c`$ alone would give an error on the order of $`\theta`$. The excess can be many powers of $`P`$ smaller.

Now go back to any $`q`$ with $`c\le c'<c/q`$ and contract the candidate as well. We claim
```math
0\le Q_{c',q}((1-q)T_0+qS)-q^2D^2/2
\le q\big(Q_c(S)-D^2/2\big).
```
The first inequality follows by applying the lower bound just proved to the new targets. Their mean squared distance to the root is $`q^2D^2`$. For the second inequality, insert Section 24.1 and $`L_{c'}(S)\le L_c(S)`$ into the objective. With $`K=1/r+1/\theta`$ this yields
```math
Q_{c',q}(S)\le qQ_c(S)+(1-q)
 \left(L_c(S)+\tfrac K2 Z_0^2-\frac{qD^2}{2\theta}\right).
```
At $`T_0`$ the charge is zero and each error is at most the squared distance. Hence $`Q_{c',q}(T_0)\le q^2D^2/(2\theta)`$. Strong convexity from Section 23.2 at the new candidate gives
```math
\begin{aligned}
Q_{c',q}((1-q)T_0+qS)
&\le(1-q)Q_{c',q}(T_0)+qQ_{c',q}(S)\\
&\quad-\tfrac K2 q(1-q) Z_0^2\\
&\le q^2 Q_c(S)+q(1-q)L_c(S).
\end{aligned}
```
The two terms involving $`Z_0^2`$ cancel by curvature. The two terms involving $`q^2(1-q)D^2/(2\theta)`$ cancel by the bound at the root. Substitute $`L_c(S)\le Q_c(S)-D^2/2`$ and subtract $`q^2D^2/2`$ to finish.

## 24.4 Moving from tiny charge to accurate prediction

Fix a probe and take $`T_l=G_l`$. In the valuation $`\nu_i`$ its root and endpoint pair has the discretized law scaled by $`\nu_i(1)`$. Thus $`|D^2-1|\le P^{-9000}`$ since $`\overline{\nu_i(1)}=1`$. For every scale in the list of Section 22.2, the candidate $`S_c=S_{k,c}`$ from Section 23.3 has
```math
0\le Q_c(S_c)-D^2/2\le3\delta,\qquad \delta=P^{-2000}.
```
The candidates were constructed independently and may not agree. To compare them set $`\widetilde S_c=(1-\lambda)G_0+\lambda S_c`$, $`\lambda=1-\theta/P`$. Consecutive scales satisfy $`c'/c\le e^{\theta/P}<1/\lambda`$ because $`-\log(1-x)>x`$ for $`0<x<1`$.

Apply the two-sided contraction estimate with $`q=\lambda`$ first to $`S_c`$ from $`c`$ to $`c'`$ and then to $`S_{c'}`$ from $`c'`$ to itself. Both contracted flags are now within $`3\delta`$ of the same lower bound $`\lambda^2D^2/2`$ for the same objective $`Q_{c',\lambda}`$. Its value at their midpoint is at least that lower bound. Strong convexity gives
```math
\tfrac K8 d_{\nu_0}(\widetilde S_c,\widetilde S_{c'})^2\le3\delta .
```
Thus a step costs at most $`5\sqrt\delta`$ in distance. The number of steps is at most
```math
1+P(2\log N+800\log P)/\theta\le3P^{212}
```
for large $`P`$ by Section 20.1 and $`\theta\ge P^{-106}`$. The triangle inequality gives
```math
d_{\nu_0}(\widetilde S_{c_*},\widetilde S_1)
\le15P^{-788}\le P^{-780}.
```
Observe the logarithmic dependence on $`N`$. A linear dependence would fail when $`N`$ is exponential in $`P`$.

At the first scale $`Q_{c_*,\lambda}(\widetilde S_{c_*})\le\lambda^2D^2/2+3\delta<1`$. Nonnegativity of every error implies $`h(\widetilde S_{c_*})\le c_*`$. At scale one the excess of the contracted candidate is at most $`3\delta`$. Contract the already contracted targets $`G_i'=(1-\lambda)G_0+\lambda G_i`$ by $`r`$, keeping this candidate fixed. Section 24.3 gives
```math
\overline{E_i^1(\widetilde S_1,G_i^\circ)}\le6r\theta\delta,\qquad
G_i^\circ=\theta G_0+rG_i' .
```
These are precisely the predicted points in Section 23.1.

## 24.5 Turning the error into a distance

The first candidate has tiny charge. The last candidate has tiny formal error. We must use both. Fix an index $`i`$. Put its target $`G_i^\circ`$ on every leg in Section 23.5, use the first candidate, and evaluate the bound at scale one. Keeping just the $`i`$th outgoing term gives
```math
\gamma_i^1(\widetilde S_{c_*},G_i^\circ)
\le N\theta h(\widetilde S_{c_*})\le N\theta c_*\le P^{-800}.
```
The loss of $`N`$ is the reason for starting at $`P^{-800}/N^2`$. Applying the same argument at scale $`c_*`$ would divide the tiny charge by $`c_*`$ and give no gain.

Now change the trial flag to $`\widetilde S_1`$. Each target has scores bounded by $`M=P^2`$. By Section 23.6, the average increase of discrepancy is at most $`2M`$ times the mean $`d_{1,\nu_i}`$ distance between the two candidates. By valuation balance that mean is their $`d_{1,\nu_0}`$ distance, at most $`P^{-780}`$ by Cauchy–Schwarz and $`\nu_0(1)=1`$. Restoring twice the discrepancy proves
```math
\overline{d_{\nu_i}(\widetilde S_1,G_i^\circ)^2}
\le6r\theta\delta+2P^{-800}+4MP^{-780}\le P^{-750}.
```
For every probe $`k`$ take $`S_k=\widetilde S_1`$ constructed for that probe. All these flags belong to the single lattice of Chapter 22, with its single family of valuations.

## 24.6 Recovering the original distances under the coupling

Recall the valuations $`\rho_{ij}`$ of Section 22.6. They sum over all ordered pairs to $`\nu_0`$. Write $`a=\sum_{i\ne j}\rho_{ij}(1)\ge P^{-2}`$ and let $`d_{uv}`$ denote the distance between entries $`u,v`$ after discretization in a single ordinary register, with zero denoting the root. For any fixed $`i,j,u,v`$ we claim
```math
\frac1n\sum_{k=1}^n d_{\rho_{ij}}(G_u^k,G_v^k)^2
\longrightarrow \rho_{ij}(1)d_{uv}^2 .
```
The notation $`n`$ now counts probes after all the preceding limits have been taken. On the lattice of these $`n`$ pairs, $`\nu_0`$ gives the product law. Each point mass of $`\rho_{ij}`$ is bounded by the corresponding $`\nu_0`$ mass because the other coupling valuations are nondecreasing. Write $`D_k`$ for the difference of scores on this pair of entries. The absolute error in the display is bounded by
```math
\begin{aligned}
\int\left|\frac1n\sum_kD_k^2-d_{uv}^2\right|d\nu_0
&\le \sqrt{\mathrm{Var}_{\nu_0}(D_1^2)/n}\\
&\le 4M^2/\sqrt n.
\end{aligned}
```
We used independence under $`\nu_0`$ only. The law under $`\rho_{ij}`$ might have no such independence. This is the reason for having arbitrarily many probes with one coupling. Each use fixes a single pair $`u,v`$, never a triple.

Put $`e_{ij}^k=d_{\rho_{ij}}(G_i^{k,\circ},S_k)`$. The sum over all ordered pairs of their squares is the average prediction error, at most $`P^{-750}`$, by $`\sum_j\rho_{ij}=\nu_i/N`$. In the pseudometric for $`\rho_{ij}`$, travel from endpoint $`i`$ to its predicted point, through $`S_k`$, and then out to $`j`$. The pair-law proportionality of distances on a segment and symmetry of $`\rho`$ give
```math
\begin{aligned}
d_{\rho_{ij}}(G_i^k,G_j^k)\le{}& e_{ij}^k+e_{ji}^k\\
&+(1-r\lambda)d_{\rho_{ij}}(G_i^k,G_0^k)\\
&+(1-r\lambda)d_{\rho_{ij}}(G_j^k,G_0^k).
\end{aligned}
```
Take the Euclidean norm over $`i\ne j`$ and $`1\le k\le n`$, divide by $`\sqrt{na}`$ and use Minkowski's inequality. As $`n\to\infty`$ the left side tends to the square root of the weighted average of $`d_{ij}^2`$ with weights $`\rho_{ij}(1)/a`$, at least the smallest such distance. Each root term before its coefficient has limiting norm at most $`\max_i d_{i0}`$ by the same calculation. Each error contributes at most $`P^{-375}/\sqrt a`$. Therefore
```math
\min_{i\ne j}d_{ij}\le
2P^{-375}/\sqrt a+2(1-r\lambda)\max_i d_{i0}.
```
Only the prediction error was magnified by $`1/\sqrt a`$. Bounding all root terms by their total mass before restricting to distinct indices would have introduced a disastrous extra factor of $`P`$.

## 24.7 The finite-scale and sharp conclusions

Undo the two discretization errors on the selected pair. Write $`h_*=H/\log N\ge P^{-106}`$. Since $`1-r\lambda=\theta(1+r/P)`$ and $`\max_i d_{i0}\le1+2P^{-10000}`$, the original minimum distance is at most
```math
2P^{-374}+2P^{-20000}
+2(1+3/P)(1+1/P)(1+2P^{-10000})h_* .
```
The leading coefficient expands to $`2+8/P+O(P^{-2})`$. The additive errors divided by $`h_*`$ are $`o(P^{-1})`$. The result is at most $`(2+10/P)h_*`$ for large $`P`$. Equality of the original pair laws across registers makes the pair work in every register. Together with the easy case of Section 21.5, this proves the finite-scale theorem.

For the sharp version keep the array, $`H`$ and $`N`$ fixed and send $`P`$ to infinity with $`H_P=\max(H,P^{-1})`$. The individual bound follows eventually by dominated convergence from the assumed exponential moments near zero and the finite number of marginal laws. Every finite quadratic budget is allowed and all distance hypotheses hold. The same minimum of finitely many distances is bounded at every scale. Taking the limit gives $`2H/\log N`$. At $`H=0`$ some pair coincides. Section 16.7 attains the bound for $`0<H<\log N`$. At the endpoints use all identical zero endpoints with a unit root, or use the unit plane flags with zero root and the join bound from the sum of the exponentials, respectively.

**Return to the arithmetic argument.** In Chapter 17 substitute $`N=2^m`$ and $`H=\max(1,\log|\Gamma|)`$. Sections 17.5–17.7 proved the precise hypotheses just used, subject to the tensor model and its independence assertion. Section 17.8 now gives the signed word with $`|\delta_e|\le P^{-4}`$ by the four-point estimate. We have discharged the packing hypothesis of the conditional theorem in Section 19.1. The argument does not construct the arithmetic model or the switches needed for the opposite inequality.

## 24.8 Checking the cancellations

[Packing.lean](../../lean/Packing.lean) verifies eight scalar results over the rationals. They include the chord identity, the scaled lower bound, the exact cancellation by curvature and control of the excess. Variables `D` and `Z` there stand for squared distances. Here `w` stands for $`1/(2\theta)`$. To test the calculation remove the final curvature term. The remaining expression contains $`Kq(1-q)Z/2`$ with a positive sign and the desired bound is lost. The code checks algebra and order, leaving the geometric estimates and limits to the mathematical proof. Compare the [two contractions and scale changes](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6070-L6256) and [recovery under the coupling](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L5663-L5750).

```lean
theorem cancellation (q Q L K Z D w : Rat) :
    (1-q)*(q^2*D*w) +
      q*(q*Q + (1-q)*(L+K*Z/2-q*D*w)) -
      K*q*(1-q)*Z/2 = q^2*Q + q*(1-q)*L := by grind

theorem scale_excess (q Q L D next : Rat)
    (lo : 0 ≤ q) (hi : q ≤ 1) (bound : L ≤ Q-D/2)
    (trial : next ≤ q^2*Q + q*(1-q)*L) :
    next - q^2*D/2 ≤ q*(Q-D/2) := by
  have h := Rat.mul_le_mul_of_nonneg_left bound (Rat.mul_nonneg lo
    (show 0 ≤ 1-q by grind))
  have id : q^2*Q + q*(1-q)*(Q-D/2) - q^2*D/2 = q*(Q-D/2) := by grind
  rw [← id]
  grind
```
