# 49. A polynomial laboratory and an inverse problem

## 49.1 Three conditions on a pair of polynomials

This laboratory is an independent finite example for Chapters 36–38 and 46–47. It uses polynomial division and linear algebra. It makes no claims about the existence of the arithmetic square. Work over $`\mathbb F_2[x]`$, so addition and subtraction coincide. Let $`V[w]`$ consist of polynomials of degree strictly less than the nonnegative integer $`w`$, including zero. Its dimension is $`w`$. Put
```math
A=x^2+x+1,\qquad C=x^3+x+1,\qquad D=x^3+x^2+1.
```
In $`V[w]^2`$ define $`B[w]`$ by the three constraints
```math
A\mid f,\qquad C\mid(f+g),\qquad D\mid g.
```
Define evaluation as the pair of residues modulo $`H=x^4+x+1`$. Write $`B^0[w]`$ for the kernel on $`B[w]`$. Before continuing, predict the first width with a nonzero solution, the eventual dimension loss from the whole tape, and the first width of surjectivity. Finally replace $`H`$ by $`A`$ and decide which answers change.

There are eight scalar constraints. Subtracting eight from $`2w`$ gives a plausible eventual dimension. It gives no proof that the conditions are independent at width four or that the first sections appear simultaneously. A single rank-one summand of smaller delay would change that prediction.

## 49.2 Find generators before counting equations

Write $`f=Au`$, $`g=Dv`$. The remaining condition is $`Au+Dv\equiv0\bmod C`$. One way to find short solutions is to try $`v=1`$ and $`v=x+1`$. Solving the two congruences gives columns
```math
P=\binom{A(x^2+1)}{D},\qquad Q=\binom{Ax^2}{D(x+1)} .
```
Check directly that $`P_1+P_2=xC`$ and $`Q_1+Q_2=C`$. Their determinant is
```math
AD\big((x^2+1)(x+1)+x^2\big)=ACD.
```
The columns generate all solutions over the polynomial ring. In fact for any solution Cramer's two numerators are $`fQ_2+gQ_1`$ and $`gP_1+fP_2`$. Both are divisible by $`A`$ and $`D`$ by the first and third constraints. Modulo $`C`$, the two entries in every solution column agree, so both determinants vanish. The three monic polynomials are pairwise coprime, since the quadratic and the two distinct cubics have no roots in the field. Thus $`ACD`$ divides both numerators. The resulting coefficients are polynomials and uniqueness follows from the nonzero determinant.

Both columns have maximal degree four. Their degree-four coefficient vectors are $`(1,0)`$ and $`(1,1)`$, linearly independent. If $`p,q`$ are not both zero and the larger coefficient degree is $`j`$, the term of degree $`j+4`$ in $`pP+qQ`$ cannot cancel. Consequently
```math
B[w]=V[(w-4)_+]P\oplus V[(w-4)_+]Q,\qquad b(w)=2(w-4)_+ .
```
The determinant proves generation. Independence of leading columns proves the separate assertion about widths. Replacing $`Q`$ by $`Q+xP`$ preserves the determinant but makes the leading coefficient vectors dependent. Reading delays off the new raw column degrees would incorrectly predict four and five.

## 49.3 A successful test and a failed one

The monic quartic $`H`$ has no linear factor and is congruent to one modulo the only irreducible quadratic $`A`$, since $`x^3\equiv1\bmod A`$. Thus it is coprime to $`ACD`$. If $`H`$ divides both entries, dividing them by $`H`$ preserves all three constraints by coprimality. Conversely multiplication by $`H`$ gives a pair killed by evaluation. Hence
```math
B^0[w]=H B[w-4],\qquad
 b_0(w)=2(w-8)_+,
```
with negative widths zero. The image dimension is $`2(w-4)_+-2(w-8)_+`$. It reaches the target dimension eight at width eight. The unrestricted tape already surjects at width four.

Now test modulo $`A`$ itself. The first component of every evaluation vanishes. The second vanishes exactly when $`p+(x+1)q\equiv0\bmod A`$ since $`D`$ is a unit modulo $`A`$. At width five the two constant coefficients already span the two-dimensional residue space via $`1,x+1`$. At every larger width this remains onto the second component. The new kernel has dimension $`2(w-5)_+`$. At width six the naive translation by $`\deg A=2`$ predicts zero, while two independent solutions actually vanish. They are obtained from $`(p,q)=(x+1,1)`$ and $`(1,x)`$. In the latter case $`1+(x+1)x=A`$.

This failure isolates an assumption in a simple model. Division by the test factor failed to preserve a constraint. In the arithmetic construction the area argument provides a separate reason for translation. We cannot assume a polynomial division operator on the arithmetic tape.

## 49.4 Recovering the delays from observations

Consider any finite multiset of nonnegative integer delays $`d_i`$ with profile $`f(w)=\sum_i(w-d_i)_+`$. Let $`m_s`$ be the number of delays at most $`s`$. A term increases by one from $`s`$ to $`s+1`$ precisely when $`d_i\le s`$. Thus $`m_s=f(s+1)-f(s)`$. The multiplicity of zero is $`f(1)-f(0)`$. For $`d\ge1`$ the multiplicity is
```math
f(d+1)-2f(d)+f(d-1).
```
In our example $`f(3)=f(4)=0`$ and $`f(5)=2`$, so the delay four has multiplicity two. To show these are the only delays from observations alone we need a bound on the support or the total rank. For instance one can append a delay of one million without changing the first hundred measurements.

**Finite recovery theorem.** If every delay lies in $`[0,B]`$, values at $`0,\ldots,B+1`$ determine the multiset. This endpoint is sharp if the total rank is unknown, since the empty list and the singleton $`[B]`$ agree through width $`B`$. If total rank is known the last multiplicity can instead be obtained by subtraction. If all observed values have absolute error at most $`\epsilon`$, every positive multiplicity computed by the formula has error at most $`4\epsilon`$, by the coefficients $`1,-2,1`$. For integer counts and $`\epsilon<1/8`$, rounding each inferred multiplicity to the nearest integer is therefore exact.

[Delays.lean](../../lean/Delays.lean) proves recovery up to permutation for arbitrary finite lists. Its intermediate theorem `prefix_counts` needs no support bound to recover each multiplicity through $`B`$. The support hypothesis enters only for larger indices.


```lean
theorem finite_recovery (B : Nat) (xs ys : List Nat)
    (hx : ∀ x ∈ xs, x ≤ B) (hy : ∀ y ∈ ys, y ≤ B)
    (h : ∀ w, w ≤ B+1 → profile w xs = profile w ys) :
    xs.Perm ys := by
  apply List.perm_iff_count.mpr
  intro d
  by_cases hd : d ≤ B
  · exact prefix_counts B xs ys h d hd
  · have a := List.count_eq_zero.mpr (show d ∉ xs from fun v => hd (hx d v))
    have b := List.count_eq_zero.mpr (show d ∉ ys from fun v => hd (hy d v))
    exact a.trans b.symm
```

The file also proves the converse for permutations and a one-sided stability bound in integer units. Swap the two lists for the other direction. The real error estimate above is a separate absolute-value calculation.

## 49.5 An independent computational check

Run `python textbook/deep/verify_square.py` from the repository root. The polynomial test builds the matrix of the three residue maps on the monomial basis of each input, optionally adjoining the two evaluation components. It computes relations by elimination over $`\mathbb F_2`$. It never uses the columns $`P,Q`$ to find the kernel basis. This makes comparison with the predicted dimensions an independent calculation.

The same test places all shifted copies of the computed spaces into tapes of widths $`16,21,27`$ using powers of $`x`$ and $`x+1`$. Both are units modulo each constraint and the successful test. It checks the actual rank of each sum against
```math
b(s)+(W-s)(b(s)-b(s-1))
```
and the analogous expression for the vanishing spaces. This is the unit-mesh overlap count of Section 46.2. The script also checks the common-factor failure. A test suite which checked only coprime cases could miss a missing hypothesis.

**Final challenge.** Replace the two generators by $`P+Q`$ and $`Q+x(P+Q)`$. Recover a basis with independent fourth-degree columns using only elementary column operations. Subtract $`x`$ times the first column from the second. The pair becomes $`P+Q,Q`$, with leading vectors $`(0,1),(1,1)`$. The integer delays are unchanged. This shows what the profile recovers intrinsically, even when a presented basis obscures it.

## 49.6 Can real profiles attain the stability constant?

The coefficient bound of four might look wasteful. Absolute values of the three errors were bounded independently, whereas actual profiles have nonnegative second differences. Could convexity improve the constant when both sets of measurements come from genuine delay lists of the same rank and total loss?

Take
```math
X=(0,2,2,2,2,4),\qquad Y=(1,1,1,3,3,3).
```
Both ranks are six and both delay sums are twelve. For widths $`0,1,2,3,4`$ the profiles and their difference are
```math
\begin{aligned}
 f_X&=(0,1,2,7,12),\\
 f_Y&=(0,0,3,6,12),\\
 f_X-f_Y&=(0,1,-1,1,0).
 \end{aligned}
```
After width four they agree on the line $`6w-12`$. Since the profiles are linear between consecutive integer widths, the maximum difference is one even if every real width is observed. The multiplicities at two differ by four. Thus even with both endpoint invariants known the constant four is sharp for the comparison of two profiles.

**How to discover the example.** To maximize a second difference, put alternating errors $`1,-1,1`$ on three successive samples. Continue by zero on both sides. Take second differences, keeping the first forward difference at zero. The signed multiplicities are $`(1,-3,4,-3,1)`$. Put the positive coefficients in the first list and the absolute values of the negative coefficients in the second. The resulting profiles are convex separately. The zero tail forces both equal total rank and equal delay sum. This method constructs a witness from the proposed obstruction instead of searching over all pairs.

**An oral check.** Explain why these two profiles can be hard to distinguish while equality of the whole profiles still determines the delay law. Then explain why even that exact law does not determine an embedded flag. In a plane, put delay zero on a chosen line and delay one on the quotient. Changing the chosen line changes the upper cut at zero and leaves $`w+(w-1)_+`$ unchanged. The proof in Section 47.3 had to locate a subobject for this reason.
