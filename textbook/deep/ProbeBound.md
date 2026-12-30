# 65. From a local index to the probe bound

## 65.1 The theorem, with all units fixed

Use the normalized interval of Chapters 50–59, a mesh slot of parameters $`a,b,t`$ as in Chapter 60 and the input and output cuts $`M=M(l)`$ and $`\Pi=G_0M`$. The number of original threshold blocks is standard finite. All positive $`l_j/n`$ are mesh thicknesses. The ratios $`J/k`$ are bounded and $`J\ge k`$. The block count $`r+1`$ of the output is standard finite. Assume the two slack inequalities of Section 60.4, with no edge requirement when $`r=0`$.

**Theorem.** Under the stated arithmetic inputs, $`\Pi`$ has finite degree, and the deficit in the standard-part comparison satisfies
```math
0\le \deg_{\mathcal L} S[\mu]-\deg_{\mathcal L'}\Pi
 \ll \bigl(\log(2/\rho)+J/k+\alpha R_K\bigr)t\nu .
```
Here and below limited quantities on the right are read by standard part. The implied constant is absolute. In particular it is independent of the chosen unit, the field and the number of extra output blocks. We will track three expenses, each having a different source. Compare the [proof of the simultaneous bound](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42043-L42096).

## 65.2 First expense, the quotient by the input

For a block of threshold $`l>0`$ write $`s=l/n\le t`$ and $`\nu_s=s(1/a-1/b)`$. At the smaller slot's own critical width $`s\rho`$ the absolute bound gives $`C s\nu_s\log(2/\rho)`$. At the original width $`\mu`$ the degree is therefore at most
```math
C s\nu_s\log(2/\rho)+(\mu-s\rho)\nu_s
 \le C t\nu\log(2/\rho)+\mu\nu .
```
The final summand is absorbed into the first scale since $`\rho\le .56`$. The restriction map is onto on underlying objects and its pole is bounded by the original critical degree by the toolkit hypothesis. Thus its source modulo the kernel has degree at most the target degree plus that pole, by comparison of the quotient map with the target label. The threshold-zero block makes no contribution. The full-order case simply uses the original slot.

Each target estimate and pole estimate is multiplied by the block's coordinate fraction, by integral splitting and permutation. Their sum is bounded by one whole-slot estimate. This proves
```math
\deg_{\mathcal L}S[\mu]-\deg_{\mathcal L}M
       \le C_2 t\nu\log(2/\rho).
```
Finite poles of the restriction graphs make the cut rational in this comparison. This step is why the original positive thresholds needed to be on the mesh. The intermediate rounded thresholds in Chapter 64 never had their global quotient degrees estimated.

## 65.3 Second expense, returning to the required width

In full separation $`G_0`$ acts integrally after increasing width by $`u=2J/n`$. Its first block is invertible, hence the degree of its image at this larger width is at least the original input degree. The inverse of the forward width map has pole at most the increase of whole degree, namely $`u\nu`$. This controls the possible decrease on the image cut on returning to $`\mu`$. We obtain
```math
\deg_{\mathcal B}M-\deg_{\mathcal B}\Pi\le(2J/n)\nu
             =2(J/k)t\nu .
```
The equality uses $`k=nt`$. The inverse matrix is needed to know that the output is a rational cut with inverse projection to the input. We never use its numerical cost in this inequality. Likewise each $`G_i`$ has finite cost but no $`i>0`$ enters the width bill.

## 65.4 Third expense, returning to the two lattices

Enlarging the input lattice from $`\mathcal L`$ to $`\mathcal B`$ increases degree by the integral of $`g(M)`$. For the output, start from $`\mathcal L'`$ and use the graph of all $`E_i`$ over the first coordinate. The increase is the integral of $`g(\mathbf GM)`$. Subtract the first increase from the second to obtain
```math
\deg_{\mathcal L}M-\deg_{\mathcal L'}\Pi
 =\deg_{\mathcal B}M-\deg_{\mathcal B}\Pi+\int\Phi(M).
```
This sign can be checked with a numerical example. If separated input and output degrees are ten and eight, and their gains are three and five, the original difference is $`7-3=4`$, equal to $`2+(5-3)`$. Reversing the gain difference would give zero.

Above $`p`$ the weights $`[K_v:\mathbb Q_p]/n_K`$ sum to one. Apply the local result at the largest representative, then average. Only finitely many standard rational primes ramify in the fixed field. Therefore
```math
\int\Phi(M)\le\alpha\mu\sum_p d_p
     =2\alpha t(\mu/a) R_K .
```
Since $`b=ae^\rho`$,
```math
\frac{\mu/a}{\nu}=\frac{\rho}{1-e^{-\rho}}\le 1+\rho .
```
The last inequality follows from $`e^\rho\ge1+\rho`$. This bounds the third expense by $`2(1+\rho)\alpha R_Kt\nu`$, uniformly in the field. The same argument permits the smaller mean displacement $`\operatorname{st}(\delta_*)`$ from Section 64.4 for this term on mesh slots.

## 65.5 Assembly and boundary cases

Add the three estimates. Bounded lattice changes and the finite poles of the graphs give the required finiteness. For the lower bound use $`\mathcal L'\subseteq\mathcal L`$ and nonnegative quotient degrees of the canonical slot at critical width. In fact
```math
\deg_{\mathcal L} S[\mu]-\deg_{\mathcal L'}\Pi
 \ge \deg_{\mathcal L}(S[\mu]/\Pi)\ge0.
```
This invokes the critical quotient rule, a stronger input than positivity of the whole degree. The arithmetic assembly after these comparisons is explicit in [Losses.lean](../../lean/Losses.lean).

```lean
theorem assemble (whole inp out sepIn sepOut tax width corr : Rat)
    (cut : whole-inp ≤ tax) (shift : sepIn-sepOut ≤ width)
    (gain : inp-out = sepIn-sepOut+corr) :
    whole-out ≤ tax+width+corr := by grind
```

For $`0.09\le\rho\le0.11`$ the log term is bounded and $`J/k\ge1`$, so the upper bound has the simpler form $`O((J/k+\alpha R_K)t\nu)`$. When $`r=0`$, the new lattice is the original one, but a first-block change can still alter the gain on a nontrivial cut. When $`\alpha=0`$, Chapters 62 and 64 force the local correction to vanish in standard part. Neither observation implies that the quotient or width term vanishes. The estimate describes the particular deficit used in Section 43.4. It does not assert a uniform bound on every subdegree in an arbitrary lattice.
