# 63. Repairing integer thresholds optimally

## 63.1 From approximate inequalities to exact ones

We need an auxiliary threshold sequence. The original $`l_0,\ldots,l_{J-1}`$ is nondecreasing with $`0\le l_j\le k`$. An exact sequence must be nondecreasing with increments at most one and, if there are extra output blocks, satisfy $`j+k-x_j\le J`$. The original thresholds satisfy these inequalities with slack $`\alpha k`$ in the pairwise ramp and edge conditions of Section 60.4. The purpose of making the inequalities exact **before** slicing will become clear in Chapter 64.

Here is the [one-sided construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41992-L42021) used for the comparison. Put
```math
m_j=\min_{0\le i\le j}(l_i+j-i).
```
Separating off the final index gives $`m_0=l_0`$ and $`m_{j+1}=\min(l_{j+1},m_j+1)`$. In particular $`m_j\le l_j`$. Since $`l_{j+1}\ge l_j\ge m_j`$, each increment is zero or one. The ramp condition rearranges to $`l_j-\alpha k\le l_i+j-i`$ for every earlier $`i`$, hence $`m_j\ge l_j-\alpha k`$.

The minimization has a useful extremal interpretation. If $`y_i\le l_i`$ for all $`i`$ and $`y_{i+1}\le y_i+1`$, then $`y_j\le l_i+j-i`$ for every $`i\le j`$. Thus $`m`$ is the greatest sequence below $`l`$ with this upper bound on increments. Every $`m_j`$ has a contact index attaining the minimum. The recurrence keeps the previous contact unless the new $`l_{j+1}`$ is smaller, with ties allowed either way. This gives a linear time computation even though the condition is stated for all pairs.

## 63.2 The edge of the first block

Let $`D=J`$ when $`r>0`$ and $`D=J+k`$ when $`r=0`$. In the latter case $`j+k-D`$ is negative everywhere, so a floor of zero makes the edge condition vacuous. Put
```math
b_j=\max(0,j+k-D),\qquad c_j=\max(m_j,b_j).
```
Both inputs to the maximum are nondecreasing and both satisfy $`z_{j+1}\le z_j+1`$. Taking the maximum preserves each inequality. Also $`b_j\le k`$ and $`b_j\le l_j+\alpha k`$. We have obtained an exact sequence $`c`$ with $`|c_j-l_j|\le\alpha k`$.

**Two tests.** At $`J=k=5`$, $`l=(0,0,0,0,0)`$ has no ramp violation. With extra blocks the last threshold must be at least four and the forced minimal repair is $`(0,1,2,3,4)`$. With no extra blocks the original sequence is admissible. Conversely for $`l=(0,5,5,5,5)`$ the edge is satisfied and the greatest minorant is $`(0,1,2,3,4)`$. The error of four comes entirely from the sudden jump. Can we lower that error by modifying the left side of the jump as well?

## 63.3 The exact distance to admissibility

The following finite refinement is developed here to quantify the cost of this step. It is separate from the proof in the cited passage. We make no claim of priority. Define two nonnegative integers
```math
A=\max_{i\le j}\big(l_j-l_i-(j-i)\big)_+,\qquad
 E=\max_j(b_j-l_j)_+ .
```
For $`J>0`$ the minimum possible maximum displacement among all admissible integer sequences is
```math
\tau_*=\max\{\lceil A/2\rceil,E\}.
```

**Necessity.** If $`|x_j-l_j|\le\tau`$ for every $`j`$, then
```math
l_j-l_i\le (l_j-x_j)+(x_j-x_i)+(x_i-l_i)
             \le 2\tau+j-i .
```
The edge gives $`b_j\le x_j\le l_j+\tau`$. Thus $`A\le2\tau`$ and $`E\le\tau`$. A violation across a pair can be paid at both ends, while a violation of an absolute lower bound can be paid only at the offending end.

**Sufficiency.** Suppose the two necessary inequalities hold. Shift the greatest minorant up, cap at $`k`$ and impose the floor to obtain
```math
x_j=\max\{b_j,\min(k,m_j+\tau)\}.
```
These operations preserve the increment bounds. Since $`m_j\le l_j`$ and $`b_j\le l_j+\tau`$, the result is at most $`l_j+\tau`$. Conversely $`m_j\ge l_j-A\ge l_j-2\tau`$. Adding $`\tau`$ brings this up to at least $`l_j-\tau`$. Capping at $`k\ge l_j`$ and taking a maximum keep the lower bound. Thus the two necessary conditions are sufficient for every integer $`\tau\ge0`$.

For the jump example $`A=4,E=0`$. The optimal repair $`(2,3,4,5,5)`$ has error two. In the constant example $`A=0,E=4`$ and no halving is possible. These are exact statements about a uniform distance. There may be a different optimizer for the sum of absolute displacements that actually occurs in Chapter 64.

## 63.4 How to read the Lean statement

In [Ramps.lean](../../lean/Ramps.lean) the sequence is a function on the naturals. Every assertion concerns the prefix $`j<J`$, so no hypothesis is imposed on its continuation. `relaxed l j b` tests the pairwise inequality at right endpoint $`j`$ with integer allowance $`b`$. The definition `feasible` combines the range, edge, distance and increment conditions. The following equivalence proves both bounds without asking Lean to choose a minimizer.

```lean
theorem sharp (l : Nat → Nat) (J D k b : Nat) (size : J ≤ D)
    (bound : ∀ j, j < J → l j ≤ k)
    (rise : ∀ i, i+1 < J → l i ≤ l (i+1)) :
    (∃ x, feasible x l J D k b) ↔
      ∀ j, j < J → relaxed l j (2*b) ∧ j+k ≤ D+l j+b := by
  constructor
  · rintro ⟨x, hx, hs⟩ j hj
    have a := hx j hj
    refine ⟨?_, by omega⟩
    intro i hi
    have z := hx i (by omega)
    have w := chain x i j hi (fun n hn => (hs n (by omega)).2)
    omega
  · intro h
    refine ⟨fit l D k b, ?_, ?_⟩
    · intro i hi
      exact fit_point l D k b i (by omega) (bound i hi) (h i hi).1 (h i hi).2
    · intro i hi
      exact fit_step l D k b i (rise i hi)
```

The proof of `chain` telescopes unit steps for the necessary direction. The converse supplies the explicit `fit`, using `gap` to replace all pairwise inequalities at a fixed endpoint by one comparison with `ramp`. Specialize the equivalence to the least integer satisfying both bounds to obtain the displayed distance. For an empty prefix the formal equivalence remains valid without assigning a maximum to the empty set.

**Where the refinement can be used.** The original pairwise assumptions give $`A,E\le\alpha k`$. Since $`A`$ is integral, $`\lceil A/2\rceil\le A`$. Hence the refined construction can always replace the first one. It gives a smaller uniform allowance only when the edge permits. Neither construction by itself controls the number of distinct thresholds. A long run of unit steps can be too large for the legal partition rule.
