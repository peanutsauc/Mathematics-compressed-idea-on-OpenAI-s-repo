# 55. Solving the finite game inside the model

## 55.1 Why an approximate menu suffices

Take $`m>0`$ mesh slots. Their log endpoints are multiples of $`B_0^{-1}`$ in $`[-\log B_0,\log B_0]`$ at separation $`0<\lambda\le .56`$. The thickness is a positive multiple of $`B_0^{-1}`$ at most $`B_0`$. There are $`O(B_0\log B_0)`$ left endpoints, $`O(B_0)`$ right endpoints for each and $`B_0^2`$ thicknesses. Consequently
```math
m=O(B_0^4\log B_0),\qquad m/Q\simeq 0
```
in ordinary standard part, since $`B_0`$ is a power of two within a factor two of $`e_{.48}`$ and $`Q`$ is within a factor two of $`e_{.5}`$. Compare the logarithms to prove the second assertion. The [menu](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40185-L40231) consists of distributions with denominator $`Q`$, each averaged with the uniform distribution. Its log count is at most $`m\log(1+Q)`$, which fits the small list requirement of Chapter 52 because $`e_{.48}^k=d^{o(1)}`$ for every fixed $`k`$.

A row $`i`$ has nonnegative costs $`u_{ij}`$ in the columns. We know a bound on its mean against its own menu vector $`\rho_i`$. No bound on the largest individual entry independent of the size of the menu has been supplied. Thus approximating a distribution in total variation and invoking continuity with a uniform Lipschitz constant would be unjustified. Instead we find a menu probability **dominating** a fixed fraction of each requested mass.

## 55.2 Quantization with a reserve

Given any internal probability $`q`$, put $`a_j=\lceil Qq_j/2\rceil`$. Then
```math
\sum_j a_j\le Q/2+m<Q .
```
Distribute the surplus units arbitrarily and mix the resulting distribution equally with the uniform one. For the corresponding row $`i`$,
```math
\rho_{ij}\ge \frac{a_j}{2Q}\ge \frac{q_j}{4}.
```
For instance take $`Q=20`$ and $`q=(.71,.28,.01)`$. The counts are $`8,3,1`$. Assigning the remaining eight to the first entry produces the mixed probabilities $`17/30,29/120,23/120`$. The small final column still pays a positive amount. The proof works even for initial probabilities much smaller than $`1/Q`$.

Chapter 54 gives an upper bound of $`3000`$ in the ordinary residue. To run an internal finite theorem take nonnegative representatives and maximize the row mean over all rows. At the maximizing index the residue bound holds, so the internal maximum is at most $`3250`$. This fixed margin avoids any transfer of an external equality. For every internal $`q`$ our chosen row therefore satisfies
```math
\sum_j q_j u_{ij}\le 4\sum_j\rho_{ij}u_{ij}\le 13000 .
```
The algebra for finite lists in [Menu.lean](../../lean/Menu.lean) includes integer quantization for integer input masses and the following domination step. Each entry contains its two weights, its cost and the two inequalities used in the proof.

```lean
theorem dominate (xs : List Entry) :
    (xs.map fun e => e.q*e.cost).sum ≤
      4*(xs.map fun e => e.rho*e.cost).sum := by
  induction xs with
  | nil => simp; exact Rat.le_refl
  | cons x xs ih =>
    have h := Rat.mul_le_mul_of_nonneg_right x.h x.pos
    simp only [List.map_cons, List.sum_cons]
    grind
```

A negative payoff breaks this comparison. Even with identical distributions on one column the inequality $`-1\le 4(-1)`$ is false. The interval version of critical evaluation in Chapter 54 supplied exactly what we need.

## 55.3 Proving the required minimax implication

Here is a complete finite argument, to which we apply transfer. Regard the rows as points in $`\mathbb R^m`$ and write $`K`$ for their convex hull. Put $`C=13000`$. The goal is a point of $`K`$ in the box $`x_j\le C`$ for every $`j`$. Suppose there is none. Compactness gives a minimizer $`x`$ in $`K`$ of
```math
F(x)=\tfrac12\sum_j (x_j-C)_+^2 .
```
Set $`r_j=(x_j-C)_+`$. These numbers are nonnegative and their sum is positive. For any row $`y`$, the segment from $`x`$ to $`y`$ lies in $`K`$. Differentiating at the initial endpoint yields
```math
0\le \sum_j r_j(y_j-x_j).
```
The derivative exists even on the boundary since the squared positive part has derivative zero at zero. Thus every row satisfies
```math
\sum_j r_j y_j\ge C\sum_j r_j+\sum_j r_j^2>C\sum_j r_j .
```
Divide by the sum of the $`r_j`$. We have made a column distribution for which **no** row has mean at most $`C`$, contradicting Section 55.2. The box must meet $`K`$. This proof uses the finite-dimensional Euclidean problem before transfer. No compactness assertion about an external residue field is required.

## 55.4 Sparse support and positive weights

A point in the intersection is a convex combination of rows. If it uses more than $`m+1`$ positive weights, the corresponding augmented vectors $`(y_i,1)`$ have a nontrivial linear dependence with coefficients $`b_i`$. Their sum is zero, so some are positive. Subtract $`\tau b_i`$ from each weight, where $`\tau`$ is the minimum of $`\pi_i/b_i`$ over the positive $`b_i`$. The point and total weight are unchanged, no weight becomes negative and at least one vanishes. Finite induction leaves at most $`m+1`$ rows. This step also transfers, including the induction up to a possibly nonstandard finite number.

To keep reciprocal weights moderate, discard weights below $`1/(2(m+1))`$. Their total is at most one half. All costs are nonnegative, so removal does not increase the unnormalized cost of a column. Renormalization then costs at most a factor of two.

```lean
theorem trimmed (mass avg total : Rat) (hm : 1/2 ≤ mass)
    (ht : total ≤ 13000) (h : mass*avg ≤ total) : avg ≤ 26000 := by
  apply Rat.le_of_mul_le_mul_left _ (show 0 < mass by grind)
  grind
```

We have proved the [uniform column bound](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40876-L40923)
```math
\sum_i\pi_i u_{ij}\le 26000\quad\text{for every mesh slot }j .
```
The $`3250`$ and $`26000`$ are convenient margins, with no optimality claim. What matters for the next step is that the support size, all weights and all reciprocal weights are moderate at $`S`$. An arbitrary minimizer of the original game need not have this property.

**Reconstruction exercise.** Replace one half in quantization by $`\theta`$ and retain a fraction $`\gamma`$ of the padded distribution in the mixture with uniform. If $`\theta+m/Q\le1`$ and $`0<\theta,\gamma<1`$, show that the domination loss is at most $`1/(\theta\gamma)`$. For the same deletion rule the final bound is $`6500/(\theta\gamma)`$. When $`\gamma=1`$, domination alone still works. Which lower bound for the probability of an unrequested column has been lost? At $`\gamma<1`$ the uniform contribution alone gives $`(1-\gamma)/m`$.
