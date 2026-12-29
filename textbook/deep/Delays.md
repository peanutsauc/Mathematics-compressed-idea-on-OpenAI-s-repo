# 38. Deriving the delay flag from constrained sections

## 38.1 Constrained division and the intercept

A history changes finitely many vertical lattices. At $`v\mid q`$ a move along $`X`$ of depth $`d`$ replaces the current lattice $`M`$ by
```math
(M\cap X_v)+z_dM .
```
Here $`X_v`$ is the full local submodule attached to the cut. The new lattice lies between $`M`$ and its translate. After the moves let $`z_{D_v}F_v\subseteq M_v\subseteq F_v`$, using the total depth at $`v`$. Write $`B[w]`$ for the sections satisfying these conditions, $`R_B[w]=R[w]\cap B[w]`$, and $`g_R(w)=|R_B[w]|`$. All are zero at negative widths. We use the exact lattice and translation rules of the ambient tower. A finite window through $`D_v`$ suffices to test membership. In particular the new section spaces are neutral.

For finite-height $`R`$ of rank $`r`$ put
```math
d_B(R)=-h(R)-\sum_v\alpha_v
 \left|(F_v\cap R_v)/(M_v\cap R_v)\right|_v .
```
The old digits jointly exhaust every fixed finite window by Chapter 37. The map to the direct sum of the displayed quotients therefore has increasing image whose length tends to their weighted sum. Its kernel is $`R_B[w]`$. Subtracting the lost length from $`f_R(w)`$ proves
```math
\lim_{w\to\infty}(g_R(w)-rw)=d_B(R).
```

Now take the digits of the **new** lattices to depth $`d`$ at every place above one prime. The kernel on $`R_B[w]`$ is exactly $`z_dR_B[w-d]`$. A section in this kernel vanishes in the old digits too, so division is possible, or the section is zero if $`w<d`$. Saturation keeps the quotient in $`R`$. At the selected places division takes $`z_dM_v`$ back to $`M_v`$. Everywhere else the divisor acts by a unit. This proves both inclusions. As in Chapter 36 the images increase with width. Thus $`g_R`$ is convex with increments at most $`rd`$ and $`g_R(w)-rw`$ decreases to its limit. The limit is its infimum. Once attained it stays attained, and after an additional width $`d`$ the modified digits are all reached by equality of lengths.

For nested cuts, passing to a shorter prefix is intersection. Hence the quotient of their shorter section spaces injects into the quotient of their longer ones. This gives monotonicity of the difference of the profiles. At a prime absent from the constraints the prefix argument works also on any translated block, since the shift is a unit at every constrained place.

## 38.2 How to construct the cut attaining an upper bound

For a finite-height cut $`C`$ write $`g=g_C`$. We claim
```math
g(s)=\max_{R\le C}\big(d_B(R)+s|R|\big).
```
For $`s\le0`$ take zero. For positive $`s`$ each candidate is bounded by $`|R_B[s]|\le g(s)`$ by the intercept formula. It remains to construct a candidate. This is the direction in which an appeal to convexity alone would be circular. A supporting line of a real function has yet to be realized by a cut.

Choose a prime absent from the constraints. At width $`w\ge s`$ let $`G_s[w]`$ be the join of the copies $`z_x C_B[s]`$ for $`0\le x\le w-s`$. At smaller width put zero. Start with a finite list of shifts containing both ends, in increasing order with consecutive gaps $`\delta\le s`$. Each new copy adds
```math
g(s)-g(s-\delta).
```
Indeed earlier copies end no later than the preceding one, so any overlap lies in the new prefix of width $`s-\delta`$. Its intersection with the new copy has exactly the shorter section space by the block rule. That whole space also lies in the preceding copy. This proves equality even when many previous copies overlap the last one.

By convexity the gain per unit gap is bounded by the left derivative $`g'_-(s)`$. It approaches this derivative as the gap tends to zero. Refine any finite choice of shifts and use completeness of the lattice. The upper bound holds for every finite choice and arbitrarily fine partitions attain it in the limit. Hence
```math
|G_s[w]|=g(s)+(w-s)g'_-(s),\qquad w\ge s.
```

## 38.3 The small loss needed for scalar stability

This join is stable under prefixes and scalars of cost zero. To treat a scalar $`a`$ of positive cost $`c`$, choose an ordinary integer $`k`$ with $`\epsilon=c/k<s`$. In a fixed integral basis perform signed division of its coordinates in base $`z_\epsilon`$. This gives
```math
a=\sum_{j=0}^k a_j z_{j\epsilon}.
```
Each of the first $`k`$ coefficients costs at most $`\epsilon`$. The last has cost zero since $`z_\epsilon^k`$ already has cost $`c`$ and the coordinate norm and archimedean maximum differ by fixed factors. On a shortened copy $`C_B[s-\epsilon]`$ each coefficient now lands in $`C_B[s]`$. The extra shifts $`j\epsilon`$ fit inside the increased width $`w+c`$.

For one fixed shift $`x`$ the part of its image possibly missed by $`G_s[w+c]`$ has length at most $`g(s)-g(s-\epsilon)`$. Let $`k`$ tend to infinity. Continuity and strict length put the image of that entire shift in $`G_s[w+c]`$. Do this for each shift before taking the join. Multiplying a small error by the number of terms in a refining partition would not prove the result.

The resulting module has generic cut $`P\le C`$ of rank $`r=g'_-(s)`$. Its saturation has height at most $`sr-g(s)`$ by the length formula at large widths. The generating sections also obey the constraints, so $`d_B(P)\ge g(s)-sr`$. The opposite inequality was proved in Section 38.2. This proves the maximum formula and identifies an optimizer of known rank.

## 38.4 Which optimizer at a jump?

Write $`g_B`$ for the whole profile. A maximizing line at $`s`$ has slope in $`[g'_{B,-}(s),g'_{B,+}(s)]`$ by testing on either side. At the same parameter the meet and join of two maximizers are again maximizers by supermodularity. The generated cut has minimum possible rank, so meeting it with any maximizer proves that it is the least. At zero use the zero cut.

For cuts $`P,T`$ at parameters $`s<t`$, let $`\delta_P,\delta_T`$ be their shortfalls from the corresponding maxima. Replace them by $`P\cap T,P+T`$. The sum of degrees cannot fall. Their ranks move exactly $`D(P,T)`$ from the smaller coefficient to the larger one. Thus
```math
(t-s)D(P,T)\le\delta_P+\delta_T .
```
In particular all exact maximizers at $`s`$ lie below every maximizer at $`t`$. The decreasing limit of least maximizers as $`t\downarrow s`$ has rank $`g'_{B,+}(s)`$ by one-sided continuity of convex derivatives. Upper semicontinuity of degree and continuity of the maximum make the limit a maximizer. It contains every maximizer at $`s`$ and is the greatest one, denoted $`H_s`$. This argument also proves right continuity.

If $`h(C)=0`$, the original degree of any quotient $`C/R`$ is nonnegative. The change costs at most $`|C/R|\sum_v\alpha_vD_v`$ on that quotient. Thus $`C`$ itself maximizes from width $`\sum_v\alpha_v D_v`$ onwards. For the whole cut the increasing right-continuous family $`H_s`$ defines a delay measure with distribution function $`|H_s|`$, supported in that interval starting at zero. Integrate the right derivative and subtract the linear term at the maximizer to get
```math
g_B(w)=\int(w-\tau)_+,\qquad
 d_B(H_s)=-\int_{\tau\le s}\tau .
```
For **every** maximizer $`H`$ at $`s\ge0`$ both inequalities in
```math
g_B(s)\ge |H_B[s]|\ge s|H|+d_B(H)=g_B(s)
```
are equalities. Intersecting with prefixes gives all sections up to $`s`$. From $`s`$ onwards its profile is the final line.

## 38.5 Stability and a discrete check

If the move cuts vary while their depths stay fixed, compute the new lattices in common finite windows. The operations are continuous by Section 34.2. The change of degree on any fixed finite-height cut is bounded uniformly by the weighted discrepancies of these lattices, by intersection. If the uniform error is $`\eta`$, a new optimizer at $`s`$ misses the old maximum by at most $`2\eta`$. Apply the two-parameter inequality with the old optimizers at $`s-\epsilon`$ and $`s+\epsilon`$. Both directed gaps in this sandwich are at most $`2\eta/\epsilon`$. First send $`\eta`$ to zero. Then send $`\epsilon`$ to zero at a non-atom. This proves convergence there. At an atom the two comparison cuts may differ.

For the integer delays $`(0,2,2,5)`$ the profile at widths $`1,2,3`$ is $`1,2,5`$. The left and right slopes at two are one and three. The two new summands contribute zero sections at that exact width. [Delays.lean](../../lean/Delays.lean) proves the discrete slope, intercept, atom and arbitrary sublist bounds by induction, plus the rational optimizer inequality.


```lean

theorem slope (s : Nat) (ds : List Nat) :
    profile (s+1) ds = profile s ds + mass s ds := by
  induction ds with
  | nil => rfl
```

For the full arguments see [constrained profiles](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L7899-L8020), [generation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8021-L8128) and [the delay theorem and continuity](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8129-L8277).
