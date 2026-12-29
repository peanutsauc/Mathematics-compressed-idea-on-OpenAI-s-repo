# 21. The common center and its two variations

## 21.1 Guessing the right optimization problem

In Section 17.9 we could form an ordinary maximum of simultaneous scores. Here only a lattice join is available. The join bound controls the price of going from $`R^*`$ to $`J`$ in one unit of time. How can that tell us that two endpoints are near each other? Break the journey into a common initial segment and $`N`$ separate final segments. Charge the initial segment once and average the remaining costs. Running toward $`J`$ first and then aiming at the individual endpoints is feasible. Optimizing over where to separate the paths can only improve that upper bound.

For now take bounded finite-step input flags $`X_0,\ldots,X_N`$, with root indexed by zero. Write $`\overline{a_i}=N^{-1}\sum_{i=1}^N a_i`$ for the uniform average over outgoing indices, never including the root. For $`0<\theta<1`$ put
```math
r=1-\theta,\quad a_0=-1/r,\quad a_i=1/\theta\ (i>0),
```
```math
\mathcal A_\theta(Z)=A_r(X_0,Z)+\overline{A_\theta(Z,X_i)},
\qquad m(\theta)=\log\inf_{Z\ {\rm bounded}}\mathcal A_\theta(Z).
```
The direct route inequality gives a positive lower bound and $`Z=0`$ a finite upper bound. The reciprocal durations have different signs because the center is the destination on the incoming leg and the starting point on an outgoing leg.

**Scalar calculation.** For numbers $`x_l`$ differentiate with respect to $`z`$. Equating the two flows gives
```math
e^{(z-x_0)/r}=\overline{e^{(x_i-z)/\theta}},\qquad
 z=\theta x_0+r\theta\log\overline{e^{x_i/\theta}}.
```
With $`x_0=0`$, $`x_1=0`$, $`x_2=1`$ and $`\theta=1/2`$ this is $`\tfrac14\log((1+e^2)/2)`$. At a fixed trial level $`u`$ the sign of the derivative there tells us whether the minimizer lies above $`u`$. We will use that observation separately at every level. A formula adding all the $`X_i`$ inside a logarithm would have assumed the missing joint coordinates.

## 21.2 The derivative as a function of a cut

For any finite-step $`X`$, $`a\ne0`$ and real $`m`$, define a mass
```math
\mu(U)=\int_{[0,U]} e^{aX-m}.
```
Use the restricted flag and the unnormalized length of this interval. An increment on $`[U,V]`$ is the same integral on that interval, by the length formula of Section 20.6 applied to each level. In particular the mass is increasing and Lipschitz in $`\Delta`$ with bound $`\sup e^{aX-m}`$ by comparing through a meet. The word mass here does not imply valuation.

Two sign rules will be used repeatedly. First, each increment of $`\mu/a`$ increases when $`X`$ is increased, because restriction preserves order and $`x\mapsto e^{ax-m}/a`$ is increasing even if $`a<0`$. Second, $`\mu/a`$ is supermodular. It pairs the indicator of $`U`$ with this increasing transform of $`X`$. Expand the transform in its successive jumps, as in Section 20.3. This yields a multiple of rank and a nonnegative combination of supermodular intersection lengths. Thus $`\mu`$ itself is submodular on the incoming leg and supermodular on every outgoing leg.

At level $`z`$ form the cut function
```math
D_z(U)=\int_{[0,U]}e^{a_0(X_0-z)}
-\overline{\int_{[0,U]}e^{a_i(X_i-z)}} .
```
It is bounded, continuous and submodular. On any proper interval its increment is strictly increasing in $`z`$. Both terms contribute to that increase. In the pair law for a leg, integrate the derivative of its integrand as the center score moves from zero to its new value. The derivative has sign plus on arrival and minus on departure. Grouping identical levels gives
```math
\mathcal A_\theta(Z)-\mathcal A_\theta(0)
=\int_{\mathbb R}\left(D_z(Z_z)-{\bf1}_{z\le0}D_z(1)\right)\,dz .
```
The inputs and trial flag are bounded, so the integration uses only a bounded range. The identity suggests minimizing separately over cuts $`U`$ at each $`z`$. The cuts so obtained must actually form a flag.

## 21.3 Minimizers without compactness of the cut space

**Existence at one level.** Fix $`z`$ and subtract the infimum from $`D_z`$, obtaining a nonnegative excess $`d_z`$. Let $`b`$ be the limit as $`\epsilon`$ decreases to zero of the suprema of $`|U|`$ subject to $`d_z(U)\le\epsilon`$. Choose $`U_n`$ with excess tending to zero and length tending to $`b`$. Submodularity gives
```math
0\le d_z(U_n\vee U_m)\le d_z(U_n)+d_z(U_m).
```
The lengths of these joins tend to $`b`$ as both indices grow. Indeed they dominate the two lengths and are bounded above by the near-minimizer supremum at an error tending to zero. Therefore $`\Delta(U_n,U_m)=2|U_n\vee U_m|-|U_n|-|U_m|`$ tends to zero. Completeness and continuity produce a minimizer of length $`b`$. Joining it with any minimizer gives another minimizer, whose length can be no larger. Strict increase implies that the first minimizer contains every other one.

**Nesting.** Let $`U`$ minimize at $`z'>z`$ and $`V`$ minimize at $`z`$. At $`z'`$ the increment from $`U\wedge V`$ to $`U`$ is nonpositive. At $`z`$ it is at least the increment from $`V`$ to $`U\vee V`$, which is nonnegative. Strict increase in the level for a proper interval is impossible here. Therefore $`U\le V`$.

**Continuity and uniqueness.** Take the largest minimizer at each level. Far below all inputs every proper increment is negative, and far above all inputs every proper increment is positive. The selected cuts decrease from top to bottom. The left limit at a level is a minimizer there by joint continuity in level and cut. It dominates the largest minimizer, so it is that minimizer. We have a bounded flag $`Z`$ attaining the integral minimum. Conversely, any optimum must minimize at almost every level, hence every level by left continuity. Its cuts at lower levels contain the selected cut at a given level by nesting. Passing to the left limit gives equality at that level. The minimizing flag is unique.

**Stability.** Increasing the input flags weakly decreases every increment of $`D_z`$. For old and new largest minimizers $`U,V`$, the new increment from $`V`$ to $`U\vee V`$ is at most the old increment from $`U\wedge V`$ to $`U`$ by submodularity and increment comparison. That old increment is nonpositive. Hence the join minimizes the new cost and $`U\le V`$. A common shift of the inputs shifts the center by that amount. Equal inputs have their common value as center by equality on the direct route. Comparing with the meet and join of all inputs therefore bounds the center between them.

Project to the flags of the closed sublattice generated by the input cuts and extrema. All inputs are fixed and Chapter 20 shows that action cannot increase. Projection preserves boundedness because constant flags are fixed and order is preserved. Uniqueness puts $`Z`$ in this sublattice. Its score may still take infinitely many values. This is why a mesh will be needed later.

## 21.4 The derivative that sees the endpoint index

**Convexity of the logarithm of the optimum.** It would be wrong to infer convexity by composing a convex value function with the logarithm. Translate each outgoing endpoint down by $`k`$ and the trial center down by $`rk`$, keeping the root fixed. The change of speed on every leg is $`-k`$, so action is multiplied by $`e^{-k}`$. Thus $`m(\theta)\le k`$ precisely when the shifted endpoints permit a center of action at most one. Interpolate the two shifted configurations for any two feasible pairs $`(\theta,k)`$. Translations of an endpoint interpolate linearly and the durations interpolate linearly. Joint convexity of action makes the interpolated pair feasible. This proves convexity of the epigraph.

In each individual pair law of $`X_l,Z`$ put $`W_l=\exp(a_l(X_l-Z)-m)`$. Vary only the center by a constant $`u`$. The incoming cost is multiplied by $`e^{u/r}`$ and outgoing costs by $`e^{-u/\theta}`$. Vanishing derivative and normalization give
```math
\int W_0=\overline{\int W_i}=1 .
```
Individual outgoing integrals need not equal one. The identity is an equality of total masses.

Hold the optimal center fixed and vary duration. The logarithm of this trial action is smooth and touches $`m`$ from above. For a convex function this forces differentiability. Indeed the left slope is at least the derivative of the upper support and the right slope at most that derivative, while convexity orders the slopes in the other direction. Differentiating $`b e^{x/b}`$ gives $`e^{x/b}(1-x/b)`$. The two contributions involving $`1-m`$ cancel by mass balance. The incoming duration decreases as $`\theta`$ grows. Consequently
```math
-m'(\theta)=\overline{\int W_i\log W_i}-\int W_0\log W_0 .
```
This is the first variation we need. It contains no comparison of two different outgoing legs.

**Check in the scalar model.** The normalized incoming weight is one and the outgoing weights are $`Np_i`$, with $`p_i=e^{x_i/\theta}/\sum_j e^{x_j/\theta}`$. The formula becomes $`\log N+\sum_i p_i\log p_i`$. It measures the deficit from uniform entropy. In a lattice this same interpretation requires a comparison on every intervening interval of cuts.

## 21.5 Reserving time for discretization

Fix the data of Section 20.1 and put
```math
M=P^2,\quad \theta=(1+3/P)H/\log N,\quad \delta=P^{-2000}.
```
If $`\theta>1-P^{-1}`$, the desired bound is at least $`(2+10/P)(1-1/P)/(1+3/P)>2(1+P^{-10000})`$ for large $`P`$. Use the triangle inequality through the root. Otherwise $`P^{-106}\le\theta\le1-P^{-1}`$ and $`r=1-\theta`$. In the rest of the proof $`P`$ is fixed and sufficiently large. Additional limits will be taken with the whole finite set of endpoint laws fixed.

Clip each score to $`[-M/2,M/2]`$, round down on a mesh of width $`P^{-30000}`$ and center the result. The moment assumption gives $`\Pr(|X|>u)\le3e^{-u/P}`$. Integrating $`2v\Pr(|X|>M/2+v)`$ for $`v\ge0`$ gives squared clipping error at most $`6P^2 e^{-P/2}`$. Rounding adds at most one mesh length in norm and centering can only lower the squared error against a centered score. Thus the total error in norm is at most $`P^{-20000}`$ and the final scores have magnitude at most $`M`$. All transformations are increasing in the weak sense. They preserve the independence hypothesis, including its clause about the sublattice of old registers.

Use $`X_l`$ for the weighted flags after discretization, $`\widehat X_l`$ for the corresponding originals and $`B=\sum w_j^2`$. We prove that some $`\eta_0>0`$ works simultaneously for both outgoing durations $`\theta`$ and $`\theta/P`$, for every finite list with $`0\le w_j\le\eta_0`$ and $`B\le P^{3000}/2`$, giving
```math
-P^{-3}\le m-B/2\le H+P^{-3}.
```
The list length is unrestricted. We can require arbitrarily small individual weights because there are infinitely many copies.

**Lower estimate.** The action through any center dominates the average direct action $`\overline{\mathbb E e^{X_i-X_0}}`$. For one index $`i`$ the direct difference is a sum of independent centered differences. Their one-register variances are within $`P^{-9000}`$ of one by the original distance and the two rounding errors. For a centered variable $`D`$ with exponential moments near zero, $`\log\mathbb E e^{wD}=\tfrac12 w^2\mathbb E D^2+o(w^2)`$ by differentiation under the integral. Choose $`\eta_0`$ so the remainder is bounded by $`P^{-3004}w^2`$ for all the finitely many laws. Summation costs at most $`P^{-3004}B`$ in remainders and $`P^{-9000}B/2`$ in variances. This proves the lower estimate.

**Upper estimate.** Small $`L^2`$ error by itself gives no bound for an exponential. Reserve a fraction $`\epsilon=P^{-5000}`$ of the duration $`b`$ on each leg for changing its discretization. For the finitely many durations involved, $`b\ge P^{-107}`$. The centered one-register error divided by $`b\epsilon`$ has variance at most $`P^{-40000+2(5000+107)}<P^{-9000}`$ and an exponential moment near zero. Shrink $`\eta_0`$ as above. Independence and the same Taylor estimate give
```math
\log\mathbb E\exp\big(\pm(X_l-\widehat X_l)/(b\epsilon)\big)\le1 .
```
The two readings of one entry before and after rounding are functions of one score, so the needed independence only involves one original entry per register.

Use the trial center at the incoming fraction on the segment from $`\widehat X_0`$ to $`J=\bigvee_i\widehat X_i`$. Begin by moving from $`X_0`$ to $`\widehat X_0`$. End each outgoing leg by moving from $`\widehat X_i`$ to $`X_i`$. These short pieces cost at most $`\epsilon e`$ in total. On the remaining part of each outgoing leg, raising $`\widehat X_i`$ to $`J`$ gives an upper bound. The remaining segments are now traveled at equal speed. Their action, plus the short pieces, is at most
```math
\epsilon e+(1-\epsilon)\mathbb E \exp\!\left(\frac{J-\widehat X_0}{1-\epsilon}\right)
\le \epsilon e+(1-\epsilon)\exp\!\left(\frac{B}{2(1-\epsilon)^2}+H\right).
```
We used the join hypothesis with weights $`w/(1-\epsilon)`$, still admissible since $`B\le P^{3000}/2`$. This is its only use. The log loss is $`O(\epsilon B+\epsilon)<P^{-3}`$. If the trial center is unbounded, clip its scores and pass to the limit. In each leg's pair law the clipped integrand is bounded by the sum of those for the original trial and for zero, both integrable. This proves both estimates over the stated set of bounded centers.

## 21.6 One choice that works for both variations

The secant from $`\theta/P`$ to $`\theta`$ now gives the duration bound
```math
-m'(\theta)\le\frac{H+2P^{-3}}{\theta(1-1/P)}=:\Lambda .
```
For any fixed $`P`$ all the $`\log W_l`$ have uniformly bounded exponential moments at every fixed rate over the admissible weights. Indeed, for each centered bounded input the log moment at that rate times $`w`$ is at most a constant times $`w^2`$ over the compact weight interval. Sum over registers. For the center use its bounds by the meet and join of the inputs. The exponential of a maximum is at most the sum of the two exponentials in a pair law. Iterate, and use minima at negative rates. Cauchy–Schwarz in each leg's pair law and the bound on $`m`$ finish the claim. Uniformity here concerns weights at fixed data. Constants may depend on $`N,P`$.

Let $`t=1/n`$ tend to zero. For each $`t`$ choose an admissible finite list within $`t^4`$ of the supremum of
```math
m(\theta)-(\tfrac12+\delta)B .
```
The empty list gives zero and the upper estimate bounds the supremum. For the chosen list $`\delta B\le H+P^{-3}+t^4\le2H+t^4`$, far below the allowed quadratic budget after division by $`\delta`$. Label the unused registers $`k=1,2,\ldots`$. We call one such register a probe. For every fixed $`c>0`$ add weight $`s=tc`$ to a probe. Eventually $`s\le\eta_0`$ and there is room in the quadratic budget. Comparing with the same supremum gives
```math
m_{\rm new}\le m+(\tfrac12+\delta)s^2+t^4.
```
Only the strength assigned to the probe changes. The unperturbed list, its center and the duration bound are the same for all probes and all fixed $`c`$. This is the second variation we will use. The penalty $`\delta B`$ keeps the optimum away from the boundary where the comparison could fail.

**Exercise.** Why choose tolerance $`t^4`$? We will divide the last inequality by $`s^2`$. Any $`o(t^2)`$ tolerance would disappear for each fixed $`c`$. Tolerance $`t^2`$ could leave an uncontrolled $`1/c^2`$, particularly costly when the first scale is very small.

**Source comparison.** The [level minimization](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L5022-L5169) and [choice of weights](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L5170-L5316) are the two ingredients to reconstruct before studying the next chapter.
