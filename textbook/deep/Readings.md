# 32. Entropy bounds for two readings

## 32.1 Why the joint reading may fail

Let $`X,Y`$ be balanced readings of finitely many fair bits. Write $`H`$ for Shannon entropy in natural logarithms, so $`H(X)=-\sum_x p_x\log p_x`$ and $`H(Y\mid X)=H(X,Y)-H(X)`$. We finish the conditional tensorization theorem of Section 26.1 by proving
```math
d(F[X],F[Y])\le\sqrt{H(X\mid Y)}+\sqrt{H(Y\mid X)}.
```
This is the input in Section 17.3. It converts finite information about coincidences into a bound in the state cone.

If $`X`$ is a function of a balanced $`K`$, all outputs of $`X`$ have the same number of preimages among the labels of $`K`$. Relabel those labels to put $`X`$ in the first coordinates. In the resulting apartment,
```math
d(F[X],F[K])^2=H(K)-H(X).
```
Thus if the joint reading were balanced we could go through its flag and finish by the triangle inequality.

**Example.** Take the joint table
```math
\frac18\begin{pmatrix}3&1\\1&3\end{pmatrix}.
```
Both marginals are fair. The four outcome probabilities are unequal, so assigning two bits to the pair would assign mass $`1/4`$ to each cell and change the law. Keeping all three input bits works, but costs $`3\log 2`$ in place of $`H(X,Y)=\log 2+H(Y\mid X)`$. The difference is linear in the number of repetitions. To remove it we will change an exponentially small set of words while keeping both marginals exactly fixed. We first prove that such a change moves the flags very little, uniformly in the size of the word space.

## 32.2 A gate that changes a rare bit

**Conditional permutations.** Give a first register coefficient $`a`$ and a disjoint second register coefficient $`b\le a`$ in the specified apartment. A gate permuting the second conditionally on the first fixes the state. Indeed split its vector into coefficient $`b`$ on the union and coefficient $`a-b`$ on the first register alone. The full-register term is fixed for either sign by the Gaussian axioms. The first-register term has nonnegative coefficient and the bits there are unchanged. The gate preserves their sum.

**Rare-change lemma.** If balanced bits $`X,Y`$ disagree with probability $`\rho`$, then $`d(F[X],F[Y])\le C\rho^{1/4}`$ with an absolute constant independent of input size.

If $`\rho=0`$ the partitions agree. For $`\rho\ge1/256`$ the triangle inequality via the origin gives the claim by enlarging $`C`$. Otherwise recode the first bit as a coordinate $`x`$ and label the remaining possibilities in each fiber by a marker of size $`M`$, a power of two. Since both bits are fair the two off-diagonal events have equal probability $`\rho/2`$. Use the same subset of $`\rho M`$ marker values for the disagreements in each fiber. Then the marker is uniform and independent of $`x`$, and $`Y`$ is $`x`$ toggled precisely on this subset.

Take $`n`$ copies on disjoint addresses, with $`n`$ the largest even integer at most $`1/(4\sqrt\rho)`$. Thus $`n\ge1/(8\sqrt\rho)`$. Write $`x`$ now for the vector of first bits and $`D`$ for the vector of toggles. Arrange the $`M^n`$ marker strings in a square of side $`S=M^{n/2}`$. Both row and column labels can be disjoint registers of bits. Permuting the table is a reversible recoding on markers, fixing the first reading and acting isometrically on both flags.

**The arrangement.** We want each row and each column to contain at most one distinct nonzero value of $`D`$. For a vector with $`j>0`$ ones its multiplicity is $`c=S^2\rho^j(1-\rho)^{n-j}`$. For every nonzero vector of positive multiplicity reserve a square of side $`\lceil\sqrt c\rceil`$ with no shared rows or columns. These squares fit along the diagonal. Indeed $`\lceil\sqrt c\rceil\le2\sqrt c`$ and the sum of the sides is at most
```math
\begin{aligned}
2S\left[(\sqrt{1-\rho}+\sqrt\rho)^n-(\sqrt{1-\rho})^n\right]
&\le 2S\left[(1+\sqrt\rho)^n-1\right]\\
&\le 2S(e^{1/4}-1)<S.
\end{aligned}
```
The first inequality follows by expanding and increasing the coefficients of every term with $`j>0`$. Fill each square only up to its multiplicity. Use the zero vector in all remaining cells, including any holes. With $`I={\bf1}_{D\ne0}`$ we have two factorizations
```math
D=I\,g(\text{row})=I\,g'(\text{column}).
```
The indicator can depend on both labels. Neither label by itself is required to detect disagreement.

## 32.3 Restoring the auxiliary bit and cancelling the markers

Put coefficients $`1,1,-1`$ on the registers of first bits, rows and columns. Add one auxiliary bit $`h`$ of coefficient $`-1`$. Use bitwise addition modulo two. The following gates are involutions,
```math
A(h,x)=(h+I,x),\qquad B(h,x)=(h,x+h\,g(\text{row})).
```
Applying $`A,B,A,B`$ in that order sends
```math
(h,x)\mapsto(h+I,x)\mapsto(h+I,x+(h+I)g)
\mapsto(h,x+(h+I)g)\mapsto(h,x+D).
```
The auxiliary bit is exactly restored.

The gate $`A`$ permutes the column and auxiliary register conditionally on the row, hence fixes the state by Section 32.2. Change the coefficient of $`h`$ to $`1`$. Now $`B`$ acts on a register with every coefficient $`1`$ and fixes the changed state. That state is at distance $`2\sqrt{\log 2}`$ from the original. A triangle through this fixed point shows $`B`$ moves the original by at most $`4\sqrt{\log 2}`$. For isometries $`g_1,g_2`$ the displacement of the composite at a fixed point of evaluation is bounded by the sum of their displacements there, by inserting $`g_1`$ of the point. Thus the four gates cost at most $`8\sqrt{\log 2}`$. The composite leaves $`h`$ alone and is independent of it. The product isometry allows that factor to be removed.

Interchange the roles of rows and columns using $`g'`$. The identical toggle gate now has the same bound on coefficients $`1,-1,1`$. Its displacement is convex along segments since the gate is an isometry and distance is geodesically convex. At the midpoint the marker coefficients cancel. We obtain the distance bound for the two readings of $`n`$ bits. Undo the marker permutation. By the product isometry on the original disjoint copies this distance is $`\sqrt n\, d(F[X],F[Y])`$. Divide by $`\sqrt n`$ to get the rare-change lemma.

**Origin of the exponent.** The square construction permits $`n`$ of order $`\rho^{-1/2}`$. The product metric divides the cost by $`\sqrt n`$. These are two different square roots.

[Readings.lean](../../lean/Readings.lean) verifies the exact action on each bit of the first register. The two indices `i` and `g` represent the indicator and one coordinate of the row vector. The geometric cost proof still needs the Gaussian gate rules.


```lean
def toggle (i : Bool) (p : Bool × Bool) := (p.1 ^^ i, p.2)
def change (g : Bool) (p : Bool × Bool) := (p.1, p.2 ^^ (p.1 && g))

theorem restore_bit (h x i g : Bool) :
    change g (toggle i (change g (toggle i (h,x)))) =
      (h, x ^^ (i && g)) := by
  cases h <;> cases x <;> cases i <;> cases g <;> decide
```

## 32.4 Rounding the joint table with exact margins

Return to general balanced readings. Take $`n`$ independent copies and fix $`\epsilon>0`$. Put
```math
k=\left\lceil n(H(X,Y)+\epsilon)/\log 2\right\rceil,\qquad
u=2^{-k}.
```
For each joint outcome of $`(X^n,Y^n)`$ keep its probability rounded down to a multiple of $`u`$. We claim the total discarded probability $`\eta_n`$ decays exponentially.

The outcomes with probability at least $`\exp[-n(H(X,Y)+\epsilon/2)]`$ are at most $`\exp[n(H(X,Y)+\epsilon/2)]`$ in number. Each loses less than $`u`$, so together they lose at most $`e^{-n\epsilon/2}`$. For the others put $`Z=-\log\Pr(X=x,Y=y)`$ evaluated at the sampled pair. The one-copy support is finite and only positive probabilities occur, so $`Z`$ is bounded and $`\mathbb E Z=H(X,Y)`$. For sufficiently small fixed $`t>0`$,
```math
\log\mathbb E e^{t(Z-\mathbb E Z)}=O(t^2)\le t\epsilon/4.
```
Exponential Markov on the sum shows that the total probability of the remaining outcomes is at most $`e^{-nt\epsilon/4}`$. This proves the claim.

**Repair.** Each row and column total is already a multiple of $`u`$ since the marginals are uniform with dyadic sizes and $`k\log 2\ge n\max(H(X),H(Y))`$. List each row label once for every missing unit in its row. Make the corresponding list for columns. Both lists have length $`\eta_n/u`$. Pair them in any order and add a unit to each specified cell. The projection of this paired list onto either coordinate recovers the respective list, the statement `repair` in [Readings.lean](../../lean/Readings.lean). No signed corrections or negative masses occur.

In the example of Section 32.1 at unit $`1/4`$, rounding leaves $`1/4`$ on each diagonal and zero elsewhere. The row and column lists are both $`(0,1)`$. Matching in reverse order produces the uniform table. Matching in the same order puts $`1/2`$ on each diagonal. Both have correct margins. In many copies the proof controls the mass that might move, without prescribing where it must go.

Adjoin fresh bits if needed so a unit is an integer number of input words. Keep the rounded-down part on its original words and reassign the discarded words according to the repairs. Both readings remain unchanged together off a set of mass at most $`\eta_n`$. Partition the repaired joint fibers into units of mass $`u`$. Label these units by the $`2^k`$ possible words of length $`k`$ to get a balanced reading $`K`$. Each repaired reading is a function of $`K`$. Adjoining unused bits never changes an old flag, by the freedom in completing a recoding.

## 32.5 Removing the repair cost

Encode the original and modified marginal readings by the same binary labels. Each bit is fair and changes on a set of mass at most $`\eta_n`$. Within each version all its bits are independent, since the marginal is uniform on a power of two. Thus its flag is a sum of the individual bit flags by a common recoding for that version. Use identical parentheses in both sums. The bound
```math
d(P+Z,Q+Z)\le d(P,Q)
```
follows by taking midpoints with $`Z`$ and dilating by two. It permits replacement one bit at a time, including intermediate expressions where the bits might be dependent. There are $`O(n)`$ bits, so the total displacement is $`O(n\eta_n^{1/4})=o(1)`$.

Each modified reading is a prefix after its own relabeling of $`K`$. Both relabelings give the same flag of $`K`$. Using the nested formula twice and the product isometry on the original copies yields
```math
\begin{aligned}
\sqrt n\,d(F[X],F[Y])
&\le\sqrt{k\log 2-nH(X)}\\
&\quad+\sqrt{k\log 2-nH(Y)}+o(1).
\end{aligned}
```
Divide by $`\sqrt n`$, let $`n`$ increase with $`\epsilon`$ fixed, then let $`\epsilon`$ decrease to zero. The first radical becomes $`\sqrt{H(Y\mid X)}`$ and the second $`\sqrt{H(X\mid Y)}`$. This proves the bound including zero conditional entropy. If both vanish the two partitions agree up to relabeling, as required.

## 32.6 What the construction now supplies to the curve argument

Given the hypotheses of Section 26.1, the budget choice and ordered maximizations of Chapter 29 give one full model. The two twists and conditioning in Chapter 30 give its products, centering and independence assertions, including the hypothesis about invariant flags in Chapter 25. Chapter 31 constructs its mean and the common approximation trees. The reading estimate just proved is the last assertion of Section 26.1. This completes the conditional tensorization theorem.

The order matters in the application. Section 17.3 uses the resulting readings, entropy and mean. Section 17.5 controls moments for the states to which Chapter 25 applies. Chapter 25 supplies independence of the required pairs. Chapters 20–24 then force a close pair. None of the model selection used those packing estimates, so the dependence is in one direction.

**Remaining arithmetic work.** The initial square for the number-field data, its budget functionals and the reconstruction theorem on arithmetic quotients still need proofs in this book. The two comparisons in Chapter 19 additionally require the field and switch construction and propagation estimates in the selected model. Finiteness alone does not derive the rank and integral volume statements required in Chapter 13.

**Source guide.** Compare [nested readings and the rare-change estimate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44222-L44351) and [repair of the joint distribution](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L44352-L44414). The proof in Chapters 26–32 is an exposition of the pinned manuscript's argument with worked calculations and selected formal checks. For an independent attempt use the separate [examination](../trials/Tensorization.md) before reading the solutions.
