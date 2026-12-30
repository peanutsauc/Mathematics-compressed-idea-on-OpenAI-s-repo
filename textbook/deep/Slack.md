# 64. Paying the error after normalization

## 64.1 An order of operations that fails

Imagine retaining a fraction $`f=1/1000`$. A full product error $`0.02d_p\mu`$ would give an interval error $`20d_p\mu`$ by direct division. Even the trivial bound from the conductor is better. In the arithmetic application $`f`$ can have zero standard part, although $`1/f`$ is moderate at $`W`$. The problem persists for arbitrarily accurate fixed approximations.

Here is the idea of the [normalization argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41992-L42050). Change to exact thresholds **in the combinatorics**. Approximate those thresholds in a way that depends on $`f`$. Apply the full product comparison to this approximation and restrict to the interval. Only now return to the original suffixes. The cost of this final return will be measured in the correct unit.

## 64.2 How many threshold blocks are allowed?

Take any internal exact admissible sequence $`c`$ as in Chapter 63. It may have $`k`$ different values, too many for the legal partition rule. This is why we do not yet take the cut $`M(c)`$. On positive internal representatives put
```math
q=\lceil k f/W\rceil,\qquad
 \tilde l_j=\min(k,q\lceil c_j/q\rceil).
```
The values remain nondecreasing. The increase of each entry belongs to $`[0,q)`$, the edge condition still holds and the ramp now has slack at most $`q`$. The number of distinct values is at most $`1+\lceil k/q\rceil`$. The two estimates with different roles are
```math
k/q\le W/f,\qquad
 \frac q{kf}\le\frac1W+\frac1{kf}.
```
The right side of the first is moderate, so the block partition is legal. The right side of the second has standard part zero, since $`1/n`$ is negligible at $`W`$, $`k=nt`$ with positive standard thickness, and $`1/f`$ is moderate. The second assertion requires an infinitesimal bound. Its term $`1/W`$ survives in the residue at $`W`$.

For $`k=10^8`$, $`W=10^3`$ and $`f=1/1000`$, the rule gives $`q=100`$. It leaves at most $`1{,}000{,}001`$ levels and the amplified rounding term is $`0.001`$. Rounding at spacing $`k/W`$ instead would give a term of one. This finite illustration explains the factor $`f`$ in the rounding rule.

Apply Chapter 61 in full units with this $`q`$. By Chapter 62 the unnormalized interval inherits the same upper bound. Normalizing gives
```math
0\le\Phi(M(\tilde l))\le d_p\mu\,q/(kf).
```
All comparisons from here to the end of the chapter use normalized interval units.

## 64.3 A Lipschitz estimate with constant one

For nested suffix cuts $`M_1\subseteq M_2`$ put $`v=|M_2/M_1|`$. The simultaneous output has this same length increment by injectivity of the first block. Each of the two gains in $`\Phi`$ increases by a number in $`[0,d_pv]`$. Their difference therefore changes by at most $`d_pv`$ in absolute value. Adding two absolute bounds separately would lose a factor two.

For incomparable thresholds use the common smaller cut at $`\max(l,\tilde l)`$ coordinatewise, which still has moderately many distinct values. In each coordinate just one of the two comparisons has nonzero length. The length formula gives
```math
|\Phi(M(l))-\Phi(M(\tilde l))|
 \le \frac{d_p\mu}{Jk}\sum_{j<J}|l_j-\tilde l_j|.
```
Write $`\delta(c)=(Jk)^{-1}\sum_j|l_j-c_j|`$. We have actually proved
```math
0\le\Phi(M(l))\le d_p\mu
      \left(\delta(c)+q/k+q/(kf)\right).
```
For the original repair $`\delta(c)\le\alpha`$, giving the required estimate at standard part. More generally the same proof works with any internal admissible $`c`$. Only its rounded approximation needs to enter the category. This observation allows a second optimization.

## 64.4 Minimizing the actual total displacement

For a finite table let $`F_j(z)`$ denote the minimum sum of absolute displacements on the prefix ending at $`j`$ with final height $`z`$ and increments zero or one. For now impose nonnegativity but no cap or edge. We have
```math
F_0(z)=|l_0-z|,\qquad
 F_{j+1}(z)=|l_{j+1}-z|+\min\{F_j(z),F_j((z-1)_+)\}.
```
Indeed the last move was either flat or one step up. When $`z=0`$ the two predecessors coincide. Each prefix optimizer extends by the last move, and deleting that move from any competitor gives the converse bound. Thus a minimizing path exists by induction, with no appeal to a continuous relaxation.

There is a useful simplification. Any path ending at $`z\le k`$ respects the cap. For the edge, $`i+k-x_i`$ is nondecreasing since $`x_{i+1}-x_i\le1`$. Hence the single endpoint inequality $`J-1+k\le D+z`$ ensures every edge inequality. It follows that the optimum normalized total displacement is
```math
\delta_*=\frac{1}{Jk}\min_{b_{J-1}\le z\le k}F_{J-1}(z).
```
Computing all endpoint values with two rows of a table takes $`O(Jk)`$ operations and $`O(k)`$ storage. Recovering a path can use the whole predecessor table. The recursive definition in [ThresholdCost.lean](../../lean/ThresholdCost.lean) is a specification. The file proves an optimum at every allowed final value and the following budget equivalence without assuming termination of an external solver.

```lean
theorem budget_iff (l : Nat → Nat) (D k j b : Nat) :
    (∃ x, allowed x D k j ∧ cost l x j ≤ b) ↔
    ∃ z, z ≤ k ∧ j+k ≤ D+z ∧ best l j z ≤ b := by
  constructor
  · rintro ⟨x,h,p⟩
    have e := h.2 j (by omega)
    exact ⟨x j,e.1,e.2,Nat.le_trans (lower l x j h.1) p⟩
  · rintro ⟨z,h,e,p⟩
    obtain ⟨x,hx,_,eq,_⟩ := optimum l D k j z h e
    exact ⟨x,hx,by omega⟩
```

The finite existence proof transfers to internal arrays. It imposes no computation of a large table inside the weak curve. Thus the preceding estimate permits $`\operatorname{st}(\delta_*)`$ in place of $`\operatorname{st}(\alpha)`$ for the local error. This is a conditional consequence of the same comparison, derived here separately from the source's uniform bound.

## 64.5 A strict improvement and its limits

Take $`J\ge k\ge2`$ and $`l=(0,k,k,\ldots,k)`$. The pair of indices zero and one forces total displacement at least $`k-1`$, by the triangle inequality and the unit step constraint. The path $`(k-1,k,k,\ldots,k)`$ attains it and satisfies the edge. Thus $`\delta_*=(k-1)/(Jk)`$, whereas the original pairwise allowance needs $`\alpha\ge(k-1)/k`$. If $`J`$ is infinite the optimized local contribution has zero standard part for a fixed field.

For $`J=k=5`$ the best uniform error is two. The path $`(2,3,4,5,5)`$ from Chapter 63 pays total cost five, whereas the new path pays four. Neither optimization proves optimality of the underlying arithmetic index. They optimize two different estimates for the cost of changing the cut. The global degree bound also includes a quotient term and the width price, neither of which disappears in this example.

![The two threshold repairs have different maximum and total errors](Thresholds.svg)

**Figure 64.1.** The left path distributes five units of change over three indices. The right path puts four units at index zero.
