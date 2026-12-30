# 57. The joint law survives the mixture

## 57.1 Recovering a probability from lengths

Two flags on an interval of length $`L`$ have decreasing upper cuts $`F_a,G_b`$ at increasing grid thresholds. Add a full cut at the bottom and a zero cut at the top. Define
```math
T_{ab}=\frac{|F_a\cap G_b|}{L},\qquad
 p_{ab}=T_{ab}-T_{a+1,b}-T_{a,b+1}+T_{a+1,b+1}.
```
If we use preimages upstairs we must subtract the common lower length in every $`T_{ab}`$. This cancels in a mixed difference but is essential for the value at the bottom and the zero tail at the top. Normalize before reading the tests at $`e_5`$, since a lower bound of $`1/e_7`$ does not ensure an inverse moderate at $`e_5`$.

To see positivity write $`H=F_a\cap G_b`$, $`X=F_{a+1}\cap G_b`$, $`Y=F_a\cap G_{b+1}`$. The twice tightened cut is $`X\cap Y`$. The dimension formula gives
```math
Lp_{ab}=|H|-|X|-|Y|+|X\cap Y|=|H|-|X+Y|\ge0.
```
The sum of the cells telescopes to one. This only uses two flags. It gives no automatic common probability space realizing an arbitrary number of unrelated filtrations.

For a two-dimensional plane take the flags at scores zero and one with the score-one cuts two different lines. Normalize ambient dimension to one. Their marginal masses at one are both $`1/2`$, but $`T_{11}=0`$. The off-diagonal cells each have mass $`1/2`$, so the mean square difference is one. Taking the same line twice preserves both marginals and changes the mean square difference to zero. This is why a mixture theorem for marginal laws alone cannot replace this chapter.

## 57.2 A probability on representatives

At High the mixed differences have nonnegative residues. On internal representatives a computed cell can be slightly negative. Let $`M`$ count cells, $`\eta`$ be the largest negative part and $`\delta`$ the absolute discrepancy in total mass. Write $`q=p_+`$ entry by entry and $`s=\sum q`$. Then
```math
\|q-p\|_1\le M\eta,\qquad |s-1|\le\delta+M\eta,\qquad
 \|q/s-p\|_1\le\delta+2M\eta .
```
The last inequality follows from $`\|q/s-q\|_1=|1-s|`$ for $`s>0`$. The upper bounds ensure this positivity. The grid has moderate size and scores at the testing scale. Since a maximum over all legal indices occurs at a legal index, both errors are uniformly negligible there. For a check with $`p=(1/2+\varepsilon,1/2,-\varepsilon)`$ we have $`s=1+\varepsilon`$ and the last discrepancy is $`2\varepsilon`$. Ignoring the normalization would have left the total mass wrong.

The same calculation applies to marginals. On a grid of diameter $`R`$, two probability vectors at distance $`\tau`$ in the sum norm admit a coupling of squared cost at most $`R^2\tau/2`$. Keep the common mass at each point and match the two residual measures, whose common total is $`\tau/2`$. This controls changes of the Wasserstein test with unbounded target as well. Glue the grid coupling to a coupling with that target by conditioning on the intermediate grid point. Use the triangle inequality for the root mean square and then reverse the roles of the grids.

## 57.3 Mixing intersections

The exact functor to $`T`$ keeps the incidences of the bounded cuts. In component $`i`$ the mixture assigns mass $`\pi_i`$ after division by $`L_i`$. By Chapter 56 this is the actual sliced length. Meets are computed componentwise and pass to the interval, so the new normalized joint tail is $`\sum_i\pi_i T_{ab}^{(i)}`$. Finite differences commute with the sum. The following is the induction for a single cell from [Mixture.lean](../../lean/Mixture.lean), where $`a,b,c,d`$ name its four tails and `mean` sums against the stored weights.

```lean
theorem rectangle (xs : List Cell) :
    mean xs mass = mean xs Cell.a - mean xs Cell.b -
      mean xs Cell.c + mean xs Cell.d := by
  induction xs with
  | nil => simp [mean]; grind
  | cons x xs ih =>
    simp only [mean, List.map_cons, List.sum_cons] at *
    unfold mass at *
    grind
```

Thus the weighted sum of the corrected tables represents the joint laws. Corrections do not have to commute exactly with the weights. Their discrepancies are negligible by Section 57.2. Averaging over the additional index $`\Omega`$ commutes with mixing on internal representatives. Even for a very large $`\Omega`$ a uniform error in a probability average costs at most the largest error.

## 57.4 Distances and Gaussian targets

For scores $`x,y`$, squared distance is the expectation of $`(x-y)^2`$ averaged over $`\Omega`$. If the required distance is $`z\ge0`$ up to $`\epsilon`$, every component lies in the squared band
```math
(z-\epsilon)_+^2\le d_{2,i}^2\le(z+\epsilon)^2 .
```
The mixture lies in the same band by linearity. Taking square roots gives both bounds. Only the upper comparison is needed for the permutation tests. For example the equal mixture of distances zero and two has distance $`\sqrt2`$. Replacing that by their arithmetic mean would give one.

Fix a tested vector $`v`$. The reference law $`\gamma_v`$ is centered Gaussian of standard deviation $`\sqrt{\log 2}\|v\|`$, including the point mass at zero when $`v=0`$. In each row take a coupling of its score law $`P_i`$ to this **same** $`\gamma_v`$ within $`\epsilon'`$ of the infimum squared cost. Mixing the couplings gives marginals $`\sum_i\pi_iP_i`$ and $`\gamma_v`$. Therefore
```math
W_2^2\left(\sum_i\pi_iP_i,\gamma_v\right)
 \le\sum_i\pi_i W_2^2(P_i,\gamma_v)+\epsilon'.
```
The argument takes place on internal arrays using the transferred Borel definitions. Take arbitrarily accurate finite choices before passing to the testing precision. If each reference had its own variance this would give a coupling to a mixture of Gaussians. Even the mixture of a point mass at zero with a nondegenerate Gaussian has an atom, and cannot be the nondegenerate target.

This proves the [preservation of the Ray Certificate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41055-L41130) for a fixed lane, including the zero flag. The next step is to transport **different** cuts in different lanes without losing the joint calculation.

## 57.5 Why two-flag laws do not trivialize packing

Choose three distinct lines $`A,B,C`$ in the same plane and put score one on each line for its corresponding flag. Each score has probability $`1/2`$ of being one. Any two of the lines meet in zero, so the two-flag rule gives joint probability zero for both scores to be one. If there were a common classical law for all three scores, their three events would be disjoint up to null sets. The probability of their union would then be $`3/2`$, which is impossible.

The arithmetic is quantitative. If three events all have mass $`1/2`$, the sum of their three pairwise overlap probabilities must be at least $`1/2`$ by the first two terms of inclusion and exclusion. At least one classical pair must therefore change its overlap by at least $`1/6`$ from the flag prediction. With fixed marginals this changes a squared binary distance by at least $`1/3`$. An infinitesimal correction of representatives cannot cure the obstruction.

This example connects the present construction to Chapter 16. We preserve each required pair law under the **same** choice of probabilities on components. We have not made the different flag values into a jointly sampled classical vector. A classical random choice of component and a classical simultaneous law of all its flags are separate assertions. Interchanging them would silently add a hypothesis to the packing argument.
