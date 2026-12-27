# 6. Proof workshop and solutions

## 6.1 A qualifying examination

Use only the results preceding each question. For a closed-book AI trial, give the definitions and one question in a fresh context. Ask for a proof and a counterexample when the hypothesis is weakened. Keep the solutions separate.

**1. Weighted gaps.** A wire of size four on the first gap of three collinear sites is placed in direct sum with a simple tensor. Give the first gap mass $`u>0`$ and the second mass $`v>0`$. Compute the defect of Theorem 1.13 and the optimal common probability on the wire block. What happens when $`u=v=1`$?

**2. One minor or many.** In Section 2.3 suppose the rank-$`s`$ block has $`N`$ nonzero minors of order $`s`$. Derive a bound involving $`N`$ and the product of its positive singular values. Explain why a fixed-entry error estimate does not immediately give the same result as a Frobenius estimate when the ambient tensor grows.

**3. A sparse sample set.** Replace the arithmetic progression in Theorem 3.6 by an increasing sequence $`x_j\to\infty`$. Prove sufficiency of $`\sum_j 1/x_j=\infty`$. Explain why replacing the boundedness of $`H`$ by unrestricted holomorphy would break the proof.

**4. A change of lattice.** In Lemma 3.1 retain the same differential and replace the first cycle by $`tu`$ with $`t`$ in the maximal ideal of a discrete valuation ring. Can regularity of the new wedge imply fullness?

**5. A second local test.** Why is reduction modulo $`\theta^2`$ enough to distinguish $`5+\theta`$ from $`u`$ but insufficient to establish that $`u`$ is nonsquare? Find the minimum precision $`\theta^j`$ at which the calculation of Lemma 4.4 rules out a square congruent to $`u`$.

**6. A missing anchor.** Suppose all rank-zero curves are calibrated and every comparison of geometrically isogenous equal-rank products holds. Construct a one-parameter modification of all coefficient data respecting these constraints but changing the rank-two coefficient. Which extra input removes it?

**7. Omitted factors.** Suppose the only omitted primes for the conductor-389 quotient are two and three. Determine the ratio of the incomplete central value to the complete one. Then explain why knowing the local Lie-volume corrections at these two places cannot replace restoring the Euler factors.

**8. A false analytic shortcut.** A student deduces $`P_E(0)`$ by evaluating the identity of Section 3.9 for a single elliptic curve and then substituting $`z=0`$. Identify two logically independent mistakes and repair the calculation for the rank-two example.

## 6.2 Solutions to the examination

**1.** The rank rows are $`(4,1)`$ and $`(1,1)`$. Put $`a=u/(u+v)`$. Geometric averaging gives unnormalized weights $`(4^a,1)`$. Thus the optimal probability is $`4^a/(1+4^a)`$ and the defect in bits times length is
```math
u\log_2 5+v\log_2 2-(u+v)\log_2(1+4^a).
```
At equal unit gaps the probability is $`2/3`$ and the defect is $`\log_2(10/9)`$. The odds $`4^a`$ increase strictly with the relative weight of the first cut. In the limit of zero second mass its distribution becomes the common optimum.

**2.** Let $`\sigma_i`$ be the positive singular values of $`B`$. Apply the exterior power calculation of Section 2.6 to $`B`$, now over the reals. Every nonzero minor has absolute value at least $`p^{qs-(q+b)R}`$ when $`R\le s`$. Therefore
```math
\prod_{i=1}^s \sigma_i^2\ge N p^{2qs-2(q+b)R}.
```
Rearranging gives the extra additive contribution $`\tfrac12\log_p N`$ in the numerator of the rank bound from the product of singular values. If $`R>s`$ the row argument with negative exponent is unnecessary. The cleared determinant is integral, so the same weaker lower bound follows from $`|D|\ge p^{-bs}`$. For $`M`$ entries, error at most $`\rho`$ per entry permits total norm $`\rho\sqrt M`$. The target norm grows with the number of nonzero entries, which can be a vanishing fraction of $`M`$.

**3.** The derivative zeros $`\xi_j`$ satisfy $`x_j<\xi_j<x_{j+1}`$. Their reciprocals therefore have divergent sum by the shifted lower bound. Since $`\phi^{-1}(x)/x\to1`$, so do the reciprocals of their positive half-plane coordinates after translation. Lemma 3.7 applies as before. The unrestricted holomorphic counterexample is $`\sin(\pi z)`$ on the half-plane or its composition with the inverse Cayley map on the disk.

**4.** Take $`R=k[[t]]`$ with differential $`(0,0,t)`$ and cycles $`te_1,e_2`$. Their wedge has coordinate $`t/t=1`$ while the specialized differential has zero rank. The first selected cycle reduces to zero. This example violates independence of the reductions, exactly the hypothesis that made completion to an integral basis possible.

**5.** Unit squares are one modulo $`\theta^2`$. The value $`5+\theta`$ differs from one by valuation one. In contrast $`u`$ itself is one modulo $`\theta^5`$. At precision $`\theta^6`$ a square congruent to $`u`$ would differ from one by valuation exactly five. Lemma 4.4 excludes this. The minimum exponent is six since one is already a square modulo all lower powers.

**6.** Replace $`L^*(C)`$ as abstract positive data by $`e^{t r_C}L^*(C)`$. Every relative equation has $`\sum n_i r_i=0`$, so its two sides are unchanged after cancellation. Rank-zero data stay fixed and rank-two data are multiplied by $`e^{2t}`$. This is a non-identifiability example for the equations. It makes no claim that one can change the actual Euler products. A calibrated rank-one example forces $`e^t=1`$ and hence $`t=0`$.

**7.** The product of the two local factors is $`(2/5)(1/9)=2/45`$. The incomplete value is $`45/2`$ times the complete one. At three the Lie correction vanishes, while the local factor equals $`1/9`$. Even at the level of this one place the two operations disagree.

**8.** A single exponent one does not kill the unknown common function. Also a locally integrable identity supplies no prescribed value at a point of singularity. Use $`(1,1,-2)`$ to eliminate the common function. On the punctured disk take harmonic representatives. The central volume input extends their combination to zero and the resulting bounded logarithm rules out a zero or pole of the quotient. Fix the sign on the real ray before cancelling the calibrated coefficients.

## 6.3 Lean laboratory on divisibility

The [full module](../../lean/Deep.lean) uses `import Std`. The following excerpts are copied from the checked source in dependency order. To compile the excerpts alone use the same import, or open the complete file. The first example begins after expanding the determinant into integer terms. The condition `dep` is the row-dependence conclusion of Lemma 2.3.

```lean
structure Term where
  chosen : Nat
  coeff : Int

def contribution (s : Nat) (m : Int) (t : Term) :=
  m^(s-t.chosen) * t.coeff

def expansion (s : Nat) (m : Int) (terms : List Term) :=
  (terms.map (contribution s m)).sum

theorem oneTerm (s R : Nat) (m : Int) (t : Term)
    (dep : R < t.chosen → t.coeff = 0) :
    m^(s-R) ∣ contribution s m t := by
  unfold contribution
  by_cases h : R < t.chosen
  · rw [dep h, Int.mul_zero]
    exact ⟨0, by simp⟩
  · have e : s-t.chosen = (s-R) + (s-t.chosen-(s-R)) := by omega
    rw [e, Int.pow_add, Int.mul_assoc]
    exact ⟨_, rfl⟩

theorem rowDivisibility (s R : Nat) (m : Int) (terms : List Term)
    (dep : ∀ t ∈ terms, R < t.chosen → t.coeff = 0) :
    m^(s-R) ∣ expansion s m terms := by
  unfold expansion
  induction terms with
  | nil => simp
  | cons t ts ih =>
    rw [List.map_cons, List.sum_cons]
    apply Int.dvd_add
    · exact oneTerm s R m t (dep t (by simp))
    · exact ih (fun u hu => dep u (by simp [hu]))
```

**Reading the induction.** If a term survives, its exponent exceeds the common exponent by a natural number. Rewriting the exponent as a sum permits the power law to expose the divisor. The induction splits the signed sum into a head and a tail. It needs divisibility of both, with no sign restriction on either coefficient.

**Extension.** Prove that duplicating a term of opposite coefficient leaves the expansion unchanged. Then inspect [the magnitude bound](../../lean/Deep.lean#L56-L65) to find the first use of a nonzero hypothesis. A determinant equal to zero is divisible by every nonzero integer.

## 6.4 Lean laboratory on progressions

Write a positive rational sample as $`a(n)/d(n)`$. The next predicate clears the inequalities for a neighborhood of radius $`1/b`$ around one. The proof shows the integer witnessing divisibility must equal the denominator bound. The numerator and denominator need not be coprime.

```lean
def near (a d : Nat → Nat) (n b : Nat) : Prop :=
  b*a n < b*d n + d n ∧ b*d n < b*a n + d n

theorem gridPoint (a d b : Nat) (hd : 0 < d)
    (grid : d ∣ b*a)
    (h : b*a < b*d+d ∧ b*d < b*a+d)
    (hb : 0 < b) : a = d ∧ 0 < a := by
  obtain ⟨k,hk⟩ := grid
  have low : k ≤ b := by
    by_cases lt : k ≤ b
    · exact lt
    have l := Nat.mul_le_mul_left d (show b+1 ≤ k by omega)
    rw [Nat.mul_succ, Nat.mul_comm d b] at l
    omega
  have high : b ≤ k := by
    by_cases lt : b ≤ k
    · exact lt
    have l := Nat.mul_le_mul_left d (show k+1 ≤ b by omega)
    rw [Nat.mul_succ, Nat.mul_comm d b] at l
    omega
  have same : k = b := by omega
  rw [same, Nat.mul_comm d b] at hk
  have eq := Nat.mul_left_cancel hb hk
  exact ⟨eq, eq.symm ▸ hd⟩
```

A progression is represented by a predicate that contains an infinite arithmetic progression. `Controlled` permits each selection to use a new denominator bound. The variable $`n`$ can index weights $`n+2`$ so that every sample lies in the required range.

```lean
def Progression (P : Nat → Prop) :=
  ∃ s t : Nat, 0 < t ∧ ∀ j : Nat, P (s+t*j)

def Controlled (a d : Nat → Nat) :=
  ∀ P : Nat → Prop, Progression P →
    ∃ b : Nat, 0 < b ∧ Progression (fun n => P n ∧ d n ∣ b*a n)

def TendsToOne (a d : Nat → Nat) :=
  ∀ b : Nat, 0 < b → ∃ N : Nat, ∀ n ≥ N, near a d n b

theorem exactTail (a d : Nat → Nat) (pos : ∀ n, 0 < d n)
    (bounded : Controlled a d) (limit : TendsToOne a d)
    (P : Nat → Prop) (prog : Progression P) :
    Progression (fun n => P n ∧ a n = d n) := by
  obtain ⟨b,hb,s,t,ht,grid⟩ := bounded P prog
  obtain ⟨N,hN⟩ := limit b hb
  refine ⟨s+t*N, t, ht, ?_⟩
  intro j
  have mem := grid (N+j)
  rw [Nat.mul_add, ← Nat.add_assoc] at mem
  have enough : N ≤ t*N := by
    simpa using Nat.mul_le_mul_right N ht
  exact ⟨mem.1, (gridPoint _ _ b (pos _) mem.2 (hN _ (by omega)) hb).1⟩
```

**Why this statement is stronger than one lucky subsequence.** The predicate $`P`$ is chosen before applying `Controlled`. It can encode the neighborhood of an arbitrarily specified prime and character. A theorem proving exactness on just the even integers would be useless in an odd residue class.

```lean
theorem specialize {X : Type} (a d : Nat → Nat)
    (pos : ∀ n, 0 < d n) (bounded : Controlled a d)
    (limit : TendsToOne a d) (P : Nat → Prop) (prog : Progression P)
    (v w : Nat → X) (k : Nat)
    (stable : ∀ n, P n → v n = v k ∧ w n = w k)
    (readVal : ∀ n, P n → a n = d n → v n = w n) : v k = w k := by
  obtain ⟨s,t,_,good⟩ := exactTail a d pos bounded limit P prog
  obtain ⟨hp,he⟩ := good 0
  obtain ⟨hv,hw⟩ := stable _ hp
  exact hv.symm.trans ((readVal _ hp he).trans hw)
```

The type $`X`$ is arbitrary. Only equality is used to transport the local values. Producing `stable`, `readVal`, the common denominator and the analytic decay for the arithmetic objects requires the inputs of Chapter 3.

## 6.5 Lean laboratory on the three ranks

Here are the two polynomial checks behind the identification of halves. They are formalized over the integers. The expansions in the written proof supply their use over the splitting field.

```lean
theorem tangent (a b c t : Int) :
    (t+a*a)*(t+b*b)*(t+c*c) - (a*b*c-(a+b+c)*t)^2 =
      t*(t-(a*b+a*c+b*c))^2 := by grind

theorem flip (a b c : Int) :
    ((a+b)*(a+c))*((a-b)*(a-c)) =
      (a^2-b^2)*(a^2-c^2) := by grind
```

The valuation obstruction takes the ultrametric inequality and the strict minimum rule as hypotheses. The exact value of the ramification index three enters twice.

```lean
theorem dyadicObstruction (m v : Nat) (unit : 1 ≤ m)
    (low : 2*m < 3+m → v = 2*m)
    (lower : min (2*m) (3+m) ≤ v) : 2 ≤ v ∧ v ≠ 5 := by
  by_cases h : 2*m < 3+m
  · have := low h
    omega
  · omega
```

**Failure experiment.** Replace the number three in the first two hypotheses by two and ask which low odd valuation now cannot occur. For $`m=1`$ the valuation is two. For $`m\ge2`$ the valuation is at least four. Thus three is excluded by the same argument. The assumptions alone now allow five at $`m=2`$, where cancellation may occur. This change forces the reader to track the local hypotheses instead of memorizing the result for the original field.

**Further formal statements.** The [two-element exclusion](../../lean/Deep.lean#L160-L164) uses the computed local image as a hypothesis. The [calibration equations](../../lean/Deep.lean#L167-L172) are an additive integer model. The complete argument requires actual leading units and their logarithms, whose arithmetic construction lies outside this Lean file.

## 6.6 From local conditions to simultaneous exactness

The proof in Section 6.4 took `Controlled` as a hypothesis. We can move the boundary back to the local arithmetic input and allow a finite list of curves. A local factor is a positive integer varying with the weight. At each sufficiently large center we ask for one step on which it stays constant. The step can depend on that center. There is no uniform modulus in the definition.

```lean
def StableFrom (N : Nat) (f : Nat → Nat) : Prop :=
  ∀ n ≥ N, 0 < f n ∧
    ∃ m : Nat, 0 < m ∧ ∀ j : Nat, f (n+m*j) = f n

def clearing : List (Nat → Nat) → Nat → Nat
  | [], _ => 1
  | f :: fs, n => f n * clearing fs n

theorem stableProduct (N : Nat) (fs : List (Nat → Nat))
    (localSteps : ∀ f ∈ fs, StableFrom N f) :
    StableFrom N (clearing fs) := by
  induction fs with
  | nil =>
    intro n _
    exact ⟨by simp [clearing], 1, by decide, fun _ => rfl⟩
  | cons f fs ih =>
    intro n hn
    obtain ⟨hf,m,hm,F⟩ := localSteps f (by simp) n hn
    obtain ⟨hg,k,hk,G⟩ :=
      ih (fun g hg => localSteps g (by simp [hg])) n hn
    refine ⟨Nat.mul_pos hf hg, m*k, Nat.mul_pos hm hk, ?_⟩
    intro j
    change f (n+m*k*j) * clearing fs (n+m*k*j) = f n * clearing fs n
    have hfStep : f (n+m*k*j) = f n := by
      rw [Nat.mul_assoc, F]
    have hgStep : clearing fs (n+m*k*j) = clearing fs n := by
      rw [Nat.mul_comm m k, Nat.mul_assoc, G]
    rw [hfStep,hgStep]
```

**Read the induction as a construction.** The empty product is one. If the first factor has step $`m`$ and the tail product has step $`k`$ at the same center, choose $`mk`$. The two rewrites express $`mkj`$ as $`m(kj)`$ and $`k(mj)`$. These are the two witnesses required by the local hypotheses. No coprimality assumption enters.

**What is supplied by arithmetic?** For a curve $`A`$ and an exceptional prime $`p`$ use the factor $`p^{\max(0,-v_p(R_A(n)))}`$. List the pairs $`(A,p)`$, allowing repeats of a prime across curves. Their product is usually larger than the least common denominator of the samples. It still clears every one because each negative valuation is compensated, while every prime outside the exceptional set already has nonnegative valuation. This last statement is exactly where global divisibility enters. Lean takes the resulting pointwise divisibility as `clears`.

```lean
structure Sample where
  num : Nat → Nat
  den : Nat → Nat

theorem commonGrid (N : Nat) (fs : List (Nat → Nat)) (xs : List Sample)
    (localSteps : ∀ f ∈ fs, StableFrom N f)
    (clears : ∀ n ≥ N, ∀ x ∈ xs, x.den n ∣ clearing fs n * x.num n)
    (P : Nat → Prop) (prog : Progression P) :
    ∃ b : Nat, 0 < b ∧ Progression
      (fun n => P n ∧ N ≤ n ∧ ∀ x ∈ xs, x.den n ∣ b * x.num n) := by
  obtain ⟨s,t,ht,hP⟩ := prog
  let c := s+t*N
  have hc : N ≤ c := by
    have h : N ≤ t*N := by simpa using Nat.mul_le_mul_right N ht
    unfold c
    omega
  obtain ⟨hb,m,hm,F⟩ := stableProduct N fs localSteps c hc
  refine ⟨clearing fs c,hb,c,t*m,Nat.mul_pos ht hm,?_⟩
  intro j
  have hp := hP (N+m*j)
  rw [Nat.mul_add, ← Nat.add_assoc, ← Nat.mul_assoc] at hp
  have hn : N ≤ c+t*m*j := by omega
  refine ⟨hp, hn, ?_⟩
  have step : clearing fs (c+t*m*j) = clearing fs c := by
    rw [Nat.mul_comm t m, Nat.mul_assoc, F]
  rw [← step]
  exact clears _ hn
```

**Where the quantifier changes.** Initially one has a product depending on $`n`$. The proof picks $`c=s+tN`$ inside the requested progression, beyond the finite range of exceptions. It freezes the product at $`c`$, giving the actual common denominator $`b`$. Now the new step $`tm`$ keeps the old constraint and the value of the product. The line `rw [← step]` changes a constant denominator back to a variable one so that `clears` applies.

The [common threshold lemma](../../lean/Deep.lean#L235-L248) takes the maximum of the convergence thresholds for a finite list at this fixed $`b`$. Here is the last proof in the module.

```lean
theorem simultaneousTail (N : Nat)
    (fs : List (Nat → Nat)) (xs : List Sample)
    (localSteps : ∀ f ∈ fs, StableFrom N f)
    (clears : ∀ n ≥ N, ∀ x ∈ xs, x.den n ∣ clearing fs n * x.num n)
    (pos : ∀ x ∈ xs, ∀ n ≥ N, 0 < x.den n)
    (limits : ∀ x ∈ xs, TendsToOne x.num x.den)
    (P : Nat → Prop) (prog : Progression P) :
    Progression (fun n => P n ∧ N ≤ n ∧ ∀ x ∈ xs, x.num n = x.den n) := by
  obtain ⟨b,hb,s,t,ht,grid⟩ :=
    commonGrid N fs xs localSteps clears P prog
  obtain ⟨M,hM⟩ := commonLimit xs limits b hb
  refine ⟨s+t*M, t, ht, ?_⟩
  intro j
  have mem := grid (M+j)
  rw [Nat.mul_add, ← Nat.add_assoc] at mem
  have enough : M ≤ t*M := by simpa using Nat.mul_le_mul_right M ht
  refine ⟨mem.1,mem.2.1,?_⟩
  intro x hx
  exact (gridPoint _ _ b (pos x hx _ mem.2.1) (mem.2.2 x hx)
    (hM _ (by omega) x hx) hb).1
```

The output is a single progression contained in `P` on which every fraction is one. The order of selection is important. First pick the center, then the denominator, then the real convergence threshold, then the tail. Choosing the threshold before knowing the denominator would require a uniform estimate absent from the hypotheses.

**Test the finite-list restriction.** For each integer $`i\ge1`$ put $`R_i(n)=2`$ at $`n=i`$ and $`1`$ at every other weight. All denominators are one. Each sequence converges to one and is eventually exactly one. Every finite list satisfies the conclusion. For the infinite family, at each positive weight $`n`$ the curve indexed by $`i=n`$ fails the test. There is no common positive sample. The failed line is the induction taking a maximum of the finitely many thresholds.

**Reconstruction exercise.** Let a starting progression have step six and let two local factors stay constant at the chosen center on steps four and nine. Find both the step supplied by the product proof and the smallest common multiple guaranteed by the data. If the constant factors are four and three and the real errors are less than $`1/15`$, what can one assert?

**Solution.** The constructed step is $`6\cdot4\cdot9=216`$, while the least common multiple is $`36`$. Either progression works. The product is twelve, so the strict error bound is smaller than $`1/12`$. Every numerator equals its denominator on the part of either progression satisfying the stated bounds. A sharper modulus changes the density of available samples, though either density suffices for Theorem 3.6.
