# Tensor Geometry and Arithmetic Cohomology

## 0.1 How to read an unfamiliar theory

The first few pages ask what changes when we move a tensor index. The last ask how to fix the leading coefficient of an $`L`$-function. Between them we will keep asking one question. **What information survives the comparison?** A rank can forget divisibility. A dimension can forget an intersection. An absolute value can forget a phase. Each time we will construct a witness to the loss and identify the additional input that repairs it.

### The method for each seminar

**1. State the claim with its quantifiers.** Write down the objects, allowed operations and the order of choices. Circle anything that must be shared. A measurement chosen after each test can mask an incompatibility among tests.

**2. Build the smallest useful example.** Calculate a two-block sum, a pair of lines or a two-term complex. Change one assumption while keeping the other data fixed. Record the first equation that breaks.

**3. Reconstruct the implication.** Close the source. Separate what you can derive from what you have to import. Reopen the source at the linked lines. If its hypotheses differ, repair the argument or narrow the claim.

**4. Transfer it.** Solve a problem with different data. Then defend the solution against someone who is allowed to change one hypothesis. For an AI reader, start a fresh context with the question alone and request a short, checkable proof. Compare with the key only after saving the answer.

### Reading conventions

**Proof** gives a derivation here. **Model** isolates a mechanism in simpler objects. **Input** records a claim of a cited manuscript under its hypotheses. The lengthy existence arguments and the upstream Lean developments are outside this course. The December manuscripts are research preprints. This independent AI-assisted text teaches selected arguments and makes no claim of priority or certification.

The letters S and R refer to the simultaneous comparison and rank papers. Roman numerals I–VIII designate the December 25 series. C1–C4 identify its four cohomology papers. The source guide at the end gives both numbering systems.

Unless specified, logarithms are natural. Use linear algebra, real and complex analysis, and an introductory course in algebraic number theory. For Chapters 4–8 review exact sequences, group actions, elliptic curves and Euler products. The worked calculations introduce the further notation as it arises.

## 0.2 A route through eight seminars

Read one chapter per meeting. Spend the first twenty minutes deriving the opening example, the next forty on the proof, and the final thirty on the exercises. The second path through the book starts with the capstone and follows each missing input backwards.

### Part I / Geometry and arithmetic

**1. Where the indices live.** Restriction, shared labels, half-perimeter and the Gaussian normalization. Explain why a cut measures a different quantity.

**2. What reduction forgets.** Smith factors, singular values and simultaneous adelic comparison. Derive a finite-scale height bound.

**3. What must be measured together.** A local inverse problem. Recover mixed moments from direct sums, then diagnose a failure of identifiability.

### Part II / From sections to spectra

**4. Which constraints meet?** Pass from scalar matrices to families of maps. Build the kernel of a joint evaluation and compute Euler characteristics.

**5. What a length can hear.** Use the stated Riemann–Roch formula on forests. Resolve frequencies in a two-axis test and locate the missing cycle term.

**6. Why the inverse matters.** Localization, mapping cones, determinant changes, heights and the regulator. Find the error invisible to separate local tests.

### Part III / The two BSD questions

**7. How many independent points?** Read the two rank inequalities separately. Prove a probability estimate and distinguish a basis of real directions from a set of rational points.

**8. What fixes the coefficient?** Cancel orders in an elliptic example, remove an additive discrepancy and recover a positive analytic branch.

### Working with the back matter

Exercises A, B and C end each chapter. A checks computation, B tests a proof and C requires a transfer or a counterexample. Work through the examination before reading the solutions. The source guide pairs paper numbers with titles. The reading links point to specific lines of the pinned TeX. Each lesson has a Lean page. Use the linked source or copy the block below `import Std` in a fresh Lean 4.24 file. The practice program generates new data without displaying its key.

## 0.3 A protocol for human and AI readers

### Start with the smallest disagreement

Give a reader two inputs with the same summary statistic. Ask whether the conclusion must be the same. The first response should say which data the summary discarded. A correct answer can be an example, a proof of invariance or a statement that a specified source theorem does not decide the question.

**Worked audit.** A student claims two linear maps $`f,g:k^2\to k^2`$ of rank one always have a one-dimensional common kernel. Rank-nullity gives two one-dimensional kernels. It says nothing about their relative position. With $`f(x,y)=(x,0)`$, choosing $`g=f`$ gives common dimension one and choosing $`g(x,y)=(y,0)`$ gives zero. A repair is to ask for the rank of $`v\mapsto(f(v),g(v))`$. The answer is two minus this rank. Chapter 4 carries this test into a category with a real length.

### Two passes through a paper

**Pass one, without the proof.** Record the objects, operations, common choices, conclusion and one excluded case. For a source theorem such as the forest formula, make the graph part of the input. Do not score plausible extrapolations as theorems.

**Pass two, with the proof.** Identify the first place a hypothesis is used. Remove it and try the previous example again. Distinguish a counterexample to a proposed deduction from a disproof of the conclusion. Failure of a proof on a triangle does not decide the triangle case.

### A reproducible assessment

For closed-book practice give the learner only the questions generated by the companion program. Ask for the requested answer plus a short justification. Save the responses before revealing the solutions or the program. Score exact answers separately from proof quality. For source work supply the cited passage, request the exact missing hypothesis, and verify it against the text. The final examination tests transfer. The solutions are public. Use fresh variants for an assessment.

## 1.1 A linear map at each site

Choose a finite set $`S`$ of sites and a vector space $`V_x`$ over a field $`k`$ for each $`x`$. A placed tensor belongs to $`\bigotimes_{x\in S}V_x`$. Multiple legs at one site are grouped into a single space. A missing leg is a copy of $`k`$. A **restriction** applies one linear map at each site. Write $`U\preceq T`$ if such maps send $`T`$ to $`U`$.

### A test that changes when two sites merge

Suppose two separate sites each hold a vector in $`k^d`$. Can maps to scalars implement the bilinear pairing with matrix $`I_d`$? Their joint coefficient matrix would have entries $`a_i b_j`$, hence rank at most one. For $`d>1`$ this is impossible. At one site a single linear map on $`k^d\otimes k^d`$ can send $`e_i\otimes e_j`$ to the Kronecker delta. Moving a leg changes which maps are available.

### The shared label

For a nonempty $`I\subseteq S`$ define
```math
D_I(d)=\sum_{j=1}^d\bigotimes_{x\in I}e_j .
```

Every participating site sees the same label. Independent labels combine by tensor product. Direct sum means a separate block for every summand at **every** site, even when a summand had only a trivial factor there.

**Proposition.** A cut $`S=A\sqcup B`$ flattening $`D_I(d)`$ has rank $`d`$ if both sides meet $`I`$, and rank one otherwise.

**Proof.** In the crossing case the vectors indexed by $`j`$ on each side are distinct basis vectors. The flattening contains an identity block of size $`d`$ and vanishes elsewhere. In the other case the entire sum factors against a fixed nonzero vector. A restriction acts on a flattening by left and right multiplication, so cut rank cannot increase. Ranks multiply for tensor products by the Kronecker product rule.

**What this proves.** Cut ranks bound exact constructions. Their values alone need not supply a functional with the correct rule for a sum of blocks. We will see the discrepancy on three sites.

> **Reading**  [Placed maps, blocks and the contraction test · 135–154](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L135-L154)

### Lean 1.1 / A minor obstructs a pairing

**Definition.** A **separable** coefficient table has the form $`M_{ij}=a_i b_j`$. Each side chooses one scalar for each of its labels. A two-by-two minor compares the products along the two diagonals of a subtable.

**Theorem and proof.** Every two-by-two minor of a separable table vanishes. Indeed, $`a_0b_0a_1b_1`$ and $`a_0b_1a_1b_0`$ are the same four factors in different orders. This gives a quick obstruction without solving for any of them.

**Worked example.** The identity table gives diagonal products $`1`$ and $`0`$. It would implement the equality test on two labels. Separate linear maps to scalars cannot implement it. Joining the sites allows an arbitrary linear functional on the product space, including this test.

```lean
def outer (a b : Bool → Int) (i j : Bool) := a i * b j

theorem outerMinor (a b : Bool → Int) :
    outer a b false false * outer a b true true =
    outer a b false true * outer a b true false := by
  unfold outer
  grind

example : ¬ ∃ a b, ∀ i j,
    outer a b i j = if i = j then 1 else 0 := by
  rintro ⟨a, b, h⟩
  have eq := outerMinor a b
  simp [h] at eq
```

**Reading the proof.** `Bool` supplies two labels. `unfold` exposes the products, then `grind` checks the polynomial identity over integers. In the example `rintro` assumes a factorization. Rewriting its four entries turns the identity into a contradiction. The same paper proof works over any field.

**Try it.** Keep the second diagonal entry equal to one and change the first to zero. Can you construct a factorization now? Try both vectors equal to $`(0,1)`$ and use `cases` on each index.

> **Lean source**  [Seminar.lean · lines 15–27](../lean/Seminar.lean#L15-L27)

## 1.2 Why the plane gives half a perimeter

Let $`h_S(u)=\max_{x\in S}u\cdot x`$ for a finite planar set $`S`$, and put $`u_\theta=(\cos\theta,\sin\theta)`$. Define
```math
W(S)=\frac12\int_0^{2\pi}h_S(u_\theta)\,d\theta .
```
Translating $`S`$ adds $`u_\theta\cdot a`$ inside the integral and so changes nothing.

**Proposition.** $`W`$ equals half the convex hull perimeter, counting a segment twice. For a standard planar Gaussian vector $`G`$ it also equals $`\sqrt{2\pi}\,\mathbb E h_S(G)`$.

**Proof.** Project the boundary of the convex hull onto a line. The projected coordinate goes from its minimum to its maximum and back. For directed edge vectors $`v_j`$ the total variation therefore satisfies
```math
\sum_j |u\cdot v_j|=2(h_S(u)+h_S(-u)).
```
Integrate over the full circle. The left side gives $`4\sum_j\|v_j\|`$ and the right gives $`4\int h_S`$. This proves the perimeter formula, also for a segment traversed both ways. A singleton gives zero.

In polar coordinates $`G=Ru_\Theta`$, the angle is uniform and independent of the radius, whose density is $`r e^{-r^2/2}`$ for $`r>0`$. Integration by parts gives $`\mathbb E R=\sqrt{\pi/2}`$. Hence
```math
\sqrt{2\pi}\,\mathbb E h_S(G)
=\frac{\sqrt{2\pi}\sqrt{\pi/2}}{2\pi}\int_0^{2\pi}h_S(u_\theta)\,d\theta=W(S).
```

**Consequence.** A segment of length one has width one. Three sites forming an equilateral triangle of side one have width $`3/2`$. The two definitions agree for positions on a Euclidean plane. The proof uses a planar boundary and gives no perimeter formula on an arbitrary branching space.

> **Reading**  [Support functions and the planar normalization · 156–172](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L156-L172)  /  [Gaussian equality tests on a Euclidean page · 23224–23259](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L23224-L23259)

### Lean 1.2 / One projection of a triangle

**Definition.** The **variation** of a closed projected walk is the sum of the absolute changes in its coordinate. The span is the largest coordinate minus the smallest. The former remembers the order of visits.

**Theorem and proof.** For three coordinates $`a,b,c`$, the walk $`a,b,c,a`$ has variation twice its span. To see this, name the sorted values $`l\le m\le h`$. Its three edges have lengths $`m-l,h-m,h-l`$ in some order. Their sum is $`2(h-l)`$, including when two vertices coincide.

**Worked example.** Read the picture on the preceding page. The outward changes are $`52`$ and $`83`$, followed by a return of $`135`$. Their sum is $`270`$. Reversing the walk changes the signs of all increments and leaves the variation fixed.

```lean
def span3 (a b c : Int) : Nat :=
  (max (max a b) c - min (min a b) c).natAbs

theorem projectedWalk (a b c : Int) :
    (a-b).natAbs + (b-c).natAbs + (c-a).natAbs =
      2 * span3 a b c := by
  unfold span3
  omega

example : (0-52 : Int).natAbs + (52-135 : Int).natAbs +
    (135-0 : Int).natAbs = 270 := by
  rw [projectedWalk]
  decide
```

**Reading the proof.** `Int.natAbs` returns a nonnegative distance as a natural number. `omega` handles the possible orderings. `rw` then replaces the walk by its double span. This verifies one projected triangle with integral coordinates. The angular integral in the perimeter formula is a separate step.

**Try it.** Use `projectedWalk` at $`(-4,2,2)`$. Predict the answer before evaluating the absolute values. The repeated coordinate contributes one edge of length zero.

> **Lean source**  [Seminar.lean · lines 30–42](../lean/Seminar.lean#L30-L42)

## 1.3 A sum detects a bad substitution

**Input.** For a geometric functional $`H`$, products add, restrictions cannot increase the value and nonzero scalars have value zero. A direct sum on sites of positive width $`W`$ satisfies
```math
H(\bigoplus_i T_i)=W\log\sum_i e^{H(T_i)/W}.
```
For a set of at least two participating sites a shared label is a direct sum of $`d`$ scalar blocks on its participating sites. Thus $`H(D_I(d))=W(I)\log d`$. A singleton uses the limiting maximum rule. A wire is a label at two sites.

Consider collinear sites $`A,B,C`$ at $`0,1,2`$. For a tensor $`T`$ let $`K(T)`$ be the sum of the logarithms of the cut ranks at $`A|BC`$ and $`AB|C`$. Put $`T=D_{AB}(4)`$ and let $`U`$ be a nonzero simple tensor on all three sites. Here $`AB`$ denotes the set containing $`A`$ and $`B`$.

On these two inputs $`K`$ agrees with $`H`$. Their cut ranks are $`(4,1)`$ and $`(1,1)`$. On the direct sum over all sites the cut ranks are $`(5,2)`$ and $`W=2`$. Therefore
```math
K(T\oplus U)=\log 10,\qquad H(T\oplus U)=2\log(2+1)=\log 9 .
```
The extra $`\log(10/9)`$ comes from using separate cuts before combining the blocks. A test that is correct on each generator can fail on a sum.

### Exercises 1

**A.** Place three sites at $`(0,0),(3,0),(0,4)`$. Compare the cost of one shared bit with three independent edge bits, in units of $`\log 2`$.

**B.** Suppose two blocks have positive cut ranks $`(a,b)`$ and $`(c,d)`$ and $`H=K`$ on each. Prove $`K\ge H`$ on their sum in this placement on the line. Characterize equality.

**C.** A proposed explanation of the matrix multiplication exponent divides the cost of the three edge labels by that of one common label. Can any nondegenerate planar triangle make the ratio greater than two?

> **Reading**  [Shared indices and the wire estimate · 175–204](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L175-L204)  /  [Rules for direct sums and restrictions · 174–185](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L174-L185)

### Lean 1.3 / The missing square

**Definition.** Suppose the two blocks have cut ranks $`(a^2,b^2)`$ and $`(c^2,d^2)`$, with nonnegative roots. Define the **gap** before taking logarithms as the product of the two total cut ranks minus $`(ab+cd)^2`$.

**Theorem and proof.** The gap is $`(ad-bc)^2`$. Expand the product and cancel $`a^2b^2`$ and $`c^2d^2`$. The three remaining terms form a square. This proves nonnegativity and identifies equality exactly when $`ad=bc`$.

**Worked example.** Use roots $`(2,1)`$ and $`(1,1)`$. The totals are $`5`$ and $`2`$, while $`ab+cd=3`$. The gap is $`10-9=1`$. The difference in logarithmic values is $`\log(10/9)`$, so taking a logarithm of the gap itself would give the wrong answer.

```lean
def cutGap (a b c d : Int) : Int :=
  (a*a+c*c)*(b*b+d*d) - (a*b+c*d)^2

theorem gapSquare (a b c d : Int) :
    cutGap a b c d = (a*d-b*c)^2 := by
  unfold cutGap
  grind

example : cutGap 2 1 1 1 = 1 := by
  rw [gapSquare]
  decide
```

**Reading the proof.** The code proves the polynomial identity over all integers, including signed inputs. The interpretation as square roots of ranks needs nonnegative inputs. `decide` discharges a closed numerical goal after the theorem has rewritten it. Try proportional rows and predict the result first.

**Try it.** Prove `cutGap 2 3 4 6 = 0` by rewriting once. Which equality between the two rows of roots makes the final square vanish?

> **Lean source**  [Seminar.lean · lines 45–55](../lean/Seminar.lean#L45-L55)

## 2.1 How much rank survives at a prime?

The integer matrices $`\mathrm{diag}(1,2)`$ and $`\mathrm{diag}(1,8)`$ both have rank two over $`\mathbb Q`$ and rank one over $`\mathbb F_2`$. Only their second invariant factors distinguish the depth of the loss. A measurement with a variable scale retains this depth.

For a nonzero integer matrix $`M`$ of rank $`r`$, take its positive Smith factors $`d_1\mid\cdots\mid d_r`$. They are the diagonal entries after invertible integral row and column operations, omitting zeros. Normalize $`|p|_p=p^{-1}`$ and let $`\lambda>0`$. Define
```math
L_p(M)=\log r-\log\sum_{j=1}^r p^{-\lambda v_p(d_j)} .
```
Here $`v_p(d)`$ is the exponent of $`p`$ in $`d`$. Only primes dividing some $`d_j`$ contribute. At $`\lambda=1`$ the two losses above are $`\log(4/3)`$ and $`\log(16/9)`$.

### An observable between two limits

Write $`a_j=v_p(d_j)\log p`$ and let $`\pi_j`$ be proportional to $`e^{-\lambda a_j}`$. Direct differentiation gives
```math
L_p'(\lambda)=\sum_j\pi_j a_j,\qquad
L_p''(\lambda)=-\sum_j\pi_j(a_j-L_p'(\lambda))^2.
```
The loss is nondecreasing and concave. At scale zero the right derivative is the average of the $`a_j`$. At infinite scale only terms with $`a_j=0`$ survive in the exponential sum. If the reduced rank is $`s>0`$, the limiting loss is $`\log(r/s)`$. If $`s=0`$ the loss diverges. Factoring out $`e^{-\lambda\min_j a_j}`$ yields an asymptote of slope $`\min_j a_j`$.

**Why the formula fits tensors.** Place the row and column sites one unit apart. Unimodular maps and their inverses are integral at every finite prime. Thus a monotone local measurement does not change under Smith reduction. The nonzero diagonal is a direct sum of scalar blocks, giving exactly the displayed logarithmic sum.

> **Reading**  [Smith normal form in the comparison system · 257–265](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L257-L265)

### Lean 2.1 / Comparing two depths

**Definition.** For Smith factors $`1,p^k`$ at scale one set $`t=p^k`$. The weights are $`1`$ and $`1/t`$. The **exponentiated loss** is their reciprocal mean $`2t/(t+1)`$. The denominator is positive.

**Theorem and proof.** At fixed $`p>1`$, increasing the depth strictly increases this loss. For $`u=p^i<v=p^j`$ compare $`2u(v+1)`$ and $`2v(u+1)`$. The terms $`2uv`$ agree. The remaining comparison is $`2u<2v`$. Primality is needed for the valuation interpretation only.

**Worked example.** With $`p=2`$ the depths $`1`$ and $`3`$ give fractions $`4/3`$ and $`16/9`$. Cross multiplication gives $`36<48`$. Each reduction still has rank one, so the change cannot be reconstructed from reduced rank alone.

```lean
def odds (p k : Nat) : Nat := p^k

theorem deeper (p i j : Nat) (hp : 1 < p) (h : i < j) :
    2 * odds p i * (odds p j + 1) <
    2 * odds p j * (odds p i + 1) := by
  have lt : odds p i < odds p j := Nat.pow_lt_pow_right hp h
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_one, Nat.mul_one]
  rw [Nat.mul_right_comm 2 (odds p i) (odds p j)]
  omega

example : 2 * odds 2 1 * (odds 2 3 + 1) <
    2 * odds 2 3 * (odds 2 1 + 1) :=
  deeper 2 1 3 (by decide) (by decide)
```

**Reading the proof.** `odds` is the ratio of the two weights. Lean proves the comparison after clearing denominators. `Nat.pow_lt_pow_right` supplies strict growth. The rewrite steps put the common product in the same order on both sides so `omega` can cancel it.

**Try it.** Change $`p`$ to one. Evaluate both sides of the comparison for $`i=1,j=2`$ and explain why replacing $`1<p`$ by $`1\le p`$ breaks strictness.

> **Lean source**  [Seminar.lean · lines 58–70](../lean/Seminar.lean#L58-L70)

## 2.2 The height left after paying for rank

**Theorem.** With the preceding conventions and Frobenius norm $`\|M\|_F^2=\sum_{i,j}|M_{ij}|^2`$,
```math
\sum_p L_p(M)\le\lambda\log\frac{\|M\|_F}{\sqrt r}.
```

**Proof.** The arithmetic mean of the $`r`$ positive terms $`p^{-\lambda v_p(d_j)}`$ dominates their geometric mean. Take negative logarithms and sum to obtain
```math
\sum_p L_p(M)\le\frac{\lambda}{r}\log g,\qquad g=\prod_{j=1}^r d_j .
```
The integer $`g`$ is the positive gcd of all maximal nonzero minors. Indeed the ideal they generate is unchanged by elementary unimodular operations in either direction, and on the Smith diagonal the assertion is immediate.

Let $`\sigma_1,\ldots,\sigma_r`$ be the positive singular values. The matrix of the exterior power $`\bigwedge^r M`$ consists of the maximal minors. Its only positive singular value is the product of the $`\sigma_j`$, by applying the exterior power to a singular value decomposition. Therefore
```math
g^2\le\sum_{I,J}|\det M_{I,J}|^2
=\prod_{j=1}^r \sigma_j^2
\le\left(\frac{\|M\|_F^2}{r}\right)^r .
```
Take logarithms. The left inequality uses just one nonzero minor. The right one uses the arithmetic-geometric mean inequality a second time.

**Sharpness.** For $`M=dI_r`$ with positive integer $`d`$, each local loss is $`\lambda v_p(d)\log p`$ and $`\|M\|_F=d\sqrt r`$. Both sides are $`\lambda\log d`$. In contrast, the rectangular row $`(3,4)`$ has a single Smith factor equal to one and norm five. It loses nothing at any prime and has strict slack at infinity.

**Lesson.** The gcd can be much smaller than the Euclidean volume. Neither of the two mean inequalities accounts for this separate loss.

> **Reading**  [The starting matrix bound · 93–119](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L93-L119)  /  [The finite-scale refinement](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/atg/height.md)

### Lean 2.2 / A floor for squared volume

**Definition.** Collect the absolute values of all maximal minors into a list $`X`$. Its **squared volume** is $`\sum_{x\in X}x^2`$. A single positive entry can certify a lower bound even when most entries vanish.

**Theorem and proof.** If $`x\in X`$, $`x>0`$ and $`g`$ divides $`x`$, then $`g^2\le\sum_{y\in X}y^2`$. A positive multiple has size at least its divisor. On squaring, retain the selected summand and discard the nonnegative remainder.

**Worked example.** For $`X=(0,6,9)`$ choose $`x=6`$ and $`g=3`$. This gives $`9\le36\le117`$. The entry zero would fail as a witness because every positive integer divides it. The argument needs no information about which matrix produced the list.

```lean
def volumeSq (xs : List Nat) := (xs.map (fun x => x*x)).sum

theorem minorFloor (g x : Nat) (xs : List Nat)
    (mem : x ∈ xs) (pos : 0 < x) (dvd : g ∣ x) :
    g*g ≤ volumeSq xs := by
  have le := Nat.le_of_dvd pos dvd
  have bound := Nat.mul_le_mul le le
  unfold volumeSq
  induction xs with
  | nil => simp at mem
  | cons a tail ih =>
    simp only [List.mem_cons] at mem
    rw [List.map_cons, List.sum_cons]
    rcases mem with eq | rest
    · subst a; omega
    · have lower := ih rest
      omega

example : 3*3 ≤ volumeSq [0, 6, 9] :=
  minorFloor 3 6 _ (by decide) (by decide) (by decide)
```

**Reading the proof.** The induction splits membership into the head and the tail. In the tail case `ih rest` applies the induction hypothesis. Lean checks the lower bound for arbitrary lists. Identifying the gcd with the product of Smith factors and the volume with a product of singular values are separate parts of Section 2.2.

**Try it.** Delete the positivity hypothesis and refute the resulting claim with the list $`[0]`$. Choose a divisor whose square is positive and prove the numerical contradiction.

> **Lean source**  [Seminar.lean · lines 73–92](../lean/Seminar.lean#L73-L92)

## 2.3 One law must work for every input

**Input S.** The simultaneous comparison theorem asserts the existence of a geometric functional $`H`$ over the algebraic numbers together with a law at each rational prime $`p`$ on pairs $`(v,P_1)`$. Here $`v`$ extends the $`p`$-adic absolute value and $`P_1`$ is a scale-one local functional. The order of choices is part of the theorem.

For a number field $`K`$, the probability of inducing a given place $`w\mid p`$ is $`[K_w:\mathbb Q_p]/[K:\mathbb Q]`$. For each supported pair set
```math
P_\lambda(T;\mathbf x)=\lambda P_1(T;\mathbf x/\lambda),\qquad
h_\infty(T)=\frac{\sum_{\sigma:K\hookrightarrow\mathbb C}\log\|\sigma T\|_F}{[K:\mathbb Q]} .
```
For every nonzero placed tensor with algebraic integer coefficients in $`K`$, and every $`\lambda>0`$, one has
```math
P_\lambda(T)\le H(T),\qquad
\sum_p\mathbb E_p[H(T)-P_\lambda(T)]\le\lambda h_\infty(T).
```
The first bound holds throughout the support. Local scalar values are $`\lambda\log|c|_v`$. Local monotonicity permits integral maps. The same width rule as in Chapter 1 applies to direct sums. The theorem does not assert that an arbitrary prescription of local laws works.

**Check.** For an integer scalar $`c\ne0`$, the loss is $`\lambda v_p(c)\log p`$. Summing gives $`\lambda\log|c|`$, exactly the archimedean contribution. Scalar equality alone would give no control of correlated tensor blocks.

### Exercises 2

**A.** Compute the total loss for $`\mathrm{diag}(2,6)`$ at scale one and its upper bound from 2.2.

**B.** Characterize equality in the first mean inequality in 2.2 simultaneously for every prime. Does it ensure equality in the theorem?

**C.** Construct two tests with a choice of two measuring rules such that each test admits a rule of loss zero, but no probability distribution on the rules gives both tests expected loss zero.

> **Reading**  [Theorem 1.3 and the order of choices · 189–255](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L189-L255)

### Lean 2.3 / One mixture must serve both tests

**Definition.** Represent a **mixture** of two rules by natural weights $`u,v`$ with $`u+v>0`$. The normalized losses are $`u/(u+v)`$ and $`v/(u+v)`$ on two tests. For zero loss we need only the numerators.

**Theorem and proof.** No mixture succeeds on both tests. Vanishing on the first forces $`u=0`$. Vanishing on the second forces $`v=0`$. These two conditions contradict the positivity of the total weight.

**Worked example.** If the test is revealed first, choose $`(0,1)`$ for the first test and $`(1,0)`$ for the second. Each succeeds on its assigned test. Equal weights give loss $`1/2`$ on both. This shows exactly what fails when a separate witness for each test is used as a single witness.

```lean
def loss (u v : Nat) (test : Bool) := if test then v else u

theorem noCommonMix (u v : Nat) (pos : 0 < u+v) :
    ¬ ∀ t, loss u v t = 0 := by
  intro h
  have a : u = 0 := h false
  have b : v = 0 := h true
  omega

example : ∀ t, ∃ u v, 0 < u+v ∧ loss u v t = 0 := by
  intro t
  cases t
  · exact ⟨0, 1, by decide, rfl⟩
  · exact ⟨1, 0, by decide, rfl⟩
```

**Reading the proof.** Compare the quantifiers in the theorem and example. In the theorem `u` and `v` are fixed before `t` varies. In the example `cases t` comes before choosing either weight. The obstruction models the order of choices in Input S. It makes no claim about existence of the adelic laws.

**Try it.** Replace the two tests by identical tests, both returning $`u`$. Exhibit weights that work simultaneously. Identify the line of `noCommonMix` that can no longer be justified.

> **Lean source**  [Seminar.lean · lines 95–108](../lean/Seminar.lean#L95-L108)

## 3.1 Isolating one place by subtraction

Here is an inverse problem suggested by Input S. Suppose the full collection of values of the function
```math
\mathcal L(T)=\sum_q\mathbb E_q[H(T)-P_1(T)]
```
is given on nonzero integral placed tensors. What can we recover about the joint law of measurements at a chosen prime $`p`$? One measured number would be far less information.

Fix a common placement of width $`W>0`$. For blocks $`T_1,\ldots,T_m`$ and integers $`a_i\ge0`$ let
```math
D_b=p^b\oplus\bigoplus_{i=1}^m p^{a_i}T_i,\qquad b\in\{0,1\}.
```
Give the scalar block trivial legs so that all block labels occur at every site. Set $`c=p^{-1/W}`$ and $`Y_i=\exp(P_1(T_i)/W)`$ at the same local draw.

**Proposition.** The observable difference of global losses is
```math
\mathcal L(D_1)-\mathcal L(D_0)
=W\mathbb E_p\log\frac{1+\sum_i c^{a_i}Y_i}{c+\sum_i c^{a_i}Y_i}.
```
**Proof.** The geometric measurements coincide because nonzero scalars have geometric value zero. At any $`q\ne p`$ the scalar $`p`$ is a unit, so the local direct sums also agree. At $`p`$ the first exponential weight moves from one to $`c`$. Subtracting the two local losses gives the formula. The sums converge by Input S, and no differentiation through the prime sum was required.

**Sanity check.** If $`p=2`$, $`W=1`$, the single block is one and $`a_1=0`$, the difference is $`\log(4/3)`$. This recovers the first matrix example in 2.1. As the other weights go to zero the difference tends to $`\log p`$. The scalar block makes the common scale observable.

> **Reading**  [Simultaneity across inputs and scales · 215–255](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L215-L255)  /  [The inverse problem](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/atg/recovery.md)

### Lean 3.1 / A single changed contribution

**Definition.** A **local contribution** assigns a value to each place. A finite total adds these values over a list. To measure one place, design a second experiment that leaves every other contribution unchanged.

**Theorem and proof.** Suppose the two lists begin with contributions $`f(p),g(p)`$ and the remaining places have equal contributions in both experiments. Then the difference of the totals is $`f(p)-g(p)`$. The tails cancel term by term. They need not be zero.

**Worked example.** At the places $`2,3,5`$, take values $`(4,7,7)`$ and $`(7,7,7)`$. The totals are $`18`$ and $`21`$. Their difference $`-3`$ is exactly the change at two. If the value at three changes as well, this difference generally mixes both changes.

```lean
def totalAt (w : Nat → Int) (places : List Nat) :=
  (places.map w).sum

theorem isolate (f g : Nat → Int) (p : Nat) (ps : List Nat)
    (same : ∀ q ∈ ps, f q = g q) :
    totalAt f (p :: ps) - totalAt g (p :: ps) = f p - g p := by
  have maps : ps.map f = ps.map g := List.map_congr_left same
  unfold totalAt
  simp only [List.map_cons, List.sum_cons, maps]
  omega

example : totalAt (fun p => if p = 2 then 4 else 7) [2,3,5] -
    totalAt (fun _ => 7) [2,3,5] = -3 := by decide
```

**Reading the proof.** `List.map_congr_left` uses agreement only on entries that actually occur. Rewriting the list before summing lets `omega` remove the shared tail. This proof concerns finite signed totals. The convergence and local agreement needed for global losses are justified separately in Section 3.1.

**Try it.** Change the value at three on the first side from seven to eight. Prove the new difference by `decide`. Then say which particular instance of `same` fails.

> **Lean source**  [Seminar.lean · lines 111–123](../lean/Seminar.lean#L111-L123)

## 3.2 Recovering a joint distribution

**Conditional theorem.** Under Input S the global loss function determines the joint distribution of every fixed finite list of local values at each prime.

**Proof.** For the variables in 3.1 one has $`0<Y_i\le M_i`$ with $`M_i`$ the number of array entries. To see the upper bound, take one scalar block per nonzero entry. Integral coordinate maps send the block labels to the corresponding basis vectors. Each scalar value is nonpositive, so the initial value is at most $`W\log M_i`$.

Divide the previous difference by $`W`$ and replace $`c^{a_i}`$ by $`z_i`$. Writing $`Z=\sum_i z_iY_i`$, the resulting function is
```math
f(z)=-\log c+\sum_{k\ge1}\frac{(-1)^{k+1}}{k}(1-c^{-k})\mathbb E_p Z^k .
```
Both logarithm series converge uniformly on smaller boxes inside $`\sum_i M_i|z_i|<c`$. For a multi-index $`\alpha`$ of degree $`k\ge1`$ the coefficient of $`z^\alpha`$ is
```math
\frac{(-1)^{k+1}}{k}(1-c^{-k})\frac{k!}{\prod_i\alpha_i!}\,\mathbb E_p Y^\alpha .
```
Every multiplier is nonzero. To see why the samples determine these coefficients, fix the last $`m-1`$ variables at sufficiently small grid values. The one-variable identity theorem extends equality of two candidate functions to the first interval. Repeat with each variable in turn. A sequence only on the diagonal would fail here.

Consequently all moments agree, including mass one. Polynomials are dense in continuous functions on the compact box $`\prod_i[0,M_i]`$. Equality of integrals of continuous functions identifies the probability law. Apply $`W\log`$ coordinatewise, since no coordinate is zero almost surely.

**Boundary.** This is uniqueness with exact data. It provides no stable numerical differentiation procedure. Errors at a grid point may be large compared with the tiny mixed term we seek.

> **Reading**  [Array entry bounds · 299–313](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L299-L313)

### Lean 3.2 / Which coupling was measured?

**Definition.** A **coupling** is a joint distribution with prescribed marginals. Consider two equally likely outcomes. In one coupling they are $`(a,c),(b,d)`$, in the other $`(a,d),(b,c)`$. Each coordinate separately has the same law in the two experiments.

**Theorem and proof.** Twice the change in $`\mathbb E[UV]`$ is $`(a-b)(c-d)`$. Subtract the two sums of products and factor first by the second-coordinate difference. A single-coordinate probe misses this change because it does not see the pairing.

**Worked example.** Use $`a=c=1`$ and $`b=d=3`$. The sums of products are $`10`$ and $`6`$, so the mixed moments differ by $`2`$. With the scale constant of Section 3.2 set to $`1/5`$, the coefficient of the mixed monomial changes by $`(25-1)\cdot2=48`$.

```lean
def paired (a b c d : Int) := a*c + b*d

theorem swapMoment (a b c d : Int) :
    paired a b c d - paired a b d c = (a-b)*(c-d) := by
  unfold paired
  grind

example : paired 1 3 1 3 - paired 1 3 3 1 = 4 := by
  rw [swapMoment]
  decide
```

**Reading the proof.** `paired` stores twice the expectation to avoid division. `swapMoment` checks the factorization and the example checks its value $`4`$. To recover the change in the Taylor coefficient one must still divide by two and multiply by the series multiplier. The general uniqueness theorem requires more than this identity.

**Try it.** Set $`c=d`$ and prove that swapping partners preserves the moment for arbitrary $`a,b`$. Can this particular experiment still distinguish the couplings?

> **Lean source**  [Seminar.lean · lines 126–135](../lean/Seminar.lean#L126-L135)

## 3.3 Information in the curvature

Fix bounded real random log values $`X_i`$. Allow continuously variable offsets $`t_i`$ in a mathematical model and put
```math
F(t)=W\,\mathbb E\log\sum_i e^{(t_i+X_i)/W},
\qquad s_i=\frac{e^{(t_i+X_i)/W}}{\sum_j e^{(t_j+X_j)/W}} .
```
Write $`C(s)=\mathrm{diag}(s)-ss^\top`$ and $`\bar s=\mathbb E s`$. Differentiating gives $`\partial_j s_i=s_i(\delta_{ij}-s_j)/W`$. The derivatives are bounded, so
```math
\nabla F=\bar s,\qquad W\nabla^2 F=\mathbb E C(s),\qquad
C(\bar s)-W\nabla^2 F=\mathrm{Cov}(s).
```

**Interpretation.** First draw the environment $`X`$, then draw a category with probabilities $`s`$. The covariance of its one-hot vector splits into expected conditional covariance and covariance of the probabilities. For the conditional categorical distribution with logits $`\theta_i=(t_i+X_i)/W`$, the score for outcome $`i`$ is $`e_i-s`$. Hence $`C(s)`$ is its Fisher information in logit coordinates. The multiplier $`W`$ converts the Hessian in offset coordinates. A common shift of all offsets adds a linear term to $`F`$ and gives a null direction of the Hessian.

**A warning on scope.** An analytic offset model is useful for differentiation. The actual probes in 3.1 have discrete offsets. Also, Input S supplies probability laws. A positive normalized functional on a different collection of tests requires its own justification before treating it as the same probability model.

### Exercises 3

**A.** Two laws give $`(Y_1,Y_2)`$ equally likely values $`(1,1),(2,2)`$ and $`(1,2),(2,1)`$ respectively. Find their mixed coefficients in 3.2 for $`c=1/2`$.

**B.** Give two different probability laws with the same full diagonal probe $`f(z,z)`$. Explain the lost information.

**C.** Recover $`H(T)`$ from the local laws. Bound the error of averaging over any $`N`$ distinct primes using only $`\mathcal L(T)`$.

> **Reading**  [Derivation and examples](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/atg/recovery.md)

### Lean 3.3 / The variance left after averaging

**Definition.** For a binary experiment with success probability $`p`$, the **Bernoulli variance** is $`p(1-p)`$. If $`p=x/n`$ with $`n>0`$, clearing $`n^2`$ gives $`B(n,x)=x(n-x)`$.

**Theorem and proof.** Mix two environments with equal weights and probabilities $`a/n,b/n`$. The variance at the mean probability exceeds the mean conditional variance by $`(a-b)^2/(4n^2)`$. Multiplication by $`4n^2`$ gives the identity below. For example, $`4n^2`$ times the first variance is $`B(2n,a+b)`$.

**Worked example.** Take probabilities $`1/5,4/5`$. The pooled variance is $`1/4`$ and each conditional variance is $`4/25`$. The gap is $`9/100`$. Its numerator $`9`$ records the difference between the two environments even though their average probability is $`1/2`$.

```lean
def bern (n x : Int) := x*(n-x)

theorem varianceGap (n a b : Int) :
    bern (2*n) (a+b) - 2*(bern n a + bern n b) =
    (a-b)^2 := by
  unfold bern
  grind

example : bern (2*5) (1+4) - 2*(bern 5 1 + bern 5 4) = 9 := by
  rw [varianceGap 5 1 4]
  decide
```

**Reading the proof.** Lean proves an integer polynomial identity. Its variance interpretation requires $`0\le a,b\le n`$ and $`n>0`$. In Section 3.3 this calculation is the first diagonal coordinate of a covariance matrix. Differentiating the offset model is a separate analytic operation.

**Try it.** Prove that replacing $`a,b`$ by $`a+t,b+t`$ preserves the cleared gap. Rewrite both sides with `varianceGap` before simplifying the difference.

> **Lean source**  [Seminar.lean · lines 138–148](../lean/Seminar.lean#L138-L148)

## 4.1 When two ranks are not enough

Let $`V=k^2`$ and let $`f,g:k\to V`$ send $`1`$ to nonzero vectors $`u,v`$. Their ranks are always one. Yet the map $`(a,b)\mapsto au+bv`$ has rank one or two. If you reduce $`f`$ and $`g`$ to standard form independently, you discard their relative position. A common change of basis in $`V`$ preserves it.

### The list becomes an index

Write a list of maps $`f_i:U\to V`$ as the tensor $`\sum_i e_i\otimes f_i`$ in $`k^m\otimes U^*\otimes V`$. A simultaneous change of source and target acts on the last two legs. Flattening against $`V`$ records the span of all images. For $`u=v`$ it has rank one and for independent $`u,v`$ it has rank two. Thus one extra index can preserve information about joint use of coordinates.

**Input C1.** The synthetic construction works in a rational linear abelian category with a real-valued length $`\ell`$. The features used here are additivity on short exact sequences, positivity on nonzero objects and multiplicativity on tensor products. Exactness of tensoring is part of the input. Length behaves like dimension but need not be an integer.

For subobjects $`U,V`$ in a common object, addition from $`U\oplus V`$ onto $`U+V`$ has kernel a copy of $`U\cap V`$, embedded with opposite signs. Hence
```math
\ell(U+V)=\ell(U)+\ell(V)-\ell(U\cap V).
```
This explains why simultaneous control of intersections matters.

**From matrices to arrows.** An arrow $`g`$ is a morphism of the category. The source extends a tensor functional to arrays of parallel arrows, normalized on an unindexed arrow by $`\log\ell(\mathrm{im}\,g)`$ with $`\log0=-\infty`$. The Gaussian rule of 1.2 handles equality labels on a Euclidean plane. Extending to whole diagrams of arithmetic sections is a separate existence theorem. The two-line example motivates its hypotheses.

> **Reading**  [Length and a common realization · 936–965](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L936-L965)  /  [From scalar arrays to arrows · 23146–23223](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L23146-L23223)  /  [Simultaneous restriction theorem · 25772–25785](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L25772-L25785)

### Lean 4.1 / Recovering the common kernel

**Definition.** The **joint map** of $`f,g`$ sends $`x`$ to $`(f(x),g(x))`$. A zero fiber is the set of inputs mapped to zero. For linear maps the zero fiber is the kernel.

**Theorem and proof.** An input is in the zero fiber of the joint map exactly when it is in both zero fibers. Equality of ordered pairs is equivalent to equality in each coordinate. This part of the argument needs no assumption of linearity.

**Worked example.** On integer pairs take $`f(x,y)=x`$ and $`g(x,y)=y`$. Their joint map returns the input pair, so only $`(0,0)`$ maps to zero. Replacing $`g`$ by $`f`$ makes every $`(0,y)`$ a solution. Each individual map still has the same range.

```lean
def joint {X : Type} (f g : X → Int) (x : X) := (f x, g x)

theorem jointZero {X : Type} (f g : X → Int) (x : X) :
    joint f g x = (0,0) ↔ f x = 0 ∧ g x = 0 := by
  simp [joint]

example : ∀ x : Int × Int,
    joint Prod.fst Prod.snd x = (0,0) → x = (0,0) := by
  intro x h
  exact h
```

**Reading the proof.** `X` is an arbitrary type and the two output coordinates are integers. `simp` uses the rule for equality of pairs. In the example a pair of projections reduces to the original pair, so `exact h` works directly. To infer dimensions one needs the additional vector-space structure used in the lesson.

**Try it.** Replace `Prod.snd` by `Prod.fst`. Give a concrete nonzero pair killed by the new joint map. Prove both facts in a conjunction.

> **Lean source**  [Seminar.lean · lines 151–160](../lean/Seminar.lean#L151-L160)

## 4.2 Vanishing in two directions

A pole bound records how much growth a section is allowed. In the synthetic construction the object $`\Gamma(B)`$ of allowed sections increases with $`B`$. Under the common realization of C1,
```math
\ell\Gamma(B)=\max(w(B),0),\qquad
\Gamma(B)\cap\Gamma(B')=\Gamma(B\wedge B').
```
Here $`w`$ is the pole width and the meet takes pointwise minima. Lowering a pole gives a smaller subobject. The quotient describes what was removed, analogous to a finite list of Taylor coefficients, or a **jet**.

### Why a sum occurs inside the kernel

**Lemma.** For subspaces $`U'\subseteq U`$ and $`V'\subseteq V`$, the kernel of $`U\otimes V\to(U/U')\otimes(V/V')`$ is
```math
U'\otimes V+U\otimes V'.
```
**Proof.** Choose complements in each space. Of the four tensor blocks only the product of the complements survives, and it maps isomorphically onto the target. Equivalently take the two quotients successively. This second proof uses exactness and also works when complements are unavailable.

**Model.** To vanish to order two at the origin, a polynomial in $`x,y`$ must have no terms $`1,x,y`$. The term $`xy`$ is allowed. Testing the quotients by $`(x^2,y)`$ and $`(x,y^2)`$ and intersecting their kernels imposes exactly the required condition. Requiring both $`x`$ and $`y`$ to divide every term would even exclude $`x^2+y^2`$.

**Input C1.** A seam is a thickness depending on the relative time $`t`$ and a finite group label. For an effective seam of thickness $`p(t,g)`$ impose the quotient test for depths $`s,r>0`$ with $`s+e^{-t}r<p(t,g)`$ uniformly on the cells tested. Intersect the kernels over tests and refinements. The factor $`e^{-t}`$ converts depth units. Ordinary polynomial degrees only illustrate the rule.

> **Reading**  [Joint kernel on two axes · 695–734](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L695-L734)

### Lean 4.2 / All rectangular jet tests

**Definition.** A **rectangular test** with corner $`(i,j)`$ reads coefficients of monomials $`x^a y^b`$ satisfying $`a\le i`$ and $`b\le j`$. For order $`n`$, take all corners satisfying $`i+j+1=n`$.

**Theorem and proof.** A monomial is read by at least one test exactly when $`a+b<n`$. For the forward construction choose $`i=a`$ and $`j=n-a-1`$. The strict inequality makes $`j`$ large enough. Conversely a covering corner bounds the total degree by $`n-1`$. For $`n=0`$ there are no corners and both conditions are false.

**Worked example.** Order two uses corners $`(0,1)`$ and $`(1,0)`$. Their union reads $`1,x,y`$. The monomial $`xy`$ survives because its degree is two. Omitting either corner misses a linear term. For order three the new middle corner detects $`xy`$.

```lean
def visible (i j a b : Nat) := a ≤ i ∧ b ≤ j

theorem jetCover (n a b : Nat) :
    a+b < n ↔ ∃ i j, i+j+1 = n ∧ visible i j a b := by
  unfold visible
  constructor
  · intro h
    exact ⟨a, n-a-1, by omega, by omega⟩
  · rintro ⟨i, j, sum, ha, hb⟩
    omega

example : ¬ ∃ i j, i+j+1 = 2 ∧ visible i j 1 1 := by
  rw [← jetCover]
  decide
```

**Reading the proof.** The witness in `jetCover` is explicit. `omega` checks that natural-number subtraction is safe under the strict bound. In the example the reverse rewrite converts a negated existence statement into a small arithmetic test. The theorem covers polynomial monomials of every order.

**Try it.** Take $`n=3`$ and $`a=b=1`$. Show with `omega` that every witnessing corner must be $`(1,1)`$. What does this imply about dropping the middle rectangle?

> **Lean source**  [Seminar.lean · lines 163–176](../lean/Seminar.lean#L163-L176)

## 4.3 Euler characteristics and obstructions

A bounded cochain complex has maps $`d^j:C^j\to C^{j+1}`$ satisfying $`d^{j+1}d^j=0`$. Write $`Z^j=\ker d^j`$, $`B^j=\mathrm{im}\,d^{j-1}`$ and $`H^j=Z^j/B^j`$. The Euler characteristic $`\chi`$ is the alternating sum of lengths in the complex.

**Proposition.** For a bounded complex of finite-length objects,
```math
\sum_j(-1)^j\ell(C^j)=\sum_j(-1)^j\ell(H^j).
```
**Proof.** Additivity gives $`\ell(C^j)=\ell(Z^j)+\ell(B^{j+1})`$ and $`\ell(Z^j)=\ell(H^j)+\ell(B^j)`$. In the alternating sum each boundary length appears twice with opposite signs.

**Model.** A map $`V\to J`$ sends a candidate section to its prescribed jets. Its kernel gives sections with zero jets. Its cokernel measures failure to realize all requested jet data. For the complex in degrees zero and one, $`\chi=\dim V-\dim J`$. If only $`H^1`$ survives, then $`\dim H^1=-\chi`$. Without the vanishing, $`\chi`$ alone cannot recover either dimension.

**Input C1.** The divisor complexes have finite models on finite diagrams and degrees of cohomology from zero to the number of axes. Their two-axis vanishing range is the extra hypothesis that turns an Euler characteristic into a nonnegative length.

### Exercises 4

**A.** For $`\dim U=4,\dim V=5,\dim U'=2,\dim V'=3`$, find the kernel dimension in 4.2 by two methods.

**B.** Describe all pairs of cohomology dimensions of $`k^3\to k^4`$ in degrees zero and one. How much does $`\chi`$ distinguish?

**C.** Replace order two by order three in the polynomial example. Find three rectangular quotient tests, prove sufficiency, and show that none of your three can be dropped.

> **Reading**  [Finite models and cohomology degrees · 819–857](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L819-L857)

### Lean 4.3 / Cancelling every boundary

**Definition.** Write $`h_i`$ for a cohomology length and $`b_i`$ for the incoming boundary length. Additivity gives the term length $`h_i+b_i+b_{i+1}`$. Store one pair $`(h_i,b_{i+1})`$ per degree and append the final boundary as a term with zero cohomology.

**Theorem and proof.** The alternating sum of term lengths equals $`b_0`$ plus the alternating sum of the $`h_i`$. Subtracting the tail cancels the outgoing boundary against the tail's incoming boundary. With $`b_0=0`$ this is the numerical Euler identity for every finite list.

**Worked example.** With initial boundary zero and pairs $`(1,2),(2,0)`$ the terms are $`3,4,0`$. Their alternating sum $`-1`$ equals $`1-2`$. The boundary of length two disappears from the result.

```lean
def alt : List Int → Int
  | [] => 0
  | x :: xs => x - alt xs

def terms : Int → List (Int × Int) → List Int
  | b, [] => [b]
  | b, (h,c) :: xs => (h+b+c) :: terms c xs

theorem euler (b : Int) (xs : List (Int × Int)) :
    alt (terms b xs) = b + alt (xs.map Prod.fst) := by
  induction xs generalizing b with
  | nil => simp [terms, alt]
  | cons x xs ih =>
    rcases x with ⟨h,c⟩
    simp only [terms, alt, List.map_cons, ih]
    omega

example : alt (terms 0 [(1,2),(2,0)]) = -1 := by
  rw [euler]
  decide
```

**Reading the proof.** The induction must allow the incoming boundary to change. This is why `generalizing b` matters. The code proves the cancellation given the length decomposition. It does not construct the exact sequences that provide those lengths.

**Try it.** Replace the boundary length two by an arbitrary integer $`t`$. Prove the same alternating sum using `euler` before reducing the two cohomology terms.

> **Lean source**  [Seminar.lean · lines 179–198](../lean/Seminar.lean#L179-L198)

## 5.1 From a seam to an energy

For a first reading take the finite group to be trivial and take a smooth compactly supported real function $`p(t)`$. A signed seam **added** to pole widths $`a,b`$ contributes masses $`\int p(t)\,dt`$ and $`\int e^t p(t)\,dt`$. To impose an effective vanishing condition **subtract** the nonnegative seam instead. Define
```math
P(s)=\int_{\mathbb R}e^{st}p(t)\,dt,\qquad
w_1=a-P(0),\quad w_2=b-P(1)
```
for this latter convention. The unequal shifts come from the same conversion of depth that appears in 4.2.

**Input C1.** In the two-axis zeta case the synthetic Riemann–Roch formula asserts
```math
\chi(D)=w_1w_2-\mathcal E(p),\qquad
\mathcal E(p)=\tfrac12\sum_\rho |P(\rho)|^2,
```
with nontrivial zeros counted with multiplicity. More generally the energy sums squared Hilbert–Schmidt norms of matrix transforms over the relevant Artin zeros. We use convergence and the critical-line assertion from the manuscripts as inputs.

If $`w_1w_2\le0`$, C1 says only $`H^1`$ can survive. With $`a=P(0)`$ this yields
```math
\ell H^1(D)=-\chi(D)=\mathcal E(p).
```
The negative sign comes from cohomological degree one. For positive product, the sign of $`\chi`$ alone does not license this inference.

### Why interpolate at the zeros?

**Input I.** The interpolation paper supplies nonnegative replacements on prescribed half-lines matching transform data, including derivatives up to multiplicity minus one. C1 uses the result to enlarge a signed condition to one with zero energy and recover the desired sections by intersections under appropriate bounds. Zero energy does not force the masses to vanish. A seam can still change both widths.

> **Reading**  [Masses and signs · 670–699](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L670-L699)  /  [Energy and null enlargements · 744–777](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L744-L777)  /  [Interpolation on a half-line · 216–228](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L216-L228)

### Lean 5.1 / Reading energy in degree one

**Definition.** For a complex in degrees zero through two define its **Euler characteristic** by $`\chi=a-b+c`$ with $`a,b,c`$ the three cohomology lengths. Let $`w,v`$ be adjusted widths and $`e`$ the seam energy.

**Theorem and proof.** Assume $`\chi=wv-e`$ and assume the end groups vanish when $`wv\le0`$. Then resetting $`w`$ to zero makes $`b=e`$. Indeed the reset gives both the equation $`\chi=-e`$ and the vanishing $`a=c=0`$. Only together do these imply $`-b=-e`$.

**Worked example.** Set $`w=0,v=9,e=7`$. With vanishing, the only possible middle length is seven. Without that hypothesis the triple $`(1,8,0)`$ has the same Euler characteristic $`-7`$. A single alternating sum cannot recover the three lengths.

```lean
def chi (a b c : Int) := a-b+c

theorem readEnergy (a b c w v e : Int)
    (rr : chi a b c = w*v-e)
    (vanish : w*v ≤ 0 → a = 0 ∧ c = 0)
    (reset : w = 0) : b = e := by
  subst w
  have ends := vanish (by simp)
  simp only [chi, Int.zero_mul] at rr
  omega

example (b : Int) (h : chi 0 b 0 = 0*9-7) : b = 7 :=
  readEnergy 0 b 0 0 9 7 h (fun _ => ⟨rfl, rfl⟩) rfl
```

**Reading the proof.** Lean checks the implication for integer data. The terms `rr` and `vanish` are hypotheses. `subst` uses the reset in both. The real-valued length theory, Riemann–Roch formula and vanishing range come from Input C1.

**Try it.** Keep $`w=0`$ and drop the vanishing assumption. Check directly that lengths $`(1,8,0)`$ satisfy the equation for energy seven and have middle length different from seven.

> **Lean source**  [Seminar.lean · lines 201–213](../lean/Seminar.lean#L201-L213)

## 5.2 Recovering a frequency by translation

For the compact test in 5.1 put $`p_u(t)=p(t)+e^{-u/2}p(t-u)`$. At each $`u`$ reset the first pole width so that $`w_1=0`$. On a zero $`\rho=1/2+i\gamma`$ a change of variables gives
```math
P_u(\rho)=(1+e^{iu\gamma})P(\rho).
```
Thus the length is $`L(u)=\sum_\rho a_\rho(1+\cos(u\gamma))`$ with $`a_\rho=|P(\rho)|^2`$. The real part $`1/2`$ was needed to make the translation multiplier have modulus one.

**Proposition.** Assume $`\sum_\rho a_\rho<\infty`$. For each $`\omega>0`$,
```math
\lim_{T\to\infty}\frac1T\int_{-T}^T L(u)\cos(\omega u)\,du
=\sum_{|\gamma|=\omega}a_\rho .
```

**Proof.** The average of the constant term times $`\cos(\omega u)`$ tends to zero. For a single cosine use twice the product identity. The integral divided by $`T`$ becomes
```math
\mathrm{sinc}(T(\gamma-\omega))+\mathrm{sinc}(T(\gamma+\omega)),
\qquad \mathrm{sinc}(x)=\frac{\sin x}{x},
```
with value one for each zero argument. Since $`\omega>0`$, at most one of the two arguments vanishes. All summands are bounded by a fixed multiple of $`a_\rho`$, so dominated convergence finishes the proof.

**Limit of the test.** This isolates total visible weight at the two signs of a frequency. It misses zeros where the transform vanishes and cannot assign coincident frequencies to separate representations. With a finite Galois group the source also translates the group label. Orthogonality of irreducible characters separates these contributions. That further recovery is an input, and one scalar test alone need not determine all multiplicities.

> **Reading**  [Translation and character orthogonality · 487–526](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L487-L526)

### Lean 5.2 / A discrete frequency filter

**Definition.** A **frequency filter** is a linear combination of measurements designed to retain a chosen oscillation. Consider $`L(t)=d+a\cos t+b\cos(2t)`$ at $`0,\pi/2,\pi,3\pi/2`$. These four values define the tuple below.

**Theorem and proof.** The first value minus the third is $`2a`$. A shift by $`\pi`$ reverses the sign of the first cosine and preserves the constant and second cosine. Subtraction cancels precisely the terms that are unchanged.

**Worked example.** For $`(d,a,b)=(8,3,5)`$ the samples are $`(16,3,10,3)`$. Their first-minus-third difference is six, so $`a=3`$. An added $`c\cos(3t)`$ would give $`2(a+c)`$ instead. All four samples of the first and third cosines agree.

```lean
def samples (d a b : Int) :=
  (d+a+b, d-b, d-a+b, d-b)

def filterOne (s : Int × Int × Int × Int) := s.1 - s.2.2.1

theorem recoverOne (d a b : Int) :
    filterOne (samples d a b) = 2*a := by
  simp only [filterOne, samples]
  omega

example : filterOne (samples 8 3 5) = 6 :=
  recoverOne 8 3 5
```

**Reading the proof.** Tuples associate to the right in Lean. `s.2.2.1` selects the third entry. The formal proof starts with the sampled values and checks the filter for integer amplitudes. The continuous frequency limit in Section 5.2 additionally requires integrability and the limiting argument.

**Try it.** Find a filter for $`b`$ using all four entries. Subtract the second and fourth samples from the sum of the first and third. Which multiple of $`b`$ remains?

> **Lean source**  [Seminar.lean · lines 216–227](../lean/Seminar.lean#L216-L227)

## 5.3 A forest is a mathematical hypothesis

For a divisor on several axes let $`w_i`$ be adjusted widths and $`E_{ij}`$ nonnegative seam energies. Join $`i`$ to $`j`$ if $`E_{ij}>0`$. Define a real symmetric matrix by $`M_{ii}=w_i`$ and $`M_{ij}=\sqrt{E_{ij}}`$ off the diagonal.

**Input C1.** If the graph is a forest, $`\chi(D)=\det M`$. A null seam may affect adjusted widths even when it creates no edge.

**Proposition.** In a forest
```math
\det M=\sum_{F}(-1)^{|F|}\prod_{ij\in F} E_{ij}
                      \prod_{i\ \mathrm{unmatched}}w_i ,
```
where $`F`$ ranges over matchings, including the empty matching.

**Proof.** A nonzero determinant term uses only edges and fixed points. A permutation cycle of length at least three would create an undirected cycle. The surviving permutations are disjoint transpositions with fixed points. Each transposition contributes $`-M_{ij}M_{ji}=-E_{ij}`$.

For the path $`1,2,3`$ the answer is $`w_1w_2w_3-E_{12}w_3-E_{23}w_1`$. There is no product of both edge energies because the edges meet. On a triangle the matrix determinant adds $`2\sqrt{E_{12}E_{23}E_{13}}`$ to the matching sum. The source does not identify this number with the correction to $`\chi`$. Computing a determinant and proving it computes a cohomological invariant are distinct tasks.

### Exercises 5

**A.** For widths $`(2,3,5)`$ and path energies $`(4,1)`$ evaluate $`\chi`$. Can one read off $`\ell H^1`$?

**B.** Remove a leaf $`v`$ with neighbor $`u`$. Derive a recursion involving the forests obtained by removing $`v`$ and by removing both vertices.

**C.** A finite model has $`L(u)=3(1+\cos 2u)+5(1+\cos 7u)`$. Evaluate the average in 5.2 for $`\omega=2`$ and $`T=\pi`$. Give a pair of distinct frequencies that become indistinguishable if only integer shifts are observed.

> **Reading**  [Forest hypothesis and the triangle boundary · 785–866](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L785-L866)

### Lean 5.3 / Closing the triangle

**Definition.** For a symmetric matrix with diagonal $`x,y,z`$ put $`a=M_{12}, b=M_{23}, c=M_{13}`$. The **matching sum** contains the identity permutation and the three possible transpositions. A transposition contributes the negative square of an edge weight times the unused diagonal entry.

**Theorem and proof.** The determinant equals the matching sum plus $`2abc`$. Indeed the two remaining permutations traverse the triangle in opposite directions. Both three-cycles have positive sign. Setting any edge weight to zero kills both terms.

**Worked example.** With all diagonal entries four and all edges one, the matching sum is $`64-12=52`$. The two cycles raise the determinant to $`54`$. Setting $`c=0`$ leaves the path with determinant $`56`$. This last matrix comes under the forest formula when the other hypotheses hold.

```lean
def det3 (x y z a b c : Int) :=
  x*(y*z-b*b) - a*(a*z-b*c) + c*(a*b-y*c)

def matching (x y z a b c : Int) :=
  x*y*z - a*a*z - b*b*x - c*c*y

theorem cycleTerm (x y z a b c : Int) :
    det3 x y z a b c - matching x y z a b c =
    2*a*b*c := by
  unfold det3 matching
  grind

example : det3 4 4 4 1 1 1 = 54 ∧
    matching 4 4 4 1 1 1 = 52 := by decide
```

**Reading the proof.** `det3` expands along the first row. The polynomial identity works even for negative weights, where the correction can be negative. The computation supplies no formula for the Euler characteristic of a cycle. That is precisely where an unjustified application of the forest theorem would enter.

**Try it.** Specialize `cycleTerm` to $`c=0`$ and derive equality of the two expressions for every $`x,y,z,a,b`$. Would setting either of the other edges to zero work too?

> **Lean source**  [Seminar.lean · lines 230–243](../lean/Seminar.lean#L230-L243)

## 6.1 The shape of a comparison

Let $`k`$ be a number field, $`S`$ a suitable finite set of places and $`M`$ a finite Galois module. A global class has local restrictions. The localization diagram retains a map from global cochains to a sum of local cochains. Retaining the maps matters because global constraints are often expressed as kernels.

**Model.** The linear maps $`k^2\to k^2`$ given by $`\mathrm{diag}(1,0)`$ and $`I_2`$ have the same source and target, but their kernels have dimensions one and zero. Forgetting a map can erase the desired invariant even when both endpoint objects are known exactly.

### Two statements with different hypotheses

**Input C2.** In the compact comparison of the Galois manuscript, let $`a`$ denote the number of active axes. The comparison from the section realization of compactly supported cohomology to the constructed compact object is an isomorphism in degrees $`0\le j<a`$. In degree $`a`$ it is injective and, for nonzero coefficients in the theorem, fails to be onto.

With auxiliary finite coefficients the paper also recovers the global-to-local diagram up to derived isomorphism. In the two-axis construction this uses an auxiliary cyclotomic layer for each coefficient prime. The result concerns the entire diagram and its connecting maps. It does not turn the first comparison map in degree $`a`$ into a surjection.

### What derived equivalence retains

A cochain map is a quasi-isomorphism if it induces an isomorphism on every cohomology object. In the derived category such maps are made invertible. Applied to diagrams this keeps track of compatibility of the arrows. Choosing unrelated bases for individual cohomology groups is insufficient to specify the diagram.

**Test the distinction.** For $`a=2`$ the bare comparison gives isomorphisms in degrees zero and one. To use an assertion in degree two, name the additional construction or settle for injectivity. Replacing “below” by “at most” would change a mathematical statement.

> **Reading**  [Localization with auxiliary coefficients · 345–383](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L345-L383)

### Lean 6.1 / Transport along a square

**Definition.** The **fiber** of $`f`$ over $`y`$ consists of the inputs $`x`$ with $`f(x)=y`$. Consider comparison maps $`i,j`$ satisfying $`g(i(x))=j(f(x))`$. This is a commuting square with horizontal maps $`f,g`$.

**Theorem and proof.** If $`j`$ is injective, then $`i(x)`$ lies over $`j(y)`$ exactly when $`x`$ lies over $`y`$. Substitute the commutation identity. The remaining equation is $`j(f(x))=j(y)`$. Injectivity permits cancellation. The opposite direction uses preservation of equality by any function.

**Worked example.** On the natural numbers take $`f=i`$ equal to the identity and take $`g=j`$ constant zero. The square commutes. With $`x=1,y=0`$ the transported test passes and the original test fails. Here $`j`$ loses precisely the distinction being tested.

```lean
def fiber {X Y : Type} (f : X → Y) (y : Y) (x : X) := f x = y

theorem transport {X Y U V : Type}
    (f : X → Y) (g : U → V) (i : X → U) (j : Y → V)
    (comm : ∀ x, g (i x) = j (f x)) (inj : Function.Injective j)
    (y : Y) (x : X) : fiber g (j y) (i x) ↔ fiber f y x := by
  unfold fiber
  rw [comm]
  exact ⟨fun h => inj h, fun h => congrArg j h⟩

example : fiber (fun _ : Nat => 0) 0 1 ∧
    ¬ fiber (fun n : Nat => n) 0 1 := by
  unfold fiber
  decide
```

**Reading the proof.** `inj` reflects equality and `congrArg` transports it forward. This is an assertion about individual elements. Surjectivity of the map between whole fibers requires extra information about $`i`$. The lesson's derived comparison has additional structure beyond this square.

**Try it.** Keep the square commuting but drop injectivity. Prove the implication from the original fiber to the transported fiber. Only one half of the original proof is needed.

> **Lean source**  [Seminar.lean · lines 246–259](../lean/Seminar.lean#L246-L259)

## 6.2 The product formula with an error term

For a cochain map $`F:C\to D`$, define its cone by
```math
\mathrm{Cone}(F)^j=D^j\oplus C^{j+1},\qquad
d(y,x)=(d_D y+Fx,-d_C x).
```
Squaring this differential gives zero because $`F`$ commutes with the differentials. The long exact cohomology sequence of $`D\to\mathrm{Cone}(F)\to C[1]`$ shows that the cone is acyclic exactly when $`F`$ is a quasi-isomorphism.

**Input C2.** For bounded complexes in the rationalized arithmetic category of the comparison paper, suppose the realization at one place is a quasi-isomorphism. The source obtains the same statement at every place and an absolutely convergent formula for the logarithmic changes of local volume. In the source convention this reads
```math
\sum_v d_v(F)=\sum_j(-1)^j\ell H^j(\mathrm{Cone}(F)).
```
Here counting length is the one fixed by that category. A quasi-isomorphism in the arithmetic category makes the right side zero. A vanishing alternating sum alone allows cancellation across degrees.

### A model of the missing information

Multiplication by $`6`$ on $`\mathbb Z`$ has zero kernel and cokernel of size six. Its determinant is invertible over every $`\mathbb Q_v`$. Over the integers the image still has index six. This elementary example illustrates the distinction between information over a field and information about a lattice. It is not an example of a positive defect in the rationalized category, where multiplication by a nonzero rational is invertible.

**The actual obstruction.** In the setting of C4, if a single arithmetic morphism realizes the inverse local coordinate maps in the specified direction, the remaining discrepancy can equal the counting length of its cokernel. The authors therefore construct an isomorphism with inverse in the arithmetic category. This is stronger than checking each realized matrix separately.

> **Reading**  [Product formula and cone lengths · 3180–3200](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L3180-L3200)  /  [Why an arithmetic inverse is needed · 1816–1835](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1816-L1835)

### Lean 6.2 / The middle of an exact sequence

**Definition.** A pair $`B\xrightarrow{f}C\xrightarrow{g}D`$ is **exact at the middle** when every element killed by $`g`$ comes from $`f`$ and every image of $`f`$ is killed by $`g`$. Think of $`C`$ as one cohomology group of a cone.

**Theorem and proof.** If the sequence is exact at $`C`$ and both maps are zero, every $`c`$ is zero. Since $`g(c)=0`$, exactness produces $`b`$ with $`f(b)=c`$. Now $`c=f(b)=0`$. In the long exact sequence, surjectivity before $`f`$ and injectivity after $`g`$ force these two zero maps.

**Worked example.** Let $`f`$ be the identity on the integers and $`g`$ the zero map. This pair is exact because every integer comes from itself. The middle term is nonzero. The missing condition is vanishing of $`f`$.

```lean
def exactAt {A B C : Type} [Zero C]
    (f : A → B) (g : B → C) :=
  ∀ b, g b = 0 ↔ ∃ a, f a = b

theorem coneZero {B C D : Type} [Zero B] [Zero C] [Zero D]
    (f : B → C) (g : C → D) (ex : exactAt f g)
    (left : ∀ b, f b = 0) (right : ∀ c, g c = 0) :
    ∀ c : C, c = 0 := by
  intro c
  obtain ⟨b, hb⟩ := (ex c).mp (right c)
  exact hb.symm.trans (left b)

example : exactAt (fun x : Int => x) (fun _ => (0 : Int)) := by
  intro b
  exact ⟨fun _ => ⟨b, rfl⟩, fun _ => rfl⟩
```

**Reading the proof.** `exactAt` records the elementwise statement. `mp` extracts the implication toward existence, and `obtain` names its witness. Lean checks this local reasoning given exactness. Constructing a long exact sequence is another step.

**Try it.** Set $`f`$ to zero and $`g`$ to the identity on integers. Prove exactness. Which other hypothesis of `coneZero` fails in this second example?

> **Lean source**  [Seminar.lean · lines 262–276](../lean/Seminar.lean#L262-L276)

## 6.3 A height inside a period matrix

Let $`E/\mathbb Q`$ have rank one. Choose generators $`P,Q`$ modulo torsion for the curve and its dual and put $`h=\langle P,Q\rangle`$. In the special construction of the periods paper, a multiple $`mQ`$ determines an extension by $`\mathbb G_m`$. The extra coordinate carries a logarithmic norm.

**Input C3.** For sufficiently divisible $`m`$, a rational lift of $`P`$ can be chosen with norm one at every finite place. The remaining real log norm is $`-mh`$. Twice the lift belongs to the real identity component. With a positive real period $`\omega^+`$ and a path integral $`u`$, a loop and this path give columns
```math
U=\binom{\omega^+}{0},\qquad V=\binom{u}{-2mh}.
```
Consequently $`\det(U,V)=-2m\omega^+h`$. Changing the path by a loop replaces $`V`$ by $`V+nU`$, leaving the determinant unchanged. The nuisance coordinate $`u`$ disappears as well. This determinant displays the period and height factors. It does not by itself account for Tamagawa numbers, torsion or the auxiliary factor $`2m`$.

### Why bases matter

For rank $`r`$, the regulator is the absolute determinant of a pairing matrix on bases of the two free groups. Replacing them by columns of integer matrices $`S,T`$ transforms the pairing matrix $`H`$ into $`S^\top H T`$. Unimodular changes preserve the absolute determinant. Finite-index subgroups multiply it by their two indices. Rational spanning alone cannot fix a covolume.

### Exercises 6

**A.** With $`m=3`$, $`h=2`$ and $`\omega^+=5`$, find the determinant and the effect of replacing $`u`$ by $`u+15`$. Treat these as model values.

**B.** For a linear map $`F`$ between complexes supported in degree zero identify both possible nonzero cone cohomology groups. Give a non-acyclic cone of Euler characteristic zero.

**C.** A full-rank sublattice has index three in the first group and index five in the dual. Its pairing determinant has absolute value 210. Find the regulator. What would be wrong with using only a rational basis?

> **Reading**  [Rank-one period matrix · 336–361](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L336-L361)  /  [Bounded lifts and the log norm · 899–945](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L899-L945)

### Lean 6.3 / A period is independent of the path

**Definition.** For two columns $`U=(a,b)`$ and $`V=(x,y)`$ define their **oriented area** to be $`ay-bx`$. A shear changes the second column to $`V+nU`$ and keeps the first column fixed.

**Theorem and proof.** Every such shear preserves the determinant. Expansion gives $`a(y+nb)-b(x+na)`$. The two new terms $`anb`$ and $`bna`$ are equal, so they disappear. In the period matrix a change of path by a loop has exactly this form.

**Worked example.** Take $`U=(5,0)`$ and $`V=(7,-12)`$. Three turns around the loop send $`V`$ to $`(22,-12)`$. Both determinants are $`-60`$. In contrast, replacing $`U`$ by $`3U`$ would change the determinant to $`-180`$ because it scales one column.

```lean
def area (a b x y : Int) := a*y-b*x

theorem shear (a b x y n : Int) :
    area a b (x+n*a) (y+n*b) = area a b x y := by
  unfold area
  grind

example : area 5 0 (7+3*5) (-12+3*0) = -60 := by
  rw [shear]
  decide
```

**Reading the proof.** The Lean proof checks the polynomial identity for arbitrary integer columns. The hand expansion holds for real periods as well. The construction identifying a period and a height as entries of this matrix remains an input from C3.

**Try it.** Apply `shear` twice with shifts $`n`$ and $`-n`$. Then verify algebraically that the resulting second column is exactly the initial one.

> **Lean source**  [Seminar.lean · lines 279–288](../lean/Seminar.lean#L279-L288)

## 7.1 Two inequalities with different inputs

For an elliptic curve over $`\mathbb Q`$ let $`m`$ be the rank of its rational points modulo torsion and $`r`$ the order of vanishing of $`L(E,s)`$ at one. The December 19 manuscript separates $`m\le r`$ and $`r\le m`$. In the first direction a family of height comparisons responds to translations by rational points.

**Input R.** A layout records how frequency intervals are arranged. Fix one admissible family of local measurements. For a layout score $`Q`$, a fixed parameter $`\lambda>0`$ and large scale $`L`$, Proposition 3.1 supplies gains $`W_j`$ on one array. Write $`h_j=(j+2)/N`$ and $`A_\lambda=\lambda(e^{2/\lambda}-1)/2`$. The bounds used here are
```math
\begin{aligned}
\sum_{j=1}^N W_j &\ge 2m e^{-m/\lambda}-o(1),\\
N W_j &\le 2h_j(mA_\lambda+Q+o(1)).
\end{aligned}
```
The errors are uniform in the use above, with $`\lambda`$ fixed and $`N\to\infty`$ as $`L\to\infty`$. Constructing such a common array is a major input.

**Deduction.** Since $`2\sum_j h_j=N+5`$, summing the second line and comparing with the first gives
```math
Q\ge \frac{2N}{N+5}m e^{-m/\lambda}-mA_\lambda-o(1).
```
Take the infimum over layouts and the lower limit as $`L\to\infty`$. Finally send $`\lambda`$ to infinity. As $`A_\lambda\to1`$, the lower bound tends to $`m`$. A separate analytic calculation, Proposition 2.16 and the surrounding estimates, gives mean score $`r+o(1)`$ for those laws. The infimum is at most the mean, so $`m\le r`$. The case $`m=0`$ follows from holomorphy.

**Audit.** An optimizer selected after seeing each layout need not satisfy the analytic mean calculation. The logical issue is the same as in Exercise 2C.

> **Reading**  [Bounds for one array · 2084–2116](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L2084-L2116)  /  [Passage from the mean to the upper bound · 1982–2001](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L1982-L2001)

### Lean 7.1 / Squeezing an integer rank

**Definition.** A **score bound at scale** $`k`$ in this model consists of a single integer $`q`$ satisfying $`km\le q+e`$ and $`q\le kr+e`$. After division by $`k`$ each error is at most $`e/k`$. The score may vary with $`k`$ but the error budget $`e`$ is fixed.

**Theorem and proof.** If such a score exists at every positive scale, then $`m\le r`$. Otherwise integrality gives $`m\ge r+1`$, so $`km\ge kr+k`$. The two bounds give $`km\le kr+2e`$. Choosing $`k=2e+1`$ contradicts both inequalities together.

**Worked example.** Set $`m=3,r=2,e=4`$. At scale eight the bounds meet at $`q=20`$. At scale nine one needs $`q\ge23`$ and $`q\le22`$. This impossible pair is checked as a separate example.

```lean
def sandwich (m r e k : Nat) :=
  ∃ q : Nat, k*m ≤ q+e ∧ q ≤ k*r+e

theorem rankUpper (m r e : Nat)
    (bounds : ∀ k, 0 < k → sandwich m r e k) : m ≤ r := by
  let k := 2*e+1
  obtain ⟨q, lo, hi⟩ := bounds k (by omega)
  by_cases h : m ≤ r
  · exact h
  · have step := Nat.mul_le_mul_left k
      (show r+1 ≤ m by omega)
    rw [Nat.mul_succ] at step
    omega

example : ¬ sandwich 3 2 4 9 := by
  unfold sandwich
  omega
```

**Reading the proof.** Lean chooses the scale before extracting the score. `Nat.mul_le_mul_left` makes the hypothetical rank gap visible. This finite model uses a fixed error budget. The manuscript uses limiting estimates and a separate mean calculation, so applying this model literally would require a rate that the lesson does not assume.

**Try it.** Replace the two identical error budgets by $`e_1,e_2`$. Find the smallest scale at which a rank gap of one is impossible. Adapt the witness for $`k`$.

> **Lean source**  [Seminar.lean · lines 291–307](../lean/Seminar.lean#L291-L307)

## 7.2 When a moment estimate forces a basis

For $`r>0`$ the other direction first constructs real directions. Suppose $`G`$ is a positive semidefinite Gram matrix on $`b`$ rows of rank at most $`d=4r`$. Let $`\lambda_j`$ be the positive eigenvalues of $`G/b`$, padded by zeros to length $`d`$. The selected rows and measure in the manuscript have specific compatibility conditions.

**Input R, Lemma 10.80.** For the indicated selections one has a constant independent of the number of rows such that
```math
\mathbb E\left[\left(\frac{\mathrm{tr}\,G}{b}-r\right)^2+
2\sum_{j=1}^{d}(\lambda_j-1/4)^2\right]\le C/b.
```

**Proposition.** The probability of rank less than $`d`$ is at most $`8C/b`$.

**Proof.** A zero among the padded eigenvalues contributes $`2(1/4)^2=1/8`$ all by itself. The expression inside the expectation dominates one eighth of the failure indicator. Integrate. When $`b>8C`$, full rank has positive probability. A full-rank draw contains a positive principal minor of size $`d`$ because some $`d`$ Gram vectors are independent. There are finitely many choices, so at least one fixed minor succeeds with positive probability.

### A calculation behind the estimate

Freeze a symmetric $`G`$ and take independent uniform signs $`\epsilon_i`$. The off-diagonal part of $`\epsilon^\top G\epsilon`$ is $`2\sum_{i<j}G_{ij}\epsilon_i\epsilon_j`$. Distinct unordered pairs are orthogonal in expectation. Squaring gives
```math
\mathbb E_\epsilon(\epsilon^\top G\epsilon)^2
=(\mathrm{tr}\,G)^2+2\|G\|_F^2-2\sum_iG_{ii}^2 .
```
This identity removes the signs. The bound on the remaining moments is additional source work. With only a first moment, a random multiple of a rank-one projection can have full-rank mean.

> **Reading**  [Lemma 10.80 and the sign average · 52894–52919](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52894-L52919)

### Lean 7.2 / Counting zero eigenvalues

**Definition.** For equally likely samples record each padded zero count $`z_i`$. A **tail count** $`F_k`$ is the number of indices with $`z_i\ge k`$. Each such index contributes at least $`k`$ to the sum.

**Theorem and proof.** Thus $`kF_k\le\sum z_i`$. If $`b\sum z_i\le8C N`$ for $`N`$ samples, multiplication gives $`bkF_k\le8C N`$. For positive $`b,k,N`$, division bounds the failure probability by $`8C/(bk)`$. The budget follows in the lesson because each zero costs at least $`1/8`$.

**Worked example.** For counts $`0,2,3,1`$ and threshold two, exactly two samples fail. They account for at least four of the six zeros. The counting bound gives a probability at most $`6/8`$ while the observed fraction is $`2/4`$.

```lean
def failures (k : Nat) (zs : List Nat) :=
  zs.countP (fun z => decide (k ≤ z))

theorem tailCost (k : Nat) (zs : List Nat) :
    k * failures k zs ≤ zs.sum := by
  unfold failures
  induction zs with
  | nil => simp
  | cons z zs ih =>
    rw [List.countP_cons, List.sum_cons, Nat.mul_add]
    split
    · rename_i h
      have hz : k ≤ z := of_decide_eq_true h
      rw [Nat.mul_one]
      omega
    · rw [Nat.mul_zero]
      omega

theorem finiteTail (k b c : Nat) (zs : List Nat)
    (budget : b * zs.sum ≤ 8*c*zs.length) :
    b * (k * failures k zs) ≤ 8*c*zs.length :=
  Nat.le_trans (Nat.mul_le_mul_left b (tailCost k zs)) budget

example : failures 2 [0,2,3,1] = 2 := by decide
```

**Reading the proof.** `tailCost` splits on whether the new head crosses the threshold. `finiteTail` combines counting and the assumed budget. The formal argument covers uniform finite populations. The spectral moment estimate itself comes from Input R.

**Try it.** Prove the bound for one missing eigenvalue by specializing `finiteTail` at $`k=1`$. Where would division by a zero threshold cause trouble?

> **Lean source**  [Seminar.lean · lines 310–333](../lean/Seminar.lean#L310-L333)

## 7.3 The gap between real directions and points

A positive minor produces independent real vectors. A rational point must satisfy the original cubic equation over $`\mathbb Q`$, and independence is now in the group law. Here is a dependency audit of the passage between them.

**Input R, alignment.** Chapter 10 gives compatible changes of frame. Chapters 11–12 use restrictions and quaternionic actions to align the marks. The dimension count reflects the four real coordinates of one quaternion. The theorem supplies $`r`$ orthogonal axes with compatible translations. A bare division of $`4r`$ by four would have no arithmetic force.

**Input R, simultaneous returns.** Theorems 13.6 and 14.3 supply comparison data, common local returns and a uniform comparison at other sufficiently large primes. The order of choices matters again. Lemma 15.14 fixes one algebraic point before the comparison prime varies. Lemma 15.15 uses this to force rational coordinates.

**One short part of the rationality argument.** If a fixed coordinate has degree $`d>1`$, the local argument gives at least $`0.98d`$ degree-one places over every sufficiently large prime. This implies at least two distinct prime ideals of norm $`q`$ for each such $`q`$. Choose one of each type $`U_q,V_q`$. Exercise C turns these choices into too many ideals.

**Input R, independence.** A hypothetical integral relation forces an upper bound from the slope comparison. The Gram lower bound contradicts it. The final application of Theorem 15.1 chooses one stage satisfying all thresholds simultaneously. This gives $`r\le m`$. For $`r=0`$ no points need to be produced.

### Exercises 7

**A.** For $`C=5,b=200`$ bound the probability of deficient rank. Does the result identify the successful rows?

**B.** Give a random rank-one matrix in dimension $`d>1`$ with expectation $`I_d`$. Which step of 7.2 fails if only this expectation is available?

**C.** Let $`M`$ be a product containing all excluded primes. Form $`V_q\prod_{p\mid t}U_p^{v_p(t)}`$ for $`q\nmid M`$, $`qt\le X`$, $`t\equiv1\pmod M`$. Prove a contradiction using unique ideal factorization, divergence of prime reciprocal sums and the $`O(X)`$ ideal count for a fixed number field.

> **Reading**  [Rationality of the fixed point · 61793–61832](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61793-L61832)  /  [Extraction criterion · 61418–61426](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61418-L61426)  /  [Last application · 61942–61960](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L61942-L61960)

### Lean 7.3 / Fix the point before varying the prime

**Definition.** Fix a coordinate of degree $`d>0`$ and enumerate the comparison primes. Write $`c(q)`$ for the number of degree-one places at the prime of index $`q`$. A **uniform lower bound** beyond $`n`$ requires $`98d\le100c(q)`$ at every such index.

**Theorem and proof.** Suppose it is impossible that every index beyond $`n`$ has at least two such places. Then $`d=1`$. Indeed $`d\ge2`$ would give $`100c(q)\ge196`$ for every index in the tail. An integer count satisfying this inequality must be at least two.

**Worked example.** If $`c(q)=1`$ everywhere, a degree-two coordinate already fails the proposed bound at index $`100`$. For $`d=1`$ the same count satisfies $`98\le100`$. Fixing the coordinate before taking this tail is essential.

```lean
def many (d : Nat) (count : Nat → Nat) (n : Nat) :=
  ∀ q, n ≤ q → 98*d ≤ 100*count q

theorem degreeOne (d n : Nat) (count : Nat → Nat)
    (positive : 0 < d) (localData : many d count n)
    (sparse : ¬ ∀ q, n ≤ q → 2 ≤ count q) : d = 1 := by
  by_cases h : d = 1
  · exact h
  · apply False.elim
    apply sparse
    intro q hq
    have bound := localData q hq
    omega

example : ¬ many 2 (fun _ => 1) 100 := by
  intro h
  have bound : 98*2 ≤ 100*1 := h 100 (by decide)
  omega
```

**Reading the proof.** The argument is conditional. `sparse` records exactly what the ideal-counting contradiction in Exercise 7C supplies. `many` takes one degree and one counting function for the entire tail. Lean verifies the rounding and quantifiers. The arithmetic comparison and ideal count must still be proved for that fixed field.

**Try it.** Replace 98 by 50. Test degree two against a constant count of one. Find the least integer multiplier that still forces the count to reach two.

> **Lean source**  [Seminar.lean · lines 336–353](../lean/Seminar.lean#L336-L353)

## 8.1 A number left after cancellation

Put $`z=s-1`$. For an abelian variety $`A/K`$ of rank $`r`$, the strong BSD formula specifies both the exponent and the first nonzero coefficient through the identities
```math
L(A/K,1+z)=z^r u(z),\qquad u(0)=\mathcal B(A/K).
```
In the convention of the number field paper, including every finite Euler factor and omitting the gamma factors,
```math
\mathcal B(A/K)=
\frac{\Omega_K(A) R_K(A)\,\#\mathrm{Sha}(A/K)}
{\#A(K)_{\mathrm{tors}}\,\#A^\vee(K)_{\mathrm{tors}}}
\prod_{v\nmid\infty}c_v(A).
```
Here $`\Omega_K`$ includes the period normalization, $`R_K`$ is the regulator, $`\mathrm{Sha}`$ is the kernel of global-to-local restriction on torsors, and $`c_v`$ counts residue-field points of the Néron component group. The finite torsion orders use the variety and its dual. The paper imports finiteness of $`\mathrm{Sha}`$.

### Three curves, one removable singularity

**Input V.** The conductor 389 curve $`E`$ given by $`y^2+y=x^3+x^2-2x`$ and its twists $`F_0,F_1`$ by $`-2,-1`$ have ranks $`2,0,1`$. By Chapter 7 the quotient below has order $`2+0-2=0`$. Thus
```math
U(1)=\lim_{s\to1}\frac{L(E,s)L(F_0,s)}{L(F_1,s)^2}
=\frac{(L''(E,1)/2)L(F_0,1)}{L'(F_1,1)^2}.
```

The products $`E\times F_0`$ and $`F_1^2`$ become isomorphic over the algebraic closure and have equal rank over $`\mathbb Q`$. The relative comparison evaluates $`U(1)`$ as $`\mathcal B(E)\mathcal B(F_0)/\mathcal B(F_1)^2`$. Independent calibrations give the two twist coefficients. Cancelling them gives $`L''(E,1)/2=\mathcal B(E)`$. Without those calibrations, one equation in three positive quantities leaves two degrees of freedom.

> **Reading**  [Normalization of the BSD factors · 155–191](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L155-L191)  /  [Conductor 389 and the two twists · 218–246](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L218-L246)  /  [Ratio and calibration · 660–721](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L660-L721)

### Lean 8.1 / Cancelling calibrated factors

**Definition.** The **relative value** of three positive leading units $`x,a,b`$ in the example of Section 8.1 is $`xa/b^2`$. If its predicted value is $`yc/d^2`$, clearing denominators gives the predicate below.

**Theorem and proof.** Once $`a=c`$ and $`b=d`$ are known with $`a,b>0`$, the comparison forces $`x=y`$. Both sides contain the same positive factor $`ab^2`$. Cancellation is legitimate even though the original functions vanished at the center, since the factors now represent nonzero leading units.

**Worked example.** Without calibration choose $`(x,a,b)=(2,3,1)`$ and $`(y,c,d)=(3,2,1)`$. The two relative values are both six while $`x\ne y`$. A checked equality of ratios alone therefore cannot determine the desired coefficient.

```lean
def relative (x a b y c d : Nat) :=
  (a*(d*d))*x = (c*(b*b))*y

theorem calibrate (x y a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (rel : relative x a b y a b) : x = y := by
  have pos := Nat.mul_pos ha (Nat.mul_pos hb hb)
  exact Nat.mul_left_cancel pos rel

example : relative 2 3 1 3 2 1 ∧ (2 : Nat) ≠ 3 := by
  unfold relative
  decide
```

**Reading the proof.** `relative` stores only the cleared equation. Its ratio interpretation requires nonzero denominators. `Nat.mul_left_cancel` uses the supplied positivity to infer equality in a natural-number model. Vanishing orders and analytic continuation enter before this step.

**Try it.** Let $`a=0`$ and $`b=1`$. Prove that the relative equation holds for all $`x,y`$. Identify the positivity argument that has become unavailable.

> **Lean source**  [Seminar.lean · lines 356–366](../lean/Seminar.lean#L356-L366)

## 8.2 Why relative measurements leave a constant

**Input C4.** A complex depending on $`s`$ tests whether local Laurent data come from a global arithmetic section. Its logarithmic determinant can be read from Euler factors in the region of absolute convergence, and from periods, heights and indices near the center. A branch means a germ obtained by analytic continuation along an allowed path. The relative comparison gives, on each arriving branch,
```math
\frac{1}{[K:\mathbb Q]}\log\frac{|u(0)|}{\mathcal B(A/K)}
=\delta(\overline A).
```
The real discrepancy $`\delta`$ is additive for products and invariant under geometric isogeny and Galois conjugation. Thus comparisons within geometric classes may leave a free constant on each orbit of simple factors. An absolutely simple surface illustrates the problem. Data from elliptic products alone do not determine its constant by additivity.

### Where absolute comparison enters

**Input C4.** Over $`\mathbb Q`$ the discrepancy is $`\sum_v\lambda_v(A)`$, an absolutely convergent sum of local volume shifts. The descent theorem constructs one isomorphism from the arithmetic Lie quotient to copies of a common rank-one object in a rational Lie basis. Its realizations give the desired coordinates at every place. Both the map and its inverse live in the required category.

**Deduction.** Apply the product formula of C2 to this isomorphism. There is no cone defect. The local shifts sum to zero, so $`\delta`$ vanishes over $`\mathbb Q`$. For general $`K`$ take the restriction of scalars $`B=\mathrm{Res}_{K/\mathbb Q}A`$. Geometrically it is the product of conjugates of $`A`$, one for each embedding. Consequently
```math
0=\delta(\overline B)=[K:\mathbb Q]\,\delta(\overline A).
```
This gives $`|u(0)|=\mathcal B(A/K)`$.

**Where to challenge the proof.** The ordinary product formula makes a degree invariant under a rational change of basis. It does not make an arbitrary choice of local norms have degree zero. Changing just one norm is a counterexample. The arithmetic isomorphism supplies the compatibility.

> **Reading**  [Discrepancy on geometric classes · 301–346](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L301-L346)  /  [Descent of Lie coordinates · 14042–14059](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14042-L14059)  /  [Absolute comparison · 1790–1806](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1790-L1806)

### Lean 8.2 / Descent through equal copies

**Definition.** In the restriction-of-scalars argument a geometric object splits into $`n`$ conjugate factors. Additivity and conjugation invariance turn the discrepancy into a **sum of equal copies** of some value $`d`$.

**Theorem and proof.** If $`n>0`$ and this sum vanishes, then $`d=0`$. Induction writes the sum as $`nd`$. Cancellation of the nonzero integer $`n`$ gives the result. This step requires a group in which multiplication by $`n`$ is injective.

**Worked example.** Three copies of $`-2`$ sum to $`-6`$. Zero copies of $`7`$ sum to zero, so dropping positivity of $`n`$ would invalidate the inference. In a group of order three, even three copies of a nonzero element can vanish.

```lean
def sumCopies (n : Nat) (d : Int) :=
  (List.replicate n d).sum

theorem descend (n : Nat) (d : Int)
    (pos : 0 < n) (vanish : sumCopies n d = 0) : d = 0 := by
  have scale : ∀ k : Nat, sumCopies k d = (k : Int)*d := by
    intro k
    induction k with
    | zero => simp [sumCopies]
    | succ k ih =>
      change d + sumCopies k d = (↑(k+1) : Int)*d
      rw [ih, Int.natCast_add, Int.natCast_one, Int.add_mul]
      simp [Int.add_comm]
  apply Int.eq_of_mul_eq_mul_left (a := (n : Int)) (by omega)
  rw [← scale, vanish, Int.mul_zero]

example : sumCopies 0 7 = 0 := by decide
```

**Reading the proof.** The proof tracks the conversion from a natural count to an integer multiplier. Integer cancellation models the last scalar step for real discrepancies. The input that the sum vanishes, and the interpretation as copies of one discrepancy, are the substantive comparison results.

**Try it.** Test the formula with one copy. Can the hypothesis that all copies are equal be weakened to equal absolute values? Test $`3,-3`$.

> **Lean source**  [Seminar.lean · lines 369–385](../lean/Seminar.lean#L369-L385)

## 8.3 Choosing the positive branch

**Input VII.** For the untwisted $`L`$-function a logarithm extends holomorphically to $`\Re s>1`$ and is real on the real ray there. A major estimate behind it cancels the first-power Frobenius traces in smooth windows. Higher prime powers converge absolutely in that half-plane. The logarithm selects positive real values as $`s`$ decreases toward one.

**Deduction.** An arriving branch agreeing with that ray has $`u(z)>0`$ for small positive $`z`$. Its continuous nonzero limit is positive. Combined with 8.2 this fixes $`u(0)`$. The identity theorem glues the branch to the right-hand continuation on the overlap. The asserted domain is the union of the half-plane and a disk at one. A global functional equation is a separate question.

### A second closing argument

The alternate argument in VII uses a split torus and the residue of the zeta function. Suppose its potential calculation gives $`\log|L(1+z)|=r\log|z|+H(z)`$ almost everywhere in the right half of a disk, with $`H`$ harmonic on the disk and $`H(0)=\log\mathcal B`$. Take holomorphic $`h`$ with $`\Re h=H`$ and $`h(0)`$ real. Then
```math
\frac{L(1+z)}{z^r e^{h(z)}}
```
has modulus one almost everywhere on the overlap, hence everywhere by continuity. It is constant by the open mapping theorem. Positivity on the ray and the normalization at zero make the constant one. This proves the same local conclusion from a different input.

### Exercises 8

**A.** Count points of the conductor 389 curve over $`\mathbb F_2`$, including infinity. By what factor does omitting the good Euler factor at two change $`u(0)`$? Use $`1-a_p p^{-s}+p^{1-2s}`$ for the inverse factor.

**B.** Let $`x_X=\log(L^*(X)/\mathcal B(X))`$ for the positive leading terms in 8.1. Find the full solution space imposed by the single relative comparison.

**C.** Change the positive-ray hypothesis to nonvanishing alone in the second argument. Construct two functions with the same potential and distinct leading coefficients. Which conclusion remains?

> **Reading**  [Holomorphic logarithm and cancellation · 527–564](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L527-L564)  /  [Second deduction and positivity · 434–507](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L434-L507)

### Lean 8.3 / Recovering a sign from a modulus

**Definition.** A **phase ambiguity** remains when the magnitude of a nonzero complex number is known. For a real value this ambiguity reduces to a sign. On the positive ray the leading unit is positive by the analytic input of Section 8.3.

**Theorem and proof.** Positive real values with the same magnitude agree. From $`x^2=y^2`$ deduce $`(x+y)x=(x+y)y`$. Positivity gives $`x+y>0`$, so the factor can be cancelled. This isolates the role of the sign condition after reality is known.

**Worked example.** Both $`-3`$ and $`3`$ have square nine. They give the same magnitude and opposite signs. In the complex setting multiplying a function by any constant of modulus one preserves its logarithmic potential. Positivity on the ray rules out all such changes except multiplication by one.

```lean
def sameMagnitude (x y : Int) := x*x = y*y

theorem positiveUnit (x y : Int) (hx : 0 < x) (hy : 0 < y)
    (h : sameMagnitude x y) : x = y := by
  unfold sameMagnitude at h
  have eq : (x+y)*x = (x+y)*y := by grind
  exact Int.eq_of_mul_eq_mul_left (by omega) eq

example : sameMagnitude (-3) 3 ∧ (-3 : Int) ≠ 3 := by
  unfold sameMagnitude
  decide
```

**Reading the proof.** Lean proves the sign step for integers. `grind` rearranges the equality of squares. `omega` checks that the cancelled factor cannot vanish. Existence of the analytic branch, constancy of a holomorphic function of constant modulus and the normalization on the real ray are separate mathematical steps.

**Try it.** Change both strict inequalities to weak inequalities. Handle $`x+y=0`$ separately with `omega`, then reuse the cancellation argument for the remaining case.

> **Lean source**  [Seminar.lean · lines 388–398](../lean/Seminar.lean#L388-L398)

## E.1 Oral examination

Close the solutions. You may use the source inputs with their stated hypotheses. For each problem, first identify the measured quantity, then supply the deduction and state one limit of the conclusion. Each question is worth five points.

### I / A geometry check

Four sites form a square of side two. Compare the Gaussian value of one eight-way label shared by all four sites with that of four independent edge labels of size two. A colleague obtains a different answer by counting the two diagonals as additional edges. Explain which model has changed. Decide whether your scalar comparison alone constructs a restriction.

### II / A false reconstruction

A proposed reconstruction samples the function in 3.2 only at $`(c^n,c^n)`$ and obtains agreement for every $`n`$. The authors then announce equality of mixed moments. Give an explicit counterexample with **the same one-coordinate laws** for both coordinates in both models. Use strictly positive coordinates. Identify a mixed moment that differs. You may use a signed perturbation of a uniform three-by-three table. Justify which additional measurements remedy the issue.

### III / A cycle and a missing term

Three adjusted widths are all four and all seam energies are one. Compute the matching expression and the determinant. A proposed argument asserts that the Euler characteristic must be one of these two values because the correction is independent of the pole bounds. Assess it. State one additional datum that would settle the correction for these fixed seams.

### IV / A local-to-global audit

A proof has identified the local volume changes, constructed inverse linear maps at every realization, and shown that the modulus of the coefficient has the desired value up to an additive discrepancy in its logarithm. It infers the full positive leading coefficient. Name the two missing steps and explain why neither follows from the currently available information. Give a short proof of the coefficient formula conditional on those steps.

**Assessment.** For each question award two points for correct mathematics, one for explicitly named hypotheses, one for showing where a tempting argument fails and one for a valid repair or scope limit. A numerical answer alone earns at most one point.

## K.1 Geometry of shared indices

### A / The price of a triangle

The three sides have lengths $`3,4,5`$. One label has price $`6\log 2`$, since the half-perimeter is six. The independent wire labels cost $`(3+4+5)\log 2=12\log 2`$. This comparison assumes two choices per label. It compares three independent bits to one common bit.

### B / Recovering the missing square

On these collinear sites each direct summand has $`H=\log(ab)`$ or $`\log(cd)`$. A direct sum over all three sites places block labels on both sides of either cut, so both flattenings are block diagonal. Exponentiation gives
```math
e^{K(T\oplus U)}=(a+c)(b+d),\qquad
e^{H(T\oplus U)}=(\sqrt{ab}+\sqrt{cd})^2.
```
Subtract. The difference is $`ad+bc-2\sqrt{abcd}=(\sqrt{ad}-\sqrt{bc})^2`$. Since the logarithm is increasing the inequality follows. Equality holds exactly when $`ad=bc`$, or when the cut-rank vectors are proportional.

With several blocks the same argument becomes Cauchy–Schwarz on the two vectors of square roots. The extra error is the sum of squares of all two-by-two minors of the matrix having those vectors as rows.

### C / What a change of shape can do

For side lengths $`a,b,c`$ and the same label size $`d>1`$, the quotient of the proposed prices is
```math
\frac{(a+b+c)\log d}{(a+b+c)(\log d)/2}=2 .
```
Varying the triangle cannot change that quotient. This is a limitation of this particular planar argument. It gives no general upper bound on what a different invariant might prove about matrix multiplication.

## K.2 Finite places and height

### A / Separate the two primes

The Smith factors are $`2`$ and $`6`$. At two the mean exponential weight is $`1/2`$. At three it is $`(1+1/3)/2=2/3`$. Elsewhere it is one. Hence
```math
L_2+L_3=\log 2+\log(3/2)=\log3 .
```
The squared Frobenius norm is $`4+36=40`$. The bound is $`\log\sqrt{20}`$. The discrepancy is consistent with unequal positive singular values and unequal three-adic depths.

### B / Track each equality

For a fixed prime, equality of the arithmetic and geometric means requires all $`p^{-\lambda v_p(d_j)}`$ equal. Since $`\lambda>0`$, the valuations are then identical. Requiring this for every prime forces all positive $`d_j`$ to be equal by unique factorization.

This does not control the gcd-to-volume step. The row $`(3,4)`$ has just one Smith factor, so the first equality holds automatically. The gcd is one while the norm is five. Even for a square matrix, the shear with rows $`(1,1),(0,1)`$ has both Smith factors one but squared norm three and rank two.

### C / Quantifiers and mixing

Use the loss table with tests as rows and rules as columns
```math
\begin{pmatrix}0&1\\1&0\end{pmatrix}.
```
A draw using the first rule with probability $`t`$ gives expected losses $`1-t`$ and $`t`$. Their maximum is at least one half and is minimized at equal mixing. Testwise minimization gives zero on each row. Thus the statement “for each test there exists a rule” cannot substitute for a single law satisfying both constraints.

## K.3 Simultaneous measurements

### A / A mixed coefficient

For the aligned law the mixed moment is $`(1+4)/2=5/2`$. For the crossed law it is $`(2+2)/2=2`$. The coefficient of $`z_1z_2`$ is $`(c^{-2}-1)\mathbb E(Y_1Y_2)`$. At $`c=1/2`$ the two coefficients are $`15/2`$ and $`6`$. The factor of two from the binomial expansion cancels the denominator of the quadratic log term.

### B / All diagonal samples can agree

Take a deterministic pair $`(1,3)`$ and another deterministic pair $`(2,2)`$. Their sums are both four. Consequently their diagonal functions are exactly
```math
\log\frac{1+4z}{c+4z}.
```
The mixed moments are three and four. A shared offset can query only the sum. Independent offsets resolve the coordinates. These are examples in the bounded observation model. We make no assertion that both arise from arithmetic comparison systems.

### C / Recovering a common geometric value

For fixed $`T`$ write $`b_p=H(T)-\mathbb E_p P_1(T)`$. The value $`P_1(T)`$ is bounded above by $`H(T)`$. Extracting a fixed nonzero entry by integral coordinate maps bounds it below at a fixed prime by the logarithm of the absolute value of that entry. There are only finitely many possible values for an algebraic entry at that prime.

Input S gives $`b_p\ge0`$ and $`\sum_p b_p=\mathcal L(T)<\infty`$. For any set $`A`$ of $`N`$ distinct primes,
```math
0\le H(T)-\frac1N\sum_{p\in A}\mathbb E_p P_1(T)
=\frac1N\sum_{p\in A} b_p\le\frac{\mathcal L(T)}{N}.
```
The averages therefore converge to $`H(T)`$. This error bound concerns averaging exact expectations. It does not pay for recovering those expectations from noisy measurements.

## K.4 Arithmetic sections

### A / Two kernel counts

The ambient dimension is $`4\cdot5=20`$. The target has dimension $`(4-2)(5-3)=4`$, and the quotient map is onto. The kernel has dimension 16.

Alternatively $`U'\otimes V`$ and $`U\otimes V'`$ have dimensions 10 and 12. Their intersection $`U'\otimes V'`$ has dimension six, as the four-block decomposition in 4.2 shows. Inclusion-exclusion gives $`10+12-6=16`$.

### B / An invariant that cannot distinguish ranks

For a matrix of rank $`j`$ the dimensions are $`(3-j,4-j)`$ for $`0\le j\le3`$. All four possibilities exist, realized by a rectangular identity block of the prescribed size and zeros elsewhere. Every pair has Euler characteristic $`-1`$. Only after learning that $`H^0=0`$ can one conclude $`\dim H^1=1`$.

### C / Three rectangles for total order

Use quotient maps with kernels
```math
(x^3,y),\qquad(x^2,y^2),\qquad(x,y^3).
```
In the first quotient the surviving monomials are $`1,x,x^2`$. In the middle they are $`1,x,y,xy`$. In the last they are $`1,y,y^2`$. Together these are exactly all monomials of total degree below three. Membership in all kernels therefore means membership in $`(x,y)^3`$. Dropping the first, middle or last test would let $`x^2`$, $`xy`$ or $`y^2`$ respectively pass.

**Transfer.** For order $`e`$, use the $`e`$ kernels $`(x^i,y^{e+1-i})`$ for $`1\le i\le e`$. A monomial $`x^a y^b`$ survives some quotient exactly when an integer $`i`$ satisfies $`a+1\le i\le e-b`$, equivalent to $`a+b<e`$. The strict inequality is essential.

## K.5 Spectral lengths

### A / A signed count

The matching formula gives $`2\cdot3\cdot5-4\cdot5-1\cdot2=8`$. It yields $`\ell H^0-\ell H^1+\ell H^2-\ell H^3=8`$. No supplied vanishing theorem singles out $`H^1`$ here. In particular the positive sign cannot imply that $`H^1`$ has length eight.

### B / Leaf elimination

Write $`D(G)`$ for the determinant on an induced subgraph, keeping the original adjusted widths on the remaining vertices. A matching either leaves the leaf unmatched or uses its unique incident edge. In the first case it contributes the vertex weight and in the second case the negative energy. Hence
```math
D(G)=w_vD(G-v)-E_{uv}D(G-\{u,v\}),\qquad D(\varnothing)=1 .
```
An isolated vertex contributes just its width. This recurrence refers to principal submatrices. If physically deleting an axis changes the masses of the other seams, recomputing the widths would be a different operation.

### C / Continuous and discrete resolution

At $`T=\pi`$ the integral of either constant term against $`\cos(2u)`$ vanishes. The cross term with $`\cos(7u)`$ also vanishes by orthogonality. The integral of $`\cos^2(2u)`$ on $`[-\pi,\pi]`$ is $`\pi`$, so the normalized answer is three.

At integer $`n`$, $`\cos((2+2\pi)n)=\cos(2n)`$. The two distinct frequencies are therefore indistinguishable on that sample set. A larger number of integer samples cannot separate them. One additional suitable noninteger shift can separate this particular pair, though it need not identify an arbitrary spectrum.

## K.6 Comparison and volume

### A / Independence of the path

The determinant is $`-2\cdot3\cdot5\cdot2=-60`$. Increasing $`u`$ by 15 adds three copies of the first column to the second. Alternation eliminates the extra term. Reversing the orientation of exactly one column would instead reverse the sign, leaving the volume unchanged.

### B / A cone with cancellation

For a map $`F:V\to W`$ in degree zero the cone has $`V`$ in degree $`-1`$ and $`W`$ in degree zero, with differential $`F`$. Thus
```math
H^{-1}=\ker F,\qquad H^0=\mathrm{coker}\,F .
```
Take the zero map between two one-dimensional spaces. Both groups have dimension one. The alternating sum is zero, but the cone is far from acyclic. If cohomology could occur only in one parity, positivity of length would rule out such cancellation.

### C / Two indices

Full bases give a pairing matrix $`H`$. On sublattices of indices three and five, the absolute determinant is multiplied by $`3\cdot5=15`$. The regulator is $`210/15=14`$.

A rational change of basis can scale one column by any nonzero rational number, changing the absolute determinant without changing the rational span. A proof using rational bases has to track their determinant relative to the integral lattices.

**Connection.** This calculation explains one reason the comparison paper preserves integral information. It does not by itself construct the article's local volume maps. The descent theorem in 8.2 makes a much stronger compatibility assertion.

## K.7 The rank argument

### A / What positive probability buys

The failure probability is at most $`8\cdot5/200=1/5`$. Thus at least one choice of a minor has positive probability of success. The estimate does not name the rows or guarantee every minor works. In fact, if there are $`N`$ candidate minors, the union bound gives a success probability at least $`4/(5N)`$ for some one of them, with no independence assumption.

### B / A misleading mean

Take $`J`$ uniform on $`\{1,\ldots,d\}`$ and $`G=d e_J e_J^\top`$. Summing the coordinate projections gives $`\mathbb E G=I_d`$, yet each draw has rank one. The expectation of a squared spectral deviation cannot be replaced by the deviation of an expectation. A zero eigenvalue in the random matrix need not be present in the mean matrix.

### C / Counting the allegedly split primes

For every prime away from the fixed exceptional product $`M`$, choose distinct $`U_p,V_p`$ of norm $`p`$. Each constructed ideal has norm $`qt\le X`$. Its unique prime factor of type $`V`$ identifies $`q`$, including when $`q`$ divides $`t`$. Factorization of the remaining factors gives $`t`$. The map from pairs to ideals is injective.

For each $`q\le X`$ away from $`M`$ the count of admissible $`t`$ is at least $`X/(2Mq)`$. Indeed, if $`X/q<2M`$, the value one suffices. Otherwise the full intervals of length $`M`$ suffice. The total is at least
```math
\frac{X}{2M}\sum_{\substack{q\le X\\q\nmid M}}\frac1q .
```
The sum over primes diverges. This contradicts the assumed linear upper bound. Varying the number field with $`q`$ would destroy the count. That is why the point and its coordinate field must first be fixed.

## K.8 The leading coefficient

### A / Removing a local factor

For each $`x=0,1`$ the right side $`x^3+x^2-2x`$ vanishes modulo two. Both choices of $`y`$ solve $`y^2+y=0`$. Add the point at infinity to get five points. Thus $`a_2=3-5=-2`$ and the inverse factor evaluated at one is $`1-(-2)/2+1/2=5/2`$. It multiplies the coefficient by $`5/2`$ and has order zero. This error would escape every test of rank alone.

### B / A two-dimensional ambiguity

Taking logarithms turns the relative comparison into a single constraint.
```math
x_E+x_{F_0}-2x_{F_1}=0.
```
Writing $`x_{F_0}=s`$ and $`x_{F_1}=t`$ gives the entire plane $`(2t-s,s,t)`$. Fixing one twist does not settle the problem. Once both twist values give zero discrepancies, the target value follows. The general argument has a different residual ambiguity, one constant per orbit of geometric simple factors.

### C / Phase is independent information

For any real $`\theta`$ the functions $`z^r e^{h(z)}`$ and $`e^{i\theta}z^r e^{h(z)}`$ have identical logarithmic modulus off zero. Their leading terms differ by $`e^{i\theta}`$. Nonvanishing on the ray therefore fixes neither the phase nor even the sign if one only knows reality. The order and the absolute value remain determined.

**Transfer.** For a complex Artin twist one should ask whether the representation supplies a reality or positivity argument. The formal target cited for the twisted case is an order statement. The companion manuscript obtains more in selected cases, including rational-valued characters. Transferring positivity from the untwisted case without checking it would go beyond the given argument.

> **Reading**  [Twists and rational-valued characters · 183–215](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L183-L215)

## K.9 Examination solutions

### I / Geometry

Half the perimeter is four. The common label costs $`4\log8=12\log2`$. Four independent binary edge labels cost $`8\log2`$. A diagonal is not a boundary edge of the convex hull. Adding two independent diagonal labels of size two changes the second tensor and adds $`4\sqrt2\log2`$. Monotonicity obstructs going from lower to higher value. Satisfying the reverse inequality would still give no construction.

### II / Same marginals, same diagonal

Assign equal weights to the points of each oriented triple.
```math
(1,2),(2,3),(3,1)\qquad\text{and}\qquad
(2,1),(3,2),(1,3).
```
Each marginal is uniform on $`\{1,2,3\}`$. Both sum laws are uniform on $`\{3,4,5\}`$. Yet $`\mathbb E(Y_1^2Y_2)`$ equals $`(2+12+9)/3=23/3`$ in the first and $`(4+18+3)/3=25/3`$ in the second. A product grid with independent coordinates identifies the missing coefficient by 3.2. This counterexample concerns the observation model.

### III / Cycle correction

The matching expression is $`4^3-3\cdot4=52`$. The two oriented three-cycles contribute one each to the determinant, giving 54. A constant independent of the pole bounds can have any value until calibrated. One actual Euler characteristic at known pole bounds for these same seams would determine the constant by subtraction. The determinant is not such a measurement.

### IV / Two different repairs

Require a single arithmetic isomorphism with both directions defined in the comparison category. The product formula then removes the discrepancy over $`\mathbb Q`$ and restriction of scalars removes it over $`K`$. Separately choose the branch continued from the Euler product with real logarithm on the right ray. Its nonzero positive limiting unit has the prescribed modulus, hence the prescribed value. Independent local inverses do not give the first step, and modulus one alone allows every constant phase in the second.

## R.1 Reading the sources

The book follows [OpenAI's mathematics collection](https://github.com/openai/math) at [revision 0364b3e](https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15). All research citations below refer to those editions. Each lesson gives the relevant TeX lines. When GitHub truncates a large file, open the raw source and use the line numbers. The exercises and elementary derivations are independent exposition. Check the original hypotheses before applying any research input.

### Earlier papers

**T / [Arithmetic tensor geometry](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).** December 11. The wire manuscript uses bits in its opening discussion. Multiply a bit count by $`\log 2`$ to compare with the units here.

**S / [Simultaneous adelic comparison and arithmetic tensor geometry](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf).** December 14. Theorem 1.3 gives the common measurement system. Chapters 2–3 also draw on the project's articles [Height](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/atg/height.md) and [Recovery](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/atg/recovery.md).

**R / [The BSD rank conjecture for elliptic curves over the rationals](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf).** December 19. Use the project's [rank guide](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/fe182a5b9c107cf58b6f2f9ade872b17e82df6a9/preprints/bsd/roadmap.md) for the intermediate constructions behind Chapter 7. The separate [finiteness manuscript](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/README.md) has a December 25 correction to Proposition 18.3. The authors retain its theorem statement.

### Background reading

For the language of spectral points see Christandl, Vrana and Zuiddam, [Universal points in the asymptotic spectrum of tensors](https://arxiv.org/abs/1709.07851). For cone conventions and the long exact sequence see the Stacks Project, [Cones and termwise split sequences](https://stacks.math.columbia.edu/tag/014D).

**Edition policy.** Record the revision, statement and imported dependencies together. If a theorem changes, first revisit the exact deduction that cites it. A revision to a companion paper need not invalidate an elementary example elsewhere in the course.

## R.2 Two numbers for one paper

In the December 25 family the manuscripts are numbered I through VIII. Four of these have their own sequence titled Synthetic arithmetic cohomology. The labels C1 through C4 below always refer to this second sequence.

**I / [Artin holomorphy and positive interpolation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf).** Positive interpolation on a half-line supplies control of transform values and derivatives at zeros.

**II = C1 / [Construction and Riemann–Roch](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf).** Arithmetic sections, the joint kernel and the forest formula. The section on arrays of arrows explains the connection to tensor geometry.

**III = C2 / [Comparison to Galois cohomology](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/paper.pdf).** Localization, integral structures and the product formula with a defect.

**IV = C3 / [Periods, heights and regulators](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/paper.pdf).** Loops and paths give the height calculation in Chapter 6 and the relative volume comparison in Chapter 8.

**V / [Strong BSD for elliptic curves over the rationals](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/paper.pdf).** The conductor 389 example shows exactly where rank alone stops.

**VI = C4 / [L-functions of abelian varieties](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/paper.pdf).** Theorems 1.2 and 1.3 separate relative and absolute comparison. Look for the proof of descent of Lie coordinates to see why the inverse is necessary.

**VII / [BSD for abelian varieties over number fields](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf).** Theorem 1.1 is the target of Chapter 8. Compare the two deductions of the leading coefficient.

**VIII / [Artin twists and equivariant BSD](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf).** Study the order statement first. Then check which hypotheses permit a formula for a leading term.

### Verification boundary

Consult the [scope of the Lean development](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/docs/387.md) to distinguish the formal targets from surrounding manuscript claims. Lean checks the specific claims on the 24 companion pages. The practice program checks numerical responses. It is not a verifier for arbitrary proofs.
