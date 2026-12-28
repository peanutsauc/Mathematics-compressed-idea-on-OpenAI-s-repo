# 18. Detecting a digit through two reductions

## 18.1 Why repeat a reading?

We now prove a lower estimate from specified comparison data. The key difficulty is quantitative. We know how to relate one flag to a witness at bounded distance, possibly as large as one. A desired change in pairing has size only $`1/P`$. A direct estimate at one packet would lose the whole signal. Repeating the measurement $`N`$ times can give a gain proportional to $`N`$ while the error from that distance grows like $`\sqrt N`$. An error depending on the total size of the data already read could ruin this argument. This chapter proves the bound that permits repetition.

Use the continuous flag geometry of Chapter 16. Write
```math
\Delta(A,B)=\lambda(A)+\lambda(B)-2\lambda(A\wedge B),
\qquad d_1(X,Y)=\int_{\mathbb R}\Delta(X_t,Y_t)\,dt .
```
The second formula follows by counting the levels separating two scores in the pair law. For cuts the triangle inequality follows from the valuation formula applied to $`A\wedge B`$ and $`B\wedge C`$. Their join lies in $`B`$, their meet in $`A\wedge C`$. Thus $`\lambda(A\wedge B)+\lambda(B\wedge C)\le\lambda(B)+\lambda(A\wedge C)`$.

Let $`\mathrm{ht}`$ be a nonnegative lower semicontinuous submodular height on cuts, possibly infinite and zero at both extrema. Use the same symbol for its layer integral. A test is an order- and length-preserving map $`\rho`$ to another normalized rank lattice, with
```math
\begin{aligned}
e_\rho(A,Z)&=\lambda(\rho A\wedge\rho Z)-\lambda(A\wedge Z),\\
e_\rho(A,Z)&\le\mathrm{ht}(A)+\mathrm{ht}(Z)
-\mathrm{ht}(A\vee Z)-\mathrm{ht}(A\wedge Z).
\end{aligned}
```
Each length is taken in its own lattice. Because $`\rho(A\wedge Z)\le\rho A\wedge\rho Z`$, the excess is nonnegative. The image distance is the old distance minus twice the excess. Consequently a test is continuous on cuts and acts levelwise on flags, preserving the marginal law. At height zero both the meet and join are preserved. Indeed their inclusions have length defect zero by the test inequality and valuation. Every cut of a height-zero flag has height zero by lower semicontinuity and left continuity.

**A small model.** In the plane of Section 16.1 mark positions using a fixed line $`C_1`$. This sends every other line to the same coordinate singleton. Give those other lines height $`1/4`$ and all remaining cuts height zero. For two distinct lines other than $`C_1`$, the excess is $`1/2`$, exactly the height budget. For every other pair it is zero and submodularity is immediate. This is a test that genuinely loses information. A proof assuming that all intersections commute with reduction would already fail in this plane.

## 18.2 Turning a short displacement into a short integral

Say that $`F,G`$ interleave within $`R`$ when $`G_{t+R}\le F_t\le G_{t-R}`$ for all levels $`t`$, with $`R\ge0`$. For an increasing function $`w`$ on a poset containing these cuts, with $`0\le w\le M`$, we have on any bounded interval $`I`$
```math
\left|\int_I(w(F_t)-w(G_t))\,dt\right|\le RM.
```
Indeed replace the first term by its upper bound $`w(G_{t-R})`$. Translate the integral. What remains is an integral over length $`R`$ at one end minus one over length $`R`$ at the other. Reverse the roles for the opposite inequality. The estimate holds even if the end intervals overlap.

**First estimate.** For arbitrary $`X,Y`$,
```math
|\langle X-Y,F-G\rangle|\le R d_1(X,Y).
```
First take $`X=1_B`$, $`Y=1_A`$, $`A\le B`$. Apply the integral bound to
```math
w(Z)=\lambda(B\wedge Z)-\lambda(A\wedge Z)
=\lambda(B\wedge(A\vee Z))-\lambda(A).
```
The last form follows by modularity and valuation. It proves monotonicity with upper bound $`\lambda(B)-\lambda(A)`$. For bounded flags integrate over a common score range. The integral is the desired alternating pairing by the layer formula. For incomparable cuts compare both with their meet. The two upper bounds sum to $`\Delta(A,B)`$. Integrate this indicator estimate over the levels of $`X,Y`$ to conclude.

**Second estimate.** If $`F,G`$ have height zero and $`X`$ has finite height, then
```math
|\langle\rho X,\rho F-\rho G\rangle-\langle X,F-G\rangle|
\le2R\,\mathrm{ht}(X).
```
First fix $`X=1_Z`$, $`M=\mathrm{ht}(Z)<\infty`$. The error is the integral of $`e_\rho(F_t,Z)-e_\rho(G_t,Z)`$. A bound by $`M`$ at each level would cost the entire score range. To exploit interleaving we need monotonicity. Excess itself can rise and fall. On the height-zero sublattice set
```math
w_1(A)=M-\mathrm{ht}(A\vee Z),\qquad
w_2(A)=w_1(A)-e_\rho(A,Z).
```
Both take values in $`[0,M]`$ by the test inequality. For $`A\le A'`$ in this sublattice we claim
```math
e_\rho(A',Z)-e_\rho(A,Z)
\le e_\rho(A',A\vee Z)\le w_1(A')-w_1(A).
```
For the first inequality use the preceding modular formula with $`B=A'`$ on the original pair. The corresponding formula in the target contains $`\rho A\vee\rho Z`$, which can be enlarged to $`\rho(A\vee Z)`$. The two subtracted lengths $`\lambda(A)`$ cancel. For the second inequality apply the test to $`A',A\vee Z`$, discard the nonnegative meet height and use $`A'\vee A=A'`$. Since the middle excess is nonnegative, both $`w_1`$ and $`w_2`$ are increasing. Two applications of the short integral estimate now give $`2RM`$. Integrate in the levels of $`X`$.

**Limits.** For both proofs clip all scores to $`[-L,L]`$, applying the same monotone one-Lipschitz function to each. This preserves interleaving, commutes with tests and can only decrease the height integral and $`d_1`$. The clipped flags converge in $`d`$ by square integrability. Tests preserve each individual score law, so convergence of the tested clips follows in the same way. Pairing continuity from Chapter 16 finishes the argument.

## 18.3 A schedule with exact endpoints

Use $`k,\Gamma,r,G`$ from Chapter 17. Let $`y`$ be uniform in $`\Gamma`$, let $`m_*`$ be an independent marker and let $`b_1,\ldots,b_N`$ be independent uniform blocks of $`k`$ base-$`r`$ digits, independent also of $`y,m_*`$. Use the place values $`\tau_a`$ in the $`2g`$ coordinates. In block $`j`$ put
```math
L_{ji}=\sum_{a=1}^i b_{ja}\tau_a,\quad
r_j=(m_*,b_1,\ldots,b_j),\quad
\widehat F[t]=F[t]/\sqrt G .
```
The last sum $`L_{jk}`$ is a bijective function of $`b_j`$. Write
```math
\begin{aligned}
S&=\widehat F[y],&T_j&=\widehat F[r_j,y],\\
A_j&=\widehat F[r_{j-1}],&
D_{ji}&=\widehat F[r_{j-1},y-L_{ji}].
\end{aligned}
```
Here $`T_0`$ includes the initial marker and $`y`$. All readings are of height zero. The score of $`S`$ is standard normal. The substitution subtracting $`b_{ji}\tau_i`$ from $`y`$ induces an automorphism $`V_{ji}`$ fixing $`A_j`$ and taking $`D^0=D_{j,i-1}`$ to $`D^1=D_{ji}`$.

**Endpoint identity.** At the start $`D_{j0}=T_{j-1}`$. At the finish $`D_{jk}+S=T_j`$. Indeed $`(y,b_j)\mapsto(y,y-L_{jk})`$ is a bijection to $`\Gamma^2`$. The second output is uniform independently of the first and of the prefix. Conversely the two outputs recover all digits in the block. Thus the sum of the two independent readings gives the precise final partition. Also $`d(T_0,T_N)=\sqrt N`$ since each appended block adds an independent centered score of variance one.

**What would fail?** In $`\mathbb Z/4`$ with two binary digits and weights one and two, the sums are $`0,1,2,3`$ once each. Replacing the weights by one and one produces $`0,1,1,2`$. Given $`y`$, the shifted symbol misses one value, and one cannot reconstruct which digit supplied the one. Both independence and recovery matter.

## 18.4 Why two tests must share a comparison flag

For each step assume two tests $`\rho_\ell`$ and length-preserving lattice automorphisms $`U_\ell`$ of their targets, $`\ell=0,1`$, with
```math
U_\ell\rho_\ell D^\ell=\rho_\ell D^0,\qquad
U_\ell\rho_\ell A_j=\rho_\ell A_j .
```
Tests may depend on the step. The same tests for that step must apply to every leaf in the argument below. One way these identities arise is an inverse substitution adding $`q(r_{j-1})+\ell b_{ji}\tau_i`$ to $`y`$. At $`\ell=1`$ the last digit cancels. In both cases the remaining offset is known from the recorded prefix. It changes the names of outputs without changing the partition.

For finite-height flags define
```math
c_{ji}(X,Y)=4\mathrm{ht}(X)+4\mathrm{ht}(Y)
+\sum_{\ell=0}^1 d_1(U_\ell\rho_\ell X,\rho_\ell Y).
```
We next prove joint convexity. This is what permits averaging witnesses before subtracting two pairings. An average of lower bounds for a difference of pairings does not follow from concavity of each one, as the example of three lines illustrates.

**Sorting proof.** The cut cost replaces $`d_1`$ by $`\Delta`$. For any two cut pairs $`(A,Z),(A',Z')`$, sorting each coordinate into meet and join cannot increase the sum of the two $`\Delta`$ costs. Indeed the individual lengths sum to the same number. Put $`B=A\wedge Z`$ and $`B'=A'\wedge Z'`$. The intersection on the meet side is $`B\wedge B'`$ and on the join side contains $`B\vee B'`$. Their lengths therefore sum to at least the original total intersection length.

Apply this first to the image pairs of one test. To replace sorted images by images of sorted pairs one pays at most
```math
2e_{\rho_\ell}(A,A')+2e_{\rho_\ell}(Z,Z').
```
In each coordinate the discrepancy of the two meets equals the length defect by inclusion. That defect is the excess. For joins the inclusion reverses and valuation gives the same defect. Apply the triangle inequality for $`\Delta`$ and observe that $`U_\ell`$ preserves lengths and lattice operations. The two tests together spend at most four times the decrease in the sum of the heights under sorting. This explains the coefficient four. We have proved submodularity of the total cut cost. It is nonnegative, lower semicontinuous by contraction and the height hypothesis, and zero at the two extrema. Its layer integral is $`c_{ji}`$. Apply the product version of Section 16.6 to obtain joint geodesic convexity.

## 18.5 From average data to one witness

Let a finite binary tree assign convex weights to the two children of each internal node. A leaf has probability the product of the weights on its path. Each leaf carries a background $`H`$ fixed by all $`V_{ji}`$, one finite-height $`X`$ with $`d(X,H)\le1`$, and a finite-height $`Y_{ji}`$ per step. Assume the leaf averages obey
```math
\mathbb E\langle X,S\rangle\ge\eta,\qquad
\mathbb E c_{ji}(X,Y_{ji})\le\varepsilon\quad\text{for each step}.
```
No individual leaf has been assumed good for all steps. Interpolate the entire tuple up the tree using the same weight in every coordinate. Geodesic uniqueness keeps the background fixed by each automorphism. Busemann convexity preserves the distance constraint. Concavity of the signal pairing and joint convexity of the costs propagate the respective inequalities by induction from children to parent. At the root, writing $`\mathcal H`$ for the background, we have one $`X`$ with
```math
d(X,\mathcal H)\le1,\quad \langle X,S\rangle\ge\eta,\quad
c_{ji}(X,Y_{ji})\le\varepsilon \quad\text{for all }j,i .
```
Choosing a separate favorable leaf for each estimate would never have justified this conclusion.

## 18.6 Clip only the new information

Fix a step and write $`A=A_j`$, $`Y=Y_{ji}`$. For $`R\ge0`$ put
```math
C^\ell=(D^\ell\vee(A-R))\wedge(A+R).
```
The additions translate scores by constants. Both clips have height zero, interleave within $`R`$ of $`A`$ and satisfy $`U_\ell\rho_\ell C^\ell=\rho_\ell C^0`$ since the tests preserve joins and meets at height zero. Compare $`\langle X,C^\ell-A\rangle`$ to the same real number $`\langle Y,C^0-A\rangle`$ for both choices of $`\ell`$.

First apply the second estimate of Section 18.2, at cost $`2R\,\mathrm{ht}(X)`$. Apply $`U_\ell`$ to both arguments at zero cost. We have reached the pairing of $`U_\ell\rho_\ell X`$ against $`\rho_\ell C^0-\rho_\ell A`$. Interleaving survives any test by order preservation. Thus replacing the first flag by $`\rho_\ell Y`$ costs at most $`R d_1(U_\ell\rho_\ell X,\rho_\ell Y)`$ by the first estimate. Return to the original lattice at cost $`2R\,\mathrm{ht}(Y)`$. Adding the two error bounds and canceling the common comparison gives
```math
|\langle X,C^1-C^0\rangle|\le R c_{ji}(X,Y)\le R\varepsilon .
```
This cancellation is precisely why a single $`Y`$ is required for the two tests.

Let $`Z`$ be standard normal and $`\tau_2(R)=\|(|Z|-R)_+\|_2`$. Undo the shift producing $`D^\ell`$ from $`A+S`$. Since it fixes $`A`$, the distance to the clip in the pair law is the norm of the difference between $`a+s`$ and $`a+\max(-R,\min(R,s))`$. It equals $`\tau_2(R)`$ regardless of prefix length. Furthermore $`V_{ji}`$ takes the first clip to the second and fixes $`\mathcal H`$. Hence the two pairings of $`\mathcal H`$ against $`D^\ell-C^\ell`$ agree. Subtract these equal quantities. Each remaining tail term is bounded by
```math
|\langle X-\mathcal H,D^\ell-C^\ell\rangle|
\le d(X,\mathcal H)\tau_2(R)\le\tau_2(R).
```
Using the norm of $`X`$ instead could cost an uncontrolled factor. Combining the two tails and the clipped estimate gives a per-step loss at most $`R\varepsilon+2\tau_2(R)`$.

## 18.7 The gain from a block

Sum over $`i`$ at fixed $`j`$. The intermediate real pairings cancel. By Section 16.4 and the endpoint identity,
```math
\begin{aligned}
\langle X,T_j\rangle&\ge \langle X,D_{jk}\rangle+\langle X,S\rangle\\
&\ge\langle X,T_{j-1}\rangle+\eta-k(R\varepsilon+2\tau_2(R)).
\end{aligned}
```
Sum over $`j`$. If $`d(H',\mathcal H)\le\delta`$, then $`d(H',X)\le1+\delta`$. Replacing $`X`$ once, at the two outer endpoints, costs at most $`(1+\delta)\sqrt N`$ by the four-point estimate. Divide by $`N`$ to prove
```math
\frac{\langle H',T_N-T_0\rangle}{N}\ge
\eta-\frac{1+\delta}{\sqrt N}-k(R\varepsilon+2\tau_2(R)).
```
Replacing $`X`$ separately on each block would leave a constant error after division. The same $`X`$ must work through all blocks. Compare the [source theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L49785-L49831) and [proof with truncation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L49837-L50095).

**Exercise.** Give an explicit $`R`$ for which $`2k\tau_2(R)<\eta/8`$. On $`|Z|>R>0`$, $`(|Z|-R)_+^2\le Z^4/R^2`$. Integration by parts gives $`\mathbb E Z^4=3\mathbb E Z^2=3`$. Thus any $`R>16k\sqrt3/\eta`$ works. This deliberately coarse estimate avoids a numerical normal-tail calculation.

## 18.8 A discrete proof you can run

[Layers.lean](../../lean/Layers.lean) proves the integer version of the translated integral bound for arbitrary interval length. It also proves the two-term excess estimate on a mesh, the monotonicity calculation and cost compensation under two tests. In this excerpt `total f n` sums indices zero through $`n-1`$. The identity compares the two orders of splitting a sum of length $`R+n`$. The possibly overlapping endpoints need no separate case. The continuous limit and the construction of tests remain mathematical arguments in the text.

```lean
theorem area {f g : Nat → Int} {R n : Nat} {M : Int}
    (hf : ∀ i, 0 ≤ f i ∧ f i ≤ M)
    (h : ∀ i, i < n → f (R+i) ≤ g i) :
    total f n - total g n ≤ R * M := by
  have a := sum_bounds hf R
  have b := sum_bounds (f := fun i => f (n+i)) (fun i => hf _) R
  have c := sum_le (f := fun i => f (R+i)) h
  have d := split_sum f R n
  rw [Nat.add_comm R n, split_sum f n R] at d
  omega
```
